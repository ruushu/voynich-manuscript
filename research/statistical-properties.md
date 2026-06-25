# ヴォイニッチ手稿の統計的性質 — 解読の「制約条件」として

本稿は、ヴォイニッチ手稿（Beinecke MS 408、羊皮紙の放射性炭素年代は1404〜1438年頃）の本文（Voynichese）が示す**統計的性質**を、個々の解読説からいったん切り離し、「**どんな解読案も、まずこれらを矛盾なく説明できなければ失格**」という**フィルター条件（制約条件）**の一覧として整理する。

ヴォイニッチ研究の最大の方法論的教訓は、「もっともらしい読み（解読）」が過去100年で何度も生まれては反証されてきたことにある（Newbold、Strong、Feely、Cheshire、Hauer & Kondrak ほか）。それらの多くは「自由度の高い手順＋出力の後付け解釈」で偽解を量産していた。これに対し統計的性質は、転写データさえあれば**誰でも再現・反証できる客観指標**であり、解読の主張を篩（ふるい）にかける土台になる。

各性質について、(1) 何が観測されているか、(2) それが「**自然言語（の暗号化を含む）／暗号（人為的符号化）／ハッタリ（hoax＝無意味な生成物）**」のどれを支持・否定するか、を明示する。なお本稿の「暗号」と「自然言語」は排他ではない（自然言語を暗号化したもの＝両方の性質を持ちうる）。詳細な各論は同リポジトリの `research/papers/` 配下の各ノートを参照のこと。

---

## 全体像：何が「説明されるべき謎」なのか

ヴォイニッチ本文の核心的なパラドクスは次の一言に集約される。

> **「文字（記号）の頻度分布や語頻度分布は自然言語そっくりなのに、文字の並びは自然言語ではありえないほど予測可能（＝局所的に規則的すぎる）。さらに行・段落・葉という『版面の物理的単位』がテキストの中身に影響している。」**

- 「言語そっくり」な面：Zipf 則の成立、語頻度分布、語の形態（接頭辞-語幹-接尾辞）構造、ページ単位のトピック性。
- 「言語ではありえない」面：異常に低い条件付きエントロピー h2、二項分布的な狭い語長、同一語の連続反復、文字の極端な位置依存。
- 「物理レイアウトが効く」面：行頭/行末効果（LAAFU）、段落第一行・葉頭効果（Grove words / Tiltman lines / PAAFU）。

この三層が同時に成り立つことが、単純な仮説（素直な置換暗号、額面読みの自然言語、完全なでたらめ落書き）をすべて弱らせ、解読を難しくしている。

---

## 1. Currier 言語 A / B（2つの統計的「言語」と複数の書き手）

### 観測事実
元米海軍暗号官 Prescott H. Currier 大佐が1976年に報告。本文には文字・語の頻度統計が明確に異なる**2系統（Currier A と Currier B）**があり、それぞれ異なる**筆跡（hand）**に対応する。Currier は「language は便宜的呼称」と注記し、本当に別個の自然言語と断定はしていない。

- A と B は語頭・語末記号の分布が顕著に異なる（例：A の語頭群 "cto+gallows" 型は Herbal-A で212回 vs Herbal-B で5回）。
- 最頻出語が A と B で異なる（A は daiin、B は chedy 系。chedy は A にほぼ出ない）。※具体回数は転写体系依存で**要確認**。
- セクションと相関：Herbal（植物）部は A/B 混在、Biological（女性像）部はほぼ B 単一、など。
- 後年 Lisa Fagin Davis（2020、デジタル古文書学）が**5人の書き手（Scribe 1〜5）**を同定し、Currier の複数人関与説を精緻化（Scribe 1≒言語A、Scribe 2≒言語B）。
- 現代では「2言語」より「単一体系の複数方言クラスタ（Herbal-A, Pharma-A, Herbal-B, Stars-B 等、約6つ）」と見る解釈が有力。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| ハッタリ（単独の落書き） | **否定寄り** | 複数の書き手が、統計的に一貫した2系統の規則を**別々に守って**書いている。一人が無作為に書いたものでは説明しにくい（Currier 本人がこれを最重要の反 hoax 材料とした）。ただし「複数人による組織的 hoax」までは否定しない。 |
| 自然言語／暗号 | **前提条件** | A/B を混ぜると頻度分布が汚れて誤った結論を導く。以後の全統計解析は「A と B を分けて扱う」のが定石。解読の土台。 |

