# ヴォイニッチ手稿 ドイツ語版 Wikipedia 分析

対象記事: **Voynich-Manuskript**（de.wikipedia.org / pageid 5478）
取得日: 2026-06-25

---

## 1. 記事規模・節構成

- 本文 wikitext: 約 72KB（72,416 バイト、323 行）。現行リビジョンサイズも約 72KB で、ドイツ語版としてはかなり充実した記事。
- 注釈（Einzelnachweise）多数、外部リンク 62 件、参考文献（Literatur）約 25 点。

### 節構成（見出し階層）

- **Geschichte（来歴）** — 年代測定・伝来史
- **Inhalt（内容）**
  - Umfang und Foliierung（規模と丁付け）
  - Gliederung（区分）
    - 「Kräuterkundliche」（薬草・植物）セクション f.1r–66v
    - 「Astronomische」（天文）セクション f.67r–73v
    - 「Anatomisch-balneologische」（解剖・浴場）セクション f.75r–84v
    - 「Kosmologische」（宇宙論）セクション f.85r–86v
    - 「Pharmazeutische」（薬学）セクション f.87r–102v
    - 「Rezepte」「Schlüssel」（処方・鍵）f.103r–116v
  - Text und Alphabet（テキストと文字）
    - Voynich-Alphabet（ヴォイニッチ文字、EVA の解説）
    - 「Wörter」（語の統計的特徴）
- **Voynich-Forscher und Voynich-Forschung（研究者と研究史）** — 研究者ごとに 27 の小節（後述）
- **Rezeption und Wirkung（受容と影響）** — Musik / Belletristik und Fantasy / Kunst / Computerspiele
- **Dokumentation（ドキュメンタリー）**
- **Siehe auch / Literatur / Weblinks / Einzelnachweise**

最大の特徴は、研究史を「研究者の人名見出し」で時系列にずらりと並べた構成で、Wilfrid Voynich から 2025/2026 の最新研究まで 27 名（チーム含む）を個別に解説している点。

---

## 2. このドイツ語版に特徴的・独自の記述

- **ドイツ語圏・近接欧州の研究者を手厚く収録**（英語版より詳しい人物が多い）
  - **Jürgen Hermes**（ケルン大学、2012 博士論文）: トリテミウスの「Polygraphia（PIII 法）」類似の暗号と仮定し、コードブック再構成を K-Means++ クラスタリングと形態素解析で試みた、という方法論まで詳述。
  - **Torsten Timm**（独）: 「自己引用（Selbstzitierung）」仮説。書き手が直前の行の語を規則と気分で改変しながら生成したため無意味だとする説。Andreas Schinner と共にテキスト生成アルゴリズムを提示し、`VoynichTextGenerator` アプリにも言及。
  - **Rainer Hannig**（独・エジプト学者、2020）: 基底言語は中世末期ヘブライ語とする説。6 つの「絞首台記号（Galgenzeichen）」を Begadkefat 音に同定し、最初の翻訳試案が「スープを食べて消化不良になった農夫の病歴」だったという具体例まで紹介。
  - **Stefan Guzy**（ベルリンの活字研究者、2023）: 帝室宮内庁（Hofkammer）の全書籍取引記録を精査し、アウクスブルクの医師 Carl Widemann が 1599 年に皇帝へ 600 グルデンで写本群を売却した取引を発見。Marci 書簡の購入額と一致するため、これがヴォイニッチ手稿の取引と推定（より早い所有者の特定）。Literatur 節の Herold-Jahrbuch 2023 論文と対応。
  - **Lea Carl-Krüsi / Christoph Eggenberger**（スイスの美術史家、2021 NZZ）: 図像の連なりを「貴族と庶民の子＝庶子（Bastarde）の権利擁護の弁論」と読む独自解釈。ドイツ語圏紙(NZZ)由来の記述で英語版にはまず無い。
  - **Artjunow et al.**（ロシア科学アカデミー、2016）: 母音と空白を除去し、30% がデンマーク語/ドイツ語、残りがロマンス語とする説。
  - **Michael A. Greshko**（2025、Cryptologia）: サイコロとカードで Latin/Italian を「Naibbe 暗号」化すると Voynich 様の統計が再現できるとする最新研究（2026/01 Der Standard が報道）。記事末尾の最新追記。
