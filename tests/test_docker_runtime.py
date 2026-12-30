from pathlib import Path

ROOT = Path(__file__).parents[1]


def test_container_uses_init_as_base_image_user():
    dockerfile = (ROOT / "Dockerfile").read_text()
    assert 'ENTRYPOINT ["/usr/bin/tini", "--", "python", "/app/src/artwork_uploader.py"]' in dockerfile
    assert "USER 0" not in dockerfile
    assert '"--debug"' not in dockerfile


def test_published_compose_example_uses_runtime_mount_paths():
    readme = (ROOT / "README.md").read_text()
    marker = "image: ghcr.io/jabrown93/artwork-uploader:latest"
    assert marker in readme, "published GHCR compose example is missing"
    published_example = readme.split(marker, 1)[1].split("```", 1)[0]

    assert 'user: "1000:1000"' in published_example
    assert "./bulk_imports:/bulk_imports:rw" in published_example
    assert "./config.json:/config/config.json:rw" in published_example
    assert "/artwork-uploader/" not in published_example
