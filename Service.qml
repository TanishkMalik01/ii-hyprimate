import QtQuick
import Quickshell
import Quickshell.Io
import "HyprlandHyprimate.js" as HyprlandHyprimate

Scope {
    id: root
    required property var extension

    readonly property string scriptPath: root.extension.resolve("scripts/hyprimate/build-hyprimate-plugin.sh")
    readonly property string hyprimateConfigScript: HyprlandHyprimate.buildScript(root.extension.config)
    readonly property string hyprimateConfigFileContent: HyprlandHyprimate.buildConfigFileContent(root.extension.config)
    readonly property bool _configured: Boolean(root.extension.config?.enable)
        || Boolean(root.extension.config?.workspaceEnabled)

    property bool _wasConfigured: false
    property bool _updatePending: false
    // Both toggles off: only touch a plugin that ii itself loaded (enabled marker).
    property bool _needsMarker: false

    onHyprimateConfigScriptChanged: root.scheduleUpdate()

    function scheduleUpdate(afterReload = false): void {
        const configured = root._configured || root._wasConfigured;
        if (!configured && !afterReload)
            return;
        // A toggle-off still waiting in the timer keeps its unconditional write.
        root._needsMarker = !configured && (!root._updatePending || root._needsMarker);
        root._wasConfigured = root._configured;
        root._updatePending = true;
        if (!updateTimer.running && !updateProcess.running)
            updateTimer.start();
    }

    Connections {
        target: root.extension
        function onHyprlandReloaded() {
            // A reload resets the plugin to its own defaults (window effects on), so this
            // runs with both toggles off too. No Hyprland config file needs a hook for it.
            root.scheduleUpdate(true);
        }
    }

    Component.onCompleted: {
        // Persist current settings immediately so autoload / Build & activate read fresh config.lua.
        root.scheduleUpdate(true);
        autoloadProcess.running = true;
    }

    Process {
        id: autoloadProcess
        command: ["bash", root.scriptPath, "--autoload"]
        stdout: StdioCollector { id: autoloadOutput }
        stderr: StdioCollector { id: autoloadError }
        onExited: (exitCode, exitStatus) => {
            if (exitCode !== 0) {
                const detail = (autoloadError.text || autoloadOutput.text).trim();
                console.warn("[Hyprimate] Autoload exited with code " + exitCode + (detail ? ": " + detail : ""));
            }
            // Re-apply after plugin load settles in case autoload loaded the .so asynchronously.
            root.scheduleUpdate(true);
        }
    }

    Timer {
        id: updateTimer
        interval: 50
        repeat: false
        onTriggered: {
            if (!root._updatePending || updateProcess.running)
                return;
            const script = root.hyprimateConfigScript;
            const fileContent = root.hyprimateConfigFileContent;
            const markerMode = root._needsMarker ? "marker" : "";
            root._updatePending = false;
            updateProcess.command = [
                "bash", "-c",
                "r=\"${XDG_DATA_HOME:-$HOME/.local/share}\"; [ \"$3\" != marker ] || [ -f \"$r/ii/hyprimate/enabled\" ] || exit 0; d=\"$r/hyprimate\"; mkdir -p \"$d\" && tmp=$(mktemp \"$d/.config.lua.XXXXXX\") && printf '%s' \"$2\" > \"$tmp\" && mv \"$tmp\" \"$d/config.lua\" && exec hyprctl eval \"$1\"",
                "ii-hyprimate", script, fileContent, markerMode
            ];
            updateProcess.running = true;
        }
    }

    Process {
        id: updateProcess
        stdout: StdioCollector { id: updateOutput }
        stderr: StdioCollector { id: updateError }
        onRunningChanged: {
            if (!running && root._updatePending)
                updateTimer.start();
        }
        onExited: (exitCode, exitStatus) => {
            if (exitCode !== 0)
                console.warn("[Hyprimate] Could not apply settings (exit " + exitCode + "): "
                    + (updateError.text || updateOutput.text).trim());
        }
    }
}
