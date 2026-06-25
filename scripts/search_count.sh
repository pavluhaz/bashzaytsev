#!/usr/bin/env bash

set -euo pipefail

file_path=""
search_text=""

print_usage() {
  echo "Usage: $0 --file <path> --search <text>"
}

get_absolute_path() {
  local path="$1"
  local dir
  local file

  dir="$(dirname -- "$path")"
  file="$(basename -- "$path")"

  (
    cd "$dir" >/dev/null 2>&1
    echo "$(pwd -P)/$file"
  )
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --file)
      if [[ $# -lt 2 ]]; then
        echo "Error: --file requires value" >&2
        exit 1
      fi
      file_path="$2"
      shift 2
      ;;
    --search)
      if [[ $# -lt 2 ]]; then
        echo "Error: --search requires value" >&2
        exit 1
      fi
      search_text="$2"
      shift 2
      ;;
    --help)
      print_usage
      exit 0
      ;;
    *)
      echo "Error: unknown argument $1" >&2
      print_usage
      exit 1
      ;;
  esac
done

if [[ -z "$file_path" ]]; then
  echo "Error: --file is required" >&2
  print_usage
  exit 1
fi

if [[ -z "$search_text" ]]; then
  echo "Error: --search is required" >&2
  print_usage
  exit 1
fi

if [[ ! -f "$file_path" ]]; then
  echo "Error: file does not exist: $file_path" >&2
  exit 1
fi

absolute_path="$(get_absolute_path "$file_path")"

matches="$(grep -oF -- "$search_text" "$file_path" || true)"

if [[ -z "$matches" ]]; then
  echo "Не найдено ни одного совпадения в файле $absolute_path"
else
  count="$(printf '%s\n' "$matches" | wc -l | tr -d ' ')"
  echo "$count"
fi
