# 🧩 B&G Care

<p align="center">
  <img src="https://via.placeholder.com/200x200/2563eb/ffffff?text=B%26G+Care" alt="B&G Care Logo" width="200">
</p>

<p align="center">
  <strong>Software de ABA Open Source para Niños con Autismo</strong>
</p>

<p align="center">
  <a href="#">
    <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License">
  </a>
  <a href="#">
    <img src="https://img.shields.io/badge/Status-Development-yellow.svg" alt="Status">
  </a>
  <a href="#">
    <img src="https://img.shields.io/badge/HIPAA-Compliant-green.svg" alt="HIPAA">
  </a>
  <a href="#">
    <img src="https://img.shields.io/badge/Open%20Source-%E2%9D%A4-brightgreen.svg" alt="Open Source">
  </a>
</p>

---

## 🌟 ¿Qué es B&G Care?

**B&G Care** es una plataforma web **gratuita y de código abierto** diseñada para apoyar la terapia de Análisis de Conducta Aplicada (ABA) en niños con autismo.

### Nuestra Misión
> "Democratizar el acceso a herramientas de ABA de calidad, eliminando barreras económicas para familias y profesionales."

### ✨ Características Principales

| Módulo | Descripción |
|--------|-------------|
| 📊 **Datos ABC** | Recolección sistemática de Antecedentes, Comportamientos y Consecuencias |
| 📈 **Gráficas** | Visualización automática de progreso con líneas de fase |
| 📋 **Planes de Tratamiento** | Gestión de objetivos SMART y programas |
| 📝 **Reportes PDF** | Informes automáticos para padres, escuelas y seguros |
| 📱 **PWA** | Funciona offline en tablets y móviles para terapeutas en campo |
| 🔒 **HIPAA Compliant** | Seguridad y privacidad de datos de salud desde el diseño |
| 👨‍👩‍👧 **Portal Padres** | Acceso transparente al progreso del niño |
| 🔔 **Notificaciones** | Recordatorios de sesiones y alertas de objetivos |

---

## 🚀 Quick Start

### Opción 1: Docker (Recomendado)

```bash
# Clonar el repositorio
git clone https://github.com/bg-care/bg-care.git
cd bg-care

# Copiar variables de entorno
cp .env.example .env

# Iniciar todos los servicios
docker-compose up -d

# Ver logs
docker-compose logs -f

# Acceder a:
# - App: http://localhost:3000
# - API: http://localhost:4000
# - Adminer (DB): http://localhost:8080
# - MinIO Console: http://localhost:9001 (minioadmin/minioadmin)
# - Mailpit: http://localhost:8025
```

### Opción 2: Desarrollo Local

```bash
# Requisitos: Node.js 20+, PostgreSQL 15+, Redis 7+

# 1. Clonar
git clone https://github.com/bg-care/bg-care.git
cd bg-care

# 2. Instalar dependencias
npm install

# 3. Configurar base de datos
cp .env.example .env
# Editar .env con tus credenciales

# 4. Ejecutar migraciones
cd apps/api
npx prisma migrate dev
npx prisma db seed

# 5. Iniciar backend
cd apps/api
npm run dev

# 6. En otra terminal, iniciar frontend
cd apps/web
npm run dev
```

---

## 🏗️ Arquitectura

```
┌─────────────────────────────────────────────────────────────────┐
│                         B&G CARE STACK                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Frontend (React + TypeScript)                                  │
│  ├── React 18 + Vite                                            │
│  ├── Tailwind CSS + shadcn/ui                                   │
│  ├── TanStack Query + Zustand                                   │
│  └── PWA con offline-first                                      │
│                          │                                      │
│                          ▼                                      │
│  Backend (Node.js + Fastify)                                    │
│  ├── Fastify + TypeScript                                       │
│  ├── Prisma ORM                                                 │
│  ├── JWT Auth + RBAC                                            │
│  └── Puppeteer para PDFs                                        │
│                          │                                      │
│                          ▼                                      │
│  Infraestructura                                                │
│  ├── PostgreSQL 15 (datos)                                      │
│  ├── Redis (cache/sesiones)                                     │
│  └── MinIO/S3 (archivos)                                        │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Stack Tecnológico

| Capa | Tecnología | Versión |
|------|------------|---------|
| **Frontend** | React + TypeScript | 18+ |
| **Estilos** | Tailwind CSS + shadcn/ui | 3.4+ |
| **Backend** | Node.js + Fastify | 20+ |
| **ORM** | Prisma | 5+ |
| **Database** | PostgreSQL | 15+ |
| **Cache** | Redis | 7+ |
| **Storage** | MinIO (S3-compatible) | Latest |
| **PDF** | Puppeteer | Latest |

---

## 👥 Para Quién es B&G Care?

### 👩‍⚕️ Terapeutas Certificados (RBTs)
- Recolección de datos ABC en tiempo real durante sesiones
- Notas de sesión digitalizadas con templates
- Acceso offline en tablets para terapia en campo
- Temporizador integrado de sesiones

### 👨‍🏫 Analistas de Conducta (BCBAs)
- Análisis de funciones de comportamiento
- Reportes automáticos de progreso
- Supervisión remota de sesiones
- Gráficas con líneas de cambio de fase

### 👨‍👩‍👧 Padres y Tutores
- Portal dedicado para ver progreso del niño
- Comunicación directa con el equipo terapéutico
- Recursos para práctica en casa
- Firmas digitales de documentos

### 🏥 Clínicas y Centros ABA
- Gestión centralizada de múltiples pacientes
- Scheduling de terapeutas
- Control de autorizaciones de seguro
- Reportes para reembolsos

---

## 📊 Módulos del Sistema

### 1. Gestión de Pacientes
- Perfiles completos con historial médico
- Contactos autorizados y guardianes
- Documentación (consentimientos, evaluaciones)
- Control de acceso basado en roles

### 2. Recolección de Datos ABC
El corazón del sistema ABA:

```
A - Antecedente: ¿Qué ocurrió antes?
    ├── Ambiente y ubicación
    ├── Personas presentes
    ├── Actividad en curso
    └── Demandas realizadas

