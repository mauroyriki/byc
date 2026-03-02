# Guía para Subir B&G Care a GitHub

Esta guía te explica cómo subir el proyecto B&G Care a GitHub de dos formas:
1. **Automática** (con script) - Recomendada
2. **Manual** (paso a paso)

---

## Opción 1: Automática (Recomendada)

### Paso 1: Obtener GitHub Personal Access Token

1. Ve a: https://github.com/settings/tokens
2. Click en **"Generate new token"** → **"Generate new token (classic)"**
3. Da un nombre: `B&G Care Setup`
4. Selecciona estos permisos (scopes):
   - ✅ `repo` (acceso completo a repositorios)
   - ✅ `workflow` (para GitHub Actions)
5. Click en **"Generate token"**
6. **¡Copia el token!** (solo se muestra una vez)

### Paso 2: Ejecutar el Script

```bash
# Navegar al directorio del proyecto
cd /mnt/okcomputer/output

# Hacer el script ejecutable
chmod +x scripts/setup-github.sh

# Ejecutar el script
./scripts/setup-github.sh
```

El script te pedirá:
- Tu nombre para Git (si no está configurado)
- Tu email para Git (si no está configurado)
- Tu GitHub Personal Access Token

El script hará todo automáticamente:
- ✅ Crear el repositorio en GitHub
- ✅ Inicializar Git local
- ✅ Configurar remote
- ✅ Crear commit inicial
- ✅ Subir código
- ✅ Configurar topics
- ✅ Crear issue de bienvenida

---

## Opción 2: Manual (Paso a Paso)

### Paso 1: Crear Repositorio en GitHub

1. Ve a https://github.com/new
2. Completa:
   - **Repository name**: `bg-care`
   - **Description**: `Software de ABA Open Source para Niños con Autismo`
   - **Public** (seleccionado)
   - ❌ NO marcar "Add a README file"
   - ❌ NO marcar "Add .gitignore"
   - ❌ NO marcar "Choose a license"
3. Click en **"Create repository"**

### Paso 2: Configurar Git Local

```bash
# Configurar tu identidad (si no lo has hecho)
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"
```

### Paso 3: Inicializar Repositorio Local

```bash
# Navegar al directorio
cd /mnt/okcomputer/output

# Inicializar Git
git init

# Crear .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
.pnp
.pnp.js

# Testing
coverage/

# Production
build/
dist/

# Environment
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# Logs
logs/
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# IDE
.idea/
.vscode/
*.swp
*.swo
*~

# OS
.DS_Store
Thumbs.db

# Database
*.db
*.sqlite
*.sqlite3

# Uploads
uploads/*
!uploads/.gitkeep

# Temporary
tmp/
temp/
*.tmp
EOF
```

### Paso 4: Agregar Archivos

```bash
# Agregar todos los archivos
git add .

# Verificar qué se va a agregar
git status
```

### Paso 5: Crear Commit

```bash
# Crear commit inicial
git commit -m "Initial commit: B&G Care Architecture

- Complete system architecture documentation
- HIPAA compliance guidelines
- Docker setup for local development
- GitHub templates and workflows
- Contributing and security guidelines

This is the foundation for B&G Care, an open-source ABA therapy
software designed to help children with autism and their families."
```

### Paso 6: Configurar Remote

```bash
# Reemplaza TU_USUARIO con tu nombre de usuario de GitHub
git remote add origin https://github.com/TU_USUARIO/bg-care.git

# Verificar remote
git remote -v
```

### Paso 7: Subir a GitHub

```bash
# Renombrar rama a main
git branch -M main

# Subir código
git push -u origin main
```

### Paso 8: Configurar Topics (Opcional)

1. Ve a tu repositorio: `https://github.com/TU_USUARIO/bg-care`
2. Click en el icono de engranaje (⚙️) junto a "About"
3. En "Topics", agrega:
   - `aba`
   - `autism`
   - `therapy`
   - `healthcare`
   - `hipaa`
   - `open-source`
   - `react`
   - `nodejs`
   - `postgresql`
   - `special-education`
4. Click en **"Save changes"**

---

## Verificación

### Comprobar que todo funciona

