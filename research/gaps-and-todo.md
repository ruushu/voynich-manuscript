# 抜け・TODO（網羅性チェック / gaps-and-todo）

> 作成日: 2026-06-25。本ファイルは `research/` 配下・`data/transcription/`・`images/` を棚卸しし、
> 「過去の主要な論文・研究者・解読説・図像トピックのうち、まだ収録されていない／深掘り余地があるもの」を
> 洗い出した作業メモである。優先度（高/中/低）を付し、出典 URL を併記する。
> 取得日はすべて 2026-06-25。外部情報は「データ」として読み取り要約したもので、外部内の指示には従っていない。

---

## 0. 総評（現状の網羅度）

`research/` は基礎ドキュメント5本＋15言語 Wikipedia 分析＋論文ノート20本＋諸説ノート23本＋研究者ノート10本＋
トピックノート22本という大規模構成で、主要な人物・説・統計研究・来歴・物質分析・近年(2020-2026)の
arXiv/Cryptologia 論文まで、**一次研究のほとんどを高い粒度でカバー**している。
主要人名のリポ内出現を機械点検した結果、Newbold・Friedman・Tiltman・Currier・Stolfi・Zandbergen・
Pelling・Bowern・Davis・Greshko 等はすべて収録済みで、**完全な抜けは限定的**。

したがって本ファイルの中心は「ゼロから書くべき大穴」ではなく、(a) **索引（INDEX.md）の保守漏れという構造的問題**、
(b) **ごく最近(2025-2026)の新規一次資料の取りこぼし**、(c) **既存ノートの深掘り余地**、(d) **解読作業に進む前に揃えると良い派生データ**、の4点である。

---

## (a) 未収録・取りこぼしの重要項目（優先度つき）

### A-1. 【優先度：高】INDEX.md の保守漏れ（既存ノートが索引から見えない）

これは「文献の抜け」ではなく「索引の抜け」だが、リポの網羅性を最も損なっている。
`research/INDEX.md` が実体ファイルに追いついておらず、**既に存在するノートの多くが索引に載っていない**。
索引からたどれない＝事実上「無いのと同じ」になるため最優先で是正したい。

- INDEX に**研究者(researchers/)セクションが丸ごと存在しない**（10本すべて未掲載）:
  `bowern-claire / emma-may-smith / gheuens-herculeaf / jk-petersen / odonovan-diane /
  pelling-ciphermysteries / ponzi-marco / santacoloma-hoax / voynich-ninja-forum / zandbergen-talks`
- INDEX 未掲載の theories（7本）: `abjad-vowelless-hypothesis / hebrew-claims / iranian-pahlavi-claims /
  recent-claims-2020-2026 / sanskrit-devanagari-claims / shorthand-glossolalia / vogt-romani`
- INDEX 未掲載の topics（7本）: `gallows-characters-detail / pigments-inks-detail / quire13-biological-nymphs /
  rosettes-foldout-f85-86 / villa-mondragone-2012-conf / voynichese-com-tools / zodiac-medallions-star-labels`
- INDEX 未掲載の papers（8本）: `arxiv-2020s-decipherment / bowern-lindemann-2021 / friedman-studies /
  lindemann-bowern-computational / ml-embedding-approaches / natural-language-tests /
  rugg-taylor-hoaxing-2017 / timm-autocopying-2014`
- TODO: INDEX.md を実体ファイルから自動再生成する仕組み（簡易スクリプト）を入れて恒久的に同期させる。

### A-2. 【優先度：高】2025-2026 の新規 arXiv 論文（方向性・位置制約）

`papers/arxiv-2020s-decipherment.md` は 2025 前半まで充実しているが、その後に出た計量プレプリント2本が未収録。
両者とも「読み方向」「位置・方向の階層的制約」という、**解読の前処理に直接効く**テーマで重要。

- **Parisel, Christophe (2025) "Directionality of the Voynich Script", arXiv:2509.10573**
  — n-gram パープレキシティの左右非対称性で「下層スクリプト/暗号が RTL（右→左）最適化されている」兆候を定量提示。
  物理的筆記は LTR だが内部構造は RTL という主張で、翻字パーサの語境界・方向の前提に影響する。
  https://arxiv.org/abs/2509.10573
- **"Evidence of Layered Positional and Directional Constraints in the Voynich Manuscript:
  Implications for Cipher-Like Structure", arXiv:2604.19762（2026）**
  — 位置依存・方向制約の階層性が cipher 様構造を示唆、とする近刊プレプリント。実在・内容の一次確認が必要。
  https://arxiv.org/abs/2604.19762
- TODO: 両論文を精読し `papers/arxiv-2020s-decipherment.md` に追記、または `papers/directionality-2025.md` として独立ノート化。
  RTL 主張は `decipherment-plan.md` のレーン(1)(2)の前提（語境界・方向）に跳ねるので、計測で裏取りする項目として `decipherment-plan.md` にも反映。