> 詳細：`research/papers/currier-languages.md`、`research/papers/davis-scribes-2020.md`

---

## 2. 語長の二項分布的性質

### 観測事実
Jorge Stolfi（2000）の発見。EVA 転写での語長分布が、**「1だけシフトした、確率1/2を9回試行する二項分布」 choose(9, k−1)/2⁹ にほぼ完全に一致**する。

- 範囲はおよそ1〜10文字、**平均約5.5文字**、5〜6文字に二重ピーク（双峰）を持ち、平均周りでほぼ左右対称。
- **短い語と長い語の両方が、自然言語に比べて極端に少ない**（分布が狭い）。これは自然言語には珍しい特徴。
- Reddy & Knight（2011）は、母音を抜いた英語・Buckwalter 表記アラビア語・ピンイン中国語・チベット語等の**アブジャド様/単音節様の表記**も二項分布になることを示した。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| 額面どおりの欧州自然言語 | **否定寄り** | 欧語の幅広い非対称な語長分布と合わない。 |
| アブジャド／単音節言語の表記 | **部分的に整合** | 脱母音言語・ピンイン等も二項分布になりうる（ただし下記エントロピー条件と緊張）。 |
| 暗号（コードブック型） | **整合的** | Stolfi は「語が『数（番号）』のように振る舞う」としてコードブック暗号（nomenclator）を示唆。 |
| ハッタリ | **整合的（決め手にならない）** | Schinner（2007）、Timm & Schinner（2014–2019）は、二項に近い語長分布が**機械的生成の副産物**として容易に出ると指摘。「構造がある≠意味がある」。 |

> 詳細：`research/papers/stolfi-word-structure.md`、`research/papers/reddy-knight-2011.md`

---

## 3. 異常に低い条件付きエントロピー（h2）— 最強の制約条件

### 観測事実
**全性質の中で最も強い「篩（ふるい）」**。直前1文字が与えられたときの次文字の不確実性（2階の条件付き文字エントロピー h2）が、既知のほぼ全ての自然言語より顕著に低い＝**文字の並びが異常に予測可能**。

- 自然言語：**h2 ≈ 3.0〜4.0 ビット**（ラテン語 Mattioli 3.234、イタリア語 Dante 3.126、ドイツ語 Tristan 3.039 等）。
- ヴォイニッチ：**h2 ≈ 1.8〜2.1 ビット**（転写法別：C-D 2.085 / FSG 2.052 / EVA 1.836 / Cuva 2.124。Bowern & Lindemann 2021 では Voynich A ≈ 2.17、B ≈ 2.01）。通常言語の約65%という低さ。
- 起点は W. R. Bennett Jr.（1976）。Bennett はハワイ語等の小音素目録言語に匹敵すると指摘したが、Stallings（1998）が「ハワイ語テキストが母音長・声門閉鎖音を区別しない簡略正書法だったため」と技術的修正を加えた（＝ハワイ語との同一視は割引が必要）。
- A と B の h2 差は、主に接辞 `qo-`（語頭）と `-dy`（語末）の頻度差に由来。この2接辞を両者から削除すると h2 はほぼ一致（A=2.23 / B=2.24）。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| **単純な1対1置換暗号** | **強く否定** | 単純換字は1記号→1記号でエントロピーを**保存**する。よって普通の言語を単純換字しても h2 は約3.0のまま残り、観測の約2.0を説明できない。 |
| **多表式暗号（Vigenère 等）** | **強く否定** | 多表式は記号を平坦化し**エントロピーを上げる**方向。観測（低 h2 ＋偏った文字頻度）と正反対。 |
| 額面どおりの自然言語 | **否定寄り** | この予測可能性は自然言語の正書法では再現しにくい。 |
| verbose（冗長）暗号・速記 | **整合的** | 1平文文字を複数記号に膨らませる／略記で圧縮する操作は低 h2 と整合（向きには異論あり、`cipher-hypotheses.md` 参照）。 |
| ハッタリ | **整合的（証明にはならない）** | 反復の多い準ランダム生成でも低 h2 は再現可能。低 h2 単独では「本物」を保証しない。 |

**重要**：Bowern & Lindemann は、速記略号・母音脱落・文字分割変更などの「ありうる操作」では h2 をヴォイニッチ水準まで下げられず、転写の人為だけでは説明不能と結論。低 h2 は「暗号化の種類への手がかり」だが特定はできていない（**未決**）。これは**全解読案に課される第一フィルター**である。

