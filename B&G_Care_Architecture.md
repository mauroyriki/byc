# B&G Care - Arquitectura y Plan de Desarrollo
## Software de ABA Open Source para Niños con Autismo

---

## 1. Visión del Proyecto

**B&G Care** es un software de código abierto diseñado para apoyar la terapia de Análisis de Conducta Aplicada (ABA) en niños con autismo. El sistema está pensado para ser:

- **100% Gratuito y Open Source** (Licencia MIT)
- **Web-based** (accesible desde cualquier dispositivo)
- **HIPAA-compliant** (cumplimiento de privacidad de datos de salud)
- **Multiplataforma** (responsive, funciona en móviles y tablets para terapeutas en campo)
- **Escalable** (desde padres en casa hasta grandes clínicas)

### Filosofía del Proyecto
> "La tecnología debe ser una herramienta accesible para mejorar la calidad de vida de los niños con autismo, no un costo prohibitivo para las familias."

---

## 2. Módulos del Sistema

### 2.1 Gestión de Pacientes (Patient Management)

| Funcionalidad | Descripción |
|--------------|-------------|
| Perfil del paciente | Datos demográficos, diagnóstico, historial médico |
| Contactos autorizados | Padres, tutores, médicos, escuela |
| Documentación | Consentimientos, evaluaciones, informes médicos |
| Historial de tratamiento | Timeline completo de intervenciones |

**Campos principales:**
- Nombre, fecha de nacimiento, edad
- Diagnóstico (DSM-5) y comorbilidades
- Información de contacto de emergencia
- Alergias y condiciones médicas relevantes
- Escuela/centro educativo

### 2.2 Planes de Tratamiento (Treatment Plans)

| Funcionalidad | Descripción |
|--------------|-------------|
| Objetivos de comportamiento | Metas SMART (Específicas, Medibles, Alcanzables, Relevantes, Temporales) |
| Programas de habilidades | Comunicación, sociales, académicas, vida diaria |
| Protocolos de intervención | Estrategias específicas para cada objetivo |
| Asignación de terapeutas | RBT, BCBA asignados al caso |

**Tipos de objetivos:**
- **Reducción de conductas**: Frecuencia, duración, intensidad
- **Adquisición de habilidades**: Porcentaje de independencia, generalización
- **Comportamientos de reemplazo**: Alternativas funcionales

### 2.3 Registro de Sesiones (Session Logging)

| Funcionalidad | Descripción |
|--------------|-------------|
| Clock de sesión | Temporizador integrado con duración exacta |
| Notas de sesión | Narrativas estructuradas con templates |
| Firmas digitales | RBT, BCBA, padre/tutor |
| Ubicación GPS | Verificación de sesiones en campo |
| Estado de sesión | Programada, completada, cancelada, no-show |

**Tipos de sesiones:**
- Directa (1:1 con RBT)
- Supervisión (BCBA)
- Consulta padres
- Evaluación
- Reunión de equipo

### 2.4 Recolección de Datos ABC (ABC Data Collection)

El método ABC (Antecedente-Comportamiento-Consecuencia) es fundamental en ABA.

#### Estructura de Datos ABC:

```
ANTECEDENTE (A)
├── Ambiente: Lugar, ruido, iluminación
├── Personas presentes: Quién estaba allí
├── Actividad: Qué estaba haciendo el niño
├── Demanda: Se le pidió algo (Sí/No)
├── Evento: Qué ocurrió justo antes
└── Hora: Momento exacto

COMPORTAMIENTO (B)
├── Tipo: Desafiante / Adquisición de habilidad
├── Topografía: Descripción específica y observable
├── Frecuencia: Cuántas veces ocurrió
├── Duración: Cuánto duró (segundos/minutos)
├── Intensidad: Leve / Moderada / Severa
└── Función presumida: Atención / Escape / Tangible / Sensorial

CONSECUENCIA (C)
├── Respuesta del terapeuta: Qué hizo el terapeuta
├── Respuesta de padres: Qué hicieron los padres (si aplica)
├── Resultado: Se obtuvo lo que se buscaba (Sí/No)
├── Intervención: Estrategia aplicada
└── Seguridad: Hubo incidente de seguridad (Sí/No)
```

#### Tipos de Medición de Datos:

| Método | Descripción | Cuándo usar |
|--------|-------------|-------------|
| **Frecuencia** | Conteo de ocurrencias | Conductas discretas (golpes, gritos) |
| **Duración** | Tiempo total del comportamiento | Conductas extendidas (tantrums, autoestimulación) |
| **Latencia** | Tiempo entre instrucción y respuesta | Tiempo de respuesta a demandas |
| **Porcentaje** | (Correctas / Oportunidades) × 100 | Adquisición de habilidades |
| **Intervalos** | Presencia/ausencia en segmentos de tiempo | Conductas de alta frecuencia |
| **Task Analysis** | Pasos completados en una secuencia | Habilidades de vida diaria |

### 2.5 Análisis de Conducta (Behavior Analysis)

| Funcionalidad | Descripción |
|--------------|-------------|
| Análisis de funciones | Determinar por qué ocurre un comportamiento |
| Conditional Probability | Probabilidad de antecedentes/consecuencias |
| Scatterplot | Patrones temporales de comportamiento |
| Análisis de tendencias | Identificación de patrones a lo largo del tiempo |

### 2.6 Gráficas de Progreso (Progress Charts)

#### Tipos de Gráficas ABA:

1. **Gráficas de Frecuencia**
   - Eje X: Fechas/Sesiones
   - Eje Y: Número de ocurrencias
   - Líneas de fase: Separan condiciones (Baseline, Intervención)

2. **Gráficas de Porcentaje**
   - Eje Y: 0% - 100%
   - Ideal para habilidades de adquisición
   - Muestra independencia y generalización

3. **Gráficas de Duración**
   - Eje Y: Minutos/Segundos
   - Para comportamientos extendidos

4. **Gráficas de Latencia**
   - Tiempo de respuesta a instrucciones

5. **Gráficas de Celeración**
   - Cambio en la tasa de aprendizaje

#### Características visuales:
- Líneas de cambio de fase (condition change lines)
- Anotaciones de eventos importantes
- Líneas de tendencia
- Comparación entre objetivos
- Exportación a PNG/PDF

### 2.7 Reportes Automáticos en PDF

#### Tipos de Reportes:

| Reporte | Contenido | Frecuencia |
|---------|-----------|------------|
| **Reporte de Progreso** | Resumen gráfico de objetivos activos | Semanal/Mensual |
| **Informe de Conducta** | Análisis ABC con recomendaciones | Bimensual |
| **Plan de Tratamiento** | Objetivos, programas, protocolos | Trimestral |
| **Resumen de Sesiones** | Horas, objetivos trabajados, notas | Mensual |
| **Evaluación de Habilidades** | VB-MAPP, ABLLS-R integrados | Semestral |
| **Constancia de Terapia** | Documento oficial para escuelas/seguros | Bajo demanda |

#### Secciones del Reporte de Progreso:
1. Portada (logo, datos del paciente, fechas)
2. Resumen ejecutivo
3. Objetivos activos con gráficas
4. Datos ABC relevantes
5. Recomendaciones clínicas
6. Próximos pasos
7. Firmas

### 2.8 Recordatorios y Notificaciones

| Tipo | Descripción | Destinatario |
|------|-------------|--------------|
| Recordatorio de sesión | 24h y 1h antes | Terapeuta, Padres |
| Firma pendiente | Sesión completada sin firma | Padres |
| Objetivo alcanzado | Meta completada | BCBA, Padres |
| Revisión de plan | Plan de tratamiento expira en 7 días | BCBA |
| Reporte disponible | Nuevo reporte generado | Padres |
| Nota importante | BCBA comparte información | Padres, Terapeuta |

### 2.9 Portal para Padres

| Funcionalidad | Descripción |
|--------------|-------------|
| Dashboard de progreso | Vista simplificada de gráficas |
| Calendario de sesiones | Próximas sesiones del niño |
| Firmar documentos | Consentimientos, notas de sesión |
| Mensajes | Comunicación con el equipo |
| Recursos | Materiales para práctica en casa |
| Reportes descargables | Acceso a todos los reportes |

---

## 3. Flujo de Trabajo Típico de un Centro ABA

### 3.1 Diagrama de Flujo Completo

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         FLUJO DE TRABAJO B&G CARE                           │
└─────────────────────────────────────────────────────────────────────────────┘

FASE 1: EVALUACIÓN INICIAL
┌─────────────────┐
│  1. Intake      │ ← Registro del paciente, contactos, documentos
│  (Ingreso)      │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  2. Evaluación  │ ← VB-MAPP, ABLLS-R, observaciones
│  Inicial        │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  3. Análisis    │ ← BCBA analiza datos de evaluación
│  de Datos       │
└────────┬────────┘
         │
         ▼
FASE 2: PLANIFICACIÓN
┌─────────────────┐
│  4. Creación    │ ← Objetivos SMART, programas, protocolos
│  Plan Tratamiento│
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  5. Asignación  │ ← Asignar RBT, horarios, ubicaciones
│  de Recursos    │
└────────┬────────┘
         │
         ▼
FASE 3: IMPLEMENTACIÓN
┌─────────────────┐
│  6. Sesiones    │ ← RBT ejecuta sesiones, colecta datos
│  de Terapia     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  7. Datos ABC   │ ← Registro continuo de antecedentes,
│  Continuos      │   comportamientos, consecuencias
└────────┬────────┘
         │
         ▼
FASE 4: SUPERVISIÓN
┌─────────────────┐
│  8. Supervisión │ ← BCBA observa sesiones, da feedback
│  BCBA           │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  9. Análisis    │ ← Revisión de gráficas, identificación
│  de Progreso    │   de tendencias
└────────┬────────┘
         │
         ▼
FASE 5: AJUSTE Y REPORTING
┌─────────────────┐
│ 10. Ajustes al  │ ← Modificar objetivos, estrategias
│     Plan        │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ 11. Reportes    │ ← Generación automática de reportes
│     Automáticos │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ 12. Reuniones   │ ← Revisión con padres, equipo
│     de Equipo   │
└─────────────────┘
         │
         └────────────────────────────────────────┐
                                                  │
         ┌────────────────────────────────────────┘
         │
         ▼
    [Regresar a FASE 3 para ciclo continuo]
