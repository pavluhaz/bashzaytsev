#!/usr/bin/env bash

set -euo pipefail

print_usage() {
  echo "Usage: $0 <positive_integer>"
}

if [[ $# -ne 1 ]]; then
  echo "Error: script requires exactly one argument" >&2
  print_usage
  exit 1
fi

number="$1"

if ! [[ "$number" =~ ^[0-9]+$ ]]; then
  echo "Error: argument must be a positive integer" >&2
  print_usage
  exit 1
fi

if (( number < 1 )); then
  echo "Error: number must be greater than 0" >&2
  exit 1
fi

middle=$((number / 2))
mult=1
sum=0

for ((i = 1; i <= middle; i++)); do
  mult=$((mult * i))
done

if (( number % 2 == 0 )); then
  start_sum=$((middle + 1))
else
  start_sum=$((middle + 2))
fi

for ((i = start_sum; i <= number; i++)); do
  sum=$((sum + i))
done

echo "mult: $mult"
echo
echo "sum: $sum"
