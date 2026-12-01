#!/usr/bin/env bash
# Build this checkout (ReleaseFast) into ~/.local and make the desktop
# launcher, D-Bus activation and the systemd user unit start that build.
# Running ghostty processes are never touched. Undo: ./UNDO-local-install.sh
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$HOME/.local/opt/zig:$PATH"
PREFIX="$HOME/.local"
BIN="$PREFIX/bin/ghostty"

zig build -Doptimize=ReleaseFast -p "$PREFIX"

# Point every launcher at the absolute path (the installer writes a bare
# `ghostty`, which resolves to the distro package outside a login shell).
for f in \
  "$PREFIX/share/applications/com.mitchellh.ghostty.desktop" \
  "$PREFIX/share/kio/servicemenus/com.mitchellh.ghostty.desktop" \
  "$PREFIX/share/dbus-1/services/com.mitchellh.ghostty.service" \
  "$PREFIX/share/systemd/user/app-com.mitchellh.ghostty.service"; do
  [ -f "$f" ] || continue
  sed -i -E "s|^(Exec=)ghostty |\1$BIN |; s|^(TryExec=)ghostty\$|\1$BIN|; s|^(ExecStart=)ghostty |\1$BIN |" "$f"
done
update-desktop-database "$PREFIX/share/applications" 2>/dev/null || true
systemctl --user daemon-reload 2>/dev/null || true
echo "installed: $("$BIN" +version | head -1)"
