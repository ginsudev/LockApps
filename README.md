# LockApps

Your favourite apps, one swipe away on the lock screen, for iOS 15 and later.

<p>
  <img src="Screenshots/apps.png" width="240" alt="Favourite apps in a grid on the lock screen">
  <img src="Screenshots/lockscreen.png" width="240" alt="A grid icon in place of the camera button on the lock screen">
  <img src="Screenshots/settings.png" width="240" alt="LockApps' settings">
</p>

## Features

- **Swipe left for your apps.** They open straight from the lock screen, after your passcode if you have one.
- **A button for your apps.** On iOS 15 to 17, the camera button becomes a grid icon that opens them. From iOS 18, add the LockApps button to the lock screen, Control Center or the Action Button.
- **The camera is still there.** Tap Open Camera, or swipe left once more. It doesn't start until you do.
- **Layout.** Choose the number of apps in each row and how far down the grid starts.

Settings from version 1 are kept.

## Dependencies

- [Comet](https://github.com/ginsudev/Comet) 2.0.1 or later
- GSCore 2.0.4 or later
- PreferenceLoader
- [ActionSupport](https://github.com/ginsudev/ActionSupport) 1.0 or later, from iOS 18

## Building

You'll need [Theos](https://theos.dev), a recent Xcode, the iOS 26.5 SDK in `$THEOS/sdks`, `ldid` and [Shook](https://github.com/ginsudev/Shook), with Comet and GSCore in `$THEOS/lib`.

```bash
make package              # Rootful
make package ROOTLESS=1   # Rootless
```

`./release.sh` builds both for release.

## License

MIT. See [LICENSE](LICENSE).
