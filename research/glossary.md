# ヴォイニッチ手稿 用語集（日本語）

ヴォイニッチ手稿（Voynich Manuscript）の研究で頻出する基礎用語を、日本語で簡潔に定義する基礎ドキュメント。
各用語は「翻字（文字起こし）」「写本学（物理的な作り）」「テキスト統計」「人物・資料」の4系統に大別できる。

最終更新: 2026-06-25 / 出典は末尾「主な出典」を参照。数値・固有名は出典で裏取り済み。不確実なものは「未確認」と明記した。

---

## 早見表

| 用語 | 系統 | 一言で言うと |
|---|---|---|
| EVA | 翻字 | 手稿の文字をラテン文字に置き換える事実上の標準アルファベット |
| IVTFF | 翻字 | 翻字データを保存する標準テキストファイル形式 |
| gallows文字 | 文字 | 縦に長い「絞首台」状の目立つ4文字（t・k・p・f） |
| Currier A/B | テキスト | 手稿内に存在する2つの文体・統計的「言語」 |
| quire（冊子） | 写本学 | 折丁。紙葉を束ねた最小単位（全18束） |
| bifolio | 写本学 | 二つ折りで2葉ぶんになる1枚の羊皮紙 |
| folio（葉）r/v | 写本学 | 紙葉そのもの。r=表（recto）、v=裏（verso） |
| foldout（折込） | 写本学 | 通常より大きく折り畳まれた頁。最大は6面のrosettes |
| balneological | 区分 | 水浴・生物（沐浴する女性像）の区分 |
| herbal | 区分 | 草本（植物画）の区分 |
| vellum（羊皮紙） | 材料 | 仔牛皮の上質皮紙。本文の支持体 |
| Beinecke MS 408 | 資料 | 手稿の正式な所蔵番号（イェール大学） |
| LAAFU | テキスト | 「行が機能単位」＝行頭・行末で文字分布が偏る現象 |
| h2エントロピー | 統計 | 2次条件付きエントロピー。手稿は自然言語より低い |
| Zandbergen | 人物 | 主要研究者。EVA共同制定者、voynich.nu運営 |
| voynich.nu | 資料 | 事実・理論を集約した代表的なリファレンスサイト |

---

## 翻字（文字起こし）系

### EVA（Extensible Voynich Alphabet / 拡張ヴォイニッチアルファベット）
- 手稿の各グリフ（文字記号）をラテン文字に1対1で割り当てる翻字方式。手稿は未解読のため「音」は不明で、あくまで形を機械可読にするためのコード化である。
- **Gabriel Landini と René Zandbergen** が **2000年直前（1998〜1999年ごろ）** に策定。Stolfi らのチームが背景にいた。
- 研究コミュニティの事実上の標準。例: `daiin`, `qokeedy` のような綴りはすべてEVA表記。
- 「Extensible（拡張可能）」の名のとおり、稀少グリフを補助記号で書き足せる設計。

### IVTFF（Intermediate Voynich MS Transliteration File Format）
- 翻字テキストを保存・共有するためのプレーンテキストファイル形式。Landini と Zandbergen が1998〜1999年に用いた記法を基礎に Zandbergen が定式化した。
- 葉・行・段落などの位置情報や、複数研究者の異なる翻字を1ファイルに併記（インターリニア）できる。
- 付属ツール **IVTT** で前処理（特定研究者の翻字だけ抽出する等）を行う。
- 主要な翻字（FSG、Currier/D'Imperio、高橋（Takahashi）、Zandbergen-Landini、Claston）がこの形式に変換されている。

---

## 文字・テキスト系

### gallows文字（gallows characters / 絞首台文字）
- 縦に長い支柱と垂れ下がる要素を持つ、見た目が絞首台（gibbet）に似た一群の目立つグリフ。
- EVAでは主に **t, k, p, f** の4文字。`t/k` は二脚（two-legged）、`p/f` は一脚（single-legged）。
- 段落・行・語の冒頭に偏って出現するなど構造上の重要な役割が疑われるが、歴史的な対応字が見当たらない点が大きな謎。
- 一脚gallows（`p, f`）が段落1行目に集中する現象は「Tiltman lines（ティルトマン行）」と呼ばれる。

