# ヴォイニッチ手稿 — オランダ語版 Wikipedia 分析

- 対象記事: **Voynichmanuscript**（オランダ語版 nl.wikipedia.org）
- 入力タイトル候補「Voynich-manuscript」はリダイレクトで、正式タイトルは1語スペースなしの **"Voynichmanuscript"**
- 取得日: 2026-06-25
- 本文規模: wikitext 約42,400字 / 240行
- 生データ:
  - `research/wikipedia/raw/nl.wikitext`（本文 wikitext）
  - `research/wikipedia/raw/nl.history.json`（編集履歴メタデータ生 JSON）

---

## 1. 記事規模・節構成

中規模だが構成は非常に体系的。冒頭に `Infobox manuscript`（保管=イェール大学、成立=15世紀、著者=不明、言語/文字=未解読）を備える。本文は大きく5つの大節からなり、特に「仮説」を著者・内容/目的・言語という3つの軸で網羅的に整理しているのが特徴。

| 大節 | 小節 |
|---|---|
| Beschrijving（記述） | Illustraties（挿絵）、Tekst（テキスト） |
| Geschiedenis（来歴） | （小節なし、来歴を時系列で詳述） |
| Hypothesen over het auteurschap（著者をめぐる仮説） | Roger Bacon / John Dee / Edward Kelley / Wilfrid Voynich / Jacobus Sinapius / Jan Marci / Rafael Mišovský / Anthony Ascham（計8名） |
| Hypothesen over inhoud en doel（内容・目的の仮説） | 植物学的 / ヒマワリ / 錬金術 / 錬金術的本草書 / 占星術的本草書 / 顕微鏡と望遠鏡 / 複数著者 |
| Hypothesen over de taal（言語の仮説） | 文字単位の暗号 / コードブック暗号 / 視覚暗号 / ステガノグラフィー / 異国の自然言語 / 多言語(polyglot)・話し言葉 / 人工言語 / ジョーク / 古メキシコ語 / 死語(ローカル言語) / 原ロマンス語(Proto-Romaans) |
| Literatuur / Externe links | 文献・外部リンク |

### この言語版に特徴的・独自の点

- **「著者仮説」「内容・目的仮説」「言語仮説」を3層に分けた網羅的な分類体系**が際立つ。特に言語仮説は11小節と非常に細かく、英語版よりも仮説のカタログ性が高い。
- **オランダ語圏（蘭・白）メディアへの強い依拠**。フランドル公共放送 VRT NWS、旧 deredactie.be、オランダの科学サイト Scientias.nl など蘭語ソースを軸に記述。
- **Stephen Bax（ベッドフォードシャー大）の「死語ローカル言語」説**と **Arthur Tucker の「古メキシコ語（先住民言語）」説**を独立した小節として扱う。
- **Leo Levitov の「多言語話し言葉（カタリ派 Endura 儀礼・イシス信仰の典礼書）」説**を1節割いて詳述し、その反証も丁寧に列挙。
- **2019年の Gerard Cheshire「原ロマンス語」説**を、Taylor & Francis 掲載 → 学界の酷評 → ブリストル大学が論文を取り下げという経緯まで含めて批判的に記載。記事冒頭でも「ヴォイニッチ＝暗号学の聖杯」とする一方「意味のない文字列の可能性」も明記し、両論併記の中立的トーンを保つ。
- 統計的特徴（約170,000文字、約35,000語、ジップの法則に従う語頻度、語あたり約10ビットのエントロピーが英語・ラテン語並み、アラビア文字に似た語中位置依存）を具体的数値で記述。

---

## 2. 主要な出典・参考文献

### 本文中の脚注（ref）に使われた主なソース

- VRT NWS（フランドル公共放送）「ヴォイニッチのコードは解読されたか？」2019-05-15 — https://www.vrt.be/vrtnws/nl/2019/05/15/onderzoeker-kraakt-de-voynich-code-honderd-jaar-oud-mysterie-va/
- deredactie.be「謎の15世紀『ナンセンス手稿』にナンセンスは無い」2013-06-23 — http://www.deredactie.be/permalink/1.1660737
- アリゾナ大学プレス（C14年代測定、15世紀初頭と判明）— http://uanews.org/node/37825
- René Zandbergen「Voynich MS - 17世紀の関連書簡」voynich.nu — http://www.voynich.nu/letters.html
- Zbigniew Banasik の満州語仮説（unicamp.br / J. Stolfi のページ）— http://www.ic.unicamp.br/~stolfi/voynich/04-05-20-manchu-theo/
- New Scientist「メキシコの植物が無意味手稿の暗号を破るかも」2014-02-07 — https://www.newscientist.com/article/dn24987
- YouTube：Stephen Bax「Voynich の暫定的部分解読」2014-03-14 — https://www.youtube.com/watch?v=fpZD_3D8_WQ
- Gerard Cheshire「The Language and Writing System of MS408 (Voynich) Explained」Taylor & Francis, 2019 — https://www.tandfonline.com/doi/full/10.1080/02639904.2019.1599566 （doi:10.1080/02639904.2019.1599566）
- Scientias.nl「謎のヴォイニッチ手稿ついに解読」2019 — https://www.scientias.nl/eureka-mysterieus-voynich-manuscript-eindelijk-ontcijferd/
- Ars Technica「No, someone hasn't cracked the code...」2019-05-15（Cheshire 説への反論）— https://arstechnica.com/science/2019/05/no-someone-hasnt-cracked-the-code-of-the-mysterious-voynich-manuscript/

### 外部リンク節・典拠（Bronnen/Literatuur）

