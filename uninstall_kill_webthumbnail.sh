#!/bin/bash
# Removes the WebThumbnailExtension-killing LaunchAgent.
launchctl unload ~/Library/LaunchAgents/com.grant.killwebthumbnail.plist 2>/dev/null || true
rm -f ~/Library/LaunchAgents/com.grant.killwebthumbnail.plist
echo "Removed."
