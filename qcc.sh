#!/bin/sh
TC="$(cd "$(dirname "$0")" && pwd)"
export QNX65_SDK="$TC/sdk"
exec python3 -I "$TC/bin/qnx65-cc" "$@"
