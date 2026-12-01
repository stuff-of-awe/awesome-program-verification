"""Live link check for README.adoc. Needs network. Usage: python3 scripts/check_links.py

Non-GitHub URLs must return 200 after redirects. GitHub repository URLs are
checked with `git ls-remote`, because github.com pages may be blocked by a proxy.
"""

from pathlib import Path
import os
import re
import subprocess
import sys
import urllib.request

README = Path(__file__).resolve().parents[1] / "README.adoc"
urls = sorted(set(re.findall(r"(https?://[^\[\s]+)\[", README.read_text(encoding="utf-8"))))
bad = 0
for url in urls:
    m = re.match(r"https://github\.com/([^/]+/[^/#]+)", url)
    if m:
        r = subprocess.run(
            ["git", "ls-remote", f"https://github.com/{m.group(1)}", "HEAD"],
            capture_output=True, env={**os.environ, "GIT_TERMINAL_PROMPT": "0"},
        )
        ok, note = r.returncode == 0 and bool(r.stdout), "ls-remote"
    else:
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "link-check"})
            with urllib.request.urlopen(req, timeout=40) as resp:
                ok, note = resp.status == 200, str(resp.status)
        except Exception as exc:  # noqa: BLE001
            ok, note = False, repr(exc)
    bad += not ok
    print(("ok   " if ok else "FAIL ") + note + " " + url)
sys.exit(1 if bad else 0)
