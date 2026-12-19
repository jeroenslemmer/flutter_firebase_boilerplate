"""Prepare the isolated Firebase Hosting test channel after flutter build web."""
import json
import re
from pathlib import Path

root = Path(__file__).resolve().parents[2]
preview = root / "build/preview"
web = preview / "web"
revision = re.search(r"const testRevision = '(\d+\.\d+)';",
                     (root / "lib/core/test_revision.dart").read_text())[1]
if revision.encode() not in (web / "main.dart.js").read_bytes():
    raise SystemExit("Rebuild the test website before preparing the preview.")
html = (root / "build/preview/web/index.html").read_text()
marker = '<script src="flutter_bootstrap.js" async></script>'
if marker not in html:
    raise SystemExit("Expected a fresh Flutter web build.")
script = Path(__file__).with_name("preview_update.js").read_text()
entry = f'<script data-revision="{revision}">{script}</script>\n  '
html = html.replace(marker, entry + marker.replace('.js"', f'.js?v={revision}"'))
(web / "index.html").write_text(html)
(web / "preview-version.json").write_text(json.dumps({"revision": revision}))
hosting = json.loads((root / "firebase.json").read_text())["hosting"]
hosting["public"] = "web"
hosting["headers"] = [
    {"source": pattern, "headers": [{"key": "Cache-Control", "value": "no-store"}]}
    for pattern in ["/", "/home", "/login", "/register", "/auth/action", "/verify-email",
                    "/index.html", "/flutter_bootstrap.js", "/flutter_service_worker.js",
                    "/main.dart.js", "/manifest.json", "/preview-version.json", "/version.json"]
]
(preview / "firebase.json").write_text(json.dumps({"hosting": hosting}, indent=2))
