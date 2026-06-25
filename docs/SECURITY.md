# セキュリティ方針 / Security policy

このリポジトリは **公開（public）** です。一度 push した内容は取り消せない前提で、
機密・個人情報が外部に出ないよう **多層** で守ります。

> This repository is **public**. Assume anything pushed is permanent. Leaks are
> prevented in **defense-in-depth layers**.

## 関所（手前から順に） / Layers (earliest first)

| 層 | 関所 / Gate | 性質 / Type |
|---|---|---|
| 0 | Claude スキル `public-repo-leak-guard` | ソフト（書かない） / behavioral |
| 1 | `.gitignore` | 機械的：危険ファイルを除外 / mechanical |
| 2 | **pre-commit フック** (`.githooks/pre-commit` → `scripts/scan-secrets.sh`) | **機械的：コミット自体を阻止** / hard local block |
| 3 | GitHub Secret Scanning + Push Protection | 機械的：push 時にトークンを拒否 / server-side |
| 4 | GitHub Action `secret-scan` (gitleaks) | 機械的：push/PR ごとに全文検査 / server-side |

層2と3が実質的な保証。スキル（層0）は最初の気づきにすぎない。

## セットアップ / Setup

```bash
bash scripts/install-hooks.sh
```

これで `core.hooksPath=.githooks` が設定され、`.secrets-denylist.txt`（git管理外）が作られます。

## 検出対象 / What is detected

- 各種トークン・鍵: AWS / Stripe / Slack / GitHub PAT / Google API / 1Password / 秘密鍵
- `.env` 等の機密ファイル混入
- `.secrets-denylist.txt` に列挙した固有文字列（本名・住所・社内ID など。値そのものは書かない）

`scripts/scan-secrets.sh --all` で手動全件スキャンも可能。

## 万一漏れたら / If something leaks

トークンや鍵を push してしまった場合、**履歴から消すだけでは不十分**。
直ちに当該クレデンシャルを **ローテーション（無効化・再発行）** してください。
