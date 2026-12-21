# Use the standalone Gitleaks CLI on Linux x64 for both CI and tagged releases.
set -euo pipefail

version=8.30.1
sha256=551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL --retry 3 "https://github.com/gitleaks/gitleaks/releases/download/v${version}/gitleaks_${version}_linux_x64.tar.gz" -o "$tmp/gitleaks.tar.gz"
echo "$sha256  $tmp/gitleaks.tar.gz" | sha256sum --check
tar -xzf "$tmp/gitleaks.tar.gz" -C "$tmp" gitleaks
"$tmp/gitleaks" git --redact --verbose --log-opts=HEAD .
