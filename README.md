# nbt-toolchain

Cross-build toolchain for the BMW NBT head unit (QNX 6.5.0, x86). Keep this repository private: it contains the QNX SDK and libraries taken from the head unit.

## Content

| Path | What |
|---|---|
| `qcc.sh` | The compiler: a wrapper around `bin/qnx65-cc` (clang and lld with the QNX 6.5 headers, libraries and start-up files) |
| `sdk/` | QNX 6.5 SDK cut down to what the builds need: all headers, libc, libm, libusbdi, libsocket, libcpp-ne, start-up files |
| `ffmpeg/` | ffmpeg 6.1.2 built for the head unit: headers, `libavcodec.a`, `libavutil.a` |
| `wal/` | Head unit libraries for windows and graphics: `libwal_nvidia.so`, `libKD.so`, `libGLESv2_CM.so`, `libEGL.so` |
| `hmi-stubs/` | Link-time stubs of `libAppFramework.A.so` and `libCoreFramework.A.so` for HMI plugins |

## Requirements

Linux with `python3`, `clang` and `ld.lld`.

## Use

Check this repository out next to the project that uses it, or point `NBT_TC` at it, and run that project's `build.sh`.

Directly:

```
./qcc.sh -O2 -o hello hello.c
```

The compiler targets i486 and a 4-byte aligned stack, as QNX 6.5 does. Add `-msse2` for SSE code.

## Adding a library to the SDK

The full SDK is not kept here. A library that a build needs and that is missing has to be copied from a full QNX 6.5 SDK into `sdk/qnx6/x86/lib` or `sdk/qnx6/x86/usr/lib`.
