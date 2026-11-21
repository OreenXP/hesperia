# Hesperia

Shell de escritorio propia para **Hyprland**, escrita desde cero con
[Quickshell](https://quickshell.org) y QML. Inspirada en el concepto de
Caelestia (barra + launcher + OSD + notificaciones + media), pero con código y
estética propios.

> **Hesperia** es el nombre griego del oeste y del lucero del atardecer: el
> momento en que el cielo se vuelve azul y aparece la primera estrella. Un buen
> nombre para una shell que vive en la barra superior.

## Qué incluye

- **Barra** flotante por monitor con workspaces, ventana activa, media, reloj y
  bandeja del sistema.
- **Launcher** de aplicaciones con búsqueda, navegación con teclado y Enter.
- **OSD** de volumen (PipeWire) que aparece al cambiar el volumen.
- **Notificaciones** de escritorio propias con auto-cierre.
- **Tema centralizado** en `utils/Theme.qml`.
- **Configuración en caliente** desde `config.json` (sin reiniciar).

## Requisitos

- Arch Linux (probado) o cualquier distro con Quickshell.
- `quickshell` (paquete `quickshell-git` en AUR).
- `hyprland`.
- Qt 6 (`qt6-declarative`).
- PipeWire + WirePlumber para el OSD de audio.
- Una fuente monoespaciada (por defecto `monospace`).

## Ejecutar en desarrollo

```sh
qs -p ~/Projects/hesperia
```

Quickshell recarga los `.qml` automáticamente al guardar, así que puedes iterar
sin reiniciar Hyprland.

## Instalar como configuración de Quickshell

```sh
cd ~/Projects/hesperia
./install.sh
qs -c hesperia -d
```

`install.sh` crea un enlace simbólico en
`~/.config/quickshell/hesperia`, de modo que los cambios del repo se aplican
directamente.

## Atajos en Hyprland

Añade esto a tu `hyprland.conf` (o el equivalente en tu config Lua):

```ini
# Arrancar la shell con la sesión
exec-once = qs -c hesperia -d

# Launcher
bind = SUPER, Space, exec, qs ipc call launcher toggle

# OSD de volumen (opcional: usa tus propias teclas de volumen)
bind = SUPER, V, exec, qs ipc call osd showOsd
bind = , XF86AudioRaiseVolume, exec, qs ipc call osd volumeUp
bind = , XF86AudioLowerVolume, exec, qs ipc call osd volumeDown
bind = , XF86AudioMute, exec, qs ipc call osd mute
```

Si usas la configuración Lua de Hyprland:

```lua
hl.on("hyprland.start", function()
  hl.exec_cmd("qs -c hesperia -d")
end)

hl.bind("SUPER + Space", hl.dsp.exec_cmd("qs ipc call launcher toggle"))
```

## Configuración

Edita `config.json`:

```json
{
  "bar": {
    "position": "top",
    "height": 36,
    "showWorkspaces": true,
    "showActiveWindow": true,
    "showMedia": true,
    "showClock": true,
    "showTray": true
  },
  "launcher": {
    "width": 560,
    "maxResults": 8
  },
  "osd": {
    "timeout": 1500
  },
  "notifications": {
    "timeout": 6000
  }
}
```

Los cambios se aplican en caliente. Si el archivo falta, se usan los valores por
defecto.

## Estructura

```
hesperia/
├── shell.qml                     # entrypoint
├── config.json                   # configuración en caliente
├── utils/
│   ├── Theme.qml                 # colores, tipografía, geometría
│   └── Config.qml                # lectura de config.json
├── components/                   # widgets reutilizables
│   ├── WorkspacePill.qml
│   ├── Clock.qml
│   ├── ActiveWindow.qml
│   ├── SystemTray.qml
│   ├── MediaIndicator.qml
│   ├── LauncherItem.qml
│   └── NotificationCard.qml
└── modules/
    ├── bar/Bar.qml
    ├── bar/Workspaces.qml
    ├── launcher/Launcher.qml
    ├── osd/Osd.qml
    └── notifications/Notifications.qml
```

## Roadmap

- [ ] Dashboard de medios con portada y controles completos.
- [ ] Centro de notificaciones con historial.
- [ ] Extracción de colores del wallpaper (Material You).
- [ ] OSD de brillo.
- [ ] Historial de portapapeles.
- [ ] Lockscreen.
- [ ] Animaciones de apertura/cierre de popups.
- [ ] Empaquetado (PKGBUILD / flake).

## Licencia

MIT. Ver `LICENSE`.
