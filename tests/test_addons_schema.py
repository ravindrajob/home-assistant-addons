"""Unit tests validating Home Assistant OS add-on repository structure & schemas."""

from pathlib import Path
import re
import subprocess
import yaml

ROOT = Path(__file__).resolve().parents[1]
EXPECTED_ADDONS = [
    "thread2mqtt",
    "dreame_a2",
    "ha_drift_sentinel",
    "matter_echo_delta_exporter",
]
PII_RE = re.compile(
    r"(\b192\.168\.\d+\.\d+\b|\b10\.\d+\.\d+\.\d+\b|\b172\.(?:1[6-9]|2\d|3[01])\.\d+\.\d+\b|"
    r"\bghp_[A-Za-z0-9]{20,}\b|\bsk-[A-Za-z0-9]{20,}\b)",
    re.IGNORECASE,
)


def test_repository_yaml_valid():
    repo = yaml.safe_load((ROOT / "repository.yaml").read_text(encoding="utf-8"))
    assert repo["url"] == "https://github.com/ravindrajob/home-assistant-addons"
    assert repo["name"]
    assert repo["maintainer"]


def test_all_addons_complete_and_valid():
    for slug in EXPECTED_ADDONS:
        d = ROOT / slug
        assert d.is_dir(), f"Missing add-on dir: {slug}"
        cfg = yaml.safe_load((d / "config.yaml").read_text(encoding="utf-8"))
        assert cfg["slug"] == slug
        assert cfg["name"]
        assert cfg["version"]
        assert set(cfg["arch"]) >= {"amd64", "aarch64"}
        assert isinstance(cfg.get("options"), dict)
        assert isinstance(cfg.get("schema"), dict)
        assert set(cfg["options"].keys()) == set(cfg["schema"].keys()), f"options/schema mismatch in {slug}"

        en = yaml.safe_load((d / "translations/en.yaml").read_text(encoding="utf-8"))
        fr = yaml.safe_load((d / "translations/fr.yaml").read_text(encoding="utf-8"))
        assert set(en["configuration"].keys()) == set(cfg["options"].keys()), f"EN translations mismatch in {slug}"
        assert set(fr["configuration"].keys()) == set(cfg["options"].keys()), f"FR translations mismatch in {slug}"

        assert (d / "Dockerfile").is_file()
        assert (d / "DOCS.md").is_file()
        run_sh = d / "run.sh"
        assert run_sh.is_file()
        res = subprocess.run(["sh", "-n", str(run_sh)], capture_output=True, text=True)
        assert res.returncode == 0, f"Syntax error in {run_sh}: {res.stderr}"


def test_zero_pii_or_internal_leaks():
    for path in ROOT.rglob("*"):
        if not path.is_file() or ".git" in path.parts or "__pycache__" in path.parts:
            continue
        if path.suffix in {".yaml", ".yml", ".md", ".sh", ".svg"} or path.name == "Dockerfile":
            txt = path.read_text(encoding="utf-8", errors="ignore")
            assert not PII_RE.search(txt), f"Internal PII leak detected in {path}"
