#!/bin/sh
set -eu
export PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin

rm -f /usr/local/bin/iptvcenter /usr/local/bin/iptv-play /usr/local/bin/run-iptvcenter
rm -f /usr/share/pixmaps/iptvcenter.svg
rm -f /usr/share/applications/iptvcenter.desktop /root/Desktop/iptvcenter.desktop

if [ -f /root/.icewm/menu ]; then
  sed -i '\|/usr/local/bin/run-iptvcenter|d' /root/.icewm/menu
fi
if [ -f /root/.icewm/toolbar ]; then
  sed -i '\|/usr/local/bin/run-iptvcenter|d' /root/.icewm/toolbar
fi

echo "IPTV Center fue desinstalado. Las dependencias de compilación se conservaron."
