#!/usr/bin/env bash
# Install LTX-Quasar agent ke folder agent OpenCode (Linux/macOS).
# Hanya menyalin agents/ltx-quasar.md; tidak menyentuh opencode.json / API key.
set -euo pipefail

src="$(cd "$(dirname "$0")" && pwd)/agents/ltx-quasar.md"
[ -f "$src" ] || { echo "File tidak ditemukan: $src" >&2; exit 1; }

dest_dir="$HOME/.config/opencode/agents"
dest="$dest_dir/ltx-quasar.md"
mkdir -p "$dest_dir"

if [ -f "$dest" ] && ! cmp -s "$src" "$dest"; then
  bak="$dest.bak-$(date +%Y%m%d-%H%M%S)"
  cp "$dest" "$bak"
  echo "File lama disimpan sebagai: $bak"
fi

cp "$src" "$dest"
echo "Terpasang: $dest"
echo
echo "Pakai sekali jalan : opencode run --agent ltx-quasar \"tugas kamu...\""
echo "Jadikan default    : tambahkan \"default_agent\": \"ltx-quasar\" ke"
echo "                     $HOME/.config/opencode/opencode.json"
echo "                     (gabungkan, jangan timpa config), lalu restart OpenCode."