```

### 3.2 Ciclo de Datos en Tiempo Real

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   RBT en     │────▶│   Datos      │────▶│   Gráficas   │
│   Campo      │     │   en Tiempo  │     │   Automáticas│
│   (Tablet)   │     │   Real       │     │              │
└──────────────┘     └──────────────┘     └──────┬───────┘
                                                  │
                                                  ▼
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   Ajustes    │◀────│   Análisis   │◀────│   Alertas    │
│   al Plan    │     │   BCBA       │     │   (Objetivo  │
│              │     │              │     │   Alcanzado) │
└──────────────┘     └──────────────┘     └──────────────┘
```

---

## 4. Arquitectura Técnica

### 4.1 Diagrama de Arquitectura

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              CLIENTE (Frontend)                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐        │
│  │   Web App   │  │   Mobile    │  │   Tablet    │  │   Portal    │        │
│  │   (React)   │  │   (PWA)     │  │   (PWA)     │  │   Padres    │        │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘        │
│         │                │                │                │               │
│         └────────────────┴────────────────┴────────────────┘               │
│                                    │                                        │
│                                    ▼                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    Progressive Web App (PWA)                        │   │
│  │  • Offline-first con Service Workers                                │   │
│  │  • Sincronización automática cuando hay conexión                    │   │
│  │  • Notificaciones push                                              │   │
│  │  • Instalable en dispositivos móviles                               │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
└────────────────────────────────────┼────────────────────────────────────────┘
                                     │
                                     ▼ HTTPS/WSS
┌─────────────────────────────────────────────────────────────────────────────┐
│                            API GATEWAY (Nginx)                              │
│                    • Rate Limiting • SSL Termination                        │
│                    • Load Balancing • Request Routing                       │
└────────────────────────────────────┬────────────────────────────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                           BACKEND (Node.js/Fastify)                         │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                         API REST (Fastify)                          │   │
│  │  • Autenticación JWT con refresh tokens                             │   │
│  │  • Rate limiting por usuario                                        │   │
│  │  • Validación de datos (Zod)                                        │   │
│  │  • Logging de auditoría (todas las acciones sobre PHI)              │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                         Módulos de Negocio                          │   │
│  │                                                                     │   │
│  │  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐   │   │
│  │  │  Pacientes  │ │   Sesiones  │ │   Datos     │ │  Reportes   │   │   │
│  │  │   Service   │ │   Service   │ │   Service   │ │   Service   │   │   │
│  │  └─────────────┘ └─────────────┘ └─────────────┘ └─────────────┘   │   │
│  │                                                                     │   │
│  │  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐   │   │
│  │  │   Planes    │ │   Usuarios  │ │  Notificac. │ │   Billing   │   │   │
│  │  │   Service   │ │   Service   │ │   Service   │ │   Service   │   │   │
│  │  └─────────────┘ └─────────────┘ └─────────────┘ └─────────────┘   │   │
│  │                                                                     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                    │                                        │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                    Servicios de Infraestructura                     │   │
│  │  • Cache (Redis) • Colas de tareas (Bull) • WebSockets              │   │
│  │  • Scheduler (node-cron) • Email (Nodemailer) • SMS (Twilio)        │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
└────────────────────────────────────┬────────────────────────────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                              CAPA DE DATOS                                  │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────┐    ┌─────────────────────────┐                │
│  │    PostgreSQL           │    │    Redis                │                │
│  │    (Base de Datos)      │    │    (Cache/Sesiones)     │                │
│  │                         │    │                         │                │
│  │  • Datos estructurados  │    │  • Cache de queries     │                │
│  │  • Row Level Security   │    │  • Sesiones             │                │
│  │  • Encriptación AES-256 │    │  • Rate limiting        │                │
│  │  • Backups automáticos  │    │  • Pub/Sub realtime     │                │
│  └─────────────────────────┘    └─────────────────────────┘                │
│                                                                             │
│  ┌─────────────────────────┐    ┌─────────────────────────┐                │
│  │    MinIO/S3             │    │    Elasticsearch        │                │
│  │    (Archivos)           │    │    (Búsqueda/Logs)      │                │
│  │                         │    │                         │                │
│  │  • Documentos PDF       │    │  • Búsqueda full-text   │                │
│  │  • Imágenes             │    │  • Logs de auditoría    │                │
│  │  • Videos (sesiones)    │    │  • Análisis de datos    │                │
│  │  • Encriptados en reposo│    │                         │                │
│  └─────────────────────────┘    └─────────────────────────┘                │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4.2 Stack Tecnológico Open Source

#### Frontend
| Tecnología | Uso | Alternativa |
|------------|-----|-------------|
| **React 18+** | Framework UI principal | Vue 3 |
| **TypeScript** | Tipado estático | - |
| **Vite** | Build tool | Webpack |
| **Tailwind CSS** | Estilos utilitarios | Bootstrap |
| **shadcn/ui** | Componentes UI accesibles | Material-UI |
| **TanStack Query** | Manejo de estado servidor | SWR |
| **Zustand** | Manejo de estado cliente | Redux |
| **React Hook Form** | Formularios | Formik |
| **Zod** | Validación de esquemas | Yup |
| **Recharts** | Gráficas de progreso | Chart.js |
| **React-PDF** | Visualización de PDFs | PDF.js |
| **PWA** | Offline-first | Native apps |

#### Backend
| Tecnología | Uso | Alternativa |
|------------|-----|-------------|
| **Node.js 20+** | Runtime | Deno |
| **Fastify** | Framework HTTP | Express |
| **TypeScript** | Tipado estático | - |
| **Prisma** | ORM | TypeORM |
| **Zod** | Validación | Joi |
| **JWT** | Autenticación | Session |
| **bcrypt/argon2** | Hash de contraseñas | - |
| **Helmet** | Seguridad HTTP | - |
| **CORS** | Control de acceso | - |
| **Winston/Pino** | Logging | - |

#### Base de Datos
| Tecnología | Uso | Alternativa |
|------------|-----|-------------|
| **PostgreSQL 15+** | Base de datos principal | MySQL |
| **Redis** | Cache y sesiones | Memcached |
| **Row Level Security** | Seguridad a nivel de fila | - |

#### Infraestructura
| Tecnología | Uso | Alternativa |
|------------|-----|-------------|
| **Docker** | Contenedores | Podman |
| **Docker Compose** | Orquestación local | Kubernetes |
| **Nginx** | Reverse proxy | Caddy |
| **Let's Encrypt** | SSL gratuito | - |
| **GitHub Actions** | CI/CD | GitLab CI |

#### Servicios Adicionales (Free Tier)
| Servicio | Uso | Costo |
|----------|-----|-------|
| **Supabase** | PostgreSQL + Auth + Storage | Free tier: 500MB DB, 1GB storage |
| **Redis Cloud** | Cache | Free tier: 30MB |
| **SendGrid/Mailgun** | Email | Free tier: 100 emails/día |
| **Twilio** | SMS | Pay-as-you-go |

### 4.3 Estructura de Carpetas del Proyecto

```
bg-care/
├── 📁 apps/
│   ├── 📁 web/                          # Frontend React
│   │   ├── 📁 src/
│   │   │   ├── 📁 components/           # Componentes reutilizables
│   │   │   │   ├── 📁 ui/               # Componentes base (shadcn)
│   │   │   │   ├── 📁 forms/            # Formularios
│   │   │   │   ├── 📁 charts/           # Gráficas ABA
│   │   │   │   └── 📁 layout/           # Layout components
│   │   │   ├── 📁 pages/                # Páginas de la app
│   │   │   │   ├── 📁 auth/
│   │   │   │   ├── 📁 dashboard/
│   │   │   │   ├── 📁 patients/
│   │   │   │   ├── 📁 sessions/
│   │   │   │   ├── 📁 data-collection/
│   │   │   │   ├── 📁 reports/
│   │   │   │   └── 📁 settings/
│   │   │   ├── 📁 hooks/                # Custom hooks
│   │   │   ├── 📁 stores/               # Zustand stores
│   │   │   ├── 📁 lib/                  # Utilidades
│   │   │   ├── 📁 types/                # TypeScript types
│   │   │   ├── 📁 services/             # API calls
│   │   │   └── 📁 styles/               # Estilos globales
│   │   ├── 📁 public/
│   │   ├── 📄 index.html
│   │   ├── 📄 vite.config.ts
│   │   ├── 📄 tsconfig.json
│   │   └── 📄 package.json
│   │
│   └── 📁 api/                          # Backend Node.js
│       ├── 📁 src/
│       │   ├── 📁 modules/              # Módulos de negocio
│       │   │   ├── 📁 auth/
│       │   │   ├── 📁 patients/
│       │   │   ├── 📁 sessions/
│       │   │   ├── 📁 data-collection/
│       │   │   ├── 📁 treatment-plans/
│       │   │   ├── 📁 reports/
│       │   │   ├── 📁 notifications/
│       │   │   └── 📁 users/
│       │   ├── 📁 common/               # Código compartido
│       │   │   ├── 📁 decorators/
│       │   │   ├── 📁 filters/
│       │   │   ├── 📁 guards/
│       │   │   ├── 📁 interceptors/
│       │   │   ├── 📁 pipes/
│       │   │   └── 📁 utils/
│       │   ├── 📁 config/               # Configuración
│       │   ├── 📁 database/             # Prisma schema
│       │   ├── 📁 jobs/                 # Tareas programadas
│       │   ├── 📁 templates/            # Templates de emails/PDFs
│       │   └── 📁 types/                # TypeScript types
│       ├── 📁 prisma/
│       ├── 📁 tests/
│       ├── 📄 Dockerfile
│       ├── 📄 docker-compose.yml
│       ├── 📄 tsconfig.json
│       └── 📄 package.json
│
├── 📁 packages/
│   ├── 📁 shared-types/                 # Types compartidos
│   ├── 📁 ui-components/                # Componentes compartidos
│   └── 📁 utils/                        # Utilidades compartidas
│
├── 📁 docs/                             # Documentación
│   ├── 📁 api/                          # Documentación API
│   ├── 📁 deployment/                   # Guías de despliegue
│   ├── 📁 development/                  # Guías de desarrollo
│   └── 📁 user-guides/                  # Manuales de usuario
│
├── 📁 scripts/                          # Scripts de automatización
├── 📁 .github/
│   ├── 📁 workflows/                    # GitHub Actions
│   ├── 📄 CODE_OF_CONDUCT.md
│   ├── 📄 CONTRIBUTING.md
│   ├── 📄 FUNDING.yml
│   └── 📄 ISSUE_TEMPLATE/
│
├── 📄 README.md
├── 📄 LICENSE (MIT)
├── 📄 docker-compose.yml
├── 📄 turbo.json                        # Turborepo config
└── 📄 package.json                      # Root package.json
```