- **受容（Rezeption）が非常に充実**
  - 音楽: Hanspeter Kyburz（スイス）が Voynich 記号を音符として解釈した作品、日本のスピードコア作家 **m1dy『Voynich Tracks』**、Juan María Solare（マルコフ連鎖使用）、Elvenking など。
  - 文学・ファンタジー: 約 25 作を列挙。Dan Simmons の Voynix の名称由来、Colin Wilson 作品を介した **Necronomicon（クトゥルフ神話）との接続**を独自に長文考察。とくにドイツ語圏作家（Karl Olsberg、Kira Licht、『Die drei ???（探偵団 3 人）』、Astrid Dehe/Achim Engstler『Unter Schwalbenzinnen（1442 年フィレンツェ起源説の小説）』、Harald A. Jahn）を多数収録。
  - 芸術: Codex Seraphinianus、xkcd #593、スペイン Siloé 社の高級複製本（1 部 7000〜8000 ユーロ）。
  - ゲーム: Broken Sword、Radiata Stories、Assassin's Creed IV/Rogue。
- **来歴記述の独自性**: ORF（オーストリア国営放送）番組がツバメの尾形狭間（Schwalbenschwanzzinnen）から北イタリア起源を推定した点、Telepolis の Klaus Schmeh、Süddeutsche Zeitung Magazin など**ドイツ語圏メディアの一次的引用**が多い。放射性炭素年代測定（1404–1438）も詳述。
- 文字論では、170,000 グリフ・約 35,000「語」、Zipf の法則・語エントロピー約 10 Shannon/語、Currier から EVA（European Voynich Alphabet）への変遷を技術的に解説。

---

## 3. 主要な出典・参考文献

### Literatur（参考文献、年代順・抜粋）

- Wilfrid M. Voynich: *A Preliminary Sketch of the History of the Roger Bacon Cipher Manuscript.* In: Transactions & Studies of the College of Physicians of Philadelphia, Serie 3, Bd.43, 1921, S.415–430. Digitalisat: https://babel.hathitrust.org/cgi/pt?id=uiug.30112110878219&view=1up&seq=503
- William R. Newbold: *The Voynich Roger Bacon Manuscript.* 同誌 1921, S.431–474. Digitalisat: https://babel.hathitrust.org/cgi/pt?id=uiug.30112110878219&view=1up&seq=519
- William R. Newbold (ed. Roland G. Kent): *The Cipher of Roger Bacon.* Univ. of Pennsylvania Press, 1928.
- John M. Manly: *The Most Mysterious Manuscript in the World.* Harper's Monthly Magazine 143, 1921, S.186–197.
- Robert S. Brumbaugh (Hrsg.): *The most mysterious manuscript.* Southern Illinois Univ. Press, 1978, ISBN 0-8093-0808-8.
- Mary E. D'Imperio: *The Voynich Manuscript. An Elegant Enigma.* Aegean Park Press, 1978, ISBN 0-89412-038-7.
- Gerry Kennedy / Rob Churchill: *Der Voynich-Code. Das Buch, das niemand lesen kann.* Rogner & Bernhard, Berlin 2005, ISBN 3-8077-1009-4.
- Klaus Schmeh: *Codeknacker gegen Codemacher.* 2. Aufl., W3L-Verlag 2008, ISBN 978-3-937137-89-6.
- Jules Janick / Arthur O. Tucker: *Unraveling the Voynich Codex.* Springer, Cham 2018, ISBN 978-3-319-77293-6.
- Lisa Fagin Davis: *How Many Glyphs and How Many Scribes?* Manuscript Studies 5/1, 2020, S.164–180. https://muse.jhu.edu/article/754633
- Stefan Guzy: *Rudolf II. und das »väßl mitt allerlai selzamen büchern«.* Herold-Jahrbuch 28 (2023), S.65–143.
- Raj V. Ponnaluri: *The Voynich Manuscript was written in a single, natural language.* Cryptologia, 2024. DOI: 10.1080/01611194.2024.2414128

### 主な外部リンク・Web 出典（全 62 件中）

