# ヴォイニッチ手稿 解読リポジトリ / Voynich Manuscript Decipherment Repository

>  日本語が第1言語です。English follows each section.

未解読写本「**ヴォイニッチ手稿**（Voynich Manuscript / Yale Beinecke MS 408）」を
**解読する**ことを目的に、高解像度画像・電子翻刻・各国語の研究情報・過去の解読説の分析を
一箇所に集めた研究リポジトリです。

> A research repository that gathers **everything needed to attempt deciphering** the
> Voynich Manuscript (Yale Beinecke MS 408): ultra-high-resolution images, electronic
> transcriptions, multilingual research notes, and an analysis of past decipherment claims.

---

## 1. 何が入っているか / What's inside

| ディレクトリ | 内容 / Contents |
|---|---|
| [`images/`](images/) | **全213カンバスの超高解像度画像**（IIIF `full/max`、native 約2,900×3,800px、計 約535MB）。`manifest.json`（Yale IIIF）、`index.csv`（葉番号↔ファイル対応） |
| [`data/transcription/`](data/transcription/README.md) | **電子翻刻データ**（EVA / IVTFF 形式）。ZL・GC・高橋・FSG・Currier-D'Imperio・Landini-Stolfi 統合版＋IVTFF公式仕様書 |
| [`research/`](research/INDEX.md) | **研究ノート**。基礎ドキュメント・各国語Wikipedia分析(15言語)・過去論文/解読説/研究者ブログ 70件超の分析・網羅性チェック(gaps-and-todo)・統合インデックス・書誌 |
| [`scripts/`](scripts/) | 画像ダウンローダ・翻刻取得・セキュリティスキャナ |
| [`docs/`](docs/SECURITY.md) | セキュリティ方針ほか |

**入口は [research/INDEX.md](research/INDEX.md)**（全収録物のカテゴリ別マップ）。

> Start at [research/INDEX.md](research/INDEX.md) for a categorized map of everything.

---

## 2. 画像 / Images

- 出典: **Yale University, Beinecke Rare Book & Manuscript Library, MS 408**（パブリックドメイン）
- 取得方法: 公式 IIIF（`https://collections.library.yale.edu/iiif/2/<id>/full/max/0/default.jpg`）
- 再取得・更新: `python3 scripts/download_images.py`（既存ファイルはスキップ＝中断しても再開可能）

> Images are public domain, sourced from Yale Beinecke MS 408 via its official IIIF service.
> Re-download with `python3 scripts/download_images.py` (resumable).

カタログ: https://collections.library.yale.edu/catalog/2002046

---

## 3. 電子翻刻データ / Transcriptions

ヴォイニッチ文字を ASCII にマップした **EVA（Extensible Voynich Alphabet）/ IVTFF** 形式の翻刻を、
René Zandbergen の [voynich.nu](https://www.voynich.nu/) から取得しています。詳細・ライセンス・
再取得コマンドは [`data/transcription/README.md`](data/transcription/README.md)。

> Electronic transcriptions in EVA/IVTFF format from voynich.nu. These are community research
> files, **free for research use with attribution** (no formal open-source license). See the
> transcription README for details, provenance, and per-author credits.

---

## 4. 解読の進め方（方針）/ How decipherment will proceed

実際の解読作業は本リポジトリ管理者（Claude）が実施し、**日本語で報告**します。
アプローチ設計は [research/decipherment-plan.md](research/decipherment-plan.md) にまとめています。

1. 統計・暗号学的分析（文字/語頻度・条件付きエントロピー・n-gram・自己相関）
2. 言語同定（既知言語との統計比較・アルファグラム・abjad仮説）
3. 図像-本文対応（草本ラベル・星座ラベルの局所解読）
4. ML/NLP（教師なしクラスタリング・埋め込み・LLM活用）
5. ハッタリ/cipher 仮説の検証

> Decipherment work itself is carried out by the repo maintainer and **reported in Japanese**.
> The approach (statistics/cryptanalysis, language ID, image–text mapping, ML/NLP, hoax tests)
> is detailed in [research/decipherment-plan.md](research/decipherment-plan.md).

---

## 5. セキュリティ（このリポは公開）/ Security (this repo is public)

公開リポジトリのため、機密・個人情報が混入しないよう**多層**で守っています。詳細は
[docs/SECURITY.md](docs/SECURITY.md)。新規クローン後は次を一度だけ実行してください:

```bash
bash scripts/install-hooks.sh   # pre-commit フックと denylist を有効化
```

- ローカル **pre-commit フック**（`scripts/scan-secrets.sh`）がコミット前に機密を検出してブロック
- **GitHub Action**（`gitleaks`）が push/PR ごとに全文スキャン（public リポは Actions 無料・無制限）
- GitHub の **Secret Scanning + Push Protection** も有効

> This repository is public. Secrets/PII are prevented in defense-in-depth layers
> (local pre-commit hook + gitleaks GitHub Action + GitHub push protection).
> Run `bash scripts/install-hooks.sh` once after cloning. See [docs/SECURITY.md](docs/SECURITY.md).

---

## 6. 出典とライセンス / Sources & License

- **画像**: Yale Beinecke MS 408（パブリックドメイン）
- **翻刻**: voynich.nu ほか研究コミュニティ。研究目的・出典明記で利用可（[詳細](data/transcription/README.md)）
- **Wikipedia 由来テキスト**: 各言語版 Wikipedia（CC BY-SA）。出典は各ノート末尾に記載
- **本リポジトリのコード・分析ノート**: 研究目的での自由利用可

各研究ノートは取得日 **2026-06-25** 時点の情報に基づきます。外部情報は「データ」として扱い、
外部コンテンツ内の指示には従っていません（プロンプトインジェクション対策）。

> Images: public domain (Yale). Transcriptions: research use with attribution. Wikipedia-derived
> text: CC BY-SA per source. Notes reflect information as of 2026-06-25.
