#!/usr/bin/env bash
set -euo pipefail

check_viewer() {
  local page="$1"
  local title="$2"
  local pdf="$3"

  test -f "$page"
  grep -Fq "<title>${title}</title>" "$page"
  grep -Fq 'rel="icon"' "$page"
  grep -Fq "<iframe" "$page"
  grep -Fq "$pdf" "$page"
  if grep -Fq "github.com/fuguther/zyq-project-case-studies/blob" "$page"; then
    echo "viewer must not use GitHub repository PDF renderer: $page" >&2
    exit 1
  fi
}

test -f .nojekyll
test -f viewer.css
check_viewer "qiezi/index.html" "茄子｜项目作品集" "../朱韵晴-项目01-茄子.pdf"
check_viewer "vibegen/index.html" "VibeGen｜项目作品集" "../朱韵晴-项目02-VibeGen.pdf"
check_viewer "campus-system/index.html" "校园综合管理系统｜项目作品集" "../朱韵晴-项目03-校园综合管理系统.pdf"

echo "viewer structure checks passed"
