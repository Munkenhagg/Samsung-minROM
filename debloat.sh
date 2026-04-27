#!/bin/env bash

displayhelp() {
    printf "Samsung MinROM debloat.sh: usage:"
    printf "debloat.sh MODE LEVEL [ --undo ] [ --removedata | -r ]"
    printf "MODE: [adb, root, adbwroot] specifies the debloat mode. recommended is adb-with-root(adbwroot) or adb. root and adbwroot requires a rooted device"
    printf "LIST: [max, heavy, medium, light] speciies which list to use. "    
    printf "--undo: reinstall uninstalled apps - CANNOT UNDO -r"
    printf "--removedata, -r: also permanetly deletes app data for all apps"
}

case "$1" in
    "adb") MODE="adb" ;;
    "root") MODE="root" ;;
    "adbwroot") MODE="adbwroot" ;;
    "--help") displayhelp; exit ;;
esac

case "$2" in
    "max") list="max.txt" ;;
    "heavy") list="heavy.txt" ;;
    "medium") list="medium.txt" ;;
    "light") list="light.txt" ;;
    *) printf "unknown list: $2"
esac
list="lists/$list.txt"

debloat_adb_r() {
    for p in $(cat "$list"); do
        adb shell pm uninstall --user 0 $p
    done
}
debloat_adb() {
    for p in $(cat "$list"); do
        adb shell pm uninstall -k --user 0 $p
    done
}
debloat_root_r() {
    for p in $(cat "$list"); do
        su -c pm uninstall --user 0 $p
    done
}
debloat_root() {
    for p in $(cat "$list"); do
        su -c pm uninstall -k --user 0 $p
    done
}
debloat_adbwroot_r() {
    for p in $(cat "$list"); do
        adb shell su -c pm uninstall --user 0 $p
    done
}
debloat_adbwroot() {
    for p in $(cat "$list"); do
        adb shell su -c pm uninstall -k --user 0 $p
    done
}

# re

rebloat_adb() {
    for p in $(cat "$list"); do
        adb shell pm install-existing $p
    done
}
rebloat_root() {
    for p in $(cat "$list"); do
        su -c pm install-existing $p
    done
}
rebloat_adbwroot() {
    for p in $(cat "$list"); do
        adb shell su -c pm install-existing $p
    done
}

for arg in "$@"; do
    [ "$arg" = "--undo" ] && undo="true"
    [ "$arg" = "-r" ] || [ "$arg" = "--removedata" ] && remove="true"
done

case "$MODE" in
    "adb")
        [ "$undo" = "true" ] && rebloat_adb
        if [ ! "$undo" = "true" ]; then
            if [ "$remove" = "true" ]; then
                debloat_adb_r
            else
                debloat_adb
            fi
        fi
    ;;
    "root")
        [ "$undo" = "true "] && rebloat_root
        if [ ! "$undo" = "true" ]; then
            if [ "$remove" = "true" ]; then
                debloat_root_r
            else
                debloat_root
            fi
        fi
    ;;
    "adbwroot")
        [ "$undo" = "true" ] && rebloat_adbwroot
        if [ ! "$undo" = "true" ]; then
            if [ "$remove" = "true" ]; then
                debloat_adbwroot_r
            else
                debloat_adbwroot
            fi
        fi
    ;;
esac
