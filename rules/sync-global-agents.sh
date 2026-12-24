#!/bin/sh
set -eu

if [ "$#" -gt 1 ]; then
    printf 'Usage: sh %s [/path/to/AGENTS.md]\n' "$0" >&2
    exit 2
fi

source_input=${1-$(dirname "$0")/AGENTS.md}
case "$source_input" in
    /*) source_path=$source_input ;;
    *) source_path=$PWD/$source_input ;;
esac

if [ ! -f "$source_path" ]; then
    printf 'Source file not found: %s\n' "$source_path" >&2
    exit 1
fi

for directory in .claude .gemini .codex; do
    target_directory=$HOME/$directory
    target_path=$target_directory/AGENTS.md

    mkdir -p "$target_directory"
    if [ -d "$target_path" ]; then
        printf 'Expected a file, found a directory: %s\n' "$target_path" >&2
        exit 1
    fi

    cp -f "$source_path" "$target_path"
    printf 'Synced %s\n' "$target_path"
done
