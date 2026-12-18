#!/bin/sh
set -e

# Refuse to ship an installer that can't start, e.g. after a soname bump
# (kpmcore) before calamares was rebuilt against it. The partition module links
# kpmcore itself, so check the modules as well as the binary and its libraries.
broken=$(ldd /usr/bin/calamares /usr/lib/libcalamares*.so* /usr/lib/calamares/modules/*/*.so 2>&1 | grep 'not found' || true)
if [ -n "$broken" ]; then
    echo "calamares has unresolved libraries, rebuild it first:" >&2
    echo "$broken" >&2
    exit 1
fi

systemctl enable calamares-cage.service
