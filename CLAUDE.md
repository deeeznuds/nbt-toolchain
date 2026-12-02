# Rules for Claude

Owner: Alisher. Talk to him in Russian. Documents and commit messages are in English.

- Plan first, then wait for "ок". Do exactly what was asked. Keep answers short.
- This repository must stay private: it contains the QNX SDK and head unit libraries.
- After any change in `sdk/`, `ffmpeg/`, `wal/` or `bin/`, rebuild every project that uses this toolchain and check that the builds still succeed.
- Changes go through a branch and a pull request. Never push to `main`.
