#!/bin/sh
set -eu

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <memory-repository> <destination.zip>" >&2
    exit 2
fi

repository=$1
destination_dir=$(cd "$(dirname "$2")" && pwd -P)
destination="$destination_dir/$(basename "$2")"

temporary=$(mktemp "${TMPDIR:-/tmp}/remote-personal-memory-system.XXXXXX")
trap 'rm -f "$temporary"' EXIT
trap 'exit 1' HUP INT TERM

git -C "$repository" archive --format=zip -o "$temporary" main memory always.md
mv -f "$temporary" "$destination"
