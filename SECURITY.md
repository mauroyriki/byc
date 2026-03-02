# Política de Seguridad de B&G Care

## 🔒 Compromiso con la Seguridad

B&G Care está diseñado para manejar **Información Protegida de Salud (PHI)** de acuerdo con los estándares de HIPAA. La seguridad es nuestra máxima prioridad.

---

## 📋 Índice

- [Reportar Vulnerabilidades](#reportar-vulnerabilidades)
- [Cumplimiento HIPAA](#cumplimiento-hipaa)
- [Medidas de Seguridad](#medidas-de-seguridad)
- [Configuración Segura](#configuración-segura)
- [Auditoría](#auditoría)
- [Respuesta a Incidentes](#respuesta-a-incidentes)

---

## 🚨 Reportar Vulnerabilidades

### Proceso de Reporte

Si descubres una vulnerabilidad de seguridad en B&G Care, por favor sigue estos pasos:

1. **NO abras un issue público** en GitHub
2. Envía un email a: **security@bg-care.org**
3. Incluye la siguiente información:
   - Descripción detallada de la vulnerabilidad
   - Pasos para reproducirla
   - Impacto potencial
   - Sugerencias de mitigación (si las tienes)

### Respuesta Esperada

| Tiempo | Acción |
|--------|--------|
| 24 horas | Confirmación de recepción |
| 72 horas | Evaluación inicial |
| 7 días | Plan de acción |
| 30 días | Resolución o mitigación |

### Reconocimiento

Los investigadores de seguridad que reporten vulnerabilidades válidas serán:
- Reconocidos en nuestro Hall of Fame (si lo desean)
- Notificados cuando la vulnerabilidad sea corregida
- Invitados a participar en nuestro programa de bug bounty (próximamente)

---

## 🏥 Cumplimiento HIPAA

### ¿Qué es HIPAA?

La Ley de Portabilidad y Responsabilidad del Seguro Médico (HIPAA) establece estándares para proteger la información de salud de pacientes en Estados Unidos.

### Safeguards Requeridos

#### 1. Safeguards Administrativos

| Requisito | Implementación en B&G Care |
|-----------|---------------------------|
| Asignación de responsabilidad de seguridad | Roles de Admin/BCBA con permisos específicos |
| Gestión de acceso de workforce | RBAC con 5 roles definidos |
| Información y training de seguridad | Documentación y checklists |
| Evaluación de seguridad | Auditorías automáticas |
| Políticas y procedimientos | Documentación en `/docs/security` |

#### 2. Safeguards Físicos

| Requisito | Implementación |
|-----------|---------------|
| Controles de acceso físico | Responsabilidad del proveedor de hosting |
| Políticas de estaciones de trabajo | Auto-lock después de inactividad |
| Controles de dispositivos y medios | Encriptación de dispositivos móviles |

#### 3. Safeguards Técnicos

| Requisito | Implementación |
|-----------|---------------|
| Control de acceso | Autenticación JWT + MFA |
| Auditoría | Logs de todas las acciones sobre PHI |
| Integridad | Firmas digitales, checksums |
| Autenticación | JWT con refresh tokens |
| Transmisión | TLS 1.3 obligatorio |

### Business Associate Agreement (BAA)

Para usar B&G Care con datos de pacientes reales:

1. **Proveedores de hosting**: Debes tener BAA firmado con tu proveedor
   - AWS: [HIPAA en AWS](https://aws.amazon.com/compliance/hipaa/)
   - Google Cloud: [HIPAA en GCP](https://cloud.google.com/security/compliance/hipaa)
   - Azure: [HIPAA en Azure](https://docs.microsoft.com/en-us/azure/compliance/offerings/offering-hipaa-us)

2. **Supabase**: Disponible en plan Team+ con BAA

3. **Self-hosted**: Eres responsable del cumplimiento

---

## 🛡️ Medidas de Seguridad

### Encriptación

```
┌─────────────────────────────────────────────────────────────┐
│                    CAPAS DE ENCRIPTACIÓN                    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Nivel 1: Transporte (TLS 1.3)                             │
│  ├── Certificados Let's Encrypt                            │
│  ├── HSTS habilitado                                       │
│  └── Cipher suites seguros                                 │
│                                                             │
│  Nivel 2: Base de Datos (PostgreSQL)                       │
│  ├── SSL obligatorio                                       │
│  ├── Row Level Security                                    │
│  └── Encriptación en reposo (AES-256)                      │
│                                                             │
│  Nivel 3: Aplicación                                       │
│  ├── Campos PHI encriptados                                │
│  ├── Hash de contraseñas (argon2)                          │
│  └── Tokens JWT firmados                                   │
│                                                             │
│  Nivel 4: Backups                                          │
│  ├── Backups encriptados                                   │
│  ├── Almacenamiento separado                               │
│  └── Retención configurable                                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### Autenticación y Autorización

```typescript
// Jerarquía de Roles
enum UserRole {
  ADMIN = 'admin',           // Acceso total
  BCBA = 'bcba',             // Supervisión clínica
  RBT = 'rbt',               # Terapia directa
  PARENT = 'parent',         // Solo sus hijos
  VIEWER = 'viewer',         // Solo lectura
}

// Permisos por Rol
const permissions = {
  ADMIN: ['*'],
  BCBA: [
    'patients:read', 'patients:write',
    'sessions:read', 'sessions:write',
    'plans:read', 'plans:write',
    'reports:read', 'reports:write',
    'users:read', 'users:write',
  ],
  RBT: [
    'patients:read',
    'sessions:read', 'sessions:write',
    'abc-data:read', 'abc-data:write',
  ],
  PARENT: [
    'own-patients:read',
    'own-reports:read',
    'signatures:write',
  ],
  VIEWER: [
    'assigned-patients:read',
  ],
};
```

### Row Level Security (PostgreSQL)

```sql
-- Ejemplo de política RLS
CREATE POLICY patient_org_isolation ON "Patient"
  FOR ALL
  USING ("organizationId" = current_setting('app.current_org_id')::UUID);

CREATE POLICY patient_guardian_access ON "Patient"
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM "Guardian" g
      WHERE g."patientId" = "Patient".id
      AND g.email = current_user
    )
  );
```

---

## ⚙️ Configuración Segura

### Variables de Entorno Requeridas

```bash
# ============================================
# OBLIGATORIAS PARA PRODUCCIÓN
# ============================================

# Base de datos
DATABASE_URL=postgresql://user:password@host:5432/db?sslmode=require

# JWT (generar con openssl rand -base64 32)
JWT_SECRET=your-256-bit-secret
JWT_REFRESH_SECRET=your-256-bit-refresh-secret

# Encriptación (generar con openssl rand -hex 32)
ENCRYPTION_KEY=your-256-bit-encryption-key

# TLS/SSL
NODE_ENV=production
```

### Checklist de Despliegue Seguro

- [ ] Todas las variables de entorno configuradas
- [ ] Contraseñas fuertes generadas
- [ ] TLS 1.3 habilitado
- [ ] Headers de seguridad configurados (Helmet)
- [ ] Rate limiting activado
- [ ] CORS configurado correctamente
- [ ] Logs de auditoría habilitados
- [ ] Backups configurados y probados
- [ ] MFA habilitado para admins
- [ ] Políticas de contraseñas configuradas

---

## 📊 Auditoría

### Logs de Auditoría

Todas las acciones sobre PHI son registradas:

```typescript
interface AuditLog {
  id: string;
  action: 'CREATE' | 'READ' | 'UPDATE' | 'DELETE' | 'EXPORT' | 'PRINT';
  resource: string;           // Tabla/recurso afectado
  resourceId: string;         // ID del recurso
  userId: string;             // Quién realizó la acción
  organizationId: string;     // Contexto
  ipAddress: string;          // Desde dónde
  userAgent: string;          // Con qué dispositivo
  timestamp: Date;            // Cuándo
  oldValue?: object;          // Valor anterior (para UPDATE)
  newValue?: object;          // Valor nuevo (para UPDATE)
}
```

### Eventos Auditados

| Evento | Descripción |
|--------|-------------|
| `LOGIN` | Usuario inicia sesión |
| `LOGOUT` | Usuario cierra sesión |
| `FAILED_LOGIN` | Intento de login fallido |
| `PASSWORD_CHANGE` | Cambio de contraseña |
| `MFA_ENABLED` | MFA habilitado |
| `PATIENT_CREATE` | Nuevo paciente creado |
| `PATIENT_READ` | Acceso a datos de paciente |
| `PATIENT_UPDATE` | Datos de paciente modificados |
| `SESSION_CREATE` | Sesión registrada |
| `ABC_DATA_CREATE` | Datos ABC registrados |
| `REPORT_EXPORT` | Reporte exportado |
| `SIGNATURE_CREATE` | Documento firmado |

### Retención de Logs

- **Logs de aplicación**: 90 días
- **Logs de auditoría**: 7 años (HIPAA requerido)
- **Backups**: Configurable (recomendado 7 años)

---

## 🚨 Respuesta a Incidentes

### Plan de Respuesta

```
┌─────────────────────────────────────────────────────────────┐
│              PLAN DE RESPUESTA A INCIDENTES                 │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. DETECCIÓN                                               │
│     ├── Monitoreo automático (alertas)                     │
│     ├── Reportes de usuarios                               │
│     └── Auditorías regulares                               │
│                                                             │
│  2. CONTENCIÓN                                              │
│     ├── Aislar sistemas afectados                          │
│     ├── Revocar tokens comprometidos                       │
│     └── Forzar cambio de contraseñas                       │
│                                                             │
│  3. INVESTIGACIÓN                                           │
│     ├── Análisis de logs                                   │
│     ├── Identificar alcance                                │
│     └── Documentar hallazgos                               │
│                                                             │
│  4. NOTIFICACIÓN                                            │
│     ├── Interna (equipo, management)                       │
│     ├── Afectados (pacientes si aplica)                    │
│     └── Reguladores (HHS si es brecha HIPAA)               │
│                                                             │
│  5. RECUPERACIÓN                                            │
│     ├── Restaurar desde backups                            │
│     ├── Aplicar parches                                    │
│     └── Verificar integridad                               │
│                                                             │
│  6. POST-INCIDENTE                                          │
│     ├── Lecciones aprendidas                               │
│     ├── Actualizar procedimientos                          │
│     └── Mejorar controles                                  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### Notificación de Brechas (HIPAA)

| Plazo | Acción |
|-------|--------|
| Inmediato | Contener la brecha |
| 60 días | Notificar a pacientes afectados |
| 60 días | Notificar a HHS (si >500 personas) |
| Inmediato | Notificar a HHS (si >500 personas, medios) |

---

## 📋 Checklist de Seguridad para Desarrolladores

### Antes de Cada Commit

- [ ] No hay datos de pacientes reales en el código
- [ ] No hay contraseñas, tokens o secrets hardcodeados
- [ ] Las queries usan prepared statements
- [ ] Los inputs están validados (Zod)
- [ ] Las respuestas de API no exponen datos sensibles
- [ ] Los errores no revelan información del sistema

### Antes de Cada PR

- [ ] Tests de seguridad pasan
- [ ] No hay vulnerabilidades en dependencias (`npm audit`)
- [ ] Código revisado por otro desarrollador
- [ ] Documentación actualizada si aplica

### Antes de Cada Release

- [ ] Penetration testing realizado
- [ ] Dependencias actualizadas
- [ ] Backups probados
- [ ] Plan de rollback preparado
- [ ] Monitoreo configurado

---

## 🔗 Recursos Adicionales

### Documentación Oficial

- [HIPAA Security Rule](https://www.hhs.gov/hipaa/for-professionals/security/index.html)
- [HIPAA Privacy Rule](https://www.hhs.gov/hipaa/for-professionals/privacy/index.html)
- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework)

### Herramientas de Seguridad

- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Snyk](https://snyk.io/) - Análisis de vulnerabilidades
- [GitHub Security Advisories](https://github.com/advisories)

### Contacto

- **Email de seguridad**: security@bg-care.org
- **Respuesta esperada**: 24 horas
- **PGP Key**: [Disponible próximamente]

---

## 📜 Historial de Versiones

| Versión | Fecha | Cambios |
|---------|-------|---------|
| 1.0 | 2024-03-01 | Versión inicial |

---

<p align="center">
  <strong>La seguridad es responsabilidad de todos 💙</strong>
</p>