> 詳細：`research/papers/entropy-studies.md`

---

## 4. Zipf 則の成立

### 観測事実
Gabriel Landini（2001、*Cryptologia*）ほか。語を頻度順に並べると、頻度が順位にほぼ反比例する（log-log でほぼ直線、傾き約−1）＝**Zipf 第一法則**が成立。Timm & Schinner らは**第二法則**（n回出現する語の種類数のべき乗分布）の成立も整理している。語あたりエントロピーも自然言語と同水準（Reddy & Knight：VMS B 9.666 bit/語 vs 英語 9.645〜10.31 bit/語）。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| 自然言語 | **弱く支持（必要条件にすぎない）** | Zipf 則は自然言語に普遍的だが、**十分条件ではない**。 |
| ハッタリ | **否定できない** | Wentian Li（1992）は一様ランダムテキストでも Zipf 様分布が出ることを示した。Rugg（2004）のカルダングリル法、Timm & Schinner（2019）の自己引用法は、**Zipf の両法則を満たす無意味テキストを実際に生成できる**ことを示した。 |

**結論**：Zipf 則の成立は「でたらめな等確率羅列ではない＝何らかの秩序がある」ことを示すが、「本物の言語である／hoax ではない」とは結論できない。**解読の出発点を与えるが、真偽の決着はつけない。**

> 詳細：`research/papers/landini-zipf.md`、`research/theories/rugg-2004-hoax.md`、`research/theories/timm-schinner-2019.md`

---

## 5. 行頭/行末・葉頭効果（LAAFU = Line As A Functional Unit）

### 観測事実
「**行（line）が機能的単位として振る舞う**」現象。Currier（1976）が最初に統計的に示し、Emma May Smith が **LAAFU**（Line As A Functional Unit）と命名（中立に「line patterns」と呼ぶ研究者もいる）。

- 行頭・行末の文字頻度が、行内部と顕著に異なる。**行頭にほぼ現れない文字**、行頭での出現が期待値の約1/100という文字がある。
- 行末には、行内部に現れない「無意味な記号の小群」が余白埋めのように頻出（ある記号は行末の最終語に85%の頻度）。
- 具体例（Currier）：`m, g` は**行末の最終語**で語末に出やすく、`d, s` は**行頭の最初の語**で語頭に出やすい。
- 約25,000語のうち、**同一語の反復が行をまたいで次行頭に続く例は一件もない**（反復は行内に閉じる）。
- **段落第一行・葉頭の効果（PAAFU 系）**：
  - **Grove words**：段落冒頭の語は gallows 字（EVA `k t f p`）で始まる確率が突出して高い（段落頭の大半を占める）。John Grove は「通常語に余分な gallows が前置された」と解釈。
  - **Tiltman lines**：一本脚 gallows（EVA `f p`）は段落の第一行に集中し、他ではまれ。
  - 段落の第一文字（特にページ最初の段落）の分布は他と大きく異なり、gallows、とくに一本脚 `p` を強く好む。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| **額面どおりの自然言語** | **強く否定** | 自然言語では、語の綴りが「ページのどの行・どの位置にあるか」という**物理的レイアウト**に依存することはない。LAAFU は線形な発話・文章の額面読みを否定する最大級の障害。 |
| 単純な暗号（線形読み） | **否定寄り** | テキストが純粋に線形なら、行という版面要素が中身に影響する理由がない。 |
| 図画的・装飾的構成／生成法 | **支持寄り** | レイアウト依存は、書き手が「行・段落の見た目」を意識した構成（あるいは機械的生成）をしていたことを示唆。 |
| ハッタリ | **整合的** | 行ごとに見栄えを整える生成手順なら、LAAFU は自然に出る。 |

**含意**：解読モデルは「語の意味を行内位置と切り離して読めない可能性」を前提にする必要がある。どの解読案も LAAFU を説明できなければならない。

> 詳細：`research/papers/currier-languages.md`、`research/papers/landini-zipf.md`、`research/papers/reddy-knight-2011.md`、Smith「The Line as a Functional Unit in the Voynich」

---

## 6. 接頭辞-語幹-接尾辞構造（Stolfi の語文法）

### 観測事実
Jorge Stolfi（1997〜2000）。ヴォイニッチ語は無構造なランダム列ではなく、**強い位置依存の内部構造**を持つ。

