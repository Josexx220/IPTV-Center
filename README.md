# IPTV Center

Reproductor IPTV liviano en FLTK diseñado para tablets Android antiguas que
ejecutan Alpine Linux dentro de un chroot. Fue desarrollado y probado en una
Overtech TAB-OV721 con Android 4.4, Alpine Linux ARMv7, XSDL e IceWM.

## Funciones

- Carga listas M3U desde una URL o un archivo local.
- Buscador de canales.
- Interfaz táctil liviana basada en FLTK.
- Reproducción mediante VLC instalado en Android.
- Integración automática con el menú, panel y escritorio de IceWM.
- Instalación y desinstalación automatizadas.

## Instalación automática en Alpine

Copiar la carpeta a `/root/IPTV-Center`, entrar al chroot y ejecutar:

```sh
cd /root/IPTV-Center
chmod 755 install.sh uninstall.sh scripts/*
./install.sh
```

El instalador descarga las dependencias necesarias, compila el programa y
agrega automáticamente el icono del escritorio, la entrada del menú de IceWM
y el botón del panel.

Para abrirlo sin reiniciar la tablet:

```sh
DISPLAY=:0 icewm --restart
```

## Desinstalación

```sh
cd /root/IPTV-Center
./uninstall.sh
```

La lista de prueba ya configurada es:
`https://iptv-org.github.io/iptv/languages/spa.m3u`

Si VLC no abre un canal, consultar `/tmp/iptv-play.log`. Algunos enlaces de
listas públicas pueden estar caídos; eso no implica que el programa falle.

## Requisitos

- Alpine Linux ARMv7 dentro de un chroot con acceso a `/system` de Android.
- IceWM y un servidor X como XSDL.
- VLC para Android (`org.videolan.vlc`).
- Conexión a Internet durante la instalación.

## Licencia

MIT.
