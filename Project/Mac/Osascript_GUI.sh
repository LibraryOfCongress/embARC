#!/bin/bash

# Update the skeleton with ./regenerate-skel.sh for any changes to this file

osascript_function () {
    echo '
        tell application "Finder"
            tell disk "embARC"
                open
                set current view of container window to icon view
                set toolbar visible of container window to false
                set the bounds of container window to {400, 100, 950, 600}
                set viewOptions to the icon view options of container window
                set arrangement of viewOptions to not arranged
                set icon size of viewOptions to 72
                set position of item "embARC.app" of container window to {125, 175}
                set position of item "Applications" of container window to {275, 200}
                close
            end tell
        end tell
    ' | osascript
}