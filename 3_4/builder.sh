#!/bin/sh
set -eu
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 owner/repo dockerhubuser/image" >&2
    exit 2
fi
valid_pair() {
    case "$1" in
        *[!A-Za-z0-9._/-]*|*/*/*|[-./]*|*/[-.]*|*/|'') return 1 ;;
        */*) return 0 ;;
        *) return 1 ;;
    esac
}
valid_pair "$1" && valid_pair "$2" || { echo "Expected two owner/name pairs" >&2; exit 2; }
: "${DOCKER_USER:?Set DOCKER_USER}"
: "${DOCKER_PWD:?Set DOCKER_PWD}"
work=$(mktemp -d)
export DOCKER_CONFIG="$work/config"
mkdir -p "$DOCKER_CONFIG"
trap 'rm -rf "$work"' EXIT
git clone --depth 1 "https://github.com/$1.git" "$work/repo"
docker build -t "$2" "$work/repo"
printf '%s\n' "$DOCKER_PWD" | docker login --username "$DOCKER_USER" --password-stdin
unset DOCKER_PWD
docker push "$2"
