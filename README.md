# Hesperia

Shell de escritorio propia para **Hyprland**, escrita desde cero con
[Quickshell](https://quickshell.org) y QML. Inspirada en el concepto de
Caelestia (barra + launcher + OSD + notificaciones + media), pero con código y
estética propios.

> **Hesperia** es el nombre griego del oeste y del lucero del atardecer: el
> momento en que el cielo se vuelve azul y aparece la primera estrella. Un buen
> nombre para una shell que vive en la barra superior.

## Qué incluye

- **Barra** pegada al borde superior, cuadrada y a todo el ancho, con
  workspaces como puntos animados, reloj centrado e iconos de usuario, Wi-Fi,
  Bluetooth y batería.
- **Wi-Fi y Bluetooth** con menús al pasar el mouse: conectar, desconectar y
  emparejar dispositivos.
- **Batería** estilo macOS con el porcentaje dentro del icono.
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
- NetworkManager para el menú Wi-Fi y BlueZ para el de Bluetooth.
- UPower para el icono de batería.
- Una fuente monoespaciada (por defecto `monospace`) y una Nerd Font
  (`JetBrainsMono Nerd Font`) para los iconos de estado.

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
    "height": 36,
    "showWorkspaces": true,
    "showClock": true
  },
  "workspaces": {
    "shown": 5,
    "showUnoccupied": true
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
│   ├── WorkspaceDot.qml
│   ├── Clock.qml
│   ├── UserIcon.qml
│   ├── WifiMenu.qml
│   ├── BluetoothMenu.qml
│   ├── BatteryIcon.qml
│   ├── Toggle.qml
│   ├── HoverPopup.qml
│   ├── SignalBars.qml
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

GPL-3.0. Ver `LICENSE`.
