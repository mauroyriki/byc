# 🧩 B&G Care - Resumen del Proyecto

## 📋 Archivos Entregados

Este paquete contiene la arquitectura completa y el plan de desarrollo para **B&G Care**, un software de ABA open source para niños con autismo.

---

## 📁 Estructura de Archivos

```
/mnt/okcomputer/output/
│
├── 📄 B&G_Care_Architecture.md          [93 KB] - DOCUMENTO PRINCIPAL
│   └── Arquitectura completa del sistema con:
│       • Visión del proyecto
│       • Módulos del sistema (9 módulos detallados)
│       • Flujo de trabajo ABA (5 fases)
│       • Arquitectura técnica (stack completo)
│       • Modelo de datos (Prisma schema completo)
│       • Roadmap de desarrollo (3 fases)
│       • Sistema de recolección de datos ABC
│       • Cumplimiento HIPAA
│       • Generación de reportes PDF
│       • Estrategia de despliegue económico
│       • Documentación GitHub
│
├── 📄 README.md                          [11 KB] - README para GitHub
│   └── Introducción al proyecto, quick start, características
│
├── 📄 CONTRIBUTING.md                    [12 KB] - Guía de contribución
│   └── Cómo contribuir, setup de desarrollo, estándares de código
│
├── 📄 SECURITY.md                        [14 KB] - Política de seguridad
│   └── Cumplimiento HIPAA, medidas de seguridad, respuesta a incidentes
│
├── 📄 LICENSE                            [2 KB] - Licencia MIT
│   └── Licencia open source con disclaimer para uso médico
│
├── 📄 .env.example                       [4 KB] - Variables de entorno
│   └── Template de configuración para desarrollo y producción
│
├── 📄 docker-compose.yml                 [6 KB] - Configuración Docker
│   └── Stack completo: Web, API, PostgreSQL, Redis, MinIO, Mailpit
│
├── 📄 init-db.sql                        [9 KB] - Script de inicialización
│   └── Extensiones, funciones, índices, RLS, datos de prueba
│
├── 📁 scripts/
│   ├── 📄 init-project.sh                [7 KB] - Script de setup local
│   │   └── Automatiza la inicialización del proyecto
│   └── 📄 setup-github.sh                [10 KB] - Script para GitHub
│       └── Crea repo, sube código, configura todo automáticamente
│
├── 📊 B&G_Care_Architecture_Diagram.png  [440 KB] - Diagrama de arquitectura
│   └── Visualización del stack tecnológico completo
│
├── 📊 B&G_Care_Workflow_Diagram.png      [380 KB] - Diagrama de flujo ABA
│   └── Visualización del flujo de trabajo terapéutico
│
├── 📄 SUBIR_A_GITHUB.md                  [1.5 KB] - Guía rápida GitHub
│   └── Instrucciones simplificadas para subir el proyecto
│
├── 📄 GITHUB_SETUP.md                    [8 KB] - Guía completa GitHub
│   └── Instrucciones detalladas paso a paso
│
└── 📄 INSTALAR_RAPIDO.sh                 [2.5 KB] - Script interactivo
    └── Menú para elegir método de instalación
```

---

## 🎯 Resumen Ejecutivo

### Módulos del Sistema (9)

| # | Módulo | Descripción |
|---|--------|-------------|
| 1 | **Gestión de Pacientes** | Perfiles, contactos, documentación, historial |
| 2 | **Planes de Tratamiento** | Objetivos SMART, programas, protocolos |
| 3 | **Registro de Sesiones** | Timer, notas, firmas, ubicación GPS |
| 4 | **Datos ABC** | Antecedente-Comportamiento-Consecuencia |
| 5 | **Análisis de Conducta** | Funciones, conditional probability, scatterplot |
| 6 | **Gráficas de Progreso** | Frecuencia, porcentaje, duración, líneas de fase |
| 7 | **Reportes PDF** | Progreso, análisis ABC, constancias, planes |
| 8 | **Notificaciones** | Recordatorios, alertas, firmas pendientes |
| 9 | **Portal Padres** | Dashboard, calendario, mensajes, recursos |