---

## 5. Modelo de Datos

### 5.1 Diagrama Entidad-Relación (Simplificado)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         MODELO DE DATOS B&G CARE                            │
└─────────────────────────────────────────────────────────────────────────────┘

┌─────────────────┐         ┌─────────────────┐         ┌─────────────────┐
│   Organization  │1       *│     Patient     │1       *│   TreatmentPlan │
│   (Clínica)     │────────▶│   (Paciente)    │────────▶│  (Plan Tratam.) │
└─────────────────┘         └─────────────────┘         └─────────────────┘
        │                           │                            │
        │                           │                            │
        ▼                           ▼                            ▼
┌─────────────────┐         ┌─────────────────┐         ┌─────────────────┐
│     User        │*       1│   Guardian      │*       1│     Goal        │
│  (Terapeuta)    │◀────────│   (Padre/Tutor) │◀────────│   (Objetivo)    │
└─────────────────┘         └─────────────────┘         └─────────────────┘
        │                                                        │
        │                                                        │
        ▼                                                        ▼
┌─────────────────┐         ┌─────────────────┐         ┌─────────────────┐
│   Session       │◀───────▶│  ABCDataPoint   │         │   DataPoint     │
│   (Sesión)      │         │  (Datos ABC)    │         │  (Medición)     │
└─────────────────┘         └─────────────────┘         └─────────────────┘
        │
        │
        ▼
┌─────────────────┐         ┌─────────────────┐
│  SessionNote    │         │    Report       │
│  (Nota Sesión)  │         │   (Reporte)     │
└─────────────────┘         └─────────────────┘
```

### 5.2 Tablas Principales (Prisma Schema)

```prisma
// schema.prisma - Modelo de datos simplificado

generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

// Organización (Clínica/Centro)
model Organization {
  id          String   @id @default(uuid())
  name        String
  address     String?
  phone       String?
  email       String?
  taxId       String?
  isActive    Boolean  @default(true)
  createdAt   DateTime @default(now())
  updatedAt   DateTime @updatedAt

  // Relaciones
  users       User[]
  patients    Patient[]
  settings    OrganizationSettings?
}

// Usuario (BCBA, RBT, Admin, Padre)
model User {
  id              String    @id @default(uuid())
  email           String    @unique
  password        String    // Hashed
  firstName       String
  lastName        String
  role            UserRole
  isActive        Boolean   @default(true)
  emailVerified   Boolean   @default(false)
  mfaEnabled      Boolean   @default(false)
  lastLoginAt     DateTime?
  createdAt       DateTime  @default(now())
  updatedAt       DateTime  @updatedAt

  // Relaciones
  organizationId  String
  organization    Organization  @relation(fields: [organizationId], references: [id])
  
  sessions        Session[]     @relation("TherapistSessions")
  supervisedSessions Session[]  @relation("SupervisorSessions")
  createdPatients Patient[]     @relation("CreatedBy")
  createdPlans    TreatmentPlan[] @relation("PlanCreatedBy")
  signatures      Signature[]
  auditLogs       AuditLog[]

  @@index([organizationId])
  @@index([email])
}

enum UserRole {
  ADMIN
  BCBA
  RBT
  PARENT
  VIEWER
}

// Paciente (Niño)
model Patient {
  id              String    @id @default(uuid())
  firstName       String
  lastName        String
  dateOfBirth     DateTime
  gender          Gender?
  diagnosis       String?   // Diagnóstico DSM-5
  diagnosisDate   DateTime?
  allergies       String?
  medications     String?
  schoolName      String?
  schoolGrade     String?
  insuranceInfo   Json?     // Información de seguro
  isActive        Boolean   @default(true)
  createdAt       DateTime  @default(now())
  updatedAt       DateTime  @updatedAt

  // Relaciones
  organizationId  String
  organization    Organization  @relation(fields: [organizationId], references: [id])
  
  createdById     String
  createdBy       User          @relation("CreatedBy", fields: [createdById], references: [id])
  
  guardians       Guardian[]
  treatmentPlans  TreatmentPlan[]
  sessions        Session[]
  abcData         ABCDataPoint[]
  reports         Report[]
  documents       Document[]

  @@index([organizationId])
  @@index([lastName])
}

enum Gender {
  MALE
  FEMALE
  OTHER
  PREFER_NOT_TO_SAY
}

// Padre/Tutor/Guardián
model Guardian {
  id          String        @id @default(uuid())
  firstName   String
  lastName    String
  relationship GuardianType
  email       String
  phone       String?
  isPrimary   Boolean       @default(false)
  canSign     Boolean       @default(true)
  createdAt   DateTime      @default(now())
  updatedAt   DateTime      @updatedAt

  // Relaciones
  patientId   String
  patient     Patient       @relation(fields: [patientId], references: [id], onDelete: Cascade)
  signatures  Signature[]

  @@index([patientId])
}

enum GuardianType {
  MOTHER
  FATHER
  STEP_MOTHER
  STEP_FATHER
  GRANDMOTHER
  GRANDFATHER
  AUNT
  UNCLE
  LEGAL_GUARDIAN
  FOSTER_PARENT
  OTHER
}

// Plan de Tratamiento
model TreatmentPlan {
  id              String    @id @default(uuid())
  title           String
  description     String?
  startDate       DateTime
  endDate         DateTime?
  status          PlanStatus @default(ACTIVE)
  assessmentTools String[]  // VB-MAPP, ABLLS-R, etc.
  createdAt       DateTime  @default(now())
  updatedAt       DateTime  @updatedAt

  // Relaciones
  patientId       String
  patient         Patient   @relation(fields: [patientId], references: [id])
  
  createdById     String
  createdBy       User      @relation("PlanCreatedBy", fields: [createdById], references: [id])
  
  goals           Goal[]
  sessions        Session[]

  @@index([patientId])
  @@index([status])
}

enum PlanStatus {
  DRAFT
  ACTIVE
  COMPLETED
  DISCONTINUED
}

// Objetivo/Goal
model Goal {
  id              String      @id @default(uuid())
  title           String
  description     String
  domain          SkillDomain // Comunicación, Sociales, etc.
  targetType      TargetType  // Reducción o Adquisición
  measurementType MeasurementType // Frecuencia, Porcentaje, Duración, etc.
  baselineValue   Float       // Valor inicial
  targetValue     Float       // Meta
  currentValue    Float?      // Valor actual
  masteryCriteria String      // Ej: "3 sesiones consecutivas al 80%"
  isActive        Boolean     @default(true)
  createdAt       DateTime    @default(now())
  updatedAt       DateTime    @updatedAt

  // Relaciones
  planId          String
  plan            TreatmentPlan @relation(fields: [planId], references: [id])
  
  dataPoints      DataPoint[]

  @@index([planId])
  @@index([isActive])
}

enum SkillDomain {
  COMMUNICATION
  SOCIAL
  PLAY
  ACADEMIC
  DAILY_LIVING
  MOTOR
  BEHAVIOR_REDUCTION
  COGNITIVE
}

enum TargetType {
  SKILL_ACQUISITION
  BEHAVIOR_REDUCTION
}

enum MeasurementType {
  FREQUENCY
  PERCENTAGE
  DURATION
  LATENCY
  INTERVAL
  TASK_ANALYSIS
  RATE
}

// Sesión de Terapia
model Session {
  id              String          @id @default(uuid())
  scheduledAt     DateTime
  startedAt       DateTime?
  endedAt         DateTime?
  duration        Int?            // En minutos
  location        String?         // Dirección o "Clínica"
  locationLat     Float?
  locationLng     Float?
  sessionType     SessionType
  status          SessionStatus   @default(SCHEDULED)
  notes           String?
  parentFeedback  String?
  createdAt       DateTime        @default(now())
  updatedAt       DateTime        @updatedAt

  // Relaciones
  patientId       String
  patient         Patient         @relation(fields: [patientId], references: [id])
  
  therapistId     String
  therapist       User            @relation("TherapistSessions", fields: [therapistId], references: [id])
  
  supervisorId    String?
  supervisor      User?           @relation("SupervisorSessions", fields: [supervisorId], references: [id])
  
  planId          String?
  plan            TreatmentPlan?  @relation(fields: [planId], references: [id])
  
  dataPoints      DataPoint[]
  abcData         ABCDataPoint[]
  signatures      Signature[]

  @@index([patientId])
  @@index([therapistId])
  @@index([scheduledAt])
  @@index([status])
}

enum SessionType {
  DIRECT_THERAPY
  SUPERVISION
  PARENT_TRAINING
  ASSESSMENT
  TEAM_MEETING
}

enum SessionStatus {
  SCHEDULED
  IN_PROGRESS
  COMPLETED
  CANCELLED
  NO_SHOW
  RESCHEDULED
}

// Punto de Datos ABC
model ABCDataPoint {
  id              String    @id @default(uuid())
  recordedAt      DateTime  @default(now())
  
  // Antecedente
  antecedent      String    // Descripción del antecedente
  location        String?   // Dónde ocurrió
  activity        String?   // Qué actividad realizaba
  peoplePresent   String[]  // Quiénes estaban presentes
  demandMade      Boolean   @default(false) // Se hizo una demanda
  
  // Comportamiento
  behavior        String    // Descripción del comportamiento
  behaviorType    BehaviorType
  frequency       Int       @default(1)
  duration        Int?      // En segundos
  intensity       Intensity @default(MODERATE)
  presumedFunction FunctionType?
  
  // Consecuencia
  consequence     String    // Qué ocurrió después
  therapistResponse String?
  parentResponse  String?
  outcomeObtained Boolean?
  interventionUsed String?
  safetyIncident  Boolean   @default(false)
  
  // Metadatos
  createdAt       DateTime  @default(now())
  
  // Relaciones
  patientId       String
  patient         Patient   @relation(fields: [patientId], references: [id])
  
  sessionId       String?
  session         Session?  @relation(fields: [sessionId], references: [id])

  @@index([patientId])
  @@index([sessionId])
  @@index([recordedAt])
}

