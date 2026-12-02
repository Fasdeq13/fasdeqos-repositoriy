#!/bin/sh
set -e

OW='/usr/share/applications/*,/usr/share/icons/*,/etc/grub.d/*,/etc/ostree*'
PB=/System/pkg-backend
[ -x "$PB" ] || PB=pacman

if [ "$(id -u)" -eq 0 ]; then
    exec "$PB" -Syu --overwrite "$OW" "$@"
else
    exec doas "$PB" -Syu --overwrite "$OW" "$@"
fi
