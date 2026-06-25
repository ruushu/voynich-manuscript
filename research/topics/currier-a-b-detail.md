# Currier 言語A/Bの詳細と分布

> 取得日: 2026-06-25 / 主題: ヴォイニッチ手稿本文に存在する2系統の統計的「言語」(Currier A / Currier B)の詳細、セクション・葉ごとの分布、複数筆跡(hands)および Lisa Fagin Davis の5筆写者説との対応、解釈の論争、解読への含意。
>
> 関連: `research/statistical-properties.md`(§1)、`research/papers/currier-languages.md`、`research/papers/davis-scribes-2020.md`、`research/eva-alphabet.md`、`research/topics/gallows-characters-detail.md`
>
> 注記: 本文中の字形表記は原則 EVA(Extended Voynich Alphabet)を用いる。出典によっては Currier 表記・FSG 表記・独自表記(例: voynichattacks の `8`=EVA `d`、`9`=EVA `y`、`c`=EVA `e`、`am`=EVA `aiin` 系)が混在するため、数値の直接比較ができない箇所がある。転写体系に依存する数値は出典ごとに併記し概数として扱う。

---

## 1. Currier 言語A/Bとは何か(Prescott Currier の発見)

- **発見者と年**: 元米海軍/NSA 暗号官 **Prescott H. Currier 大佐**が、1976年のセミナー報告 "Some Important New Statistical Findings"(D'Imperio 編の議事録に収録)で提示した。
- **核心の主張**: ヴォイニッチ本文は、**文字頻度・字形の組み合わせ・語頻度の統計が明確に異なる2系統**に分かれる。Currier はこれを便宜的に **"Language A"(言語A)** と **"Language B"(言語B)** と呼んだ。
- **「言語」は便宜的呼称**: Currier 自身が「`language` という語は便宜的に使っているだけで、通常の意味(別個の自然言語)とは同じ含意を持たない」と明記している。したがって「A と B は2つの異なる言語である」という断定ではなく、**統計的性質が2系統に分かれるという観察事実**が出発点である。
- **筆跡との同時発見**: Currier は字形(handwriting)の違いも同時に指摘し、主要な書き手を **hand '1'** と **hand '2'** とした。**「A 本文は主に hand '1'、B 本文は主に hand '2' で書かれている」**とし、さらに補助的な hand 3, 4, 5, X, Y を暫定的に挙げた(同定は不完全)。
- A/B のページごとの字形の質感も異なる。A ページは**字が丁寧で字間が広い**傾向、B ページは**字が詰まって右傾し、一貫性がやや低い**傾向、と後年の論者は記述する(veriarch まとめ)。

---

## 2. A と B の具体的な統計的差異

### 2-1. 語頻度の差(最重要の指標)

- **B の最頻語が A にはほぼ出ない**: 最も顕著な差。A の最頻語 **daiin** は B にも出現するが、**B の最頻語 chedy は A にはまったく現れない**(voynich.nu)。一般に「語は A・B 両方に出るか、B にのみ出る」傾向で、非対称である。
- voynichattacks(独自表記)の順位例: A の最頻語 `8am`(=EVA `daiin`、192回)に対し、B の最頻語は `am`(=EVA `aiin` 系、137回)。両言語で4位の語が A `1oe` ↔ B `1c89`(=EVA `chedy`)と対応し、字形列の置換の可能性を示唆する(ただしこれは1つの解析仮説)。
- voynich.nu のクラスタ別「daiin 密度」(daiin 1回あたりの語数=逆頻度。小さいほど daiin が濃い):

  | クラスタ | 逆頻度(daiin 1回あたり語数) | 系統 |
  |---|---|---|
  | Herbal-A | 19 | A(最も daiin が濃い) |
  | Pharma-A | 19 | A |
  | Herbal-B | 38 | B |
  | Stars-B | 50 | B |
  | Stars-Bio | 54 | B |
  | Bio-B | 60 | B(最も daiin が薄い) |

  → A は「フル daiin 言語」、B はそれが段階的に希釈された方言群、という**スペクトル(連続的グラデーション)**として現れる。単純な2値の断絶ではない点に注意。

### 2-2. 接尾辞・語末の差(形態的差異)

- **語末 -dy(EVA)が B の特徴**: B では高頻度の語末 **-dy**(代表語 chedy)が出て、その直前はほぼ常に **e**(=`edy`)。一方 **A では同じ -dy の直前が o** になりやすい(=`ody` 系)(voynich.nu)。
- **未接続の語末要素(unattached finals)**: `aiin`, `ar`, `al`, `ol` などの短い語が独立して出る現象は、Currier が **B の特徴であって A の特徴ではない**とした(voynich.nu)。B 内でも Stars-B の方が Bio-B より顕著。
- A 側の特徴的な語頭・語要素: Herbal-A では語頭 `cth` 系、Pharma-A では `cheol` や語末 `-eol` が頻出(voynich.nu のクラスタ記述)。

### 2-3. 文字頻度・バイグラムの差

- **文字頻度とバイグラム頻度が A/B で明確に異なる**。Reddy & Knight(2011)は **B 手稿(VMS-B)43ページ**を解析し、Currier-A と Currier-B の間で**文字頻度、とりわけバイグラム頻度の分布に明確な差**があると報告した。
- voynich.nu のクラスタ別総語数(規模感):
  - Herbal-A: 7,975語 / Pharma-A: 2,234語 / Herbal-B: 3,335語 / Stars-B: 5,251語 / Stars-Bio: 5,483語 / Bio-B: 6,696語。
- なお A/B 共通の高頻度語も存在する: **daiin, chey, ol, or, saiin** などは全クラスタに頻出する。この「両系統に共通の語が多数ある」点が、後述する「A と B は別個の平文言語ではない」という議論の根拠になる。

### 2-4. RZ 拡張分類(René Zandbergen, voynich.nu)による定量化

Currier の定性的判断を定量基準に置き換えた拡張分類。Currier の A/B に加え、Currier が未分類だった**宇宙論/天文ページを Language C** として独立させる。

- 主な判定指標: バイグラム **`ed`** 頻度(A 閾値 約3%、B 閾値 約12.5%)、バイグラム **`eo`** 頻度、語頭 **`q`** 頻度、`qol` vs `chol`、トリグラム `eod`、未接続語末 `ar`/`al`/`ol` の頻度。
- 8 つの細分コード: **A, Ae(pharma 方言), B, Bb(biological), Bs(stars), C, Cb(biological), Ce(zodiac)**。
- 全体集計(225ページ・37,346語):
  - **Language A: 126ページ / 12,273語**(ページ数は多いが語密度は低い)
  - **Language C: 35ページ / 6,030語**
  - **Language B: 64ページ / 19,043語**(1ページあたりの語数・総語数とも最多)

---

## 3. どのセクション/葉が A か B か(分布)

### 3-1. セクション単位の大枠

- **Language A が優勢**: 薬草(Herbal)セクションの大部分、薬学(Pharmaceutical)セクション。
- **Language B が優勢**: 生物学/水浴(Biological/Balneological)セクション、recipes/星(stars=最終部のテキスト中心ページ)、占星/天文セクションの一部、医療・薬草セクションの一部。
- Wikipedia の要約: 「Voynich A は薬草・薬学部に出る。Voynich B は水浴(balneological)セクション、医療・薬草セクションの一部、占星(astrological)セクションに出る」。
- **挿絵の主題と言語が必ずしも一致しない**(voynich.nu)。同じ薬草の絵でも A のページと B のページがあり、本文が描かれた対象に直接対応するとは限らない。

### 3-2. 「市松模様(checkerboard)」の混在

- 薬草・薬学領域では **A と B がページ単位で交互に現れる**「市松模様」状の混在がある。**向かい合うページ(facing pages)で A と B が切り替わる**ことすらある。
- 二折丁(bifolium)単位での切り替えが多く、Currier・Davis とも「言語/筆跡の境界は概ね bifolio に沿う」とした(Davis が同定した例外は手稿全体で3例のみ)。

### 3-3. quire(折丁)レベルの異常配置

- **Quire 4** の例: ある二折丁が **Voynich A で1人の書き手**により書かれ、その内側にもう1人が **Voynich B** で書いた二折丁が**包み込まれる**形になっている。Lisa Fagin Davis はこれを当時の写本制作として **"utterly atypical"(きわめて非典型的)** と評する。
- 含意: 言語/筆跡の分布は製本(quire 構成)と複雑に絡み、**制作プロセスや複数人の協働の順序**を示唆する手がかりになっている。

### 3-4. クラスタ分類(voynich.nu)

voynich.nu は本文を **6クラスタ**に分ける: Herbal-A / Pharma-A(以上 A 系)、Herbal-B / Stars-B / Stars-Bio / Bio-B(以上 B 系)。Bio-B が最も語彙の一貫性が高い。生物学節以降に現れる「後期 Herbal-A」ページは初期 Herbal-A と差があり、未解明点として残る。

> ※ 個々の葉番号(f1r〜f116v)の A/B 完全リストは voynich.nu の folios ページ・RZ 分類表に依拠する。本ファイルでは全 225 ページの逐一表は転記していない(**逐一の葉単位リストは未転記**)。必要時は出典(voynich.nu/extra/rz_lang.html, voynich.nu/folios.html)を直接参照。

---

## 4. 複数筆跡(hands)との対応、Davis の5筆写者説との関係

### 4-1. Currier(1970年代)

- 主要な hand を **'1'** と **'2'** に同定。**A 本文 ≒ hand '1'、B 本文 ≒ hand '2'**。
- 補助的に hand 3, 4, 5, X, Y を暫定提示したが、葉単位の完全同定には至らなかった。

### 4-2. Lisa Fagin Davis(2020、デジタル古文書学)

- 論文: **"How Many Glyphs and How Many Scribes? Digital Paleography and the Voynich Manuscript"**, *Manuscript Studies* 5(1), Spring 2020(ペンシルベニア大 Schoenberg Institute)。
- 手法: **デジタル古文書学**。共有キャンバス閲覧の **Mirador**、**Archetype(旧 DigiPal)** による字形タグ付け、製本構造の **VisColl** を併用。葉・二折丁・折丁・セクション単位でどの手がどこを書いたかを同定。
- **5人の書き手(Scribe/Hand 1〜5)** を同定。Currier の hand 1・2 を追認し、3・4・5 を追加。識別の鍵の一つは **語末 -n/-m 字形の終筆フロー**(各筆写者で巻き戻しの長さ・カーブが異なる)。
- **Davis の筆写者とセクション・Currier 言語の対応(voynich.nu の writing.html まとめに基づく)**:

  | 筆写者 | 主な担当 | Currier 言語 |
  |---|---|---|
  | **Hand 1** | Currier A の薬草ページ + 薬学(pharma)挿絵 | **A** |
  | **Hand 2** | Currier B の薬草ページの大半 + 生物学(biological)挿絵 | **B** |
  | **Hand 3** | 手稿末尾のテキスト中心セクション(recipes/stars) | **B** |
  | **Hand 4** | 天文・宇宙論・占星(zodiac)の挿絵ページ | **B**(重要な変種あり) |
  | **Hand 5** | Currier B の薬草ページの一部 + quire 8 | **B** |

- 要点: **Scribe 1 のみが言語 A**、**Scribe 2・3・4・5 が言語 B** を書く(Scribe 4 は B でも重要なバリアントを示す)。これは「**書き手が言語を切り替えるのではなく、書き手と言語がほぼ1対1で結びつく**」ことを意味し、A/B が単なる主題差や年代差ではなく**人(書記の癖・訓練・出自)に紐づく**可能性を強める。
- Davis の含意: 5人もの書き手が一貫した規則で書いている事実は、「**単独の病んだ精神による落書き/単独の捏造ではなく、共同体(複数人)の産物**」である可能性を示す。

### 4-3. 別解析(Robert H. Edwards, Medium)

- Davis の5筆写者枠組みを用いて字形頻度を再解析。**Scribe D1 と D4 が共通の「方言」、Scribe D2・D3・D5 が別の共通「方言」**を書いた、とクラスタリング(voynich.nu の D4=B とはグルーピングが異なる)。Currier の葉→言語割り当て自体には実質的な異議は唱えていない。

### 4-4. 批判・留保

- Nick Pelling(Cipher Mysteries)は、Davis の筆写者識別(-n 終筆フローの差)を、Scribe 1 ページ(f1r)内ですら終筆の長さがばらつくとして**懐疑的**。「単純化した筆写者記述が重要な変異を取りこぼしている」「フローの変異が筆写者の癖でなく情報を符号化している可能性」を指摘する。
- 筆写者の**総数は Davis の5人説が現行の主流**だが**確定値ではない**。研究者により2〜8人まで諸説ある(**未確定**)。

---

## 5. 「2つの方言/暗号体系/書き手の癖」いずれと解するかの議論

主要な仮説と現状の評価:

| 仮説 | 内容 | 評価 |
|---|---|---|
| (1) 2つの別個の自然言語 | A と B は別々の平文言語 | **否定寄り**。A・B 共通の高頻度語(daiin, chey, ol, or, saiin 等)が多数あり、まったく別言語なら説明しにくい(voynich.nu)。ただし「2つの別言語を冗長暗号化したもの」までは排除できない |
| (2) 同一言語の方言差/主題差/年代差 | 1つの体系の中の変種 | **有力**。RZ の「daiin 密度スペクトル」やバイグラム頻度の連続的変化は、断絶でなく**グラデーション**を示す。書き手・主題・制作時期の差を反映した変種という解釈と整合 |
| (3) 暗号方式/書記体系の差 | 暗号化の方式やパラメータが A/B で違う、または設計された書記体系の挙動差 | **可能性あり**。voynichattacks は字形の系統的置換(例: B `4o`↔A `o`、B `ha`↔A `h`、`oe`↔`c89` 等)を「方言差でなく暗号機構」と解釈。ただしこの置換マップは一仮説で不安定な対応も多い |
| (4) 書き手の癖(scriptorial idiosyncrasy) | 同一規則を複数人が微妙に違う癖で運用 | **整合的**。Davis の「Scribe ≒ 言語」対応と合う。A/B 差の相当部分が**人(書記)に紐づく**ことを示唆 |

- **新しい統合的見解(Parisel 2026)**: arXiv:2604.25979 "A Quantitative Confirmation of the Currier Language Distinction"(Christophe Parisel)は、**A/B の対比は「原始的な2分」ではなく、より高次元の生成系の低解像度な投影**だと論じる。3層モデル: (a) ブール的スイッチ、(b) テンプレート系、(c) 連続的グラデーション次元。スイッチは一律の文字置換ではなく「切り替え可能なテンプレートの中で配分を動かす変調器」であり、固定テンプレートは変えない、とする。→ (2)(3)(4)を矛盾なく束ねる枠組み。

---

## 6. ヴォイニッチ解読への含意(A/Bを分けて解析すべき理由)

1. **A と B を混ぜて統計を取ると差が平均化されて消える**。文字・バイグラム頻度、語末 -dy 直前の母音(A=o / B=e)、未接続語末の有無などは A/B で系統的に違うため、**まず A/B(さらに6クラスタ/RZ 8コード)に層別してから**頻度解析・言語同定・復号を行うべき。混在データでの解析は誤った結論を生む。
2. **A/B 区別は「本物の・統計的に頑健・内在的・予測可能」な性質**であることが定量的に確認された(Parisel 2026): 交差検証つき教師あり分類で**保持葉ラベルを約89.2%の精度**で予測(ARI≈0.612、交差検証 R²≈0.293=葉間分散の約29%を二値区別が説明、並べ替え検定 p<0.002)。教師なしクラスタリング(K-means/GMM/階層/スペクトル)や Beta-Binomial 混合(BIC で k=2 を自動選択)も2系統を支持。単一マルコフ基準モデルでは200シミュレーション中0件しか再現せず、**偶然・転写体系の人工物ではない**。Herbal セクション内に限った頑健性検定でも ΔAIC=565 でセクション交絡を排除。
3. **解読の前提条件・落書き反証**: A/B・複数筆跡の存在は「単独の無作為な落書き/単独捏造」説への**強い反証**(Currier 本人がこれを最重要の反 hoax 材料とした)。複数の書き手が、統計的に一貫した複数の規則を**別々に守って**書いている。ただし「複数人による組織的 hoax」までは否定しない。
4. **暗号化なら「言語ごとに鍵/方式が違う」可能性**を考慮すべき。仮に暗号なら、A 用と B 用で置換規則やパラメータが異なる前提でアタックする必要がある。
5. **書き手と言語の結合**は、解読を「テキスト解析」だけでなく「**誰がどの規則で書いたか(古文書学+統計の統合)**」として攻めるべきことを示す。Davis の筆写者層と RZ の言語層を重ねた解析が有望。

---

## 7. 未確認・留保事項(捏造しない)

- 個々の葉(f1r〜f116v)の **A/B 完全リスト(全 225 ページの逐一表)は本ファイルに未転記**。出典(voynich.nu/extra/rz_lang.html, voynich.nu/folios.html)を直接参照のこと。
- 語頻度の具体回数(daiin 約423回 等)・順位・逆頻度の生数値は、**転写体系(EVA / Currier / FSG / 独自表記)に依存**し、出典間で前提が異なるため**直接比較できない**箇所がある。本文では出典ごとに併記し概数として扱った。
- voynichattacks の字形置換マップ(`8`=`d`, `oe`↔`c89` 等)は**一解析仮説**であり、対応が不安定な glyph(8↔K, y↔e, p↔g 等)も報告されている。確立した解読ではない。
- **「Currier 言語 A/B」が指すものが、言語・方言・暗号化方式・主題差・年代差・書記の癖のいずれか(あるいは複合)かは未決**。Parisel 2026 の高次元生成系モデルが現状最も統合的だが、確定解ではない。
- **書き手の総数も未確定**。Davis の5人説が現行主流だが、研究者により2〜8人まで諸説ある。Pelling らの筆写者識別への懐疑も存在する。
- Lisa Fagin Davis 論文本文(Manuscript Studies / Project MUSE)は閲覧時にアクセス制限があり、**論文 PDF 本文の一次直接引用は未取得**。本ファイルの筆写者→セクション→言語対応は voynich.nu(writing.html)・veriarch・ciphermysteries・検索要約という二次まとめに依拠した(主旨は複数ソースで一致)。

---

## 8. 出典(取得日: 2026-06-25)

一次・準一次:
- Prescott H. Currier, "Some Important New Statistical Findings"(1976、言語A/B・LAAFU・hand 1/2 の原典。D'Imperio 編議事録収録)。原典 PDF: https://www.voynich.nu/extra/img/curr_main.pdf
- Lisa Fagin Davis, "How Many Glyphs and How Many Scribes? Digital Paleography and the Voynich Manuscript", *Manuscript Studies* 5(1), Spring 2020(5筆写者説の原典): https://repository.upenn.edu/mss_sims/vol5/iss1/6/ / https://muse.jhu.edu/article/754633 (いずれもアクセス制限あり)
- Sravana Reddy & Kevin Knight, "What We Know About the Voynich Manuscript"(ACL-HLT LaTeCH workshop, 2011。Currier-A/B のバイグラム頻度差・abjad 様分布): https://www.researchgate.net/publication/262274921_What_we_know_about_the_Voynich_manuscript
- Christophe Parisel, "A Quantitative Confirmation of the Currier Language Distinction"(arXiv:2604.25979v2, 2026。定量確認・3層生成系モデル): https://arxiv.org/html/2604.25979v2

解説・まとめ(voynich.nu = René Zandbergen):
- "Currier A and B: two different languages?": https://voynich.nu/extra/lang.html
- "Currier language extension"(RZ 8コード分類・C 言語): https://www.voynich.nu/extra/rz_lang.html
- "Text Analysis – the Writing System"(筆跡と A/B・Davis 5筆写者): http://voynich.nu/writing.html
- "Analysis Section – Character statistics": http://www.voynich.nu/a2_char.html
- "Pages / Folios"(葉一覧): http://www.voynich.nu/folios.html

その他二次・解析ブログ:
- veriarch, "Voynich Manuscript – Currier A and B dialect analysis": https://veriarch.com/voynich-manuscript-currier-a-b-dialect-analysis
- "The Relationship Between Currier Languages A and B"(Computational Attacks on the Voynich Manuscript): https://voynichattacks.wordpress.com/2013/03/01/the-relationship-between-currier-languages-a-and-b/
- Nick Pelling, "Voynich Manuscript f1r: Five Scribes, five vibes?"(Davis 筆写者識別への懐疑): https://ciphermysteries.com/2024/08/19/voynich-manuscript-f1r-five-scribes-five-vibes
- Robert H. Edwards, "Voynich Reconsidered: scribes and languages"(Medium、D1+D4 vs D2+D3+D5 クラスタ): https://medium.com/@robert.edwards_87384/voynich-reconsidered-scribes-and-languages-f9b1fd2a0996
- Wikipedia, "Voynich manuscript"(A/B 分布・筆跡の概観): https://en.wikipedia.org/wiki/Voynich_manuscript
