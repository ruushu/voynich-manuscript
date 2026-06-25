#!/usr/bin/env bash
# One-time setup: route git hooks to .githooks/ and create a local denylist.
set -e
cd "$(git rev-parse --show-toplevel)"
git config core.hooksPath .githooks
chmod +x .githooks/* scripts/*.sh 2>/dev/null || true
if [ ! -f .secrets-denylist.txt ]; then
  cp .secrets-denylist.txt.example .secrets-denylist.txt
  echo "作成: .secrets-denylist.txt (公開禁止の固有文字列を追記してください。git管理外です)"
fi
echo "完了: core.hooksPath=.githooks / pre-commit 有効"
