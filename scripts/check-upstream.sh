#!/usr/bin/env bash
# 원본 저장소마다 스킬 폴더에 새 커밋이 있는지 본다. 바뀐 것만 한 줄씩 출력하고, 없으면 아무것도 출력하지 않는다.
# 출력: folder repo path old new
set -u
cd "$(dirname "$0")"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
grep -v '^#' upstream.tsv | while IFS=$'\t' read -r folder repo path old; do
  [ -z "$folder" ] && continue
  d="$tmp/${repo//\//_}"
  [ -d "$d" ] || git clone -q --filter=blob:none --no-checkout "https://github.com/$repo" "$d" 2>/dev/null || { echo "$folder $repo $path $old CLONE_FAILED"; continue; }
  new=$(git -C "$d" log -1 --format=%h --abbrev=7 HEAD -- "$path" 2>/dev/null)
  [ -z "$new" ] && { echo "$folder $repo $path $old PATH_MISSING"; continue; }
  git -C "$d" merge-base --is-ancestor "$new" "$old" 2>/dev/null || echo "$folder $repo $path $old $new"
done
