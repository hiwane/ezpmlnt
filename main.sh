#!/bin/sh

set -e

HERE=$(dirname "$(command -v "$0")")

find . -type f \( -name '*.ctp' -o -name '*.php' \) -exec "${HERE}/html5.sh" {} +
find . -type f \( -name '*.ctp' -o -name '*.php' \) -exec "${HERE}/hreftgt.sh" {} +
