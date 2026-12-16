# Vu / Hisense HiSmartTV A4 notes

Reported test device: Android TV 9, SDK 28, board xiaoyushan-vu. The original setup used reversible package disabling, a seven-column dock and the News screensaver. These are not a universal device profile.

- Follow the original device documentation and back up the actual TV before changes.
- Customize dock apps in launcher/app/src/main/res/values/config.xml.
- Use build-and-install-vu.ps1 with an explicit TV address.
- Use addons/news-screensaver/setup.ps1 -Off to restore the previous screensaver component. Record and restore the original idle timeout separately.
- To undo debloat, use restore-vu.ps1 with the original local list and recovery record. Verify Home and package state. Do not assume the stock launcher package is identical across firmware.
- Reset DNS or picture settings only to the values recorded before the change. Revoke notification access if you no longer use Now Playing.