enum BehaviorType {
  CHALLENGING
  SKILL_DEMONSTRATION
  REPLACEMENT_BEHAVIOR
}

enum Intensity {
  MILD
  MODERATE
  SEVERE
}

enum FunctionType {
  ATTENTION
  ESCAPE
  TANGIBLE
  SENSORY
  AUTOMATIC
}

// Punto de Datos de Medición (para Goals)
model DataPoint {
  id          String    @id @default(uuid())
  value       Float     // Valor medido
  notes       String?
  recordedAt  DateTime  @default(now())
  
  // Relaciones
  goalId      String
  goal        Goal      @relation(fields: [goalId], references: [id])
  
  sessionId   String?
  session     Session?  @relation(fields: [sessionId], references: [id])

  @@index([goalId])
  @@index([sessionId])
  @@index([recordedAt])
}

// Firma Digital
model Signature {
  id          String        @id @default(uuid())
  signedAt    DateTime      @default(now())
  signatureData String      // Base64 o URL de imagen
  ipAddress   String?
  userAgent   String?
  signatureType SignatureType
  
  // Relaciones
  sessionId   String
  session     Session       @relation(fields: [sessionId], references: [id])
  
  userId      String?       // Si es terapeuta
  user        User?         @relation(fields: [userId], references: [id])
  
  guardianId  String?       // Si es padre
  guardian    Guardian?     @relation(fields: [guardianId], references: [id])

  @@index([sessionId])
}

enum SignatureType {
  THERAPIST
  SUPERVISOR
  PARENT
}

// Reporte/Informe
model Report {
  id          String      @id @default(uuid())
  title       String
  reportType  ReportType
  startDate   DateTime
  endDate     DateTime
  content     Json        // Contenido estructurado del reporte
  pdfUrl      String?     // URL del PDF generado
  status      ReportStatus @default(DRAFT)
  createdAt   DateTime    @default(now())
  updatedAt   DateTime    @updatedAt

  // Relaciones
  patientId   String
  patient     Patient     @relation(fields: [patientId], references: [id])
  
  createdById String
  // createdBy   User        @relation(fields: [createdById], references: [id])

  @@index([patientId])
  @@index([reportType])
}

enum ReportType {
  PROGRESS
  BEHAVIOR_ANALYSIS
  TREATMENT_PLAN
  SESSION_SUMMARY
  ASSESSMENT
  DISCHARGE
  INSURANCE
}

enum ReportStatus {
  DRAFT
  REVIEW
  FINAL
  ARCHIVED
}

// Documento adjunto
model Document {
  id          String        @id @default(uuid())
  filename    String
  originalName String
  mimeType    String
  size        Int
  url         String
  documentType DocumentType
  description String?
  uploadedAt  DateTime      @default(now())
  
  // Relaciones
  patientId   String
  patient     Patient       @relation(fields: [patientId], references: [id])
  
  uploadedById String
  // uploadedBy  User          @relation(fields: [uploadedById], references: [id])

  @@index([patientId])
}

enum DocumentType {
  EVALUATION
  CONSENT
  INSURANCE
  MEDICAL_RECORD
  SCHOOL_REPORT
  OTHER
}

// Log de Auditoría (HIPAA requerido)
model AuditLog {
  id          String      @id @default(uuid())
  action      AuditAction
  resource    String      // Tabla/recurso afectado
  resourceId  String      // ID del recurso
  oldValue    Json?       // Valor anterior
  newValue    Json?       // Valor nuevo
  ipAddress   String?
  userAgent   String?
  timestamp   DateTime    @default(now())
  
  // Relaciones
  userId      String
  user        User        @relation(fields: [userId], references: [id])

  @@index([userId])
  @@index([resource])
  @@index([timestamp])
}

enum AuditAction {
  CREATE
  READ
  UPDATE
  DELETE
  LOGIN
  LOGOUT
  EXPORT
  PRINT
  SIGN
}

// Configuración de Organización
model OrganizationSettings {
  id                  String    @id @default(uuid())
  timezone            String    @default("America/New_York")
  dateFormat          String    @default("MM/DD/YYYY")
  timeFormat          String    @default("12h")
  sessionReminderHours Int      @default(24)
  requireParentSignature Boolean @default(true)
  requireSupervisorSignature Boolean @default(true)
  autoLockTimeout     Int       @default(15) // Minutos
  dataRetentionDays   Int       @default(2555) // 7 años
  
  // Relaciones
  organizationId      String    @unique
  organization        Organization @relation(fields: [organizationId], references: [id])
}
```

---

## 6. Roadmap de Desarrollo por Etapas

### 6.1 Fase 1: Prototipo Mínimo (MVP) - Padres en Casa
**Duración estimada:** 2-3 meses
**Objetivo:** Sistema básico para que padres registren datos en casa

#### Features MVP:
- [x] Registro de usuario (padre)
- [x] Creación de perfil del niño
- [x] Recolección de datos ABC básica
- [x] Gráficas simples de frecuencia
- [x] Exportación a CSV/Excel
- [ ] Reportes PDF básicos
- [ ] PWA para móvil

#### Stack MVP:
- **Frontend:** React + Vite + Tailwind + shadcn/ui
- **Backend:** Supabase (PostgreSQL + Auth + Storage)
- **Hosting:** Vercel (frontend) + Supabase (backend)
- **Costo:** $0 (Free tiers)

#### Milestones:
| Semana | Entregable |
|--------|------------|
| 1-2 | Setup proyecto, autenticación, modelo de datos |
| 3-4 | CRUD pacientes, formulario ABC |
| 5-6 | Gráficas básicas, exportación CSV |
| 7-8 | PWA, testing, deploy |

---

### 6.2 Fase 2: Versión para Pequeñas Clínicas
**Duración estimada:** 3-4 meses
**Objetivo:** Sistema multiusuario para clínicas pequeñas (1-5 BCBAs)

#### Features adicionales:
- [ ] Roles de usuario (Admin, BCBA, RBT, Padre)
- [ ] Gestión de pacientes completa
- [ ] Planes de tratamiento con objetivos
- [ ] Registro de sesiones con timer
- [ ] Firmas digitales
- [ ] Reportes automáticos PDF
- [ ] Notificaciones por email
- [ ] Portal para padres

#### Stack:
- **Frontend:** React + TypeScript
- **Backend:** Node.js + Fastify + Prisma
- **Database:** PostgreSQL (Supabase o self-hosted)
- **Cache:** Redis (Redis Cloud free)
- **PDF:** Puppeteer
- **Email:** SendGrid free tier
- **Hosting:** Render/Railway (free tier)

#### Milestones:
| Mes | Entregable |
|-----|------------|
| 1 | Backend API, autenticación JWT, roles |
| 2 | Gestión pacientes, planes de tratamiento |
| 3 | Sesiones, datos ABC avanzados, firmas |
| 4 | Reportes PDF, notificaciones, portal padres |

---

### 6.3 Fase 3: Versión Completa Multiusuario
**Duración estimada:** 4-6 meses
**Objetivo:** Sistema empresarial para clínicas grandes y multi-sede

#### Features adicionales:
- [ ] Multi-organización (multi-clínica)
- [ ] Scheduling avanzado con calendario
- [ ] Billing y facturación (integración con seguros)
- [ ] Supervisión en tiempo real
- [ ] Análisis avanzado con ML
- [ ] Integraciones (VB-MAPP, ABLLS-R)
- [ ] API pública
- [ ] White-label

#### Stack:
- **Infraestructura:** Docker + Kubernetes
- **Database:** PostgreSQL con replicación
- **Cache:** Redis Cluster
- **Queue:** Bull + Redis
- **Search:** Elasticsearch
- **Monitoring:** Grafana + Prometheus

---

### 6.4 Diagrama de Gantt del Roadmap

```
Año 1
├── Q1: MVP Padres
│   ├── Mes 1: Setup + Auth
│   ├── Mes 2: Datos ABC + Gráficas
│   └── Mes 3: PWA + Deploy
│
├── Q2: Clínicas Pequeñas
│   ├── Mes 4: Backend + Roles
│   ├── Mes 5: Pacientes + Planes
│   └── Mes 6: Sesiones + Firmas
│
└── Q3-Q4: Versión Completa
    ├── Mes 7-8: Reportes + Portal Padres
    ├── Mes 9-10: Scheduling + Billing
    └── Mes 11-12: Multi-org + API
```

---

## 7. Sistema de Recolección de Datos (Fase Transicional)

### 7.1 Estrategia: Google Forms → Plataforma Integrada

Para permitir que los usuarios empiecen inmediatamente mientras se desarrolla la plataforma completa:

#### Fase 1: Google Forms + Google Sheets (Inmediata)

**Configuración de Google Forms:**

```
Formulario: Registro ABC - [Nombre del Niño]

Sección 1: Información General
├── Fecha y hora (automático)
├── Quién registra (email)
└── Ubicación (casa, escuela, terapia)

Sección 2: Antecedente (A)
├── ¿Qué estaba haciendo el niño?
├── ¿Quiénes estaban presentes?
├── ¿Se le pidió hacer algo? (Sí/No)
└── ¿Qué ocurrió justo antes?

Sección 3: Comportamiento (B)
├── ¿Qué hizo el niño? (descripción específica)
├── Tipo: [Desafiante / Habilidad / Reemplazo]
├── ¿Cuántas veces? (frecuencia)
├── ¿Cuánto duró? (minutos:segundos)
└── Intensidad: [Leve / Moderada / Severa]

Sección 4: Consecuencia (C)
├── ¿Qué hiciste tú?
├── ¿Qué hicieron otros?
├── ¿Consiguió lo que quería? (Sí/No/No sé)
└── ¿Hubo incidente de seguridad? (Sí/No)

Sección 5: Notas adicionales
└── Campo de texto libre
```

**Google Sheets - Estructura:**

| Timestamp | Email | Fecha | Hora | Ubicación | Antecedente | Actividad | Personas | Demanda | Comportamiento | Tipo | Frecuencia | Duración | Intensidad | Consecuencia | Respuesta | Resultado | Seguridad | Notas |
|-----------|-------|-------|------|-----------|-------------|-----------|----------|---------|----------------|------|------------|----------|------------|--------------|-----------|-----------|-----------|-------|

#### Fase 2: Script de Google Apps (Automatización)

```javascript
// Código para Google Apps Script
// Automatiza la generación de gráficas simples