- 初期は **prefix-midfix-suffix**（軟文字の前部＋硬文字の中核＋軟文字の後部）。
- 決定版は **crust-mantle-core（外殻-中間層-核）**の同心入れ子構造。実際の語は5部構造になりうる：
  `crust-prefix ─ mantle-prefix ─ core ─ mantle-suffix ─ crust-suffix`
  - core＝gallows 字 `t p k f` とその台座変種、mantle＝bench 字 `ch sh ee` 等、crust＝`d l r s n` や語頭 `q`・語末 `m` 等。
- 文字密度が「単峰の丘」をなす（gallows を頂点に両側へ単調減少）。
- この文法は本文トークンの**約96.5%**、図中ラベルの**88%超**を「正常語」として説明する（高カバレッジ）。
- 後続のスロット文法（Zattera 2022 の12スロット）でも再定式化され、上位頻度語の大半をカバー。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| でたらめなランダム列 | **強く否定** | 96.5%を説明する文脈自由文法と単峰密度規則は、無構造を排除する。 |
| 多表式暗号 | **否定寄り** | 強い位置依存構造は、位置で記号を散らす多表式と相容れない。 |
| 自然言語の形態論／コードブック暗号／構成言語 | **整合的** | 接頭辞-語幹-接尾辞は自然言語の形態論とも、定型的なコード綴りとも解釈できる（両刃）。 |
| ハッタリ | **整合的** | 同じ構造はカルダングリル（語片表＋穴あきカード）や自己引用法でも再現可能。**「構造の存在≠意味の存在」**。 |

**含意**：解読は「文字の暗号解読」というより「**語の生成規則の解明**」に近い問題。構造があることは合意。その構造が情報を担うかは未決。

> 詳細：`research/papers/stolfi-word-structure.md`

---

## 7. 語の反復（daiin daiin daiin など）

### 観測事実
同一語または酷似語が**連続して**繰り返される頻度が、自然言語より異常に高い。

- **`daiin` が反復の筆頭**：全反復のうち約6.6%（21回の連続反復）が daiin がらみ。
- ほとんどは2語連続だが、3語連続が10例、4語連続が1例あり、同一頻出語が**最大5回連続**する箇所もある。
- 隣接語が「1字だけ違う」酷似語であることも多い（例：`qokeedy qokedy`、`chor chol`、`daiin dain`）。
- Bowern & Lindemann の整理：「**語内でも隣接語間でも、同じ並びの文字が繰り返されすぎる**」。
- Schinner（2007）：距離 l<400 語程度のスケールで正の自己相関が積み上がり、その強さが通常テキストより**1桁強い**（極端な予測可能性）。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| **額面どおりの自然言語** | **強く否定** | 「the the the」「cat cat cat cat cat」のように同じ語が3〜5回連続するのは、自然な散文ではまず起きない。 |
| ハッタリ（自己引用生成） | **強く支持** | Timm & Schinner の「直前の語をコピーして少し変形する自己引用」法は、近距離の酷似語クラスタと連続反復を**そのまま再現**する。中世の写字生が道具なしで実行可能。 |
| 写本コピーの誤り（dittography）／空白が真の語境界でない | **代替説明** | 写字生の eyeslip による重複、あるいは「空白が真の語区切りでなく、Voynichese『語』が平文語の断片」なら3連続も不自然でない。 |
| 暗号 | **要説明** | 暗号説はこの異常反復を説明する責任を負う（verbose 暗号は一定説明しうる）。 |

> 詳細：`research/theories/timm-schinner-2019.md`、`research/theories/schinner-2007-stat.md`

---

## 8. 文字（記号）の位置依存性

### 観測事実
特定の文字が、語内・行内・段落内の**位置によって出現が極端に偏る**。低 h2 の正体でもある。

- **語内**：EVA `q` はほぼ語頭にのみ、`m g r n` はほぼ語末にのみ現れる。母音的字（実質 `a o` の2種）と子音的字の組合せが極端に限定される。
- **行内**：行頭に出ない文字、行末専用の文字（LAAFU、上記5）。
- **段落・葉**：gallows 字、とくに一本脚 `p f` が段落第一行・葉頭に集中（Grove words / Tiltman lines、上記5）。
- Reddy & Knight：2状態 HMM をかけると、英語では母音/子音に分かれるのに、VMS では「**各語の最後の文字**」と「それ以外」に分かれ、語の文法が **a\*b** 型になる（語末専用字の存在を反映）。直前1文字からの文字予測正答率が VMS B 40.0%（英22.6%、アラビア24.8%）と異常に高い。