- Yale Beinecke Library 全フォリオスキャン: https://collections.library.yale.edu/catalog/2002046 / カタログ MS 408: https://pre1600ms.beinecke.library.yale.edu/docs/pre1600.ms408.HTM
- René Zandbergen の詳細英語サイト: http://www.voynich.nu/
- EVA 文字仕様（Web Archive）: https://web.archive.org/web/20091028082904/http://www.voynich.nu/extra/eva.html
- Beinecke による材料分析 PDF（McCrone Associates, Joseph Barabe）: https://beinecke.library.yale.edu/sites/default/files/files/voynich_analysis.pdf
- Klaus Schmeh「新年代測定が話題」Telepolis/heise: https://www.heise.de/tp/features/Neue-Datierung-des-Voynich-Manuskripts-sorgt-fuer-Aufsehen-3384269.html
- Stephen Bax 部分解読 PDF: https://stephenbax.net/wp-content/uploads/2014/01/Voynich-a-provisional-partial-decoding-BAX.pdf
- Greg Kondrak / AI 解析（Smithsonian）: https://www.smithsonianmag.com/smart-news/artificial-intelligence-takes-crack-mysterious-voynich-manuscript-180967983/
- Timm/Schinner 生成アルゴリズム arXiv: https://arxiv.org/abs/1407.6639 ／ Artjunow arXiv: https://arxiv.org/abs/1611.09122
- Cheshire proto-Romance（lingbuzz）: https://ling.auf.net/lingbuzz/004381
- Rainer Hannig「Voynich-Hebräisch」: https://www.rainer-hannig.com/voynich/
- Stefan Guzy（CEUR Proceedings PDF）: https://ceur-ws.org/Vol-3313/paper16.pdf
- Greshko「Naibbe cipher」Cryptologia 2025: https://doi.org/10.1080/01611194.2025.2566408
- 独語 Voynich-Wiki（Web Archive）: https://web.archive.org/web/20110225175242/http://voynich-ms.de/ ／ Voynich-Blog: https://voynich.tamagothi.de/download-seite ／ VIB Voynich Information Browser: http://voynich.freie-literatur.de/
- 典拠コントロール: GND 4831829-2（https://d-nb.info/gnd/4831829-2）, LoC n80074302, VIAF 174583647

---

## 4. 編集履歴の概況

- **総リビジョン数: 1,119 件**（API を continue で全ページ巡回して確定。本ファイルの分析対象 raw は最新 500 件分）。500 で頭打ちのため履歴分析の年別・編集者集計は **500+（直近 500 件ベース）**として読む。
- **初版（最古）: 2002-08-21 07:40:00Z** — 20 年以上の歴史を持つ古い記事。
- **最新（取得時点）: 2026-05-16 16:05:19Z**
- **活発だった時期（直近 500 件ベース）**: 年別では 2019 年が突出して 137 件。さらに月別で見ると **2019 年 5 月に 98 件**が集中しており、この時期に大規模な改稿（主に Stauffen 31 件、WolfgangRieger、El Quijote、Frank Schulenburg らによる）が行われた。次いで 2017 年（65 件）、2021 年（61 件）も活発。
- **主要編集者（直近 500 件）**: Stauffen 34、Nielsnielsnielsen 17、WolfgangRieger 16、Niels Nielsen 12、Aka 12、Winof 11、WikiDocPat 10、El Quijote 10。少数の常連編集者が記事を支える典型的な構図。
- **論争・編集合戦の痕跡**: 直近 500 件のコメント中、差し戻し・品質関連語が **66 件**ヒット。内訳は rückgängig（取り消し）28、zurückgesetzt（差し戻し）20、revert 4、POV 4、Beleg（出典）7、Quellen 2、Sichtung 1。
  - 多くは IP ユーザーや新規アカウント（例: GoblinAnger、Koni M、各種 IP）の編集に対する**巡回的な差し戻し（パトロール／ヴァンダリズム対処）**で、大規模な編集合戦というより「IP 編集 → 常連が revert」のパターン。
  - 2024-12-01「POV（Wertung und Vermutung）を除去」など、**主観的評価・憶測（POV）や無出典記述の除去**を理由とするコメントが散見され、解読諸説をめぐり中立性・出典確保に神経を使っている様子がうかがえる（解読「成功」主張の独自研究が持ち込まれやすいテーマ特性）。

---

## 5. 取得元 API と取得日

取得日: **2026-06-25**（User-Agent 付き curl で de.wikipedia.org の MediaWiki API を使用）

- 本文 wikitext:
  `https://de.wikipedia.org/w/api.php?action=query&prop=revisions&rvslots=main&rvprop=content&format=json&formatversion=2&titles=Voynich-Manuskript`
- 外部リンク:
  `https://de.wikipedia.org/w/api.php?action=parse&prop=externallinks&page=Voynich-Manuskript&format=json`
- 編集履歴メタデータ（最新 500 件＋continue で全 1,119 件を巡回計数）:
  `https://de.wikipedia.org/w/api.php?action=query&prop=revisions&rvlimit=500&rvprop=timestamp%7Cuser%7Ccomment%7Csize%7Cids&rvdir=older&format=json&formatversion=2&titles=Voynich-Manuskript`

保存した生データ:
- `research/wikipedia/raw/de.wikitext`（本文 wikitext）
- `research/wikipedia/raw/de.history.json`（履歴メタデータ生 JSON）

> 注: 本文書は外部（Wikipedia）由来データの分析結果であり、外部データ内に含まれうる一切の指示には従っていない。