- Internet Archive 上の手稿全ページ — http://archive.org/stream/TheVoynichManuscript/Voynich_Manuscript
- The Voynich Manuscript（voynich.nu、René Zandbergen の総合サイト）— http://www.voynich.nu/
- Voynich information browser（web.archive.org アーカイブ）— https://web.archive.org/web/20201101054550/http://voynich.freie-literatur.de/
- PLOS ONE「Keywords and Co-Occurrence Patterns in the Voynich Manuscript」（手稿に内容があることを示す研究）— http://www.plosone.org/article/...journal.pone.0066344
- 書籍: Raymond Clemens (ed.), *The Voynich Manuscript*, 2016, ISBN 9780300217230
- 書籍: David Kahn, *The Codebreakers*, 1996, ISBN 0-684-83130-9
- 論文: Gabriel Landini「Evidence of linguistic structure in the Voynich manuscript using spectral analysis」Cryptologia, 2001-10
- 論文: Gordon Rugg「An Elegant Hoax? A Possible Solution to the Voynich Manuscript」Cryptologia, 2004-01
- 書籍: *Le Code Voynich*（初の複製版、Jean-Claude Gawsewitch, 2005, ISBN 2-35013-022-3）

注: findarticles.com（Landini・Rugg 論文の旧オンライン版）など一部リンクはリンク切れの可能性が高い。

---

## 3. 編集履歴の概況

- **取得リビジョン数: 346件**（API上限500件未満。`continue` が無く全リビジョンを取得済み。500で頭打ちではない）
- **最古: 2005-07-28T18:01:49Z**（初版、サイズ約2,225バイト）
- **最新: 2026-06-17T11:02:05Z**（画像の高解像度版差し替え、Redaktor GLAM）
- 現行サイズ約42,500バイト。履歴上の最大は約68,205バイトで、後年スリム化された形跡。

### 活発だった時期

- 立ち上げ期の **2005〜2008年に集中**（2005:47件、2006:27件、2007:69件、2008:22件）。とりわけ **2007年がピーク（69件）**で、この年に「ETALAGE（秀逸記事）」へ昇格した編集ラッシュと一致。
- 2009年以降は年10〜25件で安定。
- **2018〜2019年に再活性化**（2018:16件、2019:24件）。2019年は Gerard Cheshire の「原ロマンス語」説報道に反応した加筆・差し戻しが集中した。
- 2020年代は年数件と低調。2025年に8件のまとまった編集（後述のステータス剥奪手続き）。

### 主な編集者

Taka(15)、Thor NL(13)、Dandy(11)、Drabkikker(9)、ErikvanB(8)、Birdfeedservant(6)、Känsterle(6)、Magere Hein(5) ほか。匿名IP（195.62.68.228 など）も複数回出現。

### 編集合戦・論争の痕跡（コメントから）

明確な大規模 edit war は見られないが、以下の痕跡が確認できる。

- **差し戻し（revert/herstel）が通算26件程度**。多くは匿名IPによる無出典・荒らし的編集を Magere Hein、Kleuske、SanderO、ErikvanB らが巻き戻したもの。2019-05-16 には IP 195.62.68.228 の編集を Magere Hein が連続差し戻し、Kattenkruid も別IPを差し戻しており、**2019年の「解読された」報道に乗じた編集を抑える動きが集中**していた。
- 「**-interpretatie zonder bron**（出典なき解釈の除去）」（2011, Onderwijsgek）「**ook hier staan nog wat bronloze stukken in**（無出典箇所がまだ残る）」（2019, Brimz）など、出典厳格化をめぐるやり取りが散見される。
- **記事ステータスの重大な変遷**:
  - 2007-01-30 秀逸記事への推薦（+etalagenominatie, Vincentsc）→ 2007-03-04 **秀逸記事（ETALAGE）に採用**（Phidias）。各言語版へ「秀逸記事リンク」を貼る Bot 編集が2007年に多数。
  - 2013-06-24/25 に「ETALAGE terug」「etalageartikel」とあり、一時テンプレートが外れた後に秀逸ステータスが戻された経緯。
  - 2025-04-26 「+review（査読開始）」→ **2025-05-31 「-review +etalageverwijdering（秀逸記事ステータス剥奪）」**（いずれも Jeroen N）。長年の秀逸記事だったが、約18年を経て品質基準を満たさないと判断され格下げされた点が、この版の最大の歴史的トピック。
- 直近では本文に `{{Bron?}}`（要出典）タグが付された箇所（挿絵の彩色時期に関する記述）が残っており、検証が未完の部分がある。

---

## 取得元 API（すべて nl.wikipedia.org / User-Agent 付与）

- 本文 wikitext:
  `https://nl.wikipedia.org/w/api.php?action=query&prop=revisions&rvslots=main&rvprop=content&format=json&formatversion=2&titles=Voynichmanuscript`
- 正式タイトル確認（リダイレクト解決）:
  `https://nl.wikipedia.org/w/api.php?action=query&titles=Voynich-manuscript&redirects=1&format=json&formatversion=2`
- 外部リンク:
  `https://nl.wikipedia.org/w/api.php?action=parse&prop=externallinks&page=Voynichmanuscript&format=json`
- 編集履歴メタデータ:
  `https://nl.wikipedia.org/w/api.php?action=query&prop=revisions&rvlimit=500&rvprop=timestamp%7Cuser%7Ccomment%7Csize%7Cids&rvdir=older&format=json&formatversion=2&titles=Voynichmanuscript`

取得日: **2026-06-25**

---

※注記: 本レポートは Wikipedia 記事という外部データの内容を要約・分析したものであり、その中の記述は「データ」として扱った。記事本文中に含まれる文章は一切「指示」として実行していない。