### Currier A / Currier B（カリアーのA言語・B言語）
- **1976年に Prescott Currier** が提唱。手稿の頁が統計的に異なる2つの「言語（language）」＝文体に分かれるという観察。
- **A**: 草本（herbal）・薬学（pharmaceutical）区分に多い。筆致が几帳面で字間が広い。
- **B**: 水浴（balneological）・天文（astrological）区分や薬学・草本の一部に多い。詰まって右傾、ばらつきが大きい。
- 識別の目安として、二字連 EVA **`ed`** がA頁にはほぼ皆無、B頁には高頻度という基準が後年確立。
- Bの語彙はAの常用語をほぼ含み、さらにAが使わない語形を上乗せした関係にある（未解読のため「言語」か「暗号モード」かは未確定）。
- 写本学者 Lisa Fagin Davis は筆跡から **5人の写字生** を識別。写字生1・4がA、2・3・5がBを書いたとする（人数は研究見解、写字生の境界は議論あり）。

### LAAFU（Line As A Functional Unit /「機能単位としての行」）
- 1970年代に Prescott Currier が提示した「行（line）が文章の機能単位として振る舞う」という考え方。**LAAFU** という頭字語は Emma May Smith による命名。
- 行頭・行末の文字頻度が行中央と著しく異なる、という現象を指す。
  - 行頭の最初の語では EVA **`d, s`** が語頭に出やすい。
  - 行末の最後の語では EVA **`m, g`** が語末に出やすい。
- ある文字は行頭に立たない、または期待値の約100分の1しか出ないなど、位置依存の強い偏りがある。行末記号には「意味のない埋め」説もある。
- 自然言語では通常起きにくい現象で、未解読の手稿の性質を解く鍵の一つとされる。

### h2エントロピー（2次条件付きエントロピー / second-order conditional entropy）
- 直前の2文字が分かったとき、次の文字がどれだけ予測しにくいかを測る情報量指標。値が低いほど「次の文字が当てやすい＝規則的」。
- 表記の整理: h1・h2はそれぞれ1次・2次の条件付きエントロピーで、`h2 = H2 − H1`（H2はブロックエントロピー）。
- **自然言語はおおむね h2 ≈ 3〜4**、これに対し **ヴォイニッチ語は h2 ≈ 2** と低く、文字列がきわめて予測しやすい。
- 低い理由は「同じ語の単純な繰り返し」だけでは説明できず、特定の文字が語内の決まった位置で少数の組み合わせに強く偏ることに起因する、とされる。

---

## 写本学（物理的な作り）系

### folio（葉）・recto / verso（r / v）
- folio = 紙葉そのもの（1枚）。表裏で2頁になる。
- **recto（r）= 表（右側に来る面）**、**verso（v）= 裏（左側に来る面）**。例: `f1r`＝第1葉表、`f1v`＝第1葉裏。
- 葉番号は右上隅に後代の筆で 1〜116 まで打たれている。ただし **14葉が欠落** しており、現存葉数はそれより少ない（現存は約102葉と記載される＝物理的な葉勘定。番号体系は116まで存在）。

### bifolio（二つ折り紙葉）
- 1枚の羊皮紙を中央で二つ折りにしたもの。1枚で連続する2葉（4頁）を構成する。
- 複数のbifolioを入れ子に重ねて綴じると quire（折丁）になる。
- 手稿では、ある写字生がAで書いたbifolioが別の写字生のB bifolioを包み込むなど「当時として極めて異例」な綴じ方が一部に見られる（Lisa Fagin Davisの観察）。

### quire（冊子／折丁）
- bifolioを束ねた綴じの基本単位。日本語では「折丁」とも。
- 手稿は **全18束（quire）** に分かれる。各quire末尾に綴じ順を示すquire番号の書き込みがある。

### foldout（折込頁）
- 通常の本文寸法を超える大きさで、複数回折り畳まれて収められた頁。大きな図版を載せるために使われる。
- 最も有名なのは宇宙論区分の **rosettes（ロゼット）図**。葉 **f85 と f86** がつくる多重折込で、6面ぶんに広がる。ロゼット図はf85裏面〜f86表面にまたがる。
- 折込の頁数の数え方によって手稿全体の総頁数が変わる（おおむね **約240頁**、数え方依存）。
- 折込頁の番号付けは独自規約: 表面は綴じから外側へ左→右に `fnr1, fnr2…`、裏面は右→左に `fnv1, fnv2…`。

---

## 区分（セクション）系

手稿は挿絵の主題で複数の区分に分けられる。代表的な2つを以下に挙げる（他に天文・天体、宇宙論、薬学、レシピ等がある）。

### herbal（草本）
- 未同定の植物画を主体とする区分。1頁に大きな植物1点＋本文という構成が多い。
- Currier A が優勢な区分。

### balneological（水浴／生物）
- 相互につながった水路・水槽で沐浴する小さな女性像（ニンフ）が多数描かれる区分。「biological（生物）」区分とも呼ばれる。
- 女性の健康・婦人科をめぐる主題ではないかと推測されるが未確定。Currier B が優勢。