```bash
# Verificar remote
git remote -v

# Debería mostrar:
# origin  https://github.com/TU_USUARIO/bg-care.git (fetch)
# origin  https://github.com/TU_USUARIO/bg-care.git (push)

# Verificar último commit
git log -1

# Verificar estado
git status
```

### Visitar tu repositorio

Abre en tu navegador:
```
https://github.com/TU_USUARIO/bg-care
```

Deberías ver:
- ✅ Todos los archivos subidos
- ✅ README.md renderizado
- ✅ Licencia MIT

---

## Configuraciones Adicionales Recomendadas

### 1. Activar GitHub Discussions

1. Ve a **Settings** → **General**
2. Scroll hasta **Features**
3. ✅ Marcar **Discussions**
4. Click en **"Set up discussions"**

### 2. Configurar GitHub Pages (para documentación)

1. Ve a **Settings** → **Pages**
2. Source: **Deploy from a branch**
3. Branch: **main** / **docs** (o crear carpeta `/docs`)
4. Click en **"Save"**

### 3. Configurar Branch Protection

1. Ve a **Settings** → **Branches**
2. Click en **"Add rule"**
3. Branch name pattern: `main`
4. ✅ **Require a pull request before merging**
5. ✅ **Require approvals** (1)
6. ✅ **Require status checks to pass**
7. Click en **"Create"**

### 4. Agregar Colaboradores

1. Ve a **Settings** → **Collaborators**
2. Click en **"Add people"**
3. Ingresa usernames o emails
4. Selecciona permisos (Write/Maintain/Admin)

---

## Solución de Problemas

### Error: "remote: Repository not found"

```bash
# Verificar que el repositorio existe en GitHub
# Verificar que la URL del remote es correcta
git remote -v

# Si es incorrecto, corregir:
git remote set-url origin https://github.com/TU_USUARIO/bg-care.git
```

### Error: "fatal: Authentication failed"

```bash
# Si usas HTTPS, configura credential helper
git config --global credential.helper cache

# O usa SSH en lugar de HTTPS
git remote set-url origin git@github.com:TU_USUARIO/bg-care.git
```

### Error: "failed to push some refs"

```bash
# Si el repositorio remoto tiene commits que no tienes
# (no debería pasar con repo nuevo)
git pull origin main --rebase
git push origin main
```

### Error: "Permission denied"

```bash
# Verificar que tienes permisos en el repositorio
# Si es repositorio de organización, verificar membresía
```

---

## Próximos Pasos después de Subir

### 1. Comenzar Desarrollo

```bash
# Clonar el repositorio (en otra máquina o carpeta)
git clone https://github.com/TU_USUARIO/bg-care.git
cd bg-care

# Iniciar el proyecto
./scripts/init-project.sh
```

### 2. Crear Ramas para Desarrollo

```bash
# Crear rama para nueva feature
git checkout -b feature/nombre-feature

# Trabajar en los cambios
# ... código ...

# Commit y push
git add .
git commit -m "feat: descripción de la feature"
git push origin feature/nombre-feature

# Crear Pull Request en GitHub
```

### 3. Configurar GitHub Actions (CI/CD)

Crea archivo `.github/workflows/ci.yml`:

```yaml
name: CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: '20'
        
    - name: Install dependencies
      run: npm ci
      
    - name: Run tests
      run: npm test
      
    - name: Run linting
      run: npm run lint
```

---

## Recursos Adicionales

- [GitHub Docs](https://docs.github.com/)
- [Git Documentation](https://git-scm.com/doc)
- [GitHub CLI](https://cli.github.com/) - Herramienta de línea de comandos

---

## Soporte

Si tienes problemas:
1. Revisa [GitHub Status](https://www.githubstatus.com/)
2. Consulta [GitHub Community](https://github.community/)
3. Abre un issue en tu propio repositorio para documentar el problema

---

**¡Felicidades! Tu proyecto B&G Care está ahora en GitHub.** 🎉

Ahora puedes:
- Compartir el enlace con colaboradores
- Comenzar el desarrollo
- Recibir contribuciones de la comunidad
- Construir algo increíble para la comunidad ABA
