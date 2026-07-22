#!/bin/sh
set -eu

export PATH=/system/bin:/usr/local/bin:/bin:/sbin:/usr/bin:/usr/sbin
PROJECT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$PROJECT_DIR"

echo "[1/5] Instalando dependencias..."
apk add --no-cache build-base fltk-dev wget

echo "[2/5] Compilando IPTV Center..."
make clean all

echo "[3/5] Instalando programa y lanzadores..."
install -m 755 iptvcenter /usr/local/bin/iptvcenter
install -m 755 scripts/iptv-play /usr/local/bin/iptv-play
install -m 755 scripts/run-iptvcenter /usr/local/bin/run-iptvcenter

echo "[4/5] Instalando icono y accesos..."
mkdir -p /usr/share/pixmaps /usr/share/applications /root/Desktop /root/.icewm
install -m 644 assets/iptvcenter.svg /usr/share/pixmaps/iptvcenter.svg
install -m 644 desktop/iptvcenter.desktop /usr/share/applications/iptvcenter.desktop
install -m 755 desktop/iptvcenter.desktop /root/Desktop/iptvcenter.desktop

MENU_LINE='prog "IPTV Center" /usr/share/pixmaps/iptvcenter.svg /usr/local/bin/run-iptvcenter'
grep -q '/usr/local/bin/run-iptvcenter' /root/.icewm/menu 2>/dev/null || echo "$MENU_LINE" >> /root/.icewm/menu
grep -q '/usr/local/bin/run-iptvcenter' /root/.icewm/toolbar 2>/dev/null || echo "$MENU_LINE" >> /root/.icewm/toolbar

echo "[5/5] Instalación terminada."
echo "Reiniciá IceWM o ejecutá: DISPLAY=:0 icewm --restart"
