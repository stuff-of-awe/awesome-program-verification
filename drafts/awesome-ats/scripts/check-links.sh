#!/bin/sh
# Live link check for README.adoc. Needs network.
# Exit 0: all links ok. 1: some broken. 2: nothing could be checked.
# Non-GitHub URLs must return 200 after redirects. GitHub URLs are checked with
# `git ls-remote` on the repository, because github.com pages may be proxied/blocked.
set -u
readme="$(dirname "$0")/../README.adoc"
urls=$(grep -oE 'https?://[^][[:space:]]+\[' "$readme" | sed 's/\[$//' | sort -u)
[ -n "$urls" ] || { echo "no links found" >&2; exit 2; }
bad=0; n=0
for u in $urls; do
  n=$((n+1))
  case "$u" in
    https://github.com/*)
      repo=$(printf '%s' "$u" | cut -d/ -f4,5)
      if GIT_TERMINAL_PROMPT=0 git ls-remote "https://github.com/$repo" HEAD 2>/dev/null | grep -q .; then
        echo "ok   ls-remote $u"; else echo "FAIL ls-remote $u"; bad=1; fi ;;
    *)
      code=$(curl -sS -L -m 40 -o /dev/null -w '%{http_code}' "$u" 2>/dev/null || echo 000)
      if [ "$code" = 200 ]; then echo "ok   $code $u"; else echo "FAIL $code $u"; bad=1; fi ;;
  esac
done
echo "checked $n links"
exit $bad