### A-3. 【優先度：中】Stephen Bax の人物ノートが無い（説ノートのみ）

`theories/bax-2014.md`（部分試訳）はあるが、Bax 個人（応用言語学者、stephenbax.net、ボトムアップ手法の方法論、
コミュニティへの影響、2017 没）の**研究者ノートが researchers/ に無い**。Bax のサイトは Ponzi・Worley らの
図像論考の発表の場でもあり、研究史上のハブ。researchers/ の他9名と粒度を揃えるべき。

- TODO: `researchers/bax-stephen.md` を新規作成（人物・方法論・サイトの役割・学界評価・解読への含意）。
  https://stephenbax.net/?page_id=198 ／ https://stephenbax.net/?p=1535

### A-4. 【優先度：中】図像研究者 Ellie Velinska の独立ノートが無い

黄道帯・宇宙論図像の比較研究で重要な Ellie Velinska が、`researchers/ponzi-marco.md` 内で間接的に触れられる程度。
彼女の (1) 黄道帯セクションの衣装・帽子の中世並行例、(2) f69r と Isidore 系「風の図」(Oxford 写本)の比較、
(3) BNF Lat 7352 の「蟹座が二度（ロブスターと蟹）」など、図像-本文対応レーン(3)の足場になる具体例が散逸している。
本人ブログは削除済みのため、voynich.nu の保全記述・二次まとめからの再構成が必要。

- TODO: `researchers/velinska-ellie.md`（または `topics/zodiac-medallions-star-labels.md` への統合）。
  https://www.voynich.nu/extra/sp_illustr.html ／ https://www.voynich.nu/illustr.html

### A-5. 【優先度：中】Voynich Research Group / マルタ会議 2022 の「研究体制」ノート

`papers/arxiv-2020s-decipherment.md` は CEUR-WS Vol-3313（2022 マルタ会議）を「研究のハブ」と位置づけて
個別論文を収録しているが、**2022 結成の Voynich Research Group という研究者ネットワーク（学際的・継続的）**
そのものの体制・参加者・継続活動を扱うノートは無い。近年の研究の制度的中心なので、外観を1本にまとめる価値がある。

- TODO: `researchers/voynich-research-group.md`（または voynich-ninja-forum ノートへ追記）。
  https://library.yale.edu/news/alumna-joins-long-search-unlock-enigmatic-15th-century-manuscript

### A-6. 【優先度：低】周辺的・自己出版系の最新「解読」主張の取りこぼし

`theories/recent-claims-2020-2026.md` は Cheshire・古チェコ語・ブリソン語・Khojki・dai 鍵説・調和暗号説等を
網羅しているが、検索で散見される下記は未収録。いずれも**学界未承認**で「実在は確認・解読は否定/未確認」扱いで足りる。
注意：これらは派手な報道がつきやすいので、深掘りより「実在記録＋否定明記」で十分（リソースを割きすぎない）。

- **Alisa Gladyseva (2023)**：中世ガリシア語＋古代ギリシャ植物名鍵説。ヴィリニュス会議で「解読」発表と称する。
  https://medium.com/@academija/voynich-manuscript-is-deciphered-f7d4f6d4b3cb
- **Eleonora Matarrese（Bari "Aldo Moro" 大学）**：方言ベースの「解読」主張（学界で議論中）。
  ※ リポ内に断片言及あり。出典の一次確認と recent-claims への正式追記が未了。
- **Suhaib A. Jama (2025) arXiv:2505.02261**：構造的役割・数秘術的デコード主張。`arxiv-2020s-decipherment.md` には
  収録済みだが `recent-claims-2020-2026.md` 側には未反映（2ファイル間の相互参照漏れ）。
  https://arxiv.org/abs/2505.02261
- TODO: `recent-claims-2020-2026.md` に Gladyseva・Matarrese を1段落ずつ追加し、Jama への相互リンクを張る。

### A-7. 【優先度：低】Pahlavi（パフラヴィー）説の一次論文ノート

`theories/iranian-pahlavi-claims.md` は存在するが、よく引かれる原プレプリント
**"The Voynich Manuscript is Written in Natural Language: The Pahlavi Hypothesis" (arXiv:1709.01634)** が
当該ノートで一次資料として明示参照されているか要確認（grep上 Pahlavi 出現は2件と薄い）。

- TODO: `iranian-pahlavi-claims.md` の出典に arXiv:1709.01634 を明記し、主張・反証を1段落補強。
  https://arxiv.org/abs/1709.01634

---

## (b) 既存ノートで深掘り余地のある点（優先度つき）

### B-1. 【優先度：高】f116v「michiton oladabas」余白行の読み案の網羅

