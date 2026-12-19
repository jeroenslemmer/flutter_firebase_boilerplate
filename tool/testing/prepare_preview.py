"""Prepare the isolated Firebase Hosting test channel after flutter build web."""
import json
from datetime import datetime
import re
from pathlib import Path

root = Path(__file__).resolve().parents[2]
preview = root / "build/preview"
web = preview / "web"
info = json.loads((preview / "build-info.json").read_text())
commit = info.get("APP_BUILD_COMMIT", "")
stamp = info["APP_BUILD_DATE"]
bundle = (web / "main.dart.js").read_bytes()
if (info["APP_BUILD_KIND"] not in ("development", "acceptance")
        or not re.fullmatch(r"[a-f0-9]{40}", commit)
        or stamp.encode() not in bundle or commit.encode() not in bundle):
    raise SystemExit("Rebuild the test website before preparing the preview.")
# Different builds from the same commit can have different test configurations.
instant = datetime.fromisoformat(stamp.replace("Z", "+00:00"))
timestamp = instant.strftime("%Y%m%d%H%M%S%f")
build_id = f"{commit[:12]}-{timestamp}"
html = (root / "build/preview/web/index.html").read_text()
marker = '<script src="flutter_bootstrap.js" async></script>'
if marker not in html:
    raise SystemExit("Expected a fresh Flutter web build.")
script = Path(__file__).with_name("preview_update.js").read_text()
entry = f'<script data-build="{build_id}">{script}</script>\n  '
html = html.replace(marker, entry + marker.replace('.js"', f'.js?v={build_id}"'))
(web / "index.html").write_text(html)
# Older installed previews only understand a numeric revision.
(web / "preview-version.json").write_text(json.dumps({
    "build": build_id, "revision": f"{timestamp[:8]}.{timestamp[8:]}"
}))
hosting = json.loads((root / "firebase.json").read_text())["hosting"]
hosting["public"] = "web"
hosting["headers"] = [
    {"source": pattern, "headers": [{"key": "Cache-Control", "value": "no-store"}]}
    for pattern in ["/", "/home", "/login", "/register", "/auth/action", "/verify-email",
                    "/index.html", "/flutter_bootstrap.js", "/flutter_service_worker.js",
                    "/main.dart.js", "/manifest.json", "/preview-version.json", "/version.json"]
]
(preview / "firebase.json").write_text(json.dumps({"hosting": hosting}, indent=2))
