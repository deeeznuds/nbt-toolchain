# nbt-toolchain

Cross-build toolchain for the BMW NBT head unit (QNX 6.5.0, x86). It lets you build programs and HMI plugins for the head unit on a Linux or Mac machine, without a QNX licence or a QNX machine.

**Keep this repository private.** It contains the QNX 6.5 SDK and libraries taken from a head unit. They belong to their owners and must not be published or passed on.

It is used by [nbt-next-carplay](https://github.com/deeeznuds/nbt-next-carplay) (the CarPlay daemon and HMI plugin) and by the other NBT projects of the owner.

## Content

| Path | What |
|---|---|
| `qcc.sh` | The compiler: a wrapper around `bin/qnx65-cc` (clang and lld with the QNX 6.5 headers, libraries and start-up files) |
| `bin/` | `qnx65-cc`, the compiler driver the wrapper calls |
| `sdk/` | QNX 6.5 SDK cut down to what the builds need: all headers, libc, libm, libusbdi, libsocket, libcpp-ne, start-up files |
| `ffmpeg/` | ffmpeg 6.1.2 built for the head unit: headers, `libavcodec.a`, `libavutil.a` |
| `wal/` | Head unit libraries for windows and graphics: `libwal_nvidia.so`, `libKD.so`, `libGLESv2_CM.so`, `libEGL.so` |
| `hmi-stubs/` | Link-time stubs of `libAppFramework.A.so` and `libCoreFramework.A.so` for HMI plugins |

## Requirements

Linux (or a Linux container on a Mac) with `python3`, `clang` and `ld.lld`.

## Use

Check this repository out next to the project that uses it, or point `NBT_TC` at it, and run that project's `build.sh`:

```
git clone <this repository> nbt-toolchain
git clone git@github.com:deeeznuds/nbt-next-carplay.git
cd nbt-next-carplay && ./build.sh all
```

Directly:

```
./qcc.sh -O2 -o hello hello.c
```

The compiler targets i486 and a 4-byte aligned stack, as QNX 6.5 does. Add `-msse2` for SSE code (the head unit's Atom processor has it). Libraries that exist only on the head unit are resolved at run time: link with `-Wl,--unresolved-symbols=ignore-in-shared-libs`.

## Changing the toolchain

A change in `sdk/`, `ffmpeg/`, `wal/` or `bin/` can break every project that uses it. After such a change rebuild each of those projects and check that the builds still succeed, then open a pull request. Never push to `main`.

## Adding a library to the SDK

The full SDK is not kept here. A library that a build needs and that is missing has to be copied from a full QNX 6.5 SDK into `sdk/qnx6/x86/lib` or `sdk/qnx6/x86/usr/lib`.