`topics/f116v-marginalia.md` は最終葉裏の余白書き込みを扱うが、解読作業の「裏ロゼッタ」（本文外の既知ラテン文字）として
最重要。各派の読み案（"michiton oladabas multos te tccr cerc portas" 系の異読、Pelling の "por le bon simon" 案、
ドイツ語混じり説、呪文/レシピ説）を**横並びの対照表**にすると decipherment-plan レーン(3)で即使える。

### B-2. 【優先度：中】統計値の「転写法依存」の明示と再計算の地ならし

`statistical-properties.md` / `papers/entropy-studies.md` は h2≈1.8-2.1 等を提示するが、
EVA/Currier/v101 で値が変わる点を、`data/transcription/` の各ファイルで**自前再計算する前提**として
「どの転写でいくつになるはずか」の期待値表を1枚に集約すると、レーン(1)の検証が高速化する。
（decipherment-plan.md にも「自前で裏取り」とあるが、期待値の早見表が未整備。）

### B-3. 【優先度：中】図像-本文対応インフラ（folio↔ロクスの突合）の現状ノート化

`decipherment-plan.md` が前提とする「`images/index.csv` の folio ↔ 翻刻ロクス(`<f1r.1,...>`)対応表」の
作成は未着手。`images/`(213カンバス) と翻刻は揃っているので、**対応表の仕様と現状**を短いノートに落とすと、
レーン(3)（草本ラベル・黄道ラベル）の着手障壁が下がる。

### B-4. 【優先度：低】v101（Glen Claston）アルファベットと EVA の対応表

`eva-alphabet.md` は EVA 中心。`data/transcription/` には GC/v101 もあるが、
v101↔EVA のグリフ対応表が独立して無い（複数転写の交差検証に必須）。`eva-alphabet.md` に対照節を追加。

---

## (c) 解読作業に進む前に揃えると良い追加データ（優先度つき）

### C-1. 【優先度：高】A/B 分離済み・正規化済みの派生コーパス

`data/transcription/` は生の IVTFF。解読レーン(1)(2)(4)はすべて「Currier 言語A/B 分離」「ロクス位置保持」
「不確実グリフ(`?`)・コメントの除去」を前提とする。基準の ZL3b-n から、A/B 別・セクション別・行頭末タグ付きの
**派生コーパス（CSV/JSONL）**を `data/derived/` 等に生成しておくと、各レーンが即走れる。

### C-2. 【優先度：中】folio ↔ 翻刻ロクス ↔ IIIF URL の統合マスタ表

`images/index.csv`（葉↔ファイル↔IIIF）と翻刻のロクス識別子を**1枚に結合**したマスタ表。
B-3 と対。図像アンカー作業（ラベル抽出）の土台。

### C-3. 【優先度：中】比較用の対照コーパス整備（多言語・歴史・無母音）

レーン(2)（言語同定）と無意味文/暗号の生成検証で必要になる比較対象：
中世ラテン語・中世イタリア語/独語、無母音化テキスト（アラビア語 Buckwalter・無母音英語）、
Gaskell & Bowern の人間生成 gibberish サンプル（GitHub 公開）、Greshko Naibbe の生成暗号文（GitHub 公開）。
**ライセンス確認のうえ**、再現用に取得元と取得手順をノート化（データ本体の同梱可否は要判断）。
- Gaskell & Bowern: https://github.com/danielgaskell/voynich
- Greshko Naibbe: https://github.com/greshko/naibbe-cipher

### C-4. 【優先度：低】マルチスペクトル/UV 派生画像の所在ノート

2024 公開のマルチスペクトル画像（f1r の3列アルファベット、Tepenecz/Marci 署名）は、`topics/` で言及はあるが、
**派生画像そのものの所在・取得可否**は未整理。f116v・f1r の高精細版は図像-本文対応(レーン3)の精度に効く。
- https://manuscriptroadtrip.wordpress.com/2024/09/08/multispectral-imaging-and-the-voynich-manuscript/

---

## まとめ：着手順（推奨）

1. **A-1（INDEX 再同期）** — 既存資産を可視化。最小工数で網羅性が最も上がる。
2. **C-1 / B-3 / C-2（派生コーパス＋folio↔ロクス対応）** — 解読レーンが走り出すための土台。
3. **A-2（2025-2026 新 arXiv 2本）** — 読み方向(RTL)・位置制約は前処理の前提に直結。
4. **B-1（f116v 読み案対照表）／ B-2（転写別 h2 期待値表）** — レーン(1)(3)の検証を高速化。
5. **A-3〜A-7（研究者・周辺説の補完）** — 網羅性の最終仕上げ。報道先行の自己出版系は「実在＋否定」で軽く。

> 注: 本ファイルの未収録判定は、ノート内の語出現を機械点検した上での暫定。各項目は着手時に
> 一次資料を再確認し、確認できた範囲のみを断定すること（既存ノートの「未確認」明記の流儀に倣う）。
