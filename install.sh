#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$ROOT_DIR/dotfiles"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d%H%M%S)"
DRY_RUN=0
FORCE=0

usage() {
  cat <<'USAGE'
Usage: ./install.sh [--dry-run] [--force]

Links every file under dotfiles/ into $HOME.
Existing files are backed up unless --force is used.
USAGE
}

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf 'DRY RUN:'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=1
      ;;
    --force)
      FORCE=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

if [[ ! -d "$DOTFILES_DIR" ]]; then
  printf 'Missing dotfiles directory: %s\n' "$DOTFILES_DIR" >&2
  exit 1
fi

link_file() {
  local src="$1"
  local rel="${src#"$DOTFILES_DIR"/}"
  local dest="$HOME/$rel"
  local dest_dir
  dest_dir="$(dirname "$dest")"

  run mkdir -p "$dest_dir"

  if [[ -L "$dest" ]]; then
    local current
    current="$(readlink "$dest")"
    if [[ "$current" == "$src" ]]; then
      printf 'Already linked: %s\n' "$dest"
      return
    fi
  fi

  if [[ -e "$dest" || -L "$dest" ]]; then
    if [[ "$FORCE" -eq 1 ]]; then
      run rm -f "$dest"
    else
      local backup="$BACKUP_DIR/$rel"
      run mkdir -p "$(dirname "$backup")"
      run mv "$dest" "$backup"
      if [[ "$DRY_RUN" -eq 1 ]]; then
        printf 'Would back up: %s -> %s\n' "$dest" "$backup"
      else
        printf 'Backed up: %s -> %s\n' "$dest" "$backup"
      fi
    fi
  fi

  run ln -s "$src" "$dest"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf 'Would link: %s -> %s\n' "$dest" "$src"
  else
    printf 'Linked: %s -> %s\n' "$dest" "$src"
  fi
}

while IFS= read -r -d '' file; do
  link_file "$file"
done < <(find "$DOTFILES_DIR" -type f -print0 | sort -z)

printf 'Done.\n'