---

## 材料系

### vellum（ヴェラム／羊皮紙）
- 本文・挿絵の支持体となる上質の獣皮紙。手稿のものは **仔牛皮**（タンパク質分析で2014年に種を特定）。
- 放射性炭素年代測定により、羊皮紙は **西暦1404〜1438年（95%確率）** に位置づけられた（アリゾナ大学、2009年発表。4枚の別bifolio標本が整合）。
- インクは没食子インク（iron gall ink）、顔料は15世紀前半に整合する鉱物系。これにより「後代の偽造」説の一部が排除された。
  - 注意: 年代は「皮を作った時期」であり、文字が書かれた時期そのものの直接証明ではない（ただし材料は15世紀前半と整合）。

---

## 人物・資料系

### Beinecke MS 408
- ヴォイニッチ手稿の正式な所蔵・整理番号。**イェール大学 Beinecke 稀覯本・写本図書館**（Beinecke Rare Book & Manuscript Library）所蔵。
- 高精細スキャン画像がオンライン公開されている。学術的に手稿を指すときの一次的な呼称。
- 寸法は約 23.5 × 16.2 × 5 cm。

### René Zandbergen（ルネ・ザントベルヘン）
- 主要なヴォイニッチ研究者の一人。宇宙飛行力学の博士号を持つ航空宇宙技術者で、欧州宇宙機関（ESA）勤務。1995年ごろから余暇に手稿研究を続ける。
- Gabriel Landini と共同で最も広く使われる翻字アルファベット（EVA）を開発。IVTFFの定式化や来歴（provenance）研究でも知られる。
- リファレンスサイト **voynich.nu** の運営者。

### voynich.nu
- René Zandbergen が運営する、手稿に関する事実と諸説を集約した中央リポジトリ的Webサイト。初学者向けの道案内として始まり、最もよく知られた資料サイトの一つに発展。
- 翻字データ（IVTFF形式）、写本記述、図版解説、来歴などを体系的に提供。本用語集の写本学・翻字・統計の記述も多くがここに依拠する。

---

## 補足: 表記のルール
- 葉の指定は `f{番号}{r|v}` 形式（例: `f67r1`、`f85v`）。折込は上記の独自番号規約に従う。
- EVA綴りは半角ラテン文字小文字で記す（例: `daiin`）。これは音価ではなく形のコードである点に常に注意する。
- 「言語（language）」「方言（dialect）」という語は慣習的に使うが、ヴォイニッチ語が自然言語・暗号・無意味列のいずれかは **未確認**。

---

## 主な出典（取得日: 2026-06-25）

- Voynich manuscript — Wikipedia: https://en.wikipedia.org/wiki/Voynich_manuscript
- voynich.nu（René Zandbergen） トップ: https://voynich.nu/
- voynich.nu「Description of the MS」（葉・折込・寸法・葉番号）: http://www.voynich.nu/descr.html
- voynich.nu「Origin of the MS」（放射性炭素年代・材料）: https://voynich.nu/origin.html
- voynich.nu「Transliteration of the Text」（EVA・IVTFF・翻字一覧）: https://www.voynich.nu/transcr.html
- voynich.nu「Currier A and B: two different languages?」: https://voynich.nu/extra/lang.html
- voynich.nu「The illustrations」（区分・rosettes折込）: https://www.voynich.nu/illustr.html
- IVTFF format 仕様書（R. Zandbergen, PDF）: http://www.voynich.nu/software/ivtt/IVTFF_format.pdf
- Emma May Smith「The Line as a Functional Unit in the Voynich」（LAAFU, PDF）: https://voynichthoughts.files.wordpress.com/2012/11/the_voynich_line.pdf
- Agnostic Voynich「LAAFU and the messy transition…」: https://agnosticvoynich.wordpress.com/2016/02/15/laafu-and-the-messy-transition-from-spoken-to-written/
- 「Understanding the Second-Order Entropies of Voynich Text」（h2）: http://ixoloxi.com/voynich/mbpaper.htm
- Beinecke Rare Book & Manuscript Library, MS 408: https://pre1600ms.beinecke.library.yale.edu/docs/pre1600.ms408.HTM
- René Zandbergen 略歴（International Conference on Cryptologic History）: https://www.cryptologichistory.org/speakers/rene-zandbergen

※ Currier の写字生数（5人）・写字生とA/Bの対応は Lisa Fagin Davis の研究見解で、境界判定には議論がある。年代値・葉番号・h2の概数は上記出典で確認済み。