function createDailySummary() {
  const sheet = SpreadsheetApp.getActiveSpreadsheet();
  const dataSheet = sheet.getSheetByName('Respuestas');
  const chartSheet = sheet.getSheetByName('Gráficas') || sheet.insertSheet('Gráficas');
  
  // Crear gráfica de frecuencia por día
  const chart = dataSheet.newChart()
    .setChartType(Charts.ChartType.LINE)
    .addRange(dataSheet.getRange('C:C')) // Fecha
    .addRange(dataSheet.getRange('K:K')) // Frecuencia
    .setPosition(2, 2, 0, 0)
    .build();
  
  chartSheet.insertChart(chart);
}

// Trigger diario
ScriptApp.newTrigger('createDailySummary')
  .timeBased()
  .everyDays(1)
  .create();
```

#### Fase 3: Migración a Plataforma B&G Care

```
Google Sheets ──┐
                ├──▶ Script de migración ──▶ B&G Care API
Google Forms ───┘
```

**Script de migración (Node.js):**

```typescript
// scripts/migrate-from-google-sheets.ts
import { google } from 'googleapis';
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function migrateFromGoogleSheets(spreadsheetId: string) {
  const auth = new google.auth.GoogleAuth({
    credentials: JSON.parse(process.env.GOOGLE_CREDENTIALS!),
    scopes: ['https://www.googleapis.com/auth/spreadsheets.readonly'],
  });
  
  const sheets = google.sheets({ version: 'v4', auth });
  
  const response = await sheets.spreadsheets.values.get({
    spreadsheetId,
    range: 'Respuestas!A2:Z',
  });
  
  const rows = response.data.values || [];
  
  for (const row of rows) {
    await prisma.aBCDataPoint.create({
      data: {
        recordedAt: new Date(row[0]),
        antecedent: row[5],
        behavior: row[9],
        consequence: row[14],
        // ... mapear todos los campos
      },
    });
  }
  
  console.log(`Migrados ${rows.length} registros`);
}
```

---

## 8. Cumplimiento HIPAA y Seguridad de Datos

### 8.1 Requisitos HIPAA Técnicos

| Safeguard | Requisito | Implementación en B&G Care |
|-----------|-----------|---------------------------|
| **Access Control** | Identificación única de usuarios | UUID + email verificado |
| | Control de acceso basado en roles | RBAC con 5 roles |
| | Encriptación y desencriptación | AES-256 para datos en reposo |
| **Audit Controls** | Registro de acceso a PHI | Tabla AuditLog con todas las acciones |
| **Integrity** | Mecanismos para proteger contra alteraciones | Firmas digitales, checksums |
| **Person/Entity Authentication** | Verificación de identidad | JWT + MFA opcional |
| **Transmission Security** | Integridad en transmisión | TLS 1.3 |
| | Encriptación en transmisión | HTTPS obligatorio |

### 8.2 Implementación de Seguridad

#### Autenticación y Autorización

```typescript
// Backend: Decorador de autorización
import { FastifyRequest, FastifyReply } from 'fastify';

// Middleware de autenticación
export async function authenticate(
  request: FastifyRequest,
  reply: FastifyReply
) {
  const token = request.headers.authorization?.replace('Bearer ', '');
  
  if (!token) {
    return reply.status(401).send({ error: 'Token requerido' });
  }
  
  try {
    const decoded = await verifyJWT(token);
    request.user = decoded;
  } catch (error) {
    return reply.status(401).send({ error: 'Token inválido' });
  }
}

// Decorador de roles
export function requireRole(...allowedRoles: UserRole[]) {
  return async (request: FastifyRequest, reply: FastifyReply) => {
    if (!request.user) {
      return reply.status(401).send({ error: 'No autenticado' });
    }
    
    if (!allowedRoles.includes(request.user.role)) {
      // Log de intento de acceso no autorizado (HIPAA)
      await logAudit({
        action: 'UNAUTHORIZED_ACCESS_ATTEMPT',
        userId: request.user.id,
        resource: request.url,
        ipAddress: request.ip,
      });
      
      return reply.status(403).send({ error: 'Acceso denegado' });
    }
  };
}

// Uso en rutas
app.get('/patients/:id', {
  preHandler: [authenticate, requireRole('BCBA', 'RBT', 'ADMIN')],
}, async (request, reply) => {
  // Solo usuarios autorizados pueden acceder
});
```

#### Row Level Security (PostgreSQL)

```sql
-- Habilitar RLS en tablas con PHI
ALTER TABLE patients ENABLE ROW LEVEL SECURITY;
ALTER TABLE sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE abc_data_points ENABLE ROW LEVEL SECURITY;

-- Política: Usuarios solo ven pacientes de su organización
CREATE POLICY patient_org_isolation ON patients
  FOR ALL
  USING (organization_id = current_setting('app.current_org_id')::UUID);

-- Política: Padres solo ven a sus hijos
CREATE POLICY patient_guardian_access ON patients
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM guardians g
      WHERE g.patient_id = patients.id
      AND g.email = current_user
    )
  );

-- Política: RBTs solo ven pacientes asignados
CREATE POLICY patient_therapist_access ON patients
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM sessions s
      WHERE s.patient_id = patients.id
      AND s.therapist_id = current_setting('app.current_user_id')::UUID
    )
  );
```

#### Encriptación

```typescript
// Utilidad de encriptación
import crypto from 'crypto';

const ALGORITHM = 'aes-256-gcm';
const KEY = Buffer.from(process.env.ENCRYPTION_KEY!, 'hex');

export function encrypt(text: string): string {
  const iv = crypto.randomBytes(16);
  const cipher = crypto.createCipheriv(ALGORITHM, KEY, iv);
  
  let encrypted = cipher.update(text, 'utf8', 'hex');
  encrypted += cipher.final('hex');
  
  const authTag = cipher.getAuthTag();
  
  return `${iv.toString('hex')}:${authTag.toString('hex')}:${encrypted}`;
}

export function decrypt(encryptedData: string): string {
  const [ivHex, authTagHex, encrypted] = encryptedData.split(':');
  
  const iv = Buffer.from(ivHex, 'hex');
  const authTag = Buffer.from(authTagHex, 'hex');
  
  const decipher = crypto.createDecipheriv(ALGORITHM, KEY, iv);
  decipher.setAuthTag(authTag);
  
  let decrypted = decipher.update(encrypted, 'hex', 'utf8');
  decrypted += decipher.final('utf8');
  
  return decrypted;
}

// Campos sensibles encriptados
model Patient {
  // ... otros campos
  ssn           String?  @encrypted // Número de seguro social
  insuranceInfo Json?    @encrypted // Información de seguro
}
```

#### Logging de Auditoría

```typescript
// Middleware de auditoría automática
export async function auditMiddleware(
  request: FastifyRequest,
  reply: FastifyReply
) {
  const originalSend = reply.send;
  
  reply.send = function(data) {
    // Log de la acción
    if (request.user && isPHIResource(request.url)) {
      prisma.auditLog.create({
        data: {
          action: getActionFromMethod(request.method),
          resource: request.url,
          resourceId: request.params?.id,
          userId: request.user.id,
          ipAddress: request.ip,
          userAgent: request.headers['user-agent'],
          // No loggear el contenido de PHI
        },
      });
    }
    
    return originalSend.call(this, data);
  };
}
```

### 8.3 Checklist de Cumplimiento HIPAA

#### Antes del Lanzamiento

- [ ] Business Associate Agreement (BAA) firmado con proveedores de hosting
- [ ] Políticas de privacidad y seguridad documentadas
- [ ] Capacitación del equipo sobre HIPAA
- [ ] Análisis de riesgos de seguridad completado
- [ ] Plan de respuesta a incidentes documentado
- [ ] Backups encriptados y probados
- [ ] MFA habilitado para todos los usuarios administrativos
- [ ] Contraseñas: mínimo 12 caracteres, complejidad requerida
- [ ] Sesiones expiran después de inactividad (15 min)
- [ ] Logs de auditoría almacenados por 7 años

#### Controles Técnicos Implementados

| Control | Estado | Notas |
|---------|--------|-------|
| Encriptación en reposo | ✅ | AES-256 |
| Encriptación en tránsito | ✅ | TLS 1.3 |
| Autenticación multifactor | ✅ | TOTP |
| Control de acceso RBAC | ✅ | 5 roles |
| Row Level Security | ✅ | PostgreSQL RLS |
| Logs de auditoría | ✅ | Toda acción sobre PHI |
| Backups automáticos | ✅ | Diarios, encriptados |
| Rate limiting | ✅ | 100 req/min |
| Sanitización de inputs | ✅ | Zod validation |
| Headers de seguridad | ✅ | Helmet.js |

---

## 9. Generación de Reportes PDF

### 9.1 Arquitectura de Reportes

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    SISTEMA DE REPORTES B&G CARE                             │
└─────────────────────────────────────────────────────────────────────────────┘

Solicitud de Reporte
        │
        ▼
┌─────────────────┐
│  Report Service │
│  (Node.js)      │
└────────┬────────┘
         │
         ├──▶ Recolecta datos de múltiples tablas
         │
         ├──▶ Aplica templates (Handlebars/EJS)
         │
         ▼
┌─────────────────┐
│  HTML Template  │
│  (Con estilos   │
│   CSS)          │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Puppeteer      │
│  (Headless      │
│   Chrome)       │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  PDF Generado   │
│  (Almacenado    │
│   en S3/MinIO)  │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  URL firmada    │
│  (Descarga)     │
└─────────────────┘
```

### 9.2 Template de Reporte de Progreso

