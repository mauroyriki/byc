-- B&G Care - Script de Inicialización de Base de Datos
-- ===================================================
-- Este script crea las extensiones necesarias y datos iniciales
-- Ejecutar después de crear la base de datos

-- ============================================
-- EXTENSIONES NECESARIAS
-- ============================================

-- Extensión para UUIDs
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Extensión para encriptación
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Extensión para búsqueda de texto completo
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Extensión para manejo de JSON avanzado
CREATE EXTENSION IF NOT EXISTS "jsonb_plpython3u";

-- ============================================
-- FUNCIONES AUXILIARES
-- ============================================

-- Función para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Función para encriptar datos sensibles
CREATE OR REPLACE FUNCTION encrypt_sensitive_data(data TEXT, key TEXT)
RETURNS TEXT AS $$
BEGIN
    RETURN encode(
        pgp_sym_encrypt(data, key)::bytea,
        'base64'
    );
END;
$$ LANGUAGE plpgsql;

-- Función para desencriptar datos sensibles
CREATE OR REPLACE FUNCTION decrypt_sensitive_data(encrypted_data TEXT, key TEXT)
RETURNS TEXT AS $$
BEGIN
    RETURN pgp_sym_decrypt(
        decode(encrypted_data, 'base64'),
        key
    );
END;
$$ LANGUAGE plpgsql;

-- ============================================
-- CONFIGURACIÓN DE SEGURIDAD (HIPAA)
-- ============================================

-- Habilitar logging de auditoría
ALTER SYSTEM SET log_statement = 'all';
ALTER SYSTEM SET log_connections = on;
ALTER SYSTEM SET log_disconnections = on;

-- Configurar SSL (en producción)
-- ALTER SYSTEM SET ssl = on;

-- ============================================
-- DATOS INICIALES (Opcional - para desarrollo)
-- ============================================

-- Organización de prueba
INSERT INTO "Organization" (id, name, address, phone, email, "taxId", "isActive", "createdAt", "updatedAt")
VALUES (
    uuid_generate_v4(),
    'B&G Care Demo Center',
    '123 Therapy Street, Autism City, AC 12345',
    '+1 (555) 123-4567',
    'demo@bg-care.local',
    '12-3456789',
    true,
    NOW(),
    NOW()
) ON CONFLICT DO NOTHING;

-- Usuario admin de prueba (contraseña: admin123 - cambiar en producción)
-- Hash generado con bcrypt (10 rounds)
INSERT INTO "User" (
    id, 
    email, 
    password, 
    "firstName", 
    "lastName", 
    role, 
    "isActive", 
    "emailVerified", 
    "mfaEnabled",
    "organizationId",
    "createdAt", 
    "updatedAt"
)
SELECT 
    uuid_generate_v4(),
    'admin@bg-care.local',
    '$2b$10$YourHashedPasswordHere', -- Reemplazar con hash real
    'Admin',
    'User',
    'ADMIN',
    true,
    true,
    false,
    o.id,
    NOW(),
    NOW()
FROM "Organization" o
WHERE o.name = 'B&G Care Demo Center'
ON CONFLICT (email) DO NOTHING;

-- Configuración de organización
INSERT INTO "OrganizationSettings" (
    id,
    timezone,
    "dateFormat",
    "timeFormat",
    "sessionReminderHours",
    "requireParentSignature",
    "requireSupervisorSignature",
    "autoLockTimeout",
    "dataRetentionDays",
    "organizationId"
)
SELECT 
    uuid_generate_v4(),
    'America/New_York',
    'MM/DD/YYYY',
    '12h',
    24,
    true,
    true,
    15,
    2555,
    o.id
FROM "Organization" o
WHERE o.name = 'B&G Care Demo Center'
ON CONFLICT ("organizationId") DO NOTHING;

-- ============================================
-- ÍNDICES DE RENDIMIENTO
-- ============================================

-- Índices para búsquedas frecuentes
CREATE INDEX IF NOT EXISTS idx_patients_organization ON "Patient"("organizationId");
CREATE INDEX IF NOT EXISTS idx_patients_name ON "Patient"("lastName", "firstName");
CREATE INDEX IF NOT EXISTS idx_sessions_patient ON "Session"("patientId");
CREATE INDEX IF NOT EXISTS idx_sessions_therapist ON "Session"("therapistId");
CREATE INDEX IF NOT EXISTS idx_sessions_date ON "Session"("scheduledAt");
CREATE INDEX IF NOT EXISTS idx_abc_data_patient ON "ABCDataPoint"("patientId");
CREATE INDEX IF NOT EXISTS idx_abc_data_date ON "ABCDataPoint"("recordedAt");
CREATE INDEX IF NOT EXISTS idx_data_points_goal ON "DataPoint"("goalId");
CREATE INDEX IF NOT EXISTS idx_audit_logs_user ON "AuditLog"("userId");
CREATE INDEX IF NOT EXISTS idx_audit_logs_timestamp ON "AuditLog"("timestamp");

