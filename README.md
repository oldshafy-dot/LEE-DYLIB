# LEE-DYLIB

Theos-based iOS dynamic library for an app you own/control.

## Behavior

When the host app becomes active for the first time, the library opens:

https://t.me/+oM_WXvmVFX4zMmY1

The URL is defined in `Tweak.xm` as `kTelegramURLString`.

## Build

Install Theos and run:

```sh
make package FINALPACKAGE=1
```

The resulting package is created under `packages/`.
