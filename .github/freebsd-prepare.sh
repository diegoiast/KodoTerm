#!/bin/sh
# Prepares the FreeBSD VM for the build-freebsd job in
# .github/workflows/build.yml. Runs inside the VM (FreeBSD sh) via:
#
#   prepare: |
#     sh .github/freebsd-prepare.sh
#
# This file is also the cache key for cache-after-prepare in that
# workflow (hashFiles on this path): editing it discards the cached
# prepared VM image and re-runs this script on the next run. To force
# a refresh without changing packages (e.g. to pick up a newer
# qt6-base from the quarterly pkg repo), touch this file's contents.
#
# qt6-base brings the X11/xcb/xkbcommon headers the examples need
# (find_package(X11 REQUIRED) in examples/CMakeLists.txt) as its own
# dependencies.
set -eu

pkg update
pkg install -y cmake ninja git pkgconf qt6-base
