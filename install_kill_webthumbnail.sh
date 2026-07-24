#!/bin/bash
# Installs a background LaunchAgent that kills WebThumbnailExtension
# whenever it appears, checking every 3 seconds.
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p ~/Library/LaunchAgents
cp "$DIR/com.grant.killwebthumbnail.plist" ~/Library/LaunchAgents/
launchctl unload ~/Library/LaunchAgents/com.grant.killwebthumbnail.plist 2>/dev/null || true
launchctl load -w ~/Library/LaunchAgents/com.grant.killwebthumbnail.plist
echo "Installed. It will now run at every login and silently kill WebThumbnailExtension whenever it launches."
echo "Log (if anything gets killed): /tmp/killwebthumbnail.log"