```html
<!-- templates/progress-report.hbs -->
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Reporte de Progreso - {{patientName}}</title>
  <style>
    @page {
      size: letter;
      margin: 1in;
    }
    
    body {
      font-family: 'Arial', sans-serif;
      font-size: 12pt;
      line-height: 1.5;
      color: #333;
    }
    
    .header {
      text-align: center;
      border-bottom: 3px solid #2563eb;
      padding-bottom: 20px;
      margin-bottom: 30px;
    }
    
    .logo {
      width: 150px;
      margin-bottom: 10px;
    }
    
    .clinic-name {
      font-size: 24pt;
      font-weight: bold;
      color: #2563eb;
    }
    
    .report-title {
      font-size: 18pt;
      margin-top: 10px;
    }
    
    .patient-info {
      background: #f8fafc;
      padding: 15px;
      border-radius: 8px;
      margin-bottom: 20px;
    }
    
    .patient-info table {
      width: 100%;
    }
    
    .patient-info td {
      padding: 5px 10px;
    }
    
    .patient-info .label {
      font-weight: bold;
      color: #64748b;
    }
    
    .section {
      margin-bottom: 30px;
    }
    
    .section-title {
      font-size: 14pt;
      font-weight: bold;
      color: #2563eb;
      border-bottom: 2px solid #e2e8f0;
      padding-bottom: 5px;
      margin-bottom: 15px;
    }
    
    .goal-card {
      background: #f8fafc;
      border-left: 4px solid #2563eb;
      padding: 15px;
      margin-bottom: 15px;
      border-radius: 0 8px 8px 0;
    }
    
    .goal-title {
      font-weight: bold;
      margin-bottom: 5px;
    }
    
    .goal-domain {
      font-size: 10pt;
      color: #64748b;
      margin-bottom: 10px;
    }
    
    .chart-container {
      text-align: center;
      margin: 20px 0;
    }
    
    .chart-container img {
      max-width: 100%;
      height: auto;
    }
    
    .summary-box {
      background: #ecfdf5;
      border: 1px solid #10b981;
      padding: 15px;
      border-radius: 8px;
      margin-bottom: 20px;
    }
    
    .summary-box h4 {
      color: #047857;
      margin-top: 0;
    }
    
    .recommendations {
      background: #eff6ff;
      border: 1px solid #3b82f6;
      padding: 15px;
      border-radius: 8px;
    }
    
    .signatures {
      margin-top: 50px;
      page-break-inside: avoid;
    }
    
    .signature-row {
      display: flex;
      justify-content: space-between;
      margin-top: 30px;
    }
    
    .signature-box {
      width: 45%;
    }
    
    .signature-line {
      border-top: 1px solid #333;
      margin-top: 60px;
      padding-top: 5px;
    }
    
    .footer {
      position: fixed;
      bottom: 0;
      left: 0;
      right: 0;
      text-align: center;
      font-size: 9pt;
      color: #64748b;
      border-top: 1px solid #e2e8f0;
      padding-top: 10px;
    }
    
    .page-number:after {
      content: counter(page);
    }
  </style>
</head>
<body>
  <!-- Header -->
  <div class="header">
    <img src="{{clinicLogo}}" alt="Logo" class="logo">
    <div class="clinic-name">{{clinicName}}</div>
    <div class="report-title">Reporte de Progreso ABA</div>
    <div>Período: {{startDate}} - {{endDate}}</div>
  </div>
  
  <!-- Información del Paciente -->
  <div class="section">
    <div class="section-title">Información del Paciente</div>
    <div class="patient-info">
      <table>
        <tr>
          <td class="label">Nombre:</td>
          <td>{{patientName}}</td>
          <td class="label">Fecha de Nacimiento:</td>
          <td>{{patientDOB}} ({{patientAge}} años)</td>
        </tr>
        <tr>
          <td class="label">Diagnóstico:</td>
          <td>{{patientDiagnosis}}</td>
          <td class="label">Fecha de Inicio:</td>
          <td>{{therapyStartDate}}</td>
        </tr>
        <tr>
          <td class="label">BCBA:</td>
          <td>{{bcbaName}}</td>
          <td class="label">RBT:</td>
          <td>{{rbtName}}</td>
        </tr>
      </table>
    </div>
  </div>
  
  <!-- Resumen Ejecutivo -->
  <div class="section">
    <div class="section-title">Resumen Ejecutivo</div>
    <div class="summary-box">
      <h4>Progreso General</h4>
      <p>{{executiveSummary}}</p>
      <ul>
        <li>Total de sesiones en el período: {{totalSessions}}</li>
        <li>Horas de terapia: {{totalHours}}</li>
        <li>Objetivos trabajados: {{goalsWorked}}</li>
        <li>Objetivos alcanzados: {{goalsMastered}}</li>
      </ul>
    </div>
  </div>
  
  <!-- Objetivos Activos -->
  <div class="section">
    <div class="section-title">Objetivos Activos y Progreso</div>
    
    {{#each activeGoals}}
    <div class="goal-card">
      <div class="goal-title">{{title}}</div>
      <div class="goal-domain">Dominio: {{domain}} | Tipo: {{type}}</div>
      <p>{{description}}</p>
      
      <div class="chart-container">
        <img src="{{chartImage}}" alt="Gráfica de progreso">
      </div>
      
      <table style="width: 100%; margin-top: 10px;">
        <tr>
          <td><strong>Línea base:</strong> {{baselineValue}}</td>
          <td><strong>Meta:</strong> {{targetValue}}</td>
          <td><strong>Actual:</strong> {{currentValue}}</td>
          <td><strong>Progreso:</strong> {{progressPercentage}}%</td>
        </tr>
      </table>
    </div>
    {{/each}}
  </div>
  
  <!-- Análisis ABC -->
  <div class="section">
    <div class="section-title">Análisis de Conducta (ABC)</div>
    
    <p>Durante este período se registraron <strong>{{abcDataCount}}</strong> incidentes.</p>
    
    <div class="chart-container">
      <img src="{{abcChartImage}}" alt="Análisis ABC">
    </div>
    
    <h4>Funciones de Conducta Identificadas:</h4>
    <ul>
      {{#each behaviorFunctions}}
      <li><strong>{{function}}:</strong> {{percentage}}% de los incidentes</li>
      {{/each}}
    </ul>
  </div>
  
  <!-- Recomendaciones -->
  <div class="section">
    <div class="section-title">Recomendaciones Clínicas</div>
    <div class="recommendations">
      {{#each recommendations}}
      <p><strong>{{number}}.</strong> {{text}}</p>
      {{/each}}
    </div>
  </div>
  
  <!-- Próximos Pasos -->
  <div class="section">
    <div class="section-title">Próximos Pasos</div>
    <ul>
      {{#each nextSteps}}
      <li>{{text}}</li>
      {{/each}}
    </ul>
  </div>
  
  <!-- Firmas -->
  <div class="signatures">
    <div class="section-title">Firmas</div>
    
    <div class="signature-row">
      <div class="signature-box">
        <div class="signature-line">
          {{bcbaName}}, BCBA<br>
          Board Certified Behavior Analyst<br>
          Licencia: {{bcbaLicense}}<br>
          Fecha: {{signatureDate}}
        </div>
      </div>
      
      <div class="signature-box">
        <div class="signature-line">
          {{parentName}}<br>
          Padre/Tutor Legal<br>
          Fecha: _______________
        </div>
      </div>
    </div>
  </div>
  
  <!-- Footer -->
  <div class="footer">
    <p>{{clinicName}} | {{clinicAddress}} | {{clinicPhone}} | {{clinicEmail}}</p>
    <p>Este reporte contiene información confidencial protegida por HIPAA.</p>
    <p>Página <span class="page-number"></span></p>
  </div>
</body>
</html>
```

### 9.3 Servicio de Generación de PDF

```typescript
// services/pdf.service.ts
import puppeteer from 'puppeteer';
import Handlebars from 'handlebars';
import { minioClient } from '../config/minio';
import { prisma } from '../config/prisma';

export class PDFService {
  private browser: puppeteer.Browser | null = null;
  
  async initialize() {
    this.browser = await puppeteer.launch({
      headless: 'new',
      args: ['--no-sandbox', '--disable-setuid-sandbox'],
    });
  }
  
  async generateProgressReport(reportId: string): Promise<string> {
    if (!this.browser) {
      await this.initialize();
    }
    
    // Obtener datos del reporte
    const report = await prisma.report.findUnique({
      where: { id: reportId },
      include: {
        patient: {
          include: {
            treatmentPlans: {
              include: {
                goals: {
                  include: {
                    dataPoints: true,
                  },
                },
              },
            },
            guardians: true,
          },
        },
      },
    });
    
    if (!report) {
      throw new Error('Reporte no encontrado');
    }
    
    // Generar gráficas (como imágenes base64)
    const charts = await this.generateCharts(report);
    
    // Compilar template
    const template = Handlebars.compile(progressReportTemplate);
    const html = template({
      clinicName: 'B&G Care Therapy Center',
      clinicLogo: 'https://bg-care.org/logo.png',
      patientName: `${report.patient.firstName} ${report.patient.lastName}`,
      patientDOB: report.patient.dateOfBirth.toLocaleDateString(),
      patientAge: this.calculateAge(report.patient.dateOfBirth),
      patientDiagnosis: report.patient.diagnosis || 'Autism Spectrum Disorder',
      startDate: report.startDate.toLocaleDateString(),
      endDate: report.endDate.toLocaleDateString(),
      executiveSummary: this.generateExecutiveSummary(report),
      totalSessions: await this.getTotalSessions(report.patientId, report.startDate, report.endDate),
      totalHours: await this.getTotalHours(report.patientId, report.startDate, report.endDate),
      goalsWorked: report.patient.treatmentPlans[0]?.goals.length || 0,
      goalsMastered: this.countMasteredGoals(report.patient.treatmentPlans),
      activeGoals: this.formatGoalsForTemplate(report.patient.treatmentPlans, charts),
      abcDataCount: await this.getABCDataCount(report.patientId, report.startDate, report.endDate),
      abcChartImage: charts.abcAnalysis,
      behaviorFunctions: await this.getBehaviorFunctions(report.patientId, report.startDate, report.endDate),
      recommendations: report.content.recommendations,
      nextSteps: report.content.nextSteps,
      bcbaName: report.content.bcbaName,
      bcbaLicense: report.content.bcbaLicense,
      parentName: report.patient.guardians.find(g => g.isPrimary)?.firstName || 'Padre/Tutor',
      signatureDate: new Date().toLocaleDateString(),
    });
    
    // Generar PDF con Puppeteer
    const page = await this.browser!.newPage();
    await page.setContent(html, { waitUntil: 'networkidle0' });
    
    const pdfBuffer = await page.pdf({
      format: 'Letter',
      printBackground: true,
      margin: {
        top: '0.5in',
        right: '0.5in',
        bottom: '0.5in',
        left: '0.5in',
      },
    });
    
    await page.close();
    
    // Subir a MinIO/S3
    const filename = `reports/${report.patientId}/${reportId}.pdf`;
    await minioClient.putObject(
      process.env.BUCKET_NAME!,
      filename,
      pdfBuffer,
      pdfBuffer.length,
      { 'Content-Type': 'application/pdf' }
    );
    
    // Generar URL firmada (válida por 7 días)
    const url = await minioClient.presignedGetObject(
      process.env.BUCKET_NAME!,
      filename,
      7 * 24 * 60 * 60
    );
    
    // Actualizar reporte con URL
    await prisma.report.update({
      where: { id: reportId },
      data: { pdfUrl: url },
    });
    
    return url;
  }
  
  private async generateCharts(report: any): Promise<Record<string, string>> {
    // Usar Chart.js + canvas para generar gráficas como imágenes
    // Retornar como base64
    const charts: Record<string, string> = {};
    
    // Implementación con node-canvas y Chart.js
    // ...
    
    return charts;
  }
  
  private calculateAge(dob: Date): number {
    const today = new Date();
    let age = today.getFullYear() - dob.getFullYear();
    const monthDiff = today.getMonth() - dob.getMonth();
    if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < dob.getDate())) {
      age--;
    }
    return age;
  }
  
  // ... otros métodos auxiliares
}
```

