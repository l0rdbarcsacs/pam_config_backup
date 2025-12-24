#!/bin/bash
# Script para aplicar cambios en configuración PAM
# Ejecutar con: sudo bash ~/pam_config_backup/apply_pam_fix.sh

set -e

echo "=== Aplicando cambios en configuración PAM ==="
echo ""

# Obtener directorio del script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DATE=$(date +%Y%m%d_%H%M%S)

# Crear backups
echo "1. Creando backups..."
if [ -f /etc/pam.d/ly ]; then
    cp /etc/pam.d/ly /etc/pam.d/ly.backup.${BACKUP_DATE}
    echo "   ✓ Backup de /etc/pam.d/ly creado"
fi
if [ -f /etc/pam.d/sudo ]; then
    cp /etc/pam.d/sudo /etc/pam.d/sudo.backup.${BACKUP_DATE}
    echo "   ✓ Backup de /etc/pam.d/sudo creado"
fi
if [ -f /etc/pam.d/hyprlock ]; then
    cp /etc/pam.d/hyprlock /etc/pam.d/hyprlock.backup.${BACKUP_DATE}
    echo "   ✓ Backup de /etc/pam.d/hyprlock creado"
fi
echo ""

# Aplicar cambios a ly (si existe)
if [ -f "$SCRIPT_DIR/ly_pam_new" ] && [ -f /etc/pam.d/ly ]; then
    echo "2. Aplicando cambios a /etc/pam.d/ly..."
    cp "$SCRIPT_DIR/ly_pam_new" /etc/pam.d/ly
    echo "   ✓ /etc/pam.d/ly actualizado"
    echo ""
fi

# Aplicar cambios a sudo
echo "3. Aplicando cambios a /etc/pam.d/sudo..."
cp "$SCRIPT_DIR/sudo_pam_new" /etc/pam.d/sudo
echo "   ✓ /etc/pam.d/sudo actualizado"
echo ""

# Aplicar cambios a hyprlock
echo "4. Aplicando cambios a /etc/pam.d/hyprlock..."
cp "$SCRIPT_DIR/hyprlock_pam_new" /etc/pam.d/hyprlock
echo "   ✓ /etc/pam.d/hyprlock actualizado"
echo ""

echo "=== Cambios aplicados exitosamente! ==="
echo ""
echo "Ahora puedes probar:"
if [ -f /etc/pam.d/ly ]; then
    echo "  • Login con ly: usa contraseña O huella (prioriza contraseña)"
fi
echo "  • sudo: usa contraseña O huella (prioriza contraseña, max 1 intento de huella)"
echo "  • hyprlock: usa contraseña O huella (prioriza contraseña, max 1 intento de huella)"
echo ""
echo "Si algo no funciona, puedes restaurar los backups:"
if [ -f /etc/pam.d/ly.backup.${BACKUP_DATE} ]; then
    echo "  sudo cp /etc/pam.d/ly.backup.${BACKUP_DATE} /etc/pam.d/ly"
fi
if [ -f /etc/pam.d/sudo.backup.${BACKUP_DATE} ]; then
    echo "  sudo cp /etc/pam.d/sudo.backup.${BACKUP_DATE} /etc/pam.d/sudo"
fi
if [ -f /etc/pam.d/hyprlock.backup.${BACKUP_DATE} ]; then
    echo "  sudo cp /etc/pam.d/hyprlock.backup.${BACKUP_DATE} /etc/pam.d/hyprlock"
fi

