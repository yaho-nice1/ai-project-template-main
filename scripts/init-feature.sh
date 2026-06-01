#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "사용법: ./scripts/init-feature.sh <feature-name>"
  exit 1
fi

FEATURE_NAME="$1"
TARGET_DIR="specs/${FEATURE_NAME}"

if [ -e "$TARGET_DIR" ]; then
  echo "이미 존재하는 feature 문서 폴더입니다: ${TARGET_DIR}"
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp specs/_template/*.md "$TARGET_DIR/"

echo "생성 완료: ${TARGET_DIR}"
