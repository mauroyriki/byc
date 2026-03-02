# Contributing to B&G Care

¡Gracias por tu interés en contribuir a **B&G Care**! Este proyecto existe para ayudar a niños con autismo y sus familias a través de tecnología accesible.

## 📋 Tabla de Contenidos

- [Código de Conducta](#código-de-conducta)
- [Cómo Contribuir](#cómo-contribuir)
- [Setup de Desarrollo](#setup-de-desarrollo)
- [Flujo de Trabajo](#flujo-de-trabajo)
- [Estándares de Código](#estándares-de-código)
- [Testing](#testing)
- [Seguridad y HIPAA](#seguridad-y-hipaa)
- [Recursos](#recursos)

---

## 📜 Código de Conducta

### Nuestros Estándares

- **Lenguaje inclusivo**: Usar lenguaje respetuoso y profesional
- **Aceptar críticas**: Recibir feedback constructivo con gratitud
- **Enfoque en la comunidad**: Priorizar el bienestar de los usuarios
- **Empatía**: Entender las necesidades de terapeutas, padres y niños

### Comportamiento Inaceptable

- Discriminación de cualquier tipo
- Ataques personales o acoso
- Publicar información privada de otros
- Conducta que pueda dañar la reputación del proyecto

---

## 🚀 Cómo Contribuir

### 1. Reportar Bugs

Antes de crear un issue:
- [ ] Buscar en issues existentes
- [ ] Verificar que no sea un comportamiento esperado
- [ ] Probar en la última versión

**Template de Bug Report:**
```markdown
**Descripción breve**
Descripción clara del bug.

**Pasos para reproducir**
1. Ir a '...'
2. Click en '...'
3. Ver error

**Comportamiento esperado**
Qué debería pasar.

**Screenshots**
Si aplica.

**Ambiente:**
- OS: [ej. macOS 14]
- Navegador: [ej. Chrome 120]
- Versión B&G Care: [ej. 0.5.0]

**Contexto adicional**
Cualquier información adicional.
```

### 2. Sugerir Features

**Template de Feature Request:**
```markdown
**¿Tu feature está relacionada con un problema?**
Descripción clara del problema.

**Describe la solución deseada**
Qué te gustaría que pasara.

**Describe alternativas consideradas**
Otras soluciones que consideraste.

**Impacto en usuarios**
¿Cómo beneficiaría esto a terapeutas/padres/niños?

**Contexto adicional**
Mockups, ejemplos, etc.
```

### 3. Contribuir Código

#### Issues para Nuevos Contribuidores

Busca issues con estas etiquetas:
- `good first issue` - Perfecto para empezar
- `help wanted` - Necesitamos ayuda
- `documentation` - Mejoras a docs
- `bug` - Correcciones de bugs

---

## 💻 Setup de Desarrollo

### Requisitos

- **Node.js** 20+ ([descargar](https://nodejs.org/))
- **Docker** y Docker Compose ([descargar](https://docs.docker.com/get-docker/))
- **Git** ([descargar](https://git-scm.com/))
- **Editor recomendado**: VS Code con extensiones:
  - ESLint
  - Prettier
  - Prisma
  - Tailwind CSS IntelliSense

### Paso a Paso

```bash
# 1. Fork el repositorio
# Haz click en "Fork" en GitHub

# 2. Clona tu fork
git clone https://github.com/TU_USUARIO/bg-care.git
cd bg-care

# 3. Agrega el upstream
git remote add upstream https://github.com/bg-care/bg-care.git

# 4. Instala dependencias
npm install

# 5. Configura variables de entorno
cp .env.example .env
# Edita .env con tus valores

# 6. Inicia servicios con Docker
docker-compose up -d postgres redis minio mailpit

# 7. Ejecuta migraciones
cd apps/api
npx prisma migrate dev
npx prisma db seed

# 8. Inicia el backend
cd apps/api
npm run dev

# 9. En otra terminal, inicia el frontend
cd apps/web
npm run dev

# 10. ¡Listo! Abre http://localhost:3000
```

### Estructura del Proyecto

```
bg-care/
├── apps/
│   ├── web/              # Frontend React
│   └── api/              # Backend Node.js
├── packages/
│   ├── shared-types/     # Types compartidos
│   └── ui-components/    # Componentes compartidos
├── docs/                 # Documentación
├── scripts/              # Scripts útiles
└── docker-compose.yml    # Configuración Docker
```

---

## 🔄 Flujo de Trabajo

### 1. Crear una Rama

```bash
# Actualiza main
git checkout main
git pull upstream main

# Crea tu rama
git checkout -b tipo/descripcion-corta

# Tipos de ramas:
# - feature/nueva-funcionalidad
# - fix/correccion-bug
# - docs/mejora-documentacion
# - refactor/refactorizacion
# - test/nuevos-tests
# - security/seguridad-hipaa
```

### 2. Hacer Cambios

```bash
# Trabaja en tus cambios
# ... código ...

# Verifica cambios
git status

# Añade archivos
git add .

# Commit con mensaje descriptivo
git commit -m "feat: agrega recolección de datos ABC offline"
```

### 3. Mensajes de Commit (Conventional Commits)

```
<tipo>(<alcance>): <descripción>

[cuerpo opcional]

[footer opcional]
```

**Tipos:**
- `feat`: Nueva funcionalidad
- `fix`: Corrección de bug
- `docs`: Cambios en documentación
- `style`: Cambios de formato (espacios, comas, etc.)
- `refactor`: Refactorización de código
- `test`: Añadir o corregir tests
- `chore`: Tareas de mantenimiento
- `security`: Cambios de seguridad o HIPAA

**Ejemplos:**
```bash
git commit -m "feat(abc-data): agrega soporte para datos offline"
git commit -m "fix(auth): corrige expiración de token JWT"
git commit -m "docs(readme): actualiza instrucciones de instalación"
git commit -m "security(hipaa): implementa encriptación de PHI"
```

### 4. Push y Pull Request

```bash
# Push a tu fork
git push origin feature/nueva-funcionalidad

# Crea Pull Request en GitHub
# Desde tu fork a bg-care/main
```

**Template de Pull Request:**
```markdown
## Descripción
Breve descripción de los cambios.

## Tipo de cambio
- [ ] Bug fix
- [ ] Nueva feature
- [ ] Breaking change
- [ ] Documentación
- [ ] Refactor
- [ ] Seguridad/HIPAA

## Checklist
- [ ] Código compila sin errores
- [ ] Tests pasan (`npm test`)
- [ ] Cobertura de tests > 80%
- [ ] Documentación actualizada
- [ ] Commits siguen conventional commits
- [ ] HIPAA compliance verificado (si aplica)
- [ ] No hay datos de prueba hardcodeados

## Screenshots (si aplica)

## Issues relacionados
Closes #123
```

---

## 📝 Estándares de Código

### TypeScript

```typescript
// ✅ BIEN
interface Patient {
  id: string;
  firstName: string;
  lastName: string;
  dateOfBirth: Date;
}

function calculateAge(patient: Patient): number {
  const today = new Date();
  const birthDate = new Date(patient.dateOfBirth);
  let age = today.getFullYear() - birthDate.getFullYear();
  // ...
  return age;
}

// ❌ MAL
function calc_age(p) {
  return new Date().getFullYear() - new Date(p.dob).getFullYear();
}
```

### React Components

```typescript
// ✅ BIEN
import { FC, useState, useCallback } from 'react';
import { Button } from '@/components/ui/button';

interface PatientCardProps {
  patient: Patient;
  onEdit: (patient: Patient) => void;
}

export const PatientCard: FC<PatientCardProps> = ({ patient, onEdit }) => {
  const [isExpanded, setIsExpanded] = useState(false);
  
  const handleToggle = useCallback(() => {
    setIsExpanded(prev => !prev);
  }, []);
  
  return (
    <div className="rounded-lg border p-4">
      <h3>{patient.firstName} {patient.lastName}</h3>
      <Button onClick={handleToggle}>
        {isExpanded ? 'Colapsar' : 'Expandir'}
      </Button>
    </div>
  );
};
```

### Nomenclatura

| Elemento | Convención | Ejemplo |
|----------|------------|---------|
| Componentes | PascalCase | `PatientCard.tsx` |
| Hooks | camelCase con `use` | `usePatientData.ts` |
| Utilidades | camelCase | `formatDate.ts` |
| Constantes | UPPER_SNAKE_CASE | `MAX_SESSION_DURATION` |
| Interfaces | PascalCase con prefijo I opcional | `IPatient` o `Patient` |
| Enums | PascalCase | `UserRole` |
| Tipos | PascalCase | `PatientData` |

### ESLint y Prettier

```bash
# Ejecutar linting
npm run lint

# Corregir automáticamente
npm run lint:fix

# Formatear código
npm run format
```

---

## 🧪 Testing

### Estructura de Tests

```
__tests__/
├── unit/           # Tests unitarios
├── integration/    # Tests de integración
├── e2e/            # Tests end-to-end
└── fixtures/       # Datos de prueba
```

### Tests Unitarios

```typescript
// patient.service.test.ts
import { describe, it, expect, beforeEach, vi } from 'vitest';
import { PatientService } from './patient.service';

describe('PatientService', () => {
  let service: PatientService;
  
  beforeEach(() => {
    service = new PatientService();
  });
  
  describe('calculateAge', () => {
    it('should calculate age correctly', () => {
      const patient = {
        dateOfBirth: new Date('2015-01-01'),
      };
      
      const age = service.calculateAge(patient as Patient);
      
      expect(age).toBeGreaterThan(0);
    });
    
    it('should return 0 for future dates', () => {
      const patient = {
        dateOfBirth: new Date('2030-01-01'),
      };
      
      const age = service.calculateAge(patient as Patient);
      
      expect(age).toBe(0);
    });
  });
});
```

### Tests de Integración

```typescript
// patient.api.test.ts
describe('POST /api/patients', () => {
  it('should create a new patient', async () => {
    const response = await request(app)
      .post('/api/patients')
      .set('Authorization', `Bearer ${authToken}`)
      .send({
        firstName: 'Juan',
        lastName: 'Pérez',
        dateOfBirth: '2015-01-01',
      });
    
    expect(response.status).toBe(201);
    expect(response.body).toHaveProperty('id');
    expect(response.body.firstName).toBe('Juan');
  });
  
  it('should reject unauthorized requests', async () => {
    const response = await request(app)
      .post('/api/patients')
      .send({ firstName: 'Juan' });
    
    expect(response.status).toBe(401);
  });
});
```

### Ejecutar Tests

```bash
# Todos los tests
npm test

# Tests unitarios
npm run test:unit

# Tests de integración
npm run test:integration

# Tests e2e
npm run test:e2e

# Con cobertura
npm run test:coverage

# Modo watch
npm run test:watch
```

---

## 🔒 Seguridad y HIPAA

### Datos Protegidos (PHI)

Nunca hardcodear datos de pacientes reales. Usa siempre datos de prueba:

```typescript
// ✅ BIEN - Datos de prueba
const mockPatient = {
  id: 'test-patient-001',
  firstName: 'Test',
  lastName: 'Patient',
  dateOfBirth: new Date('2015-01-01'),
};

// ❌ MAL - Datos reales
const patient = {
  firstName: 'Juan',
  lastName: 'Pérez',
  ssn: '123-45-6789', // NUNCA hacer esto
};
```

### Encriptación

```typescript
// ✅ BIEN - Encriptar PHI
import { encrypt, decrypt } from '@/lib/encryption';

const encryptedSSN = encrypt(patient.ssn);
const decryptedSSN = decrypt(encryptedSSN);

// ❌ MAL - Almacenar PHI sin encriptar
const patientData = {
  ssn: patient.ssn, // NUNCA
};
```

### Logs de Auditoría

```typescript
// ✅ BIEN - Loggear acciones sobre PHI
await auditLog.create({
  action: 'READ',
  resource: 'Patient',
  resourceId: patient.id,
  userId: currentUser.id,
  timestamp: new Date(),
});

// ❌ MAL - No loggear contenido de PHI
console.log('Patient data:', patient); // NUNCA
```

### Checklist de Seguridad

Antes de hacer commit:
- [ ] No hay datos de pacientes reales en el código
- [ ] Las contraseñas están hasheadas
- [ ] Los tokens tienen expiración
- [ ] Las queries usan prepared statements
- [ ] Los inputs están validados
- [ ] No hay secrets en el código
- [ ] Las respuestas de API no exponen datos sensibles

---

## 📚 Recursos

### Documentación

- [Arquitectura del Sistema](./docs/development/architecture.md)
- [API Reference](./docs/api/README.md)
- [Guía de Estilo](./docs/development/style-guide.md)
- [Testing Guide](./docs/development/testing.md)

### Herramientas

- [Prisma Documentation](https://www.prisma.io/docs/)
- [Fastify Documentation](https://www.fastify.io/docs/)
- [React Documentation](https://react.dev/)
- [Tailwind CSS](https://tailwindcss.com/docs)

### Comunidad

- [Discord](https://discord.gg/bg-care)
- [Discussions en GitHub](https://github.com/bg-care/bg-care/discussions)
- [Email](mailto:contributors@bg-care.org)

---

## 🆘 Necesitas Ayuda?

- 💬 **Preguntas generales**: Usa [GitHub Discussions](https://github.com/bg-care/bg-care/discussions)
- 🐛 **Reportar bugs**: Crea un [Issue](https://github.com/bg-care/bg-care/issues)
- 💡 **Sugerir features**: Crea un [Issue](https://github.com/bg-care/bg-care/issues)
- 🔒 **Problemas de seguridad**: Email a security@bg-care.org

---

## 🙏 Agradecimientos

¡Gracias por contribuir a B&G Care! Tu trabajo ayuda a mejorar la vida de niños con autismo y sus familias.

---

<p align="center">
  <strong>Hecho con 💙 por la comunidad</strong>
</p>
