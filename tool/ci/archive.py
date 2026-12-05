"""Archive hosted build outputs with source and signing provenance."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile

if any(os.environ.get(key) != value for key, value in {
    "GITHUB_ACTIONS": "true", "CI": "true", "RUNNER_ENVIRONMENT": "github-hosted"
}.items()):
    raise SystemExit("Packaging is allowed only on GitHub-hosted Actions runners.")

target, signing = sys.argv[1:]
sources = {
    "android": "build/app/outputs/flutter-apk/app-release.apk",
    "web": "build/web",
    "linux": "build/linux/x64/release/bundle",
    "windows": "build/windows/x64/runner/Release",
    "macos": "build/macos/Build/Products/Release/englearning.app",
    "ios": "build/ios/iphoneos/Runner.app",
}
source = Path(sources[target])
if not source.exists():
    raise SystemExit(f"Missing build output: {source}")
if target == "macos":
    signature = subprocess.run(["codesign", "--display", "--verbose=2", str(source)], capture_output=True, text=True)
    if signature.returncode == 0:
        subprocess.run(["codesign", "--verify", "--deep", str(source)], check=True)
        signing = "ad-hoc" if "Signature=adhoc" in signature.stderr else "signed"
    else:
        signing = "unsigned"
output = Path("artifacts")
output.mkdir()
base = output / f"englearning-{target}"
if source.is_file():
    package = base.with_suffix(source.suffix)
    shutil.copy2(source, package)
elif target in {"linux", "macos", "ios"}:
    package = base.with_suffix(".tar.gz")
    with tarfile.open(package, "w:gz") as archive:
        archive.add(source, arcname=source.name)
else:
    package = Path(shutil.make_archive(str(base), "zip", source))
metadata = {
    "repository": os.environ["GITHUB_REPOSITORY"],
    "source_sha": os.environ["GITHUB_SHA"],
    "run_id": os.environ["GITHUB_RUN_ID"],
    "run_attempt": os.environ["GITHUB_RUN_ATTEMPT"],
    "flutter_revision": "ab2912035e160d9cad6306df307576da6128ebdb",
    "target": target, "signing": signing,
    "runner_os": os.environ["RUNNER_OS"],
    "runner_arch": os.environ["RUNNER_ARCH"],
    "package": package.name,
    "app_id": "com.example.englearning",
    "app_version": next(line.split(":", 1)[1].strip() for line in Path("pubspec.yaml").read_text().splitlines() if line.startswith("version:")),
}
(output / "BUILD_INFO.json").write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")
with (output / "SHA256SUMS.txt").open("w", encoding="utf-8") as checksums:
    for path in sorted(output.iterdir()):
        if path.name != "SHA256SUMS.txt":
            checksums.write(f"{hashlib.sha256(path.read_bytes()).hexdigest()}  {path.name}\n")
