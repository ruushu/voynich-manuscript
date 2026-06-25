# Tiltman の分析 (1967)

英国の名暗号官 John H. Tiltman（ジョン・H・ティルトマン）が1967年にまとめた論文「The Voynich Manuscript: The Most Mysterious Manuscript in the World（ヴォイニッチ手稿：世界で最も謎めいた手稿）」は、ヴォイニッチ研究史において「テキストそのものの内部構造を専門的暗号解読者の目で具体的に解剖した最初期の重要分析」として位置づけられる。Tiltman は (1) テキストは単一の標準的暗号（換字式暗号）を平文に適用した結果ではありえない、(2) しかし語は「語根（root）＋接尾辞（suffix）」という強い規則性を持って組み立てられている、という二つの観察を残した。この「規則的なのに普通の暗号では説明できない」という矛盾が、後続のすべての研究（D'Imperio、Currier、Stolfi らの語構造研究）の出発点になった。本稿は一次資料（NSA公開全文）と複数の二次資料に基づきまとめる。

## 提唱者・著者 / 発表年 / 媒体

- **著者**: Brigadier John Hessell Tiltman（ジョン・ヘッセル・ティルトマン准将、1894〜1982）。英国陸軍出身の著名な暗号解読者で、第二次大戦期の Bletchley Park（ブレッチリー・パーク）でも活躍した英国暗号界の重鎮。戦後は米英の暗号機関で活動し、米国 NSA とも深く関わった。
  - ヴォイニッチとの関わり: 1950年頃、米国の暗号学の大家 William F. Friedman（ウィリアム・F・フリードマン）から手稿の数葉を渡され、分析を依頼されたのが始まり。Friedman は「人工言語（constructed language）ではないか」という仮説を持っていたが、Tiltman はその結論をそのままは受け入れなかった。
  - Friedman は Tiltman に、図版がほとんど無く欄外に星印のみが付く最終部（いわゆる「レシピ部（recipes section）」「星（stars）部」）の写しを渡したとされ、Tiltman の語構造分析は主にこの部分に基づく。
- **発表年 / 媒体**: 
  - 元は1967年3月4日、ボルチモアの愛書家団体「Baltimore Bibliophiles（ボルチモア・バイブリオファイルズ）」で行った講演。
  - これを若干拡張したものが **NSA Technical Journal 第12巻（1967年7月）pp.41-85** に掲載された。
  - 長らく NSA 内部文書扱いだったが、後に情報自由法（FOIA）に基づき公開され、現在は NSA 公式サイト等で全文PDFが無料入手できる。
  - 補足（未確認の年表記ゆれ）: 二次資料には「1968年」と記すものもある。これは講演（1967年3月）／NSA Technical Journal 掲載（1967年7月）／図書館目録への登録時期や、別媒体での流通時期の違いに由来すると見られる。本稿は一次資料の掲載年に従い「1967」を採る。なお冒頭の各種PDFに押された「2002」のスタンプは機密解除（FOIA公開）の年であって、執筆・初出年ではない点に注意。

## 主張・手法の要約

Tiltman の論文は「自分が解読した」と主張するものではなく、(a) 手稿と来歴に関する事実の整理、(b) 過去の解読主張（特に Newbold 説など）の批判的概観、(c) テキスト内部構造の自前の暗号学的分析、の三本柱からなる。とりわけ価値があるのは (c) である。要点は次の通り。

1. **記号体系（アルファベット）の同定**: Tiltman はヴォイニッチ文字を、異体字（variant forms）を含めておおよそ17種の記号に整理した。記号には語・行・段落の中で出現位置の好み（語頭・語中・語尾に偏る）があることを観察した。

2. **「標準的暗号ではない」という結論**: 統計的・構造的特徴を検討した結果、「テキストは、ある平文に標準的な暗号（換字式）を適用した結果ではありえない」と結論した。Tiltman の表現では、観察されたのは「異なる種類の置換の煩雑な混合（a cumbersome mixture of different kinds of substitution）」であって、単純な一対一換字暗号では説明できないとした。理由として「言語はこのように振る舞わない（Languages simply do not behave in this way）」と述べている。

3. **語の二部構造（語根＋接尾辞）の発見**: 単純暗号では説明できない一方で、語は強い規則性を持つ。Tiltman は多くの語が「語根（root）」＋「接尾辞（suffix）」という二部構造で組み立てられることを見いだし、語根と接尾辞の組み合わせ表を作った。

4. **人工言語（universal/synthetic language）仮説への慎重な態度**: Friedman の「人工言語」仮説に時間を割いて検討する。ただし友人 Friedman を明確には否定も肯定もせず、「もしそうした体系（17世紀の Wilkins や Dalgarno らの哲学的言語のような体系）なら、あまりに系統的すぎてほぼ即座に見破られたはずだ」と述べ、当時知られていた人工言語そのものではないとの立場を示した。