### 何を支持/否定するか
| 仮説 | 判定 | 理由 |
|---|---|---|
| 単純置換暗号 | **否定寄り** | 強い位置制約は単純換字では生じにくい。 |
| アブジャド（Reddy & Knight の示唆） | **未決〜否定寄り** | a\*b 構造は abjad の証拠とされたが、Bowern & Lindemann は「語末専用の位置異形にすぎない」「abjad なら全語が母音字を含むとは限らないのに VMS はほぼ全語が母音候補字を含む」「脱母音言語はむしろ h2 が高くなる」と反論。 |
| 構成言語／設計された書記体系 | **支持寄り** | 位置で記号の役割が固定された設計（合成可能な少数素片からの字形構築を Currier も指摘）と整合。 |
| ハッタリ | **整合的** | 位置依存のテンプレートに沿った機械生成でも再現可能。 |

> 詳細：`research/papers/reddy-knight-2011.md`、`research/papers/entropy-studies.md`、`research/papers/currier-languages.md`

---

## 総合評価：各性質が「自然言語/暗号/ハッタリ」に効く向き

| 統計的性質 | 自然言語（額面） | 暗号（自然言語の符号化を含む） | ハッタリ（hoax） |
|---|---|---|---|
| 1. Currier A/B・複数書き手 | 中立 | 中立（前提条件） | **否定寄り**（一貫した複数規則） |
| 2. 二項的な語長分布 | **否定寄り** | 整合（コードブック） | 整合 |
| 3. 低い h2（最重要） | **否定寄り** | 単純/多表式は**強く否定**、verbose/速記は整合 | 整合（決め手にならず） |
| 4. Zipf 則の成立 | 弱く支持（必要条件） | 整合 | **否定できない**（再現可能） |
| 5. LAAFU・葉頭効果 | **強く否定** | 否定寄り（線形読み） | 整合 |
| 6. 接頭辞-語幹-接尾辞構造 | 整合（形態論） | 整合 | 整合（構造≠意味） |
| 7. 語の連続反復 | **強く否定** | 要説明 | **強く支持**（自己引用） |
| 8. 文字の位置依存性 | 否定寄り | 否定寄り（単純換字） | 整合 |

### 読み取れる構図
- **「素直に読める自然言語」説は、ほぼ全ての性質に反する**（とくに LAAFU、連続反復、低 h2）。Bax らの「額面読み」部分解読が低エントロピーを説明できないと批判される所以。
- **単純な置換暗号・多表式暗号は、低 h2 で統計的に排除される**。生き残る暗号型は verbose（冗長）暗号や速記など「低エントロピーと整合する型」に限られる（ただし平文・鍵の特定には誰も成功していない＝未決）。
- **ハッタリ（hoax）説は、ほぼ全ての統計的性質を再現できてしまう**（Rugg のカルダングリル、Timm & Schinner の自己引用）。一方で、放射性炭素年代の羊皮紙に数百ページを一貫して書き続ける労力・動機、複数書き手にまたがる統計的一貫性は hoax 説への反論として残る。
- **最も割れているのは「スケール依存」の論点**：語レベルの一次・二次統計（反復・近距離相関）を見ると hoax 寄り（Schinner、Timm & Schinner）、段落・トピックなど高次の組織化を見ると自然言語寄り（Montemurro & Zanette 2013、Amancio 2013、Bowern & Lindemann 2021）。同じ手稿でも**どの統計量をどのスケールで測るかで結論が反転**する。

### 解読案に課される「合格基準」（Reddy & Knight が定式化）
提案する暗号/言語モデルは、次を**同時に**再現できなければならない。
1. 反復バイグラムの欠如（弱い語順）と、その一方での同一語の連続反復、
2. 異常に低い条件付きエントロピー h2（高い文字予測可能性）、
3. 二項型の狭い語長分布、
4. 行頭/行末・段落/葉頭の文字偏在（LAAFU・Grove words）、
5. ページレベルのトピック性、
6. Currier A/B の方言差。

**単一の統計指標で「有意味／無意味」を断定しない**——これがヴォイニッチ統計研究の最大の規律である。

---

## 未確認・留保事項

