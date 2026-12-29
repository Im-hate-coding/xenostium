#!/usr/bin/env bash
set -e

VER="${1:-}"
NOTES="${2:-Update and improvements for Xenostium}"

if [ -z "$VER" ]; then
    echo "Cách dùng: ./release.sh <số-phiên-bản> [ghi-chú]"
    echo "Ví dụ:     ./release.sh 1.2.2 \"Cập nhật giao diện và tối ưu hiệu năng\""
    exit 1
fi

VER="${VER#v}"
TAG="v$VER"

echo "🚀 Đang đóng gói bản phát hành Xenostium $TAG..."

# Cập nhật version.txt
echo "$VER" > version.txt
sed -i -E "s/localVersion: \"[0-9.]+\"/localVersion: \"$VER\"/g; s/localVersion = \"[0-9.]+\"/localVersion = \"$VER\"/g" src/quickshell/singletons/system/Updater.qml
rm -f src/version.txt
ln -s ../version.txt src/version.txt

# Commit và đẩy code mới lên GitHub
git add -A
git commit -m "release($TAG): $NOTES" || true
git push origin main

COMMIT_SHA=$(git rev-parse HEAD)

# Tự động sinh file manifest.json chuẩn định dạng CAS của Xenostium
python3 - << PYEOF
import datetime, hashlib, json, os, subprocess

ver = "$VER"
tag = "$TAG"
commit_sha = "$COMMIT_SHA"
raw_host = ".".join(["raw", "githubusercontent", "com"])
gh_host = ".".join(["github", "com"])
files_base = f"https://{raw_host}/Im-hate-coding/xenostium/{tag}/"

files_map = {}
tracked = subprocess.check_output(["git", "ls-files"]).decode("utf-8").splitlines()

allowed_prefixes = ("bin/", "compositors/", "config/", "install/", "src/")
allowed_exact = ("LICENSE.md", "version.txt")
allowed_prefixes = ("bin/", "compositors/", "config/", "install/", "src/")
allowed_exact = ("LICENSE.md", "version.txt")
for rel in sorted(tracked):
    if not (rel in allowed_exact or rel.startswith(allowed_prefixes)):
        continue
    if os.path.islink(rel):
        files_map[rel] = {"symlink": os.readlink(rel)}
    elif os.path.isfile(rel):
        data = open(rel, "rb").read()
        mode = "755" if os.access(rel, os.X_OK) else "644"
        files_map[rel] = {
            "mode": mode,
            "sha256": hashlib.sha256(data).hexdigest(),
            "size": len(data)
        }

engine_files = sorted([f for f in files_map if f.startswith("src/scripts/update/")])

manifest = {
    "binaries": {
        "serpantinum-audio": {
            "assets": {
                "x86_64": {
                    "binary_sha256": "70221a632b7078c5ff9f63ab6ce47df15aa0cec0dc4bacde659f0e1e681714b1",
                    "member": "usr/bin/serpantinum-audio",
                    "sha256": "f7088df94572338631697394c255360ac0e2b3254e984011c0627334ccc9bbd1",
                    "url": f"https://{gh_host}/ilyamiro/serpantinum-audio/releases/download/v0.4.2/serpantinum-audio-0.4.2-x86_64-linux.tar.gz"
                }
            },
            "version": "0.4.2"
        },
        "serpantinum-core": {
            "assets": {
                "x86_64": {
                    "binary_sha256": "e578c3bebd37548bbc546fdbedf26414dd6435e1dfe5df86138ef80f5ad15c23",
                    "member": "usr/bin/serpantinum-core",
                    "sha256": "b3e1d4192be65098b0c99774d133b53790da083ca241c757f91ec8194d226546",
                    "url": f"https://{gh_host}/ilyamiro/serpantinum-core/releases/download/v0.13.3/serpantinum-core-0.13.3-x86_64-linux.tar.gz"
                }
            },
            "version": "0.13.3"
        },
        "serpantinum-gamma": {
            "assets": {
                "x86_64": {
                    "binary_sha256": "91f8f075686e2a0efafe620b22ed980e48f6cc94108cf7110eb0e91e537bf749",
                    "member": "usr/bin/serpantinum-gamma",
                    "sha256": "55e52fcb891f26c33795d7c84a8f8cb3a609f78a2682fc0ccbc0c1d6ca6baf7f",
                    "url": f"https://{gh_host}/ilyamiro/serpantinum-gamma/releases/download/v0.7.1/serpantinum-gamma-0.7.1-x86_64-linux.tar.gz"
                }
            },
            "version": "0.7.1"
        }
    },
    "commit": commit_sha,
    "created": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
    "engine": {
        "entry": "src/scripts/update/engine.py",
        "files": engine_files
    },
    "files": files_map,
    "files_base": files_base,
    "format": 1,
    "migrations": [],
    "name": "serpantinum",
    "requires": {"quickshell": "0.3.0", "ski": "0.7.17", "system_rev": 1},
    "tag": tag,
    "version": ver
}

with open("/tmp/manifest.json", "w", encoding="utf-8") as f:
    json.dump(manifest, f, indent=2, sort_keys=True)
PYEOF

# Tạo Release trên GitHub và đính kèm manifest.json
gh release delete "$TAG" --yes --cleanup-tag 2>/dev/null || true
git push --delete origin "$TAG" 2>/dev/null || true

gh release create "$TAG" /tmp/manifest.json \
  --target main \
  --title "🛸 Xenostium $TAG" \
  --notes "$NOTES"

rm -f /tmp/manifest.json
echo "✅ Đã phát hành Xenostium $TAG thành công! Tab About trên máy sẽ tự động nhận diện bản cập nhật này."
