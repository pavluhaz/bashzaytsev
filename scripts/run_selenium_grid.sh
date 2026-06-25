#!/usr/bin/env bash

set -euo pipefail

stand_url=""
browser=""
browser_version=""
project_path="."
remote_url="http://localhost:4444/wd/hub"

print_usage() {
  echo "Usage: $0 --url <stand_url> --browser <browser_name> --version <browser_version> [--project-path <path>]"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --url)
      if [[ $# -lt 2 ]]; then
        echo "Error: --url requires value" >&2
        exit 1
      fi
      stand_url="$2"
      shift 2
      ;;
    --browser)
      if [[ $# -lt 2 ]]; then
        echo "Error: --browser requires value" >&2
        exit 1
      fi
      browser="$2"
      shift 2
      ;;
    --version)
      if [[ $# -lt 2 ]]; then
        echo "Error: --version requires value" >&2
        exit 1
      fi
      browser_version="$2"
      shift 2
      ;;
    --project-path)
      if [[ $# -lt 2 ]]; then
        echo "Error: --project-path requires value" >&2
        exit 1
      fi
      project_path="$2"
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

if [[ -z "$stand_url" ]]; then
  echo "Error: --url is required" >&2
  print_usage
  exit 1
fi

if [[ -z "$browser" ]]; then
  echo "Error: --browser is required" >&2
  print_usage
  exit 1
fi

if [[ -z "$browser_version" ]]; then
  echo "Error: --version is required" >&2
  print_usage
  exit 1
fi

if [[ ! -d "$project_path" ]]; then
  echo "Error: project path does not exist: $project_path" >&2
  exit 1
fi

cd "$project_path"

echo "Run Selenium tests"
echo "Stand URL: $stand_url"
echo "Browser: $browser"
echo "Browser version: $browser_version"
echo "Remote URL: $remote_url"
echo

mvn clean test \
  -Dbase.url="$stand_url" \
  -Dbrowser="$browser" \
  -Dbrowser.version="$browser_version" \
  -Dremote.url="$remote_url"