---

## 10. Estrategia de Despliegue Económico

### 10.1 Opciones de Hosting Free Tier

| Servicio | Free Tier | Uso en B&G Care | Límite |
|----------|-----------|-----------------|--------|
| **Vercel** | Frontend hosting | React app | 100GB bandwidth/mes |
| **Render** | Backend + DB | Node.js + PostgreSQL | 750 hrs/mes |
| **Railway** | Backend + DB | Alternativa a Render | $5 crédito/mes |
| **Supabase** | PostgreSQL | Base de datos principal | 500MB DB, 1GB storage |
| **Redis Cloud** | Cache | Sessions, cache | 30MB |
| **MinIO** | Storage | Self-hosted S3 | Ilimitado (self-hosted) |
| **GitHub Actions** | CI/CD | Testing, deploy | 2000 min/mes |

### 10.2 Configuración de Despliegue

#### Opción A: Totalmente Gratuita (MVP)

```yaml
# docker-compose.yml - Despliegue local/simple
version: '3.8'

services:
  app:
    build: ./apps/web
    ports:
      - "3000:3000"
    environment:
      - VITE_API_URL=http://localhost:4000
    depends_on:
      - api

  api:
    build: ./apps/api
    ports:
      - "4000:4000"
    environment:
      - DATABASE_URL=postgresql://bgcare:password@db:5432/bgcare
      - REDIS_URL=redis://redis:6379
      - JWT_SECRET=${JWT_SECRET}
    depends_on:
      - db
      - redis

  db:
    image: postgres:15-alpine
    volumes:
      - postgres_data:/var/lib/postgresql/data
    environment:
      - POSTGRES_USER=bgcare
      - POSTGRES_PASSWORD=password
      - POSTGRES_DB=bgcare
    ports:
      - "5432:5432"

  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"

  storage:
    image: minio/minio
    command: server /data --console-address ":9001"
    ports:
      - "9000:9000"
      - "9001:9001"
    volumes:
      - minio_data:/data
    environment:
      - MINIO_ROOT_USER=bgcare
      - MINIO_ROOT_PASSWORD=password123

volumes:
  postgres_data:
  minio_data:
```

#### Opción B: Render (Recomendada para producción pequeña)

```yaml
# render.yaml
services:
  - type: web
    name: bg-care-web
    runtime: static
    buildCommand: cd apps/web && npm install && npm run build
    staticPublishPath: ./apps/web/dist
    envVars:
      - key: VITE_API_URL
        value: https://bg-care-api.onrender.com

  - type: web
    name: bg-care-api
    runtime: node
    buildCommand: cd apps/api && npm install && npm run build
    startCommand: cd apps/api && npm start
    envVars:
      - key: DATABASE_URL
        fromDatabase:
          name: bg-care-db
          property: connectionString
      - key: REDIS_URL
        fromService:
          type: redis
          name: bg-care-redis
          property: connectionString
      - key: JWT_SECRET
        generateValue: true
      - key: NODE_ENV
        value: production

  - type: redis
    name: bg-care-redis
    ipAllowList: []

databases:
  - name: bg-care-db
    databaseName: bgcare
    user: bgcare
    plan: free
```

#### Opción C: Supabase + Vercel (Serverless)

```javascript
// apps/api/src/index.ts - Edge function compatible
import { createClient } from '@supabase/supabase-js';

export default async function handler(req, res) {
  const supabase = createClient(
    process.env.SUPABASE_URL,
    process.env.SUPABASE_SERVICE_KEY
  );
  
  // Row Level Security automático
  const { data, error } = await supabase
    .from('patients')
    .select('*')
    .eq('organization_id', req.user.organizationId);
  
  res.json({ data });
}
```

### 10.3 Costos Estimados por Etapa

| Etapa | Infraestructura | Costo Mensual |
|-------|-----------------|---------------|
| **MVP** | Vercel + Supabase Free | $0 |
| **Clínica Pequeña** | Render + Redis Cloud | $0-7 |
| **Multi-clínica** | Render Pro + Supabase Pro | $25-50 |
| **Empresarial** | AWS/GCP con BAA | $200-500 |

---

## 11. Documentación en GitHub

### 11.1 Estructura de Documentación

```
docs/
├── 📄 README.md                    # Introducción y quick start
├── 📄 CONTRIBUTING.md              # Guía de contribución
├── 📄 CODE_OF_CONDUCT.md           # Código de conducta
├── 📄 LICENSE                      # MIT License
├── 📄 SECURITY.md                  # Política de seguridad
│
├── 📁 getting-started/
│   ├── 📄 installation.md
│   ├── 📄 configuration.md
│   └── 📄 deployment.md
│
├── 📁 development/
│   ├── 📄 architecture.md
│   ├── 📄 database-schema.md
│   ├── 📄 api-reference.md
│   ├── 📄 testing.md
│   └── 📄 contributing-code.md
│
├── 📁 user-guides/
│   ├── 📄 for-therapists.md
│   ├── 📄 for-parents.md
│   ├── 📄 for-bcbas.md
│   └── 📄 data-collection.md
│
├── 📁 deployment/
│   ├── 📄 docker.md
│   ├── 📄 render.md
│   ├── 📄 supabase.md
│   └── 📄 self-hosted.md
│
└── 📁 international/
    ├── 📄 README-es.md             # Español
    └── 📄 README-pt.md             # Portugués
```

### 11.2 Template de Issues y PRs

#### Issue Template (Bug)

```markdown
---
name: Bug report
about: Reporta un error para ayudarnos a mejorar
title: '[BUG] '
labels: bug
assignees: ''
---

**Describe el error**
Descripción clara del error.

**Para reproducir**
Pasos:
1. Ir a '...'
2. Click en '...'
3. Error

**Comportamiento esperado**
Qué debería pasar.

**Screenshots**
Si aplica.

**Ambiente:**
 - OS: [ej. iOS]
 - Navegador: [ej. chrome]
 - Versión: [ej. 22]

**Contexto adicional**
Cualquier otra información.
```

#### Pull Request Template

```markdown
## Descripción
Breve descripción de los cambios.

## Tipo de cambio
- [ ] Bug fix
- [ ] Nueva feature
- [ ] Breaking change
- [ ] Documentación

## Checklist
- [ ] Código compila sin errores
- [ ] Tests pasan
- [ ] Documentación actualizada
- [ ] Commits siguen conventional commits
- [ ] HIPAA compliance verificado (si aplica)

## Screenshots (si aplica)

## Issues relacionados
Closes #123
```

### 11.3 Guía de Contribución

```markdown
# Contributing to B&G Care

¡Gracias por tu interés en contribuir a B&G Care! 
Este proyecto existe para ayudar a niños con autismo y sus familias.

## Cómo Contribuir

### 1. Reportar Bugs
- Usa el template de bug report
- Incluye pasos para reproducir
- Incluye screenshots si aplica

### 2. Sugerir Features
- Abre un issue con label `enhancement`
- Describe el problema que resuelve
- Explica cómo beneficiaría a terapeutas/padres

### 3. Contribuir Código

#### Setup Local
```bash
# Fork y clone
git clone https://github.com/TU_USUARIO/bg-care.git
cd bg-care

# Instalar dependencias
npm install

# Setup base de datos
cp .env.example .env
# Editar .env con tus credenciales

# Migraciones
npm run db:migrate
npm run db:seed

# Iniciar desarrollo
npm run dev
```

#### Flujo de Trabajo
1. Crea una rama: `git checkout -b feature/nombre-feature`
2. Commits con conventional commits:
   - `feat:` nueva funcionalidad
   - `fix:` corrección de bug
   - `docs:` documentación
   - `test:` tests
   - `refactor:` refactorización
   - `security:` seguridad/HIPAA
3. Push: `git push origin feature/nombre-feature`
4. Abre un Pull Request

### 4. Contribuir Documentación
- Mejoras a docs/ son bienvenidas
- Traducciones a otros idiomas
- Guías de usuario para terapeutas

### 5. Contribuir Traducciones
- Usamos i18next
- Archivos en `apps/web/src/locales/`

## Código de Conducta

### Nuestros Estándares
- Lenguaje inclusivo y respetuoso
- Aceptar críticas constructivas
- Enfocarse en lo mejor para la comunidad
- Mostrar empatía hacia otros

### Inaceptable
- Comentarios discriminatorios
- Ataques personales
- Acoso
- Publicar información privada

## Preguntas?
- Discord: [link]
- Email: contributors@bg-care.org
```

### 11.4 README Principal