## 根拠と具体例

### (1) 語根と接尾辞の具体形

Tiltman は語を「語根」と「接尾辞」に分解した。二次資料に挙がる代表例は次の通り（記号は研究界で一般化した翻字＝EVA系に近い表記。Tiltman 当人の表記とは厳密には異なりうる）。

- **語根（root）の例**: `ok` / `of`、`ot` / `op`、`qok` / `qof`、`ch` / `sh`、`s`、`d`、`lk` / `lf`
- **接尾辞（suffix）の例**: 
  - (i) `e`・`ee`・`eee` の後に `y` または `dy` が続く形
  - (ii) `an`・`ain`・`ar`・`al`・`or`・`ol` といった組み合わせ
- **生成される頻出語の例**: `okeed`、`okeedy`、`qokeedy`、`odaiin`、`okar`、`okal`、`daiin`、`chedy`。Tiltman は例えば `oky` や `okaiin` が「語根 `ok-` ＋ 接尾辞 `-y` または `-aiin`」で構成されると見た。

### (2) 語パラダイム（組み合わせ表）の説明力

後年に voynich.nu（Zandbergen）が整理したところによれば、Tiltman の語根・接尾辞表は「語根と接尾辞のどの組み合わせも有効な語になる」性質を持ち、組み合わせで約272語を生成できる。これは手稿の頻出語の大半をカバーするが、それでも全語彙は覆いきれず、カバーできない最上位語が頻度19位に現れるなど、モデルが単純すぎる限界も同時に示している。

### (3) 出現位置の規則

- 段落はほぼ決まった記号で始まる（後に「Neal keys」と呼ばれる現象の一部に対応）。
- 記号 `y` は行頭に立ちやすく、空白の直前に `d` が現れる傾向など、位置依存の規則が見られる。
- `a` で始まる接尾辞群（`a`-groups）は、文脈に依らず手稿全体を通じて特徴的な頻度を保つ。組み合わせには強い選好があり、たとえば `ar` はしばしば連続（二重化）するが `aiin` はめったに連続しない、といった偏りがある。
- ある形の接尾辞では同一記号が最大3回まで繰り返される（`e`・`ee`・`eee` のように）。この「最大3回」をローマ数字との関連で説明しようとする後年の試み（Peter Long ら）もあるが、Tiltman 自身はそうした説明を不完全として退けた（この点は二次資料経由のため一部「未確認」）。

### (4) 図版の「キャプション」を根拠にした転置暗号の否定

天文図などに付された見出し（キャプションらしき短い語）の振る舞いを根拠に、語の文字を並べ替える転置式（transposition）暗号でもない、と論じた。

## 批判・反証・現在の学術的評価（支持/否定/未決）

- **総合評価＝「現在も広く支持されている基礎的観察」**。Tiltman の二大結論——(a)「単一の標準的換字暗号ではない」、(b)「語は語根＋接尾辞の強い規則性を持つ」——は、その後の計量的研究でおおむね裏づけられ、ヴォイニッチ語構造論の土台として定着している。
  - (a) の方向は、Currier による「複数の言語/筆記体系（Currier A・B）」の発見や、テキストが自然言語の単純暗号らしくない統計的特徴（後年の研究で確認）と整合する。
  - (b) の語根＋接尾辞という二部・スロット構造の着想は、後に Jorge Stolfi の「prefix–midfix–suffix（接頭・中間・接尾）」モデルや、各種「語パラダイム」研究に発展的に引き継がれた。
- **限界・批判**: 
  - 語根・接尾辞表は美しい一方で全語彙を説明しきれず、語構造は Tiltman のモデルより複雑であることが後の研究で示された（=モデルの不完全性）。
  - 分析対象が主にレシピ部（星部）の数葉に偏っており、手稿全体（草本部・薬草部・天文部・浴女部など）の差異（後の Currier A/B 区別等）は当時十分に扱えていない。
  - 記号数（約17）や翻字の取り方は研究者ごとに揺れがあり、Tiltman の同定がそのまま現代標準になっているわけではない（後に EVA など統一翻字が普及）。
- **後世の位置づけ**: Tiltman はこの問題を Mary E. D'Imperio に引き継ぎ（1975年）、D'Imperio の総覧書『An Elegant Enigma』(1978) は Tiltman の分析に多くの紙幅を割いて検討している。すなわち Tiltman → D'Imperio → Currier/Stolfi/現代計量研究、という系譜の起点に位置する。
- **未決の点**: 「ではテキストの正体は何か（自然言語の非標準的暗号か／人工言語か／意味を持たない生成物＝ホークスか）」については Tiltman は結論を出していない。Friedman の人工言語説には否定的だが代案を確定はしておらず、この核心は今日なお未決である。

