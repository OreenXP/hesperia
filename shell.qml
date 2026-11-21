// Hesperia — a from-scratch desktop shell for Hyprland built on Quickshell.
// Run with: qs -p ~/Projects/hesperia
// Or link it as a config: ./install.sh && qs -c hesperia

import Quickshell
import Quickshell.Hyprland

import "utils"
import "modules/bar"
import "modules/launcher"
import "modules/osd"
import "modules/notifications"

ShellRoot {
    id: root

    // One bar per connected screen.
    Variants {
        model: Quickshell.screens
        delegate: Bar {
        }
    }

    Launcher {}
    Osd {}
    Notifications {}
}
