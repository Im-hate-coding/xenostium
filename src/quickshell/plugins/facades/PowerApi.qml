import QtQuick
import Quickshell
import "../../"

QtObject {
    function run(script) {
        Quickshell.execDetached(["bash", (Quickshell.env("HOME") + "/.local/share/xenostium/src") + "/scripts/" + script]);
    }

    function lock() { run("lock.sh"); }
    function suspend() { run("system/suspend.sh"); }
    function reboot() { run("system/reboot.sh"); }
    function poweroff() { run("system/poweroff.sh"); }
    function logout() { run("system/exit.sh"); }
}
