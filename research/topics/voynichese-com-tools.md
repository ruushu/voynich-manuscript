# 解析ツール (voynichese.com / ivtt / voynich.ninja)

本文を「検索・可視化・閲覧」するための主要オンラインツール／フォーマット／コミュニティを扱う。ヴォイニッチ手稿（Beinecke MS 408）の本文は未解読だが、研究者は機械可読化された転写データと専用ツールを使って統計・分布・パターンを調べている。以下の3つはその中核的なインフラである。

---

## 1. voynichese.com（Manuscript Browser／インタラクティブ可視化ツール）

### 誰が / いつ / どこで（媒体）
- 媒体: Webアプリ（https://www.voynichese.com/ ）。シングルページアプリで、手稿ページ（f1r〜f116v 等）を切り替えながら閲覧する。
- 作者: **未確認**。サイト内に明示的な About/credits ページを今回の取得では確認できなかった。研究コミュニティでは2014年頃から言及されており、ciphermysteries（Nick Pelling のブログ）など複数の解説で「研究者が頻繁に参照する標準的な可視化ツール」として扱われている。具体的な開発者名は信頼できる一次ソースで確定できなかったため断定しない。

### 主張・手法・主要な貢献の要約
- 目的は「解読の主張」ではなく、**本文の語・グリフパターンの分布を視覚的に探索できるようにすること**。
- ある語（例: 星の名前として議論される語など）を入力すると、その語が手稿全体のどこに出現するかをハイライト表示し、再出現箇所を一望できる。
- 複数のフィルタ機能（ページ別、クワイア＝折丁別、いわゆる「言語A／言語B」分類別など）で表示を絞り込める。
- 特定のグリフパターンを色分け（レイヤー機能）して、文字の振る舞いを視覚化できる。

### 具体例・根拠
- ciphermysteries 系の解説によれば、voynichese.com は「色分けレイヤーで特定グリフパターンを表示」「複数フィルタで語検索」「ページ／クワイア／言語分類でのフィルタリング」に対応する、とされる。
- 検索結果上でも「type in words to see where they appear elsewhere in the text（語を入力すると本文の他の出現箇所が分かる）」可視化ツールとして紹介されている。

### 批判・評価・現在の位置づけ（支持／否定／未決）
- **支持（ツールとしての有用性は広く認知）**。解読の是非とは無関係に、本文の反復性・分布の偏り・「言語A／B」の差異などを直感的に確認する道具として研究者・愛好家に広く使われている。
- 一方で、表示の基礎となる転写データ（どの版を採用しているか）の明示が乏しい点、作者・更新状況が外部から追いにくい点は限界。可視化の見え方は採用転写に依存するため、結論を出す際は元データの確認が必要。

### ヴォイニッチ解読への含意
- 「同じ語が近接して繰り返される」「ページや図版の種類ごとに語彙が偏る」といった、ヴォイニッチ本文特有の統計的性質を素早く確認できる。これらは「自然言語か／暗号か／無意味な羅列（ホークス説）か」という根本論争の材料を提供するが、ツール自体はどの説も主張しない中立的な探索環境である。

---

## 2. ivtt（IVTFF フォーマットの前処理ツール）

### 誰が / いつ / どこで（媒体）
- 作者: **René Zandbergen**（オランダの研究者、voynich.nu の主要編集者。Gabriel Landini と共に EVA アルファベットを設計した人物）。
- 公開: voynich.nu（http://www.voynich.nu/software/ ）。2017年以降の転写データ近代化プロジェクトの一環。C言語で書かれた汎用テキスト処理ツールで、標準ライブラリでコンパイル可能（Linux/Ubuntu でテスト済み）。
- 媒体: ソースコード＋仕様書 PDF（IVTFF_format.pdf）として配布。

### 主張・手法・主要な貢献の要約
- **IVTFF（Intermediate Voynich Transcription File Format）= 転写ファイルの標準中間フォーマット**を定義し、**ivtt はその前処理ツール**という位置づけ。
- IVTFF の特徴:
  - ページ開始行と専用のロケーション行（P/L/C/R の4ロケーションタイプ）を持つ。
  - メタデータ（どの転写者の読みか、手の識別、不確実箇所のマーク等）を埋め込める。
  - 複数アルファベット（EVA など）に対応。
  - 最新版はバージョン1.7。バージョン1.3以降では Lisa Fagin Davis による「複数の筆写者の手（hands）」識別タグも処理できる。
- ivtt の機能: IVTFF ファイルを読み込み、**メタデータを任意の組み合わせで除去**したり、**メタデータ条件に基づいて本文の一部を選択／削除**したりできる。これにより、解析プログラムが扱いやすい「素のテキスト」を切り出せる。

### 具体例・根拠
- voynich.nu の README: 「ivtt は IVTFF フォーマット（v1.5〜1.7）のファイルを読み込み処理する汎用テキスト処理ツール」。
- transcr.html: IVTFF とその目的は「The aim of this is to allow computer software to analyse the text（コンピュータソフトウェアが本文を解析できるようにすること）」と明記。

### 批判・評価・現在の位置づけ（支持／否定／未決）
- **支持（事実上の標準フォーマット／インフラ）**。voynich.nu の主要転写ファイルはすべて IVTFF 形式で提供され、テキスト統計研究の標準入力になっている。
- 否定論はほぼない（フォーマット／ツールであり、解読主張ではないため）。論点があるとすれば「どの転写を真とするか」だが、それは ivtt の責任範囲外。