-- Índices para búsqueda de texto
CREATE INDEX IF NOT EXISTS idx_patients_name_trgm ON "Patient" USING gin ("firstName" gin_trgm_ops);
CREATE INDEX IF NOT EXISTS idx_patients_lastname_trgm ON "Patient" USING gin ("lastName" gin_trgm_ops);

-- ============================================
-- POLÍTICAS DE ROW LEVEL SECURITY (RLS)
-- ============================================

-- Habilitar RLS en tablas con PHI
ALTER TABLE "Patient" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Session" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "ABCDataPoint" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "DataPoint" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "TreatmentPlan" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Goal" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Guardian" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Signature" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Report" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Document" ENABLE ROW LEVEL SECURITY;

-- Nota: Las políticas específicas deben crearse desde la aplicación
-- ya que dependen del contexto del usuario actual

-- ============================================
-- TRIGGERS PARA AUDITORÍA
-- ============================================

-- Trigger para registrar cambios en Patient
CREATE OR REPLACE FUNCTION audit_patient_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'UPDATE') THEN
        INSERT INTO "AuditLog" (id, action, resource, "resourceId", "oldValue", "newValue", "ipAddress", "userAgent", "timestamp", "userId")
        VALUES (
            uuid_generate_v4(),
            'UPDATE',
            'Patient',
            NEW.id,
            to_jsonb(OLD),
            to_jsonb(NEW),
            current_setting('app.client_ip', true),
            current_setting('app.user_agent', true),
            NOW(),
            current_setting('app.current_user_id', true)::UUID
        );
    ELSIF (TG_OP = 'DELETE') THEN
        INSERT INTO "AuditLog" (id, action, resource, "resourceId", "oldValue", "newValue", "ipAddress", "userAgent", "timestamp", "userId")
        VALUES (
            uuid_generate_v4(),
            'DELETE',
            'Patient',
            OLD.id,
            to_jsonb(OLD),
            NULL,
            current_setting('app.client_ip', true),
            current_setting('app.user_agent', true),
            NOW(),
            current_setting('app.current_user_id', true)::UUID
        );
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Crear triggers de auditoría (opcional - puede impactar rendimiento)
-- CREATE TRIGGER patient_audit_trigger
--     AFTER UPDATE OR DELETE ON "Patient"
--     FOR EACH ROW
--     EXECUTE FUNCTION audit_patient_changes();

-- ============================================
-- VISTAS ÚTILES
-- ============================================

-- Vista de resumen de paciente
CREATE OR REPLACE VIEW patient_summary AS
SELECT 
    p.id,
    p."firstName" || ' ' || p."lastName" AS full_name,
    p."dateOfBirth",
    DATE_PART('year', AGE(p."dateOfBirth")) AS age,
    p.diagnosis,
    p."isActive",
    COUNT(DISTINCT s.id) AS total_sessions,
    COUNT(DISTINCT tp.id) AS active_plans,
    MAX(s."scheduledAt") AS last_session_date
FROM "Patient" p
LEFT JOIN "Session" s ON s."patientId" = p.id AND s.status = 'COMPLETED'
LEFT JOIN "TreatmentPlan" tp ON tp."patientId" = p.id AND tp.status = 'ACTIVE'
GROUP BY p.id, p."firstName", p."lastName", p."dateOfBirth", p.diagnosis, p."isActive";

-- Vista de resumen de sesiones por terapeuta
CREATE OR REPLACE VIEW therapist_session_summary AS
SELECT 
    u.id AS therapist_id,
    u."firstName" || ' ' || u."lastName" AS therapist_name,
    u.role,
    COUNT(s.id) AS total_sessions,
    SUM(EXTRACT(EPOCH FROM (s."endedAt" - s."startedAt")) / 3600) AS total_hours,
    COUNT(CASE WHEN s.status = 'COMPLETED' THEN 1 END) AS completed_sessions,
    COUNT(CASE WHEN s.status = 'CANCELLED' THEN 1 END) AS cancelled_sessions
FROM "User" u
LEFT JOIN "Session" s ON s."therapistId" = u.id
WHERE u.role IN ('BCBA', 'RBT')
GROUP BY u.id, u."firstName", u."lastName", u.role;

-- ============================================
-- LIMPIEZA
-- ============================================

-- Comentarios en tablas para documentación
COMMENT ON TABLE "Patient" IS 'Información de pacientes (PHI - protegido por HIPAA)';
COMMENT ON TABLE "Session" IS 'Sesiones de terapia ABA';
COMMENT ON TABLE "ABCDataPoint" IS 'Datos de recolección ABC (Antecedente-Comportamiento-Consecuencia)';
COMMENT ON TABLE "AuditLog" IS 'Log de auditoría para cumplimiento HIPAA';

-- ============================================
-- FIN DEL SCRIPT
-- ============================================
