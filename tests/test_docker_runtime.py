import runpy
import sys
from pathlib import Path
from unittest.mock import Mock, call, patch

ROOT = Path(__file__).parents[1]


def test_container_uses_init_then_drops_privileges(monkeypatch):
    dockerfile = (ROOT / "Dockerfile").read_text()
    assert 'ENTRYPOINT ["/sbin/tini", "--", "python", "-I", "-S", "/entrypoint.py"]' in dockerfile
    assert '"--debug"' not in dockerfile
    monkeypatch.setattr(sys, "argv", ["entrypoint.py", "bulk", "urls.txt"])
    os = Mock(environ={"PUID": "1234", "PGID": "5678"})
    with patch.dict(sys.modules, os=os):
        runpy.run_path(str(ROOT / "entrypoint.py"))
    assert os.mock_calls == [
        call.setgroups([]),
        call.setgid(5678),
        call.setuid(1234),
        call.execv(sys.executable, [sys.executable, "/app/src/artwork_uploader.py", "bulk", "urls.txt"]),
    ]


def test_published_compose_example_uses_runtime_mount_paths():
    readme = (ROOT / "README.md").read_text()
    marker = "image: ghcr.io/jabrown93/artwork-uploader:latest"
    assert marker in readme, "published GHCR compose example is missing"
    published_example = readme.split(marker, 1)[1].split("```", 1)[0]

    assert "./bulk_imports:/bulk_imports:rw" in published_example
    assert "./config.json:/config/config.json:rw" in published_example
    assert "/artwork-uploader/" not in published_example
