#!/usr/bin/env bash
# Download subtitles and descriptions only (no video) for a video or playlist.
# Run it on the machine that owns the browser profile. Cookies are read in place
# by yt-dlp on that machine and are never exported or sent anywhere else.
# With a profile, only YouTube URLs are accepted.
#   fetch-subtitles.sh <url> <out-dir> [--lang id] [--profile-email <address>]
set -euo pipefail
export PATH="$HOME/.local/bin:$HOME/.bun/bin:$PATH"

usage() { echo "usage: fetch-subtitles.sh <url> <out-dir> [--lang id] [--profile-email <address>]" >&2; exit 2; }
[ $# -ge 2 ] || usage
url=$1 out=$2 lang=id email=
shift 2
while [ $# -gt 0 ]; do
    case $1 in
        --lang) lang=${2:?}; shift 2 ;;
        --profile-email) email=${2:?}; shift 2 ;;
        *) usage ;;
    esac
done
url_pattern='^https://[A-Za-z0-9._~/?=&%:+-]+$'
[[ $url =~ $url_pattern ]] || { echo "url must be https and contain no quotes or spaces" >&2; exit 2; }
if [ -e "$out" ] && [ -n "$(ls -A -- "$out")" ]; then echo "output directory must be new or empty" >&2; exit 2; fi

cookies=()
if [ -n "$email" ]; then
    case $url in
        https://www.youtube.com/* | https://youtube.com/* | https://m.youtube.com/* | https://youtu.be/*) ;;
        *) echo "a browser profile is only allowed for YouTube URLs" >&2; exit 2 ;;
    esac
    profile=$(python3 -I -c '
import json, os, sys
with open(os.path.expanduser("~/.config/google-chrome/Local State")) as handle:
    cache = json.load(handle)["profile"]["info_cache"]
matches = [name for name, info in cache.items() if info.get("user_name") == sys.argv[1]]
if not matches:
    sys.exit("no Chrome profile is signed in with that address")
print(matches[0])
' "$email")
    cookies=(--cookies-from-browser "chrome:$profile" --use-extractors 'youtube.*')
fi

mkdir -p "$out"
uvx --from 'yt-dlp[default,secretstorage]==2026.12.12' yt-dlp \
    "${cookies[@]}" --js-runtimes bun \
    --skip-download --write-subs --write-auto-subs --sub-langs "$lang" --sub-format vtt \
    --write-description -o "$out/%(playlist_index|0)s-%(id)s" -- "$url" </dev/null