### ヴォイニッチ解読への含意
- 解読研究の「土台」。語頻度・n-gram・エントロピー・条件付き分布などの統計解析は、まず転写を機械可読な統一形式に整える必要があり、IVTFF＋ivtt がその前処理を担う。データの再現性・比較可能性を高める基盤的貢献。

---

## 3. voynich.ninja（研究コミュニティ／議論フォーラム）

### 誰が / いつ / どこで（媒体）
- 媒体: Webフォーラム（https://www.voynich.ninja/ 、MyBB 製）。
- 運営: 今回取得したトップページには管理者名の明示はなかった（**運営者名は今回のソースでは未確認**）。コミュニティでは Koen Gheuens らアクティブな研究者の名が頻繁に挙がるが、創設者・管理者の確定情報は一次ソースで取れなかった。
- 設立時期: **今回のソースでは正確な年は未確認**（2016年には既に稼働していたことが投稿から推測される程度）。旧来の voynich.net メーリングリスト文化を引き継ぐ位置づけで語られることが多い。

### 主張・手法・主要な貢献の要約
- ヴォイニッチ手稿に関する**学際的な議論プラットフォーム**。理論・解釈、天文学（図版）、テキスト分析、植物・図像、物理材料、来歴・歴史、暗号・古文書学など体系的なカテゴリに分かれる。
- 「すべての理論・解決案はここへ」という設計で、新説の検証・反証・データ共有が日常的に行われる。

### 具体例・根拠
- フォーラム構成: Voynich Research（News / Theories & Solutions / Astronomy / Analysis of the text / Marginalia / Physical material / Imagery / Provenance & history）、Library and Research（Library / Codicology & paleography / Cryptography / Medieval topics）、Water Cooler（雑談）。

### 批判・評価・現在の位置づけ（支持／否定／未決）
- **支持（現在最も活発なコミュニティの一つ）**。新しい解読主張（例: 各種「解読した」報告）が出るたびに、ここで統計・古文書学的根拠が即座に検証され、ほとんどが反証される「査読的フィルタ」として機能している。
- 限界: 査読誌ではなく非公式フォーラムであるため、議論の質は投稿者依存。匿名性や運営透明性に関する指摘も外部ブログで散見される。

### ヴォイニッチ解読への含意
- 単独ツールではないが、voynichese.com（可視化）や voynich.nu（データ・ivtt）と組み合わせて使われる「人的インフラ」。新説が出ると、データツールで即座に検証 → フォーラムで集団査読、という流れが解読研究の事実上の標準サイクルになっている。

---

## 3ツールの関係（まとめ）
- **voynich.nu（Zandbergen）= データとフォーマットの供給源**: 転写ファイルを IVTFF 形式で提供し、ivtt で前処理できる。
- **voynichese.com = ブラウザ上での可視化・探索**: 転写データを視覚的に検索・ハイライト・フィルタ表示する。
- **voynich.ninja = 議論・集団査読の場**: 上記ツールで得た知見を共有し、新説を検証する。
- いずれも「解読を主張するもの」ではなく、**未解読の本文を客観的に調べ、誤った解読主張を素早く反証するための共通インフラ**という位置づけ。

## 背景補足: 転写データ（EVA と Takahashi 転写）
- **EVA（Extensible/European Voynich Alphabet）**: Gabriel Landini と René Zandbergen が設計（Jacques Guy の貢献）。アルファベット文字のみでヴォイニッチのグリフを表現する方式で、機械解析に適する。上記ツールの多くがこの表記を基礎にする。
- **Takeshi Takahashi 転写（コード TT）**: 日本人研究者 Takeshi Takahashi が EVA を用いて作成した、初の「ほぼ完全」な転写。ベンチ字／台座字は「大文字 EVA」で表現。Landini-Stolfi Interlinear file（複数転写を1行ずつ並べた版）に1999年版が取り込まれ、**多くのテキスト解析の事実上の標準ソース**になった。

---

## 出典（取得日: 2026-06-25）
- Voynichese — Manuscript Browser: https://www.voynichese.com/
- Voynich MS — Transliteration of the Text（René Zandbergen, voynich.nu）: https://www.voynich.nu/transcr.html
- voynich.nu software README: http://www.voynich.nu/software/000_README.txt
- IVTFF Format 仕様書 PDF（R. Zandbergen）: http://www.voynich.nu/software/ivtt/IVTFF_format.pdf
- The Voynich Ninja（フォーラム）: https://www.voynich.ninja/
- The Voynich Ninja — Takeshi Takahashi transcription スレッド: https://www.voynich.ninja/archive/index.php/thread-2040.html
- Cipher Mysteries（Nick Pelling、voynichese.com 等への言及）: https://ciphermysteries.com/
- Voynich manuscript — Wikipedia（背景・ツール群の位置づけ）: https://en.wikipedia.org/wiki/Voynich_manuscript
- Jorge Stolfi の色分け版（"Special words"、UNICAMP、関連可視化の先行例）: https://www.ic.unicamp.br/~stolfi/EXPORT/00-EXPORT/

注: voynichese.com の作者名・公開時期、voynich.ninja の創設者名・設立年は、信頼できる一次ソースで確定できなかったため「未確認」と記載した（捏造は行っていない）。
