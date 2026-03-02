# 🚀 Subir B&G Care a GitHub - Guía Rápida

## Método 1: Script Automático (Más Fácil)

### Paso 1: Crear Token en GitHub
1. Ve a: https://github.com/settings/tokens/new
2. Nombre: `B&G Care Setup`
3. Expiration: 7 days (o lo que prefieras)
4. ✅ Selecciona: `repo` y `workflow`
5. Click **"Generate token"**
6. **Copia el token** (se muestra solo una vez)

### Paso 2: Ejecutar Script
```bash
cd /mnt/okcomputer/output
chmod +x scripts/setup-github.sh
./scripts/setup-github.sh
```

Listo! El script hará todo automáticamente.

---

## Método 2: Comandos Manuales

```bash
# 1. Configurar Git (solo primera vez)
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"

# 2. Ir al directorio
cd /mnt/okcomputer/output

# 3. Inicializar Git
git init

# 4. Agregar archivos
git add .

# 5. Crear commit
git commit -m "Initial commit: B&G Care Architecture"

# 6. Crear repo en GitHub (manual en github.com/new)
#    - Nombre: bg-care
#    - Public
#    - NO marcar README ni .gitignore

# 7. Conectar con GitHub (reemplaza TU_USUARIO)
git remote add origin https://github.com/TU_USUARIO/bg-care.git

# 8. Subir código
git branch -M main
git push -u origin main
```

---

## Verificar

Visita: `https://github.com/TU_USUARIO/bg-care`

Deberías ver todos los archivos subidos.

---

## ¿Problemas?

Lee el archivo completo: **GITHUB_SETUP.md**
