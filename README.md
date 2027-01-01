# CMF Phone 2 Pro debloat

Small ADB scripts to remove lock screen ads and unwanted apps without root.

Written for the CMF Phone 2 Pro (A001) on Android 16. Other phones may differ.

## Requirements

- `adb` (Arch/CachyOS: `sudo pacman -S android-tools`)
- USB debugging turned on

## Use

```sh
chmod +x debloat.sh restore.sh
./debloat.sh
```

Read the package list in `debloat.sh` first.

## Undo

```sh
./restore.sh
```

This restores preinstalled apps only. Apps you downloaded yourself must be reinstalled from the store.

## Warning

Use at your own risk and back up your data first. System updates may bring apps back.
Turn USB debugging off when you finish.
## Why
I wanted my CMF Phone 2 Pro without lock screen ads or apps I don't use.

## License
MIT. See the LICENSE file.
