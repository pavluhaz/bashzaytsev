#!/usr/bin/env bash

set -euo pipefail

files=()
extension=""
replacement=""

print_usage() {
  echo "Usage: $0 --file <path> [--file <path>] --extension <ext> --replacement <ext>"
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
      files+=("$2")
      shift 2
      ;;
    --extension)
      if [[ $# -lt 2 ]]; then
        echo "Error: --extension requires value" >&2
        exit 1
      fi
      extension="${2#.}"
      shift 2
      ;;
    --replacement)
      if [[ $# -lt 2 ]]; then
        echo "Error: --replacement requires value" >&2
        exit 1
      fi
      replacement="${2#.}"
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

if [[ ${#files[@]} -eq 0 ]]; then
  echo "Error: at least one --file is required" >&2
  print_usage
  exit 1
fi

if [[ -z "$extension" ]]; then
  echo "Error: --extension is required" >&2
  print_usage
  exit 1
fi

if [[ -z "$replacement" ]]; then
  echo "Error: --replacement is required" >&2
  print_usage
  exit 1
fi

for file_path in "${files[@]}"; do
  if [[ ! -e "$file_path" ]]; then
    echo "Error: file does not exist: $file_path" >&2
    exit 1
  fi

  dir="$(dirname -- "$file_path")"
  file_name="$(basename -- "$file_path")"

  if [[ "$file_name" == *."$extension" ]]; then
    new_file_name="${file_name%.$extension}.$replacement"
    new_file_path="$dir/$new_file_name"

    mv -- "$file_path" "$new_file_path"
    get_absolute_path "$new_file_path"
  else
    get_absolute_path "$file_path"
  fi
done
