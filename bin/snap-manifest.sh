#!/bin/sh
LC_ALL=C
export LC_ALL
for f in $1; do
  [ -f "$f" ] || continue
  sum=$(sha256sum "$f" | awk '{print $1}')
  printf '{"file":"%s","sha256":"%s"}\n' "$f" "$sum"
done | sort