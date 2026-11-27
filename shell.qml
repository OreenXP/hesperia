// Hesperia — a from-scratch desktop shell for Hyprland built on Quickshell.
// Run with: qs -p ~/Projects/hesperia
// Or link it as a config: ./install.sh && qs -c hesperia

import Quickshell
import Quickshell.Hyprland
import QtQuick

import "utils"
import "modules/bar"
import "modules/launcher"
import "modules/osd"
import "modules/notifications"

ShellRoot {
    id: root

    // Bundled Google Sans Flex (SIL OFL), the same family Caelestia uses.
    FontLoader {
        source: Quickshell.shellPath("assets/google-sans-flex/GoogleSansFlex-VariableFont_GRAD,ROND,opsz,slnt,wdth,wght.ttf")
    }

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
