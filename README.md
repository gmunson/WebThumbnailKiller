# WebThumbnailKiller
Kills WebThumbnailExtension Web Content whenever it launches

There is a bug between Microsoft and Apple that makes my M1 Mac constantly run many instances of the "WebThumbnailExtension Web Content" process.
It was fixed in some updates in mid-2025, but has come roaring back in July, 2026.

Claude solved my problem by making a LaunchAgent: a tiny script that macOS keeps running quietly in the background, checking every few seconds and instantly killing WebThumbnailExtension if it appears.
This package contains 3 files:
1.  The Script
2.  The Installer
3.  The Uninstaller

To install: open Terminal, cd to the folder these downloaded to, then run:

chmod +x install_kill_webthumbnail.sh
./install_kill_webthumbnail.sh

That loads a LaunchAgent that runs at every login, checks every 3 seconds, and kills WebThumbnailExtension the instant it shows up — no visible app, negligible CPU cost from the checks themselves.

To remove it later: chmod +x uninstall_kill_webthumbnail.sh && ./uninstall_kill_webthumbnail.sh.

I hope it can help someone else that's as frustrated as me.