- 語彙頻度の具体回数（daiin 約423回など）、エントロピーの一部の生数値は、**転写体系（EVA / Currier / FSG / Cuva）に依存**し、出典間で前提が異なるため直接比較できない箇所がある。本文では出典ごとに併記し、概数として扱った。
- Bennett 原典（1976）のハワイ語比較の生数値、Landini（2001）本文の図表数値、Naibbe（Greshko 2025）論文本文、Schinner（2007）のランダムウォーク写像の細部は、有料・アクセス制限等により**一次資料を逐語確認できておらず**、二次資料・要旨に依拠した箇所がある（各論ノートに明記）。
- 「Currier 言語 A/B」が指すのが言語・方言・暗号化方式・主題差・年代差のいずれかは**未決**。書き手の総数も Davis の5人説が現行主流だが確定値ではない。
- 放射性炭素年代（羊皮紙 1404〜1438年頃）は**素材の年代**であり、執筆年代と完全一致する保証はない。多表式暗号（Alberti 1460年代）を年代で排除する議論はこの留保つき。

---

## 主な出典（取得日 2026-06-25）

各論の詳細出典は `research/papers/` 配下の各ノート末尾を参照。本稿で直接参照した主要ソース：

- Prescott H. Currier, "Some Important New Statistical Findings"（1976、言語A/B・LAAFU の原典）: https://www.voynich.nu/extra/img/curr_main.pdf
- Claire L. Bowern & Luke Lindemann, "The Linguistics of the Voynich Manuscript", *Annual Review of Linguistics* 7 (2021): 285–308（h2≈2、高次構造の自然言語性）: https://alumniacademy.yale.edu/sites/default/files/2021-07/The%20Linguistics%20of%20the%20Voynich%20Manuscript.pdf
- W. R. Bennett Jr., *Scientific and Engineering Problem-Solving with the Computer*, Prentice-Hall (1976)（低 h2 の最初の指摘）: https://archive.org/details/scientificandeng0000benn
- Dennis Stallings, "Understanding the Second-Order Entropies of Voynich Text" (1998): http://ixoloxi.com/voynich/mbpaper.htm
- Jorge Stolfi, "A grammar for Voynichese words" (2000) / "On the VMS Word Length Distribution" (2000): https://www.ic.unicamp.br/~stolfi/EXPORT/00-EXPORT/00-06-07-word-grammar/ ／ https://www.ic.unicamp.br/~stolfi/EXPORT/00-EXPORT/00-12-21-word-length-distr/
- Gabriel Landini, "Evidence of Linguistic Structure in the Voynich Manuscript Using Spectral Analysis", *Cryptologia* 25(4) (2001): https://doi.org/10.1080/0161-110191889932
- Sravana Reddy & Kevin Knight, "What We Know About The Voynich Manuscript", LaTeCH 2011: https://aclanthology.org/W11-1511.pdf
- Andreas Schinner, "The Voynich Manuscript: Evidence of the Hoax Hypothesis", *Cryptologia* 31(2) (2007): https://doi.org/10.1080/01611190601133539
- Torsten Timm & Andreas Schinner, "A possible generating algorithm of the Voynich manuscript", *Cryptologia* 44(1) (2019/2020): https://arxiv.org/pdf/1407.6639
- Montemurro & Zanette, "Keywords and Co-Occurrence Patterns in the Voynich Manuscript", *PLOS ONE* 8(6):e66344 (2013): https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0066344
- Lisa Fagin Davis, "How Many Glyphs and How Many Scribes? ...", *Manuscript Studies* 5(1) (2020): https://muse.jhu.edu/article/754633
- Emma May Smith, "The Line as a Functional Unit in the Voynich"（LAAFU 命名）: https://voynichthoughts.files.wordpress.com/2012/11/the_voynich_line.pdf
- "A Few Thoughts on Grove Words" / "Linestart Words"（Agnostic Voynich、Grove words・Tiltman lines）: https://agnosticvoynich.wordpress.com/2015/06/21/a-few-thoughts-on-grove-words/
- "Sequential word repetitions in the VMS"（Voynich Ninja、daiin 反復統計）: https://www.voynich.ninja/archive/index.php/thread-61.html
- René Zandbergen, voynich.nu — "Word statistics" / "What we learn from entropy": https://www.voynich.nu/a4_word.html ／ https://www.voynich.nu/extra/sol_ent.html
- Wikipedia, "Voynich manuscript"（統計パターン節の総合）: https://en.wikipedia.org/wiki/Voynich_manuscript
