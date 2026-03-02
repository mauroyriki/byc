#!/bin/bash
# Script de instalación rápida para B&G Care
# Ejecutar: chmod +x INSTALAR_RAPIDO.sh && ./INSTALAR_RAPIDO.sh

echo "=========================================="
echo "  B&G Care - Instalación Rápida"
echo "=========================================="
echo ""

# Verificar que estamos en el directorio correcto
if [ ! -f "B&G_Care_Architecture.md" ]; then
    echo "❌ Error: No estás en el directorio correcto"
    echo "Por favor navega al directorio donde están los archivos"
    exit 1
fi

echo "✅ Archivos encontrados"
echo ""

# Preguntar método
echo "¿Cómo quieres subir a GitHub?"
echo ""
echo "1) Script automático (recomendado)"
echo "2) Comandos manuales"
echo ""
read -p "Selecciona (1 o 2): " opcion

case $opcion in
    1)
        echo ""
        echo "Has seleccionado: Script automático"
        echo ""
        echo "Primero necesitas crear un Personal Access Token:"
        echo "1. Ve a: https://github.com/settings/tokens/new"
        echo "2. Nombre: B&G Care Setup"
        echo "3. ✅ Selecciona: repo y workflow"
        echo "4. Click 'Generate token' y copia el token"
        echo ""
        read -p "¿Ya tienes tu token? (presiona Enter para continuar)"
        echo ""
        chmod +x scripts/setup-github.sh
        ./scripts/setup-github.sh
        ;;
    2)
        echo ""
        echo "Has seleccionado: Comandos manuales"
        echo ""
        echo "Sigue estos pasos:"
        echo ""
        echo "1. Configura Git (si no lo has hecho):"
        echo "   git config --global user.name 'Tu Nombre'"
        echo "   git config --global user.email 'tu@email.com'"
        echo ""
        echo "2. Inicializa el repositorio:"
        echo "   git init"
        echo ""
        echo "3. Agrega los archivos:"
        echo "   git add ."
        echo ""
        echo "4. Crea el commit:"
        echo "   git commit -m 'Initial commit: B&G Care'"
        echo ""
        echo "5. Crea el repositorio en GitHub:"
        echo "   Ve a https://github.com/new"
        echo "   - Nombre: bg-care"
        echo "   - Public"
        echo "   - NO marques README ni .gitignore"
        echo ""
        echo "6. Conecta y sube:"
        echo "   git remote add origin https://github.com/TU_USUARIO/bg-care.git"
        echo "   git branch -M main"
        echo "   git push -u origin main"
        echo ""
        echo "Para más detalles, lee: SUBIR_A_GITHUB.md"
        ;;
    *)
        echo "Opción inválida. Ejecuta el script de nuevo."
        exit 1
        ;;
esac