```markdown
# 🧩 B&G Care

<p align="center">
  <img src="./assets/logo.png" alt="B&G Care Logo" width="200">
</p>

<p align="center">
  <strong>Software de ABA Open Source para Niños con Autismo</strong>
</p>

<p align="center">
  <a href="https://github.com/bg-care/bg-care/blob/main/LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License">
  </a>
  <a href="https://github.com/bg-care/bg-care/actions">
    <img src="https://github.com/bg-care/bg-care/workflows/CI/badge.svg" alt="CI">
  </a>
  <a href="https://codecov.io/gh/bg-care/bg-care">
    <img src="https://codecov.io/gh/bg-care/bg-care/branch/main/graph/badge.svg" alt="Coverage">
  </a>
  <a href="https://github.com/bg-care/bg-care/releases">
    <img src="https://img.shields.io/github/v/release/bg-care/bg-care" alt="Release">
  </a>
</p>

---

## 🌟 ¿Qué es B&G Care?

**B&G Care** es una plataforma web gratuita y de código abierto diseñada para apoyar la terapia de Análisis de Conducta Aplicada (ABA) en niños con autismo.

### Filosofía
> "La tecnología debe ser una herramienta accesible para mejorar la calidad de vida de los niños con autismo, no un costo prohibitivo para las familias."

### Características Principales

- 📊 **Recolección de Datos ABC** - Registro sistemático de Antecedentes, Comportamientos y Consecuencias
- 📈 **Gráficas de Progreso** - Visualización automática de datos de terapia
- 📋 **Planes de Tratamiento** - Gestión de objetivos y programas
- 📝 **Reportes PDF** - Informes automáticos para padres y seguros
- 📱 **PWA** - Funciona offline en tablets y móviles
- 🔒 **HIPAA Compliant** - Seguridad y privacidad de datos de salud
- 👨‍👩‍👧 **Portal para Padres** - Acceso a progreso del niño
- 🔔 **Notificaciones** - Recordatorios y alertas

## 🚀 Quick Start

### Opción 1: Demo Online
👉 [https://demo.bg-care.org](https://demo.bg-care.org)

### Opción 2: Docker (Local)
```bash
git clone https://github.com/bg-care/bg-care.git
cd bg-care
docker-compose up -d
```
Visita `http://localhost:3000`

### Opción 3: Desarrollo
```bash
git clone https://github.com/bg-care/bg-care.git
cd bg-care
npm install
npm run dev
```

## 📸 Screenshots

<p align="center">
  <img src="./assets/screenshot-dashboard.png" alt="Dashboard" width="400">
  <img src="./assets/screenshot-data-collection.png" alt="Data Collection" width="400">
</p>

## 🏗️ Arquitectura

```
Frontend (React + TypeScript)
    │
    ▼
API REST (Node.js + Fastify)
    │
    ▼
PostgreSQL + Redis + MinIO
```

### Stack Tecnológico

| Capa | Tecnología |
|------|------------|
| Frontend | React, TypeScript, Tailwind CSS, shadcn/ui |
| Backend | Node.js, Fastify, Prisma |
| Database | PostgreSQL, Redis |
| Storage | MinIO (S3-compatible) |
| PDF | Puppeteer |
| Auth | JWT |

## 🌍 Para Quién es B&G Care?

### 👩‍⚕️ Terapeutas (RBTs)
- Recolección de datos en tiempo real
- Notas de sesión digitalizadas
- Acceso offline en campo

### 👨‍🏫 BCBAs
- Análisis de conducta avanzado
- Reportes automáticos
- Supervisión remota

### 👨‍👩‍👧 Padres
- Portal de progreso del niño
- Comunicación con el equipo
- Recursos para casa

### 🏥 Clínicas
- Gestión de múltiples pacientes
- Scheduling
- Billing (próximamente)

## 📚 Documentación

- [📖 Documentación completa](./docs)
- [🚀 Guía de instalación](./docs/getting-started/installation.md)
- [🔧 Configuración](./docs/getting-started/configuration.md)
- [🤝 Contributing](./CONTRIBUTING.md)
- [🔒 Seguridad](./SECURITY.md)

## 🛡️ Seguridad y HIPAA

B&G Care está diseñado con cumplimiento HIPAA:

- ✅ Encriptación AES-256 en reposo
- ✅ TLS 1.3 en tránsito
- ✅ Autenticación multifactor
- ✅ Row Level Security
- ✅ Logs de auditoría
- ✅ Business Associate Agreements

Ver [SECURITY.md](./SECURITY.md) para más detalles.

## 🤝 Contribuir

¡Las contribuciones son bienvenidas! Ver [CONTRIBUTING.md](./CONTRIBUTING.md)

### Formas de contribuir:
- 💻 Código (features, bug fixes)
- 📖 Documentación
- 🌐 Traducciones
- 🧪 Testing
- 💡 Ideas y feedback

## 💖 Sponsors

Este proyecto es posible gracias a:

- [Sponsor 1]
- [Sponsor 2]

[Convertirse en sponsor](https://github.com/sponsors/bg-care)

## 📜 Licencia

[MIT License](./LICENSE)

Copyright (c) 2024 B&G Care Contributors

---

<p align="center">
  <strong>Hecho con 💙 para la comunidad ABA</strong>
</p>

<p align="center">
  <a href="https://discord.gg/bg-care">Discord</a> •
  <a href="https://twitter.com/bg_care">Twitter</a> •
  <a href="https://www.linkedin.com/company/bg-care">LinkedIn</a> •
  <a href="mailto:hello@bg-care.org">Email</a>
</p>
```

---

## 12. Herramientas de ABA a Integrar

### 12.1 Evaluaciones Estandarizadas

| Herramienta | Descripción | Integración |
|-------------|-------------|-------------|
| **VB-MAPP** | Verbal Behavior Milestones | Forms digitales, scoring automático |
| **ABLLS-R** | Assessment of Basic Language | Checklist digital, reportes |
| **AFLS** | Assessment of Functional Living | Evaluación de vida independiente |
| **PEAK** | Promoting Emergence of Advanced Knowledge | Protocolos integrados |
| **Essentials for Living** | Habilidades funcionales | Módulo específico |

### 12.2 Protocolos de Intervención

| Protocolo | Aplicación |
|-----------|------------|
| **Discrete Trial Training (DTT)** | Trials con prompt hierarchy |
| **Natural Environment Teaching (NET)** | Datos en contexto natural |
| **Pivotal Response Treatment (PRT)** | Motivación y auto-gestión |
| **Functional Communication Training (FCT)** | Comunicación funcional |
| **Token Economy** | Sistemas de reforzamiento |

### 12.3 Integraciones Futuras

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    ECOSISTEMA B&G CARE - VISIÓN FUTURA                      │
└─────────────────────────────────────────────────────────────────────────────┘

┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│   VB-MAPP    │  │   ABLLS-R    │  │    AFLS      │  │    PEAK      │
│  Assessment  │  │  Assessment  │  │  Assessment  │  │  Assessment  │
└──────┬───────┘  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘
       │                 │                 │                 │
       └─────────────────┴────────┬────────┴─────────────────┘
                                  │
                                  ▼
                    ┌─────────────────────────┐
                    │      B&G CARE CORE      │
                    │  • Gestión de Pacientes │
                    │  • Datos ABC            │
                    │  • Gráficas             │
                    │  • Reportes             │
                    └───────────┬─────────────┘
                                │
           ┌────────────────────┼────────────────────┐
           │                    │                    │
           ▼                    ▼                    ▼
    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐
    │   Billing    │    │   Telehealth │    │   School     │
    │  (Facturac.) │    │   (Video)    │    │   IEP/504    │
    └──────────────┘    └──────────────┘    └──────────────┘
           │                    │                    │
           ▼                    ▼                    ▼
    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐
    │   Insurance  │    │   Parent     │    │   Teacher    │
    │   Claims     │    │   Training   │    │   Portal     │
    └──────────────┘    └──────────────┘    └──────────────┘
```

---

## 13. Métricas de Éxito y KPIs

### 13.1 Métricas Técnicas

| Métrica | Objetivo | Cómo medir |
|---------|----------|------------|
| Uptime | 99.9% | Monitoring |
| Tiempo de respuesta API | < 200ms | APM |
| Coverage de tests | > 80% | Jest |
| Vulnerabilidades | 0 críticas | Snyk |

### 13.2 Métricas de Usuario

| Métrica | Objetivo | Cómo medir |
|---------|----------|------------|
| Usuarios activos mensuales | 1000+ | Analytics |
| Sesiones registradas/mes | 10000+ | Database |
| Satisfacción (NPS) | > 50 | Encuestas |
| Tiempo de onboarding | < 30 min | Analytics |

### 13.3 Métricas de Impacto Social

| Métrica | Objetivo |
|---------|----------|
| Niños beneficiados | 5000+ |
| Clínicas usando B&G Care | 100+ |
| Países | 10+ |
| Contribuidores open source | 50+ |

---

## 14. Conclusión y Próximos Pasos

### Resumen del Proyecto B&G Care

**B&G Care** es una iniciativa ambiciosa pero alcanzable para democratizar el acceso a herramientas de ABA de calidad. Con un enfoque en:

1. **Open Source** - Código libre y gratuito
2. **HIPAA Compliant** - Seguridad desde el diseño
3. **Escalable** - Desde padres en casa hasta clínicas grandes
4. **Comunidad** - Desarrollado por y para la comunidad ABA

### Próximos Pasos Inmediatos

1. **Semana 1-2:** Setup del proyecto en GitHub, configuración inicial
2. **Semana 3-4:** Modelo de datos y autenticación
3. **Semana 5-6:** Formulario ABC básico
4. **Semana 7-8:** Gráficas simples y exportación
5. **Semana 9-10:** PWA y testing
6. **Semana 11-12:** Deploy y lanzamiento MVP

### Cómo Empezar Ahora

```bash
# 1. Crear organización en GitHub
curl -X POST \
  -H "Authorization: token YOUR_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/orgs \
  -d '{"login":"bg-care","billing_email":"admin@bg-care.org"}'

# 2. Crear repositorio
curl -X POST \
  -H "Authorization: token YOUR_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/orgs/bg-care/repos \
  -d '{"name":"bg-care","description":"Open source ABA software","private":false}'

# 3. Clonar y empezar
git clone https://github.com/bg-care/bg-care.git
cd bg-care
npm init
```

### Recursos Adicionales

- [Documentación Técnica Completa](./docs)
- [Roadmap Detallado](./ROADMAP.md)
- [Changelog](./CHANGELOG.md)
- [Releases](https://github.com/bg-care/bg-care/releases)

---

**B&G Care - Construyendo juntos un futuro más brillante para los niños con autismo.** 🧩💙

---

*Documento creado el: Marzo 2026*
*Versión: 1.0*
*Autor: B&G Care Architecture Team*
