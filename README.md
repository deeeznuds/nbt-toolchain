# nbt-toolchain

Кросс-сборка под голову BMW NBT (QNX 6.5.0, x86) для проекта `nbt-next-carplay`.
Репозиторий приватный: внутри QNX SDK и библиотеки с головы.

## Состав

| Путь | Что это |
|---|---|
| `qcc.sh` | Компилятор: обёртка над `bin/qnx65-cc` (clang + lld с заголовками и библиотеками QNX 6.5) |
| `sdk/` | QNX 6.5 SDK, урезанный: все заголовки, libc, libm, libusbdi, libsocket, libcpp-ne, стартовые файлы |
| `ffmpeg/` | ffmpeg 6.1.2 для головы: заголовки, `libavcodec.a`, `libavutil.a` |
| `wal/` | Библиотеки головы для окна и графики: `libwal_nvidia.so`, `libKD.so`, `libGLESv2_CM.so`, `libEGL.so` |
| `hmi-stubs/` | Заглушки `libAppFramework.A.so` и `libCoreFramework.A.so` для линковки плагина |

## Требования

Linux, `python3`, `clang`, `ld.lld`.

## Использование

Положить рядом с `nbt-next-carplay` или задать путь в `NBT_TC`, затем собирать из того репозитория:

```
./build.sh daemon
```

Напрямую:

```
./qcc.sh -O2 -o hello hello.c
```
