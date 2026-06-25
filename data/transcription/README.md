# ヴォイニッチ手稿 電子翻刻データ（transcription）

ヴォイニッチ手稿（Voynich Manuscript, Beinecke MS 408）の本文を、研究者が文字単位で写し取った「電子翻刻（transcription / transliteration）」データを収録したディレクトリです。

- 取得日: 2026-06-25
- 主な入手元: René Zandbergen 運営 [voynich.nu](https://www.voynich.nu/)（ヴォイニッチ研究の事実上の標準リファレンスサイト）
- 形式: IVTFF（Intermediate Voynich Transliteration File Format）2.0 系。アルファベットは EVA を中心に複数

---

## IVTFF / EVA フォーマットとは

### EVA（Extensible Voynich Alphabet）
ヴォイニッチ手稿の文字は未解読のため、まず「見た目の字形」を ASCII 文字に1対1で対応させて書き起こします。その標準が **EVA（Extensible Voynich Alphabet）** です。たとえば手稿のある単語は EVA では `fachys` や `daiin` のようなラテン文字列で表記されます。これは「読み方」ではなく、あくまで字形のラベル付けです。

### IVTFF（Intermediate Voynich Transliteration File Format）
複数の研究者が別々に翻刻したファイルを、同じ書式で統一的に扱えるようにした標準フォーマットが **IVTFF** です（René Zandbergen 定義、現行バージョン 2.0）。本ディレクトリの `IVTFF_format.pdf`（39ページ・公式仕様書）に詳細があります。

主な構造（実ファイルの抜粋）:

```
#=IVTFF Eva- 2.0 M 5            ← ファイル先頭。使用アルファベットと版を宣言
# ZL transliteration file ...   ← # で始まる行はコメント
<f1r>      <! $Q=A $P=A ...>     ← ページ(folio)ヘッダと変数（言語A/B、筆跡など）
<f1r.1,@P0>  <%>fachys.ykal...   ← 「ロクス（locus）」= 行・段落単位の本文
```

- `<f1r>` … フォリオ（紙葉）番号。`1r` = 第1葉おもて面
- `<f1r.1,...>` … そのページ内の行・テキスト単位（ロクス）の識別子
- `.`（ピリオド）… 単語の区切り
- 本文中の `[cth:oto]` … 複数読みの候補。`@254;` … 高位ASCII/特殊記号の参照

付属ツール `ivtt` / `bitrans`（[voynich.nu/software](https://www.voynich.nu/software/)）でフィルタ・アルファベット変換が可能です。

---

## 収録ファイル一覧

| ファイル | 翻刻者 / 由来 | アルファベット | サイズ | 概要 |
|---|---|---|---|---|
| `ZL3b-n.txt` | **Zandbergen-Landini (ZL)** | EVA | 412 KB | 1999年の ZL 翻刻の最新版（Version 3b, 2025-05-13）。手稿で確認された **全5,389ロクスを網羅した完全版**。高位ASCII拡張を含む。最も推奨される基準データ |
| `GC2a-n.txt` | **Glen Claston (GC)** | v101 | 315 KB | GC の v101 翻刻を IVTFF 2.0 に変換したもの。ロクス順序を IVTFF 規約に再編成 |
| `voyn_101.txt` | **Glen Claston (GC)** | v101 | 249 KB | GC のオリジナル v101 翻刻（無改変）。高位ASCII文字は単一バイトで表現 |
| `IT2a-n.txt` | **高橋 毅 / Takeshi Takahashi (IT)** | EVA（基本・小文字） | 342 KB | 高橋毅による翻刻。Stolfi の1999年インターリニア収録版を IVTFF 2.0 化（Version 2a） |
| `VT0e-n.txt` | **高橋 毅 / Takeshi Takahashi (VT)** | EVA（基本・小文字） | 335 KB | 高橋翻刻のうち voynichese.com サイト/アプリ版。`IT2a-n` とは判読不能文字の扱いのみ差異 |
| `FG2a-n.txt` | **FSG（First Study Group, Friedman ら）** | FSG | 265 KB | FSG 翻刻のオリジナルを IVTFF 2.0 化 |
| `CD2a-n.txt` | **Currier-D'Imperio (CD)** | Currier | 133 KB | Currier-D'Imperio オリジナル翻刻を IVTFF 2.0 化 |
| `LSI_ivtff_0d.txt` | **Landini-Stolfi Interlinear (LSI)** | EVA | 1.75 MB | Jorge Stolfi 編の **インターリニア・アーカイブ**（旧 interln16e6）。Landini / Reeds / Grove / Stolfi / Takahashi 等 **複数の翻刻を1行ずつ重ねて並べた統合版**。beta 版（Version 0d）。最も情報量が多い |
| `voynich.nu_data_000_README.txt` | voynich.nu 公式 | — | 4 KB | 配布元の公式 README（各ファイルの説明原文） |
| `IVTFF_format.pdf` | René Zandbergen | — | 1.17 MB | **IVTFF 公式フォーマット仕様書（39ページ）**。ロクス記法・変数・アルファベットの定義 |

各翻刻の主要ロクス数の目安（取得時点）: ZL3b-n 約5,612 / GC2a-n 約5,593 / IT2a-n 約5,440 / VT0e-n 約5,432 / FG2a-n 約4,262 / CD2a-n 約2,327。
（FG・CD が少ないのは、これらの翻刻が手稿の一部のみを対象とするため）

### 完全性チェック（SHA-256）

```
bf5b6d4ac1e3a51b1847a9c388318d609020441ccd56984c901c32b09beccafc  ZL3b-n.txt
b09570cb6c993bc2d87134d115e60a978650a8a6495483ddbb1f6005a586096f  GC2a-n.txt
f278a451d873c520f7ab509c4af12152698a1d3efd2353924e177a565c17ba7e  voyn_101.txt
7f27a8b0feed8f6de0a99900df6bf912dd1d295c38e5f830bac8b41c3f536fb5  IT2a-n.txt
e13ba5e073cae54722bc095db8eb9a1aa9c7105f45a70f66a0aad236077f2426  VT0e-n.txt
a1460a05ff610a406e62b4095a8f8e88c04653c1ef4aa5ad6428ddb1ac01fe06  FG2a-n.txt
edc18e6de699c50d575925d4f469685ccbbe22c9755b9b8a3b002f83253cbde5  CD2a-n.txt
3f3f2af18cde10efe75c582f49b07b651c3397022fcbfa5854fecc424c121afa  LSI_ivtff_0d.txt
cd1e418804ec55607450da78f3d52d8d76d2cff5acb10ea3af5e1f7253a07a4a  voynich.nu_data_000_README.txt
7ac9c4a82064763cac8767cca6f661cc4e1b4503ab9342acc03032ddb6939d49  IVTFF_format.pdf
```

---

## ライセンス / 利用条件

**注意: これらのデータには明示的なオープンソースライセンス（MIT / CC 等）の付与はありません。**

- これらの翻刻ファイルは、ヴォイニッチ研究コミュニティで長年「**公開され誰でも入手可能（publicly available）**」な研究資料として、無償で配布・共有されてきたものです。voynich.nu / Stolfi の大学サイトから誰でもダウンロードできます。
- voynich.nu のウェブページ本体には「Copyright René Zandbergen, 2026」の表記がありますが、これはサイトの体裁・解説文に対するもので、翻刻データそのものに対する再利用禁止を宣言したものではありません。
- 翻刻データは複数の研究者（Zandbergen, Landini, Stolfi, 高橋毅, Glen Claston, Currier, D'Imperio, Friedman ら）の長年の共同作業の成果物です。**研究・分析目的での利用にあたっては、各翻刻者と出典（voynich.nu / Stolfi）を明記（attribution）すること**が、コミュニティの確立した慣行です。
- 商用利用・大規模再配布を行う場合は、念のため René Zandbergen 等の権利者に事前確認することが推奨されます。
- 手稿のオリジナル画像の著作権・利用条件は別問題で、所蔵元の **Beinecke Rare Book & Manuscript Library（Yale 大学）** のポリシーに従います（本ディレクトリには画像は含みません）。

要約: **研究目的なら自由に利用可。ただし出典・翻刻者名を明記すること。** これはオープンライセンスではなく学術的慣行に基づく扱いです。

---

## 再取得用コマンド（curl）

すべて voynich.nu の公式配布パスから取得しています。再取得・更新時は以下を実行してください。

```bash
cd data/transcription

# 主翻刻（IVTFF 2.0 / 安定版）
curl -s "https://www.voynich.nu/data/ZL3b-n.txt"   -o ZL3b-n.txt    # Zandbergen-Landini (EVA, 完全版)
curl -s "https://www.voynich.nu/data/GC2a-n.txt"   -o GC2a-n.txt    # Glen Claston (v101)
curl -s "https://www.voynich.nu/data/voyn_101.txt" -o voyn_101.txt  # GC オリジナル v101
curl -s "https://www.voynich.nu/data/IT2a-n.txt"   -o IT2a-n.txt    # 高橋毅 (EVA)
curl -s "https://www.voynich.nu/data/VT0e-n.txt"   -o VT0e-n.txt    # 高橋毅 / voynichese.com 版
curl -s "https://www.voynich.nu/data/FG2a-n.txt"   -o FG2a-n.txt    # FSG
curl -s "https://www.voynich.nu/data/CD2a-n.txt"   -o CD2a-n.txt    # Currier-D'Imperio

# Landini-Stolfi インターリニア統合版（beta）
curl -s "https://www.voynich.nu/data/beta/LSI_ivtff_0d.txt" -o LSI_ivtff_0d.txt

# 配布元 README と仕様書
curl -s "https://www.voynich.nu/data/000_README.txt"            -o voynich.nu_data_000_README.txt
curl -s "https://www.voynich.nu/software/ivtt/IVTFF_format.pdf" -o IVTFF_format.pdf
```

注意点:
- ファイル名にはバージョン番号が含まれます（例 `ZL3b-n` の `3b`）。将来バージョンが上がると番号が変わり 404 になることがあります。最新のファイル名は [voynich.nu/data/](https://www.voynich.nu/data/) のディレクトリ一覧、または [transcr.html](https://www.voynich.nu/transcr.html) で確認してください。
- `LSI_ivtff_0d.txt` は `/data/beta/` 配下（ベータ版）です。安定版に昇格するとパスが変わる可能性があります。

---

## 参考リンク

- voynich.nu 翻刻トップ: https://www.voynich.nu/transcr.html
- 翻刻の詳細解説: https://www.voynich.nu/extra/sp_transcr.html
- IVTFF 仕様書（PDF）: https://www.voynich.nu/software/ivtt/IVTFF_format.pdf
- IVTT / bitrans ツール: https://www.voynich.nu/software/
- Jorge Stolfi のヴォイニッチ・ページ（LSI の大元）: https://www.ic.unicamp.br/~stolfi/voynich/
- Stolfi インターリニア（interln16e6）原本: https://www.ic.unicamp.br/~stolfi/EXPORT/00-EXPORT/98-12-28-interln16e6/
- IVTFF を扱う MIT ライセンスの Python ツール例: https://github.com/jere-mie/ivtff-py
- EVA インターリニアを扱う MIT ライセンス API 例: https://github.com/robinmackenzie/voynich-api
