#!/usr/bin/env bash
# Собирает пакет из уже собранного бинарника Omatunes.
# Аргумент — путь к бинарнику; по умолчанию target/release/omatunes.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/.." && pwd)"
binary="${1:-$repo/target/release/omatunes}"

if [ ! -x "$binary" ]; then
  echo "Ошибка: нет собранного бинарника $binary" >&2
  echo "Сначала выполните cargo build --release --locked." >&2
  exit 1
fi

# makepkg берёт локальные источники из каталога PKGBUILD.
install -m 755 "$binary" "$here/omatunes"
install -m 755 "$repo/scripts/omatunes-open" "$here/omatunes-open"
install -m 644 "$repo/scripts/omatunes.desktop" "$here/omatunes.desktop"
install -m 644 "$repo/assets/omatunes.png" "$here/omatunes.png"
install -m 644 "$repo/LICENSE" "$here/LICENSE"

cd "$here"
exec makepkg --noconfirm "$@"