## ヴォイニッチ解読への含意

- **「単純な暗号表を探す」アプローチを早期に封じた**: 「標準的換字暗号ではない」という Tiltman の結論は、一対一の文字対応表を当てはめれば解けるという最も素朴な解読路線が無効であることを、権威ある暗号官の名で示した。以後の研究は単純換字の探索から、語の内部構造・統計的性質の解明へと軸足を移した。
- **語構造研究の母型を与えた**: 「語根＋接尾辞」という分解は、ヴォイニッチ語を「スロット（位置）に特定の記号群が入る」テンプレート的構造として捉える視座を生み、Stolfi のスロット文法や各種語パラダイム、ひいては「自然言語か／人工的生成物か」を判定する計量言語学的検証（Zipf則・エントロピー・条件付き文字エントロピーなど）の前提を準備した。
- **人工言語説への重し**: Friedman の人工言語仮説に対する Tiltman の「即座に見破られるはず」という批判は、ヴォイニッチが既知の17世紀哲学的言語そのものではないことを示唆し、解の候補空間を絞る役割を果たした。
- **方法論的継承**: テキスト内部の規則性を地道に数え上げて記述する Tiltman の手法は、D'Imperio の体系的レビュー、Currier の言語区別、現代の計量分析へと直接つながっており、「まず構造を正確に記述してから解を論じる」という研究規範の源流となっている。

## 出典（URL・書誌） — 取得日 2026-06-25

- John H. Tiltman, "The Voynich Manuscript: The Most Mysterious Manuscript in the World," *NSA Technical Journal* Vol.12 (July 1967), pp.41-85. NSA公開PDF: https://www.nsa.gov/portals/75/documents/news-features/declassified-documents/tech-journals/voynich-manuscript-mysterious.pdf （取得日 2026-06-25。本文取得時は HTTP 403 で直接本文未取得＝当該PDFの内容詳細は二次資料経由で確認、書誌情報は検索結果で確認）
- NSA Cryptanalysis Report on the Voynich Manuscript（Omeka, University of Toronto iSchool）: https://omeka.ischool.utoronto.ca/items/show/126 （取得日 2026-06-25）
- Cipher Mysteries, "John Tiltman's 1968 Voynich paper…": http://ciphermysteries.com/2011/03/12/john-tiltmans-1968-voynich-paper （取得日 2026-06-25。記号数・語根/接尾辞分類・「cumbersome mixture」「Languages simply do not behave in this way」等の具体記述を確認）
- René Zandbergen, voynich.nu — "History of research of the MS（solvers）": https://www.voynich.nu/solvers.html （取得日 2026-06-25。WebFetch経由で内容確認。直接アクセス時 HTTP 403）
- René Zandbergen, voynich.nu — "Analysis - Word paradigms": https://www.voynich.nu/a3_para.html （取得日 2026-06-25。語根＋接尾辞表・272語生成・カバレッジの限界を確認）
- René Zandbergen, voynich.nu — "Analysis - Characters": http://www.voynich.nu/a2_char.html （取得日 2026-06-25。記号体系の参考）
- Wikipedia（英語）"Voynich manuscript": https://en.wikipedia.org/wiki/Voynich_manuscript （取得日 2026-06-25。Friedman→Tiltman の経緯、人工言語説への態度、「cumbersome mixture」記述を確認）
- John H. Tiltman 伝記（NSA Cryptologic Quarterly）: https://www.nsa.gov/portals/75/documents/news-features/declassified-documents/cryptologic-quarterly/johnhtiltman.pdf （取得日 2026-06-25。著者の経歴の裏取り用）
- Mary E. D'Imperio, *The Voynich Manuscript: An Elegant Enigma* (NSA, 1978) — Tiltman 分析の後世評価の主要文献（本リポジトリ内 `dimperio-1978.md` 参照）

### 確認状況に関する注記

- NSA一次PDFは取得時に HTTP 403 が返り、本文を直接読めなかった。本稿の具体的記述（記号数、語根/接尾辞の具体形、引用句）は voynich.nu・Cipher Mysteries・Wikipedia・Omeka など複数の二次資料で相互に一致する範囲を採用した。EVA系翻字での記号表記は研究界の慣用であり、Tiltman 自身の表記法そのものとは差異がありうる（この点「未確認」）。
- 発表年は一次資料の掲載に従い「1967」を採用したが、二次資料に「1968」表記があることを本文に明記した。