B - Comportamiento: ¿Qué hizo el niño?
    ├── Tipo (desafiante/habilidad)
    ├── Frecuencia (cuántas veces)
    ├── Duración (cuánto duró)
    └── Intensidad (leve/moderada/severa)

C - Consecuencia: ¿Qué ocurrió después?
    ├── Respuesta del terapeuta
    ├── Respuesta de padres
    ├── Resultado obtenido
    └── Intervención aplicada
```

### 3. Planes de Tratamiento
- Objetivos SMART (Específicos, Medibles, Alcanzables, Relevantes, Temporales)
- Programas de habilidades por dominio:
  - Comunicación
  - Sociales
  - Juego
  - Académicas
  - Vida diaria
  - Reducción de conductas

### 4. Gráficas de Progreso
- Gráficas de líneas con líneas de fase
- Frecuencia, porcentaje, duración, latencia
- Anotaciones de eventos importantes
- Comparación entre objetivos
- Exportación a PNG/PDF

### 5. Reportes Automáticos
- Reportes de progreso (semanal/mensual)
- Análisis de conducta (ABC)
- Planes de tratamiento
- Constancias de terapia
- Formato profesional con firmas digitales

---

## 🔒 Seguridad y HIPAA

B&G Care está diseñado con cumplimiento HIPAA desde el inicio:

| Safeguard | Implementación |
|-----------|----------------|
| **Encriptación** | AES-256 en reposo, TLS 1.3 en tránsito |
| **Autenticación** | JWT con MFA opcional |
| **Autorización** | RBAC con 5 roles + Row Level Security |
| **Auditoría** | Logs de todas las acciones sobre PHI |
| **Acceso** | Control de acceso basado en necesidad mínima |

### Controles Técnicos
- ✅ Encriptación de datos sensibles a nivel de aplicación
- ✅ Row Level Security en PostgreSQL
- ✅ Firmas digitales con timestamp y geolocalización
- ✅ Sesiones con timeout automático
- ✅ Rate limiting y protección contra ataques
- ✅ Backups encriptados y probados regularmente

---

## 📚 Documentación

- [📖 Documentación Completa](./docs)
- [🚀 Guía de Instalación](./docs/getting-started/installation.md)
- [⚙️ Configuración](./docs/getting-started/configuration.md)
- [🏗️ Arquitectura](./docs/development/architecture.md)
- [🤝 Contributing](./CONTRIBUTING.md)
- [🔒 Seguridad](./SECURITY.md)

---

## 🛣️ Roadmap

### Fase 1: MVP (Padres en Casa) - Q1 2026
- [x] Registro de usuario
- [x] Perfil del niño
- [x] Datos ABC básicos
- [x] Gráficas simples
- [ ] PWA offline
- [ ] Exportación CSV

### Fase 2: Clínicas Pequeñas - Q2 2026
- [ ] Roles multiusuario
- [ ] Planes de tratamiento
- [ ] Registro de sesiones
- [ ] Firmas digitales
- [ ] Reportes PDF
- [ ] Portal para padres

### Fase 3: Versión Completa - Q3-Q4 2026
- [ ] Multi-organización
- [ ] Scheduling avanzado
- [ ] Billing y facturación
- [ ] Integraciones (VB-MAPP, ABLLS-R)
- [ ] API pública
- [ ] White-label

---

## 🤝 Contribuir

¡Las contribuciones son bienvenidas! Hay muchas formas de ayudar:

### 💻 Desarrollo
- Implementar nuevas features
- Corregir bugs
- Mejorar tests
- Optimizar rendimiento

### 📖 Documentación
- Mejorar guías de usuario
- Traducir a otros idiomas
- Crear tutoriales en video

### 🧪 Testing
- Reportar bugs
- Probar nuevas features
- Validar cumplimiento HIPAA

### 💡 Ideas
- Sugerir mejoras
- Compartir casos de uso
- Feedback de terapeutas

Ver [CONTRIBUTING.md](./CONTRIBUTING.md) para empezar.

---

## 💖 Sponsors

Este proyecto es posible gracias a nuestra comunidad de sponsors.

[Convertirse en Sponsor](https://github.com/sponsors/bg-care)

---

## 📜 Licencia

[MIT License](./LICENSE)

Copyright (c) 2024 B&G Care Contributors

---

<p align="center">
  <strong>Hecho con 💙 para la comunidad ABA</strong>
</p>

<p align="center">
  <a href="#">Discord</a> •
  <a href="#">Twitter</a> •
  <a href="#">LinkedIn</a> •
  <a href="mailto:hello@bg-care.org">Email</a>
</p>

---

**⚠️ Aviso Legal**: B&G Care es un software de código abierto proporcionado "tal cual". Los usuarios son responsables de garantizar el cumplimiento de HIPAA y otras regulaciones aplicables en su jurisdicción. Consulte con un profesional legal antes de usar en producción con datos de pacientes reales.