### Stack Tecnológico

| Capa | Tecnología |
|------|------------|
| **Frontend** | React 18 + TypeScript + Vite + Tailwind CSS + shadcn/ui |
| **Backend** | Node.js 20 + Fastify + Prisma |
| **Database** | PostgreSQL 15 + Redis 7 |
| **Storage** | MinIO (S3-compatible) |
| **PDF** | Puppeteer + Handlebars |
| **Auth** | JWT + MFA opcional |

### Roadmap de Desarrollo

| Fase | Duración | Público Objetivo | Costo Hosting |
|------|----------|------------------|---------------|
| **1. MVP** | 2-3 meses | Padres en casa | $0 |
| **2. Clínicas** | 3-4 meses | Clínicas pequeñas (1-5 BCBAs) | $0-7/mes |
| **3. Completa** | 4-6 meses | Multi-clínica/empresarial | $25-50/mes |

### Cumplimiento HIPAA

- ✅ Encriptación AES-256 en reposo
- ✅ TLS 1.3 en tránsito
- ✅ Row Level Security (PostgreSQL)
- ✅ Autenticación JWT + MFA
- ✅ Logs de auditoría (7 años)
- ✅ RBAC con 5 roles

---

## 🚀 Cómo Empezar

### Opción A: Subir a GitHub (Automático) ⭐ Recomendado

```bash
# 1. Ejecutar el instalador interactivo
chmod +x INSTALAR_RAPIDO.sh
./INSTALAR_RAPIDO.sh

# O usar directamente el script de GitHub:
chmod +x scripts/setup-github.sh
./scripts/setup-github.sh
```

El script te pedirá tu GitHub Personal Access Token y hará todo automáticamente.

### Opción B: Subir a GitHub (Manual)

```bash
# 1. Configurar Git
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"

# 2. Inicializar y subir
git init
git add .
git commit -m "Initial commit: B&G Care"
git remote add origin https://github.com/TU_USUARIO/bg-care.git
git branch -M main
git push -u origin main
```

Para más detalles, lee: [SUBIR_A_GITHUB.md](SUBIR_A_GITHUB.md)

### 3. Iniciar Desarrollo Local

```bash
# Usar el script de inicialización
chmod +x scripts/init-project.sh
./scripts/init-project.sh
```

### 4. Revisar Documentación

```bash
# Abrir el documento principal
open B&G_Care_Architecture.md  # macOS
# o
xdg-open B&G_Care_Architecture.md  # Linux
```

---

## 📊 Diagramas

### Diagrama de Arquitectura
![Arquitectura](B&G_Care_Architecture_Diagram.png)

### Diagrama de Flujo de Trabajo ABA
![Flujo de Trabajo](B&G_Care_Workflow_Diagram.png)

---

## 💰 Costos Estimados

### Desarrollo (Free Tier)
| Servicio | Costo |
|----------|-------|
| GitHub | $0 |
| Vercel (frontend) | $0 |
| Render (backend) | $0 |
| Supabase (DB 500MB) | $0 |
| Redis Cloud (30MB) | $0 |
| **Total MVP** | **$0** |

### Producción Pequeña
| Servicio | Costo |
|----------|-------|
| Render Pro | $7/mes |
| Supabase Pro | $25/mes |
| Redis Cloud | $0-5/mes |
| **Total** | **$32-37/mes** |

---

## 🤝 Contribuir

1. Lee [CONTRIBUTING.md](CONTRIBUTING.md)
2. Revisa [SECURITY.md](SECURITY.md) para cumplimiento HIPAA
3. Sigue las guías de código en el documento principal

---

## 📞 Soporte

- **Email**: hello@bg-care.org
- **GitHub Issues**: https://github.com/bg-care/bg-care/issues
- **Discussions**: https://github.com/bg-care/bg-care/discussions

---

## 📜 Licencia

MIT License - Ver [LICENSE](LICENSE)

---

<p align="center">
  <strong>Hecho con 💙 para la comunidad ABA</strong>
</p>

<p align="center">
  "La tecnología debe ser una herramienta accesible para mejorar la vida de los niños con autismo"
</p>
