#!/usr/bin/env bash
# revision-basica-linux.sh — Jose "STR" / STRRedTeam
# Revisión defensiva y de solo lectura para tu propio equipo Linux.
# No modifica archivos, no pide contraseñas y no se conecta a ningún servidor.
# Uso: bash revision-basica-linux.sh

set -u

echo "== Revisión básica de seguridad (solo lectura) =="
echo "Fecha: $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "Equipo: $(hostname 2>/dev/null || echo desconocido)"
echo "Usuario: $(id -un 2>/dev/null || echo desconocido)"
echo

echo "-- Sistema --"
if [ -r /etc/os-release ]; then
  grep -E '^(PRETTY_NAME|VERSION)=' /etc/os-release || true
fi
uname -srm 2>/dev/null || true
echo

echo "-- Espacio en disco (raíz y home) --"
df -h / "$HOME" 2>/dev/null || df -h
echo

echo "-- Permisos de tu carpeta personal --"
ls -ld "$HOME" 2>/dev/null || true
echo "Busca que otros usuarios no tengan escritura (la última w en drwxr-xr-x)."
echo

echo "-- Archivos sensibles comunes en tu home --"
for f in "$HOME/.ssh" "$HOME/.gnupg"; do
  if [ -e "$f" ]; then
    ls -ld "$f"
  else
    echo "No existe: $f"
  fi
done
echo "Esas carpetas deberían ser privadas (ideal: drwx------)."
echo

echo "-- Puertos en escucha (solo se listan, no se prueba nada) --"
if command -v ss >/dev/null 2>&1; then
  ss -tuln 2>/dev/null | head -n 30 || echo "No pude listar puertos con ss."
elif command -v netstat >/dev/null 2>&1; then
  netstat -tuln 2>/dev/null | head -n 30 || echo "No pude listar puertos con netstat."
else
  echo "ss/netstat no están instalados; se omite esta parte."
fi
echo

echo "-- Recordatorios --"
echo "1. Mantén el sistema actualizado."
echo "2. Activa MFA en correo y GitHub."
echo "3. Guarda códigos de recuperación fuera del teléfono."
echo "4. Nunca subas contraseñas, tokens ni diarios personales a un repo público."
echo
echo "Listo. Esto fue solo lectura: no cambié nada en tu equipo."
