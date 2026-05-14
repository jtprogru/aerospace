#!/usr/bin/env bash
# AeroSpace exec-on-workspace-change hook.
# AEROSPACE_FOCUSED_WORKSPACE is the workspace we just switched to.

case "$AEROSPACE_FOCUSED_WORKSPACE" in
    C)
        /Users/jtprogru/.config/aerospace/scripts/position-telegram-right.sh &
        ;;
esac
