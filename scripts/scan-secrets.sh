#!/usr/bin/env bash
# Pure-bash secret / sensitive-data scanner for a PUBLIC repository.
# No external dependencies (works even without gitleaks installed).
#
# Usage:
#   scripts/scan-secrets.sh --staged   scan staged changes (used by pre-commit)
#   scripts/scan-secrets.sh --all      scan all tracked files (used by CI)
#   scripts/scan-secrets.sh <file>...  scan specific files
#
# Exit 1 (blocks commit / fails CI) when a HARD pattern or a denylist entry
# is found. SOFT patterns only print a warning and never block (balance mode).
set -u

MODE="${1:---staged}"
shift 2>/dev/null || true
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
DENYLIST="$ROOT/.secrets-denylist.txt"

# The security tooling itself contains pattern strings; never scan these.
SKIP_REGEX='^(scripts/scan-secrets\.sh|\.gitleaks\.toml|\.githooks/|\.github/workflows/secret-scan\.yml|docs/SECURITY\.md|\.secrets-denylist\.txt)'

hard_patterns=(
  'PrivateKey|-----BEGIN [A-Z ]*PRIVATE KEY-----'
  'OpenSSHKey|BEGIN OPENSSH PRIVATE KEY'
  'AWS-AccessKey|AKIA[0-9A-Z]{16}'
  'Stripe-SecretLive|(sk|rk)_live_[0-9A-Za-z]{16,}'
  'Stripe-PubLive|pk_live_[0-9A-Za-z]{16,}'
  'Stripe-Webhook|whsec_[0-9A-Za-z]{16,}'
  'Slack-Token|xox[abprs]-[0-9A-Za-z-]{10,}'
  'GitHub-PAT|ghp_[0-9A-Za-z]{36}'
  'GitHub-PAT-fine|github_pat_[0-9A-Za-z_]{22,}'
  'Google-APIKey|AIza[0-9A-Za-z_-]{35}'
  '1Password-Token|ops_eyJ[0-9A-Za-z_.-]{20,}'
  '1Password-Ref|op://[A-Za-z0-9 ._/-]{3,}'
)

soft_patterns=(
  'GenericSecretAssign|(password|passwd|api[_-]?key|secret|client_secret)["'"'"' ]*[:=][^=]'
  'BearerToken|Bearer [A-Za-z0-9._-]{20,}'
  'KnownEnvSecret|(AWS_SECRET_ACCESS_KEY|OP_SERVICE_ACCOUNT_TOKEN|ANTHROPIC_API_KEY|OPENAI_API_KEY|GITHUB_TOKEN)[[:space:]]*='
)

collect() {
  case "$MODE" in
    --staged) git diff --cached --name-only --diff-filter=ACM ;;
    --all)    git ls-files ;;
    *)        printf '%s\n' "$MODE" "$@" ;;
  esac
}

fail=0
while IFS= read -r f; do
  [ -z "$f" ] && continue
  printf '%s\n' "$f" | grep -qE "$SKIP_REGEX" && continue
  [ -f "$ROOT/$f" ] || continue
  case "$f" in
    *.jpg|*.jpeg|*.png|*.gif|*.tif|*.tiff|*.pdf|*.zip|*.gz|*.webp|*.ico|*.woff*|*.mp4) continue ;;
  esac
  for p in "${hard_patterns[@]}"; do
    label="${p%%|*}"; rx="${p#*|}"
    hits="$(grep -InE -- "$rx" "$ROOT/$f" 2>/dev/null | head -3)"
    if [ -n "$hits" ]; then
      echo "BLOCK [$label] $f"
      echo "$hits" | sed 's/^/    /'
      fail=1
    fi
  done
  for p in "${soft_patterns[@]}"; do
    label="${p%%|*}"; rx="${p#*|}"
    hits="$(grep -InE -- "$rx" "$ROOT/$f" 2>/dev/null | head -2)"
    if [ -n "$hits" ]; then
      echo "WARN  [$label] $f (確認のうえ問題なければそのままでOK)"
    fi
  done
done < <(collect | grep -vE "$SKIP_REGEX")

# Local denylist: exact strings that must never be published.
# The real .secrets-denylist.txt is git-ignored, so it never reaches GitHub.
if [ -f "$DENYLIST" ]; then
  while IFS= read -r line; do
    [ -z "$line" ] && continue
    case "$line" in \#*) continue ;; esac
    while IFS= read -r f; do
      [ -z "$f" ] && continue
      printf '%s\n' "$f" | grep -qE "$SKIP_REGEX" && continue
      [ -f "$ROOT/$f" ] || continue
      if grep -Fq -- "$line" "$ROOT/$f" 2>/dev/null; then
        echo "BLOCK [denylist] 公開禁止文字列が $f に含まれています"
        fail=1
      fi
    done < <(collect | grep -vE "$SKIP_REGEX")
  done < "$DENYLIST"
fi

if [ "$fail" -ne 0 ]; then
  echo ""
  echo "❌ 機密の可能性がある内容を検出しました。コミット/公開を中止します。"
  echo "   誤検知なら該当箇所を修正、または運用ルールに従って許可リストへ。"
fi
exit "$fail"
