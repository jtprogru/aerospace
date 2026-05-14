#!/usr/bin/env bash
# Place Telegram on the right half of the main display's visible area.
# Called by aerospace on-window-detected and on workspace-change → C.

sleep 0.2

/usr/bin/osascript <<'APPLESCRIPT'
tell application "Finder"
    set _bounds to bounds of window of desktop
end tell

set _x to item 1 of _bounds
set _y to item 2 of _bounds
set _w to (item 3 of _bounds) - _x
set _h to (item 4 of _bounds) - _y
set _halfW to _w / 2

tell application "System Events"
    if not (exists (process "Telegram")) then return
    tell process "Telegram"
        if (count of windows) is 0 then return
        try
            set position of window 1 to {_x + _halfW, _y}
            set size of window 1 to {_halfW, _h}
        end try
    end tell
end tell
APPLESCRIPT
