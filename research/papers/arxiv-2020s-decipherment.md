# 近年(2020-2026)の arXiv 解析・解読論文

> 取得日: 2026-06-25
> 対象: 2020年以降に arXiv / CEUR-WS / Cryptologia 等のプレプリント・査読媒体で発表された
> ヴォイニッチ手稿(Beinecke MS 408)の計算解析・統計・解読関連の研究。
> 焦点は「実在を確認できる学術プレプリント/論文」。誇大広告的な「解読した」系の主張も、
> 実在が確認できるものは収録し、評価(支持/否定/未決)を明示する。

---

## 概観: 2020年代の研究動向

2020年代のヴォイニッチ研究の arXiv / プレプリント動向には、いくつかの明確な潮流がある。

1. **Yale 大学 Claire Bowern グループによる計量言語学的アプローチ**(2020-2022)
   解読を主張せず、「テキストが自然言語・暗号・無意味のいずれと統計的に整合するか」を
   厳密なコーパス比較で検証する正統派。arXiv に複数のプレプリントを出している。

2. **「悪戯(hoax)/無意味テキスト」仮説の計算的裏付け**(Timm & Schinner、Gaskell & Bowern)
   中世の写字生でも手作業で生成可能な「自己引用(self-citation)」アルゴリズムや、
   人間が書いた「でたらめ文字列」のサンプルが、ヴォイニッチ語の統計的特徴を
   再現できることを示す研究群。

3. **2022年マルタ国際会議(CEUR-WS Vol-3313)というハブ**
   2022年11-12月にマルタ大学で開催された「International Conference on the Voynich Manuscript」。
   査読付き会議録 CEUR-WS Vol-3313 に計算解析論文が集中。arXiv ではないが
   オープンアクセスで、近年の計量研究の最重要ハブ。

4. **「解読した」系の自費・プレプリント主張**(2025 arXiv:2505.02261 等)
   査読を経ていない arXiv プレプリントで「デコードした」と主張するもの。
   学術的評価は概して低い/未検証。本ファイルは実在確認と是非の明示に留める。

5. **暗号仮説の再評価**(2025 Naibbe cipher、Cryptologia)
   手作業で実行可能な置換暗号がヴォイニッチ語の統計的特徴を再現できることを示し、
   「暗号文である可能性」を proof-of-concept として復権させる動き。

総じて、**この時期の「真っ当な」研究の主流は『解読』ではなく『性質の特定』**である。
解読主張は数多く出続けているが、いずれも学界の合意を得ていない(2026年6月時点で未決)。

---

## 1. Lindemann & Bowern (2020): 文字エントロピーの多言語比較

### 誰が / いつ / どこで
- 著者: Luke Lindemann, Claire Bowern(いずれも Yale 大学言語学)
- タイトル: "Character Entropy in Modern and Historical Texts: Comparison Metrics for an Undeciphered Manuscript"
- 媒体: arXiv:2010.14697(cs.CL)。初版 2020年10月28日、v2 2021年5月18日。lingbuzz/005522 にも掲載。

### 主張・手法・主要な貢献
ヴォイニッチ語の異常な「予測可能性(低い条件付き文字エントロピー)」を、
特定のスクリプト・言語・置換暗号に帰属させられるかを検証するための
**3つの比較コーパスを構築**した点が最大の貢献。

- (1) ヴォイニッチ・テキスト本体を Currier 言語(A/B)・筆者の手・転写システム別に分割したコーパス
- (2) Wikipedia から収集した 294 言語のサンプル・コーパス
- (3) 8言語 18点の転写済み歴史文献コーパス

これらを使い「条件付き文字エントロピー(h2 等)」を多言語で測定・比較した。

### 具体例・根拠
- グリフ合成・転写規約・略号・位置依存の文字異形・バイグラム頻度などが
  エントロピーにどう影響するかを系統的に分解。
- **グリフ構成を大幅に操作しても、ヴォイニッチ語の条件付きエントロピーを
  自然言語の水準に揃えることはできない**ことを示した。

### 批判・評価・現在の位置づけ
- 解読を主張しない、方法論的に堅実な研究として高く評価されている。
- 「ヴォイニッチ語のエントロピーの異常さ」は単純な転写・スクリプト・置換暗号では
  説明しきれない、という結論は後続研究の出発点になっている。**支持**(計量研究の標準的基礎)。

### ヴォイニッチ解読への含意
解読そのものではなく、**「どんな解読仮説でも、まずこの異常な低エントロピーを
説明できなければならない」という制約条件**を明確にした。単純な置換暗号説への反証材料。

### 出典
- arXiv:2010.14697 https://arxiv.org/abs/2010.14697 (取得日 2026-06-25)
- 関連コード: GitHub `chirila/Voynich-public`

---

## 2. Sterneck, Polish & Bowern (2021): トピックモデリング

### 誰が / いつ / どこで
- 著者: Rachel Sterneck, Annie Polish, Claire Bowern(Yale 大学)
- タイトル: "Topic Modeling in the Voynich Manuscript"
- 媒体: arXiv:2107.02858(cs.CL)。2021年7月6日投稿。

### 主張・手法・主要な貢献
**トピックモデリング**(計算的に文書内の主題クラスタを抽出する手法群)を
ヴォイニッチ手稿のページに適用。手法は次の3つ。
- 潜在ディリクレ配分法(LDA)
- 潜在意味解析(LSA)
- 非負値行列因子分解(NMF)

### 具体例・根拠
- 計算的に導出したページ・クラスタを、(a)挿絵に基づくセクション分類、
  (b)古文書学(筆者の手)による分類と照合。
- **計算クラスタが「筆者 × 主題(挿絵)」の組み合わせとよく一致**することを発見。
- これは「テキストが意味を持つ(=ページの内容に主題的構造がある)」ことの
  追加的証拠と解釈された。

### 批判・評価・現在の位置づけ
- 段落より大きい単位でも、ヴォイニッチ語が「暗号化された自然言語」と
  共通の性質を多く持つ、という Bowern グループの主張を補強する研究。**支持**寄り。
- ただし「主題構造の存在」は「自然言語であること」を直接証明はしない
  (構造化された無意味生成でも局所的クラスタは生じうる)という留保はある。

### ヴォイニッチ解読への含意
ページ間に主題的まとまりがある(=ランダムな寄せ集めではない)ことを示し、
「意味のあるテキスト」説をデータで後押しした。

### 出典
- arXiv:2107.02858 https://arxiv.org/abs/2107.02858 (取得日 2026-06-25)

---

## 3. Bowern & Lindemann (2021): "The Linguistics of the Voynich Manuscript"(査読総説)

### 誰が / いつ / どこで
- 著者: Claire Bowern, Luke Lindemann
- 媒体: Annual Review of Linguistics, Vol. 7, pp.285-308(2021)。プレプリント lingbuzz/005415。
  ※ arXiv ではないが、近年の計量研究の到達点を総説した最重要文献として併記。

### 主張・手法・主要な貢献
ヴォイニッチ研究の言語学的・統計的知見を体系的に総説。
**「中世の悪戯」ではなく自然言語(または暗号化された言語)として扱うべき論拠**を整理し、
内容が解読不能のままでも、音韻・形態・構造について統計的議論が可能であることを示した。

### 批判・評価・現在の位置づけ
- 言語学側からの近年の標準的レビューとして広く引用される。**支持**(分野の基準文献)。
- 同グループ自身が後に「Gibberish after all?」(下記4)で
  「無意味テキストとも統計的に区別しづらい」と慎重姿勢を見せており、
  「自然言語寄り」と「無意味寄り」の両論を内部に抱える健全な緊張がある。

### 出典
- Annual Review of Linguistics 7:285-308 https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613 (取得日 2026-06-25)
- preprint: lingbuzz/005415

---

## 4. Gaskell & Bowern (2022): "Gibberish after all?"(無意味テキストとの統計的類似)

### 誰が / いつ / どこで
- 著者: Daniel E. Gaskell, Claire L. Bowern(Yale 大学)
- タイトル: "Gibberish after all? Voynichese is Statistically Similar to Human-Produced Samples of Meaningless Text"
- 媒体: CEUR-WS Vol-3313(マルタ国際会議 2022)paper4。GitHub `danielgaskell/voynich` にデータ・コード。

### 主張・手法・主要な貢献
**42名のボランティアに短い「でたらめ(gibberish)文書」を手書きで作ってもらい**、
それをヴォイニッチ手稿の複数の転写、および大規模な「意味のあるテキスト」コーパスと
統計的に比較した。

### 具体例・根拠
- 人間が直感的に書く「でたらめ」は**有意に非ランダム**であり、
  ヴォイニッチ語と**同じ統計的特異性の多くを示す**ことを発見。
- つまり「ヴォイニッチ語の統計的特徴」だけでは、自然言語/暗号と
  「人間が手で作った無意味テキスト」を区別できない、という反証的な結果。

### 批判・評価・現在の位置づけ
- 「自然言語/暗号でなければ統計的にこんなにそれらしくならない」という従来論法への
  強力な反証。悪戯/無意味説を計量的に再強化した重要研究。**未決(両論あり)** の象徴。
- 同じ会議で同グループは「Enciphered after all?」(下記5)も発表しており、
  「無意味とも暗号とも整合しうる」という両義性を自ら提示している点が誠実。

### ヴォイニッチ解読への含意
「統計だけでは決着しない」ことを明確化。解読の是非は統計を超えた証拠
(言語同定・平文復元の再現性)を要する、という方法論的警鐘。

### 出典
- CEUR-WS Vol-3313 paper4 https://ceur-ws.org/Vol-3313/paper4.pdf (取得日 2026-06-25)
- GitHub: https://github.com/danielgaskell/voynich

---

## 5. Bowern & Gaskell (2022): "Enciphered after all?"(暗号と整合する語レベル指標)

### 誰が / いつ / どこで
- 著者: Claire Bowern, Daniel E. Gaskell
- タイトル: "Enciphered after all? Word-level Text Metrics are Compatible with some Types of Encipherment"
- 媒体: CEUR-WS Vol-3313(マルタ国際会議 2022)paper6。

### 主張・手法・主要な貢献
語レベルのテキスト指標を分析し、ヴォイニッチ語の特徴が
**「ある種の暗号化(encipherment)」とは整合しうる**ことを示した。
「Gibberish after all?」と対をなし、同じ統計が「無意味」とも「暗号」とも
解釈可能であることを提示している。

### 批判・評価・現在の位置づけ
- 単一の結論に飛びつかない、**両論併記型の慎重な研究**として評価される。**未決**。

### 出典
- CEUR-WS Vol-3313 paper6 https://ceur-ws.org/Vol-3313/paper6.pdf (取得日 2026-06-25)

---

## 6. Timm & Schinner (2014 arXiv / 2020 Cryptologia): 自己引用生成アルゴリズム

### 誰が / いつ / どこで
- 著者: Torsten Timm(2014 arXiv 単著)、Torsten Timm & Andreas Schinner(2020 Cryptologia 共著)
- arXiv プレプリント: "How the Voynich Manuscript was created"(arXiv:1407.6639、2014年)
- 査読版: "A possible generating algorithm of the Voynich manuscript", Cryptologia 44(1):1-19(2020年に正式掲載)
  ※ 起点は 2014 だが、査読版掲載が 2020 で「近年の議論の核」であり収録。

### 主張・手法・主要な貢献
**「自己引用(self-citation)」プロセス**という具体的なテキスト生成アルゴリズムを提案。
写字生がテキストの前方から無意味な語をコピーし、少しずつ改変していく、という
**追加の道具なしに中世の写字生でも手で実行可能**な手続き。

### 具体例・根拠
- このプロセスのシミュレーションが、ヴォイニッチ語の統計的主要特徴
  (Zipf の第1・第2法則の充足など)を再現できることを示した。
- ヴォイニッチ語内の語の分布は自然言語とは整合しない、と論じた。

### 批判・評価・現在の位置づけ
- 「悪戯仮説(hoax hypothesis)」=テキストは無意味文字列の集合、という立場の
  計算的支柱。広く議論される一方、自然言語/暗号説の論者からは反論もある。**未決(有力な対抗仮説)**。
- Bowern グループの「Gibberish after all?」(2022)と方向性が一致し、
  2020年代の「無意味説」復権の流れを形成。

### ヴォイニッチ解読への含意
「解読すべき意味は存在しないかもしれない」という最も挑戦的な含意。
これが正しければ解読は原理的に不可能になる。

### 出典
- arXiv:1407.6639 https://arxiv.org/abs/1407.6639 (取得日 2026-06-25)
- Cryptologia 44(1):1-19 https://www.tandfonline.com/doi/full/10.1080/01611194.2019.1596999 (取得日 2026-06-25)

---

## 7. Farrugia, Layfield & van der Plas (2022): 計算言語学による筆者識別

### 誰が / いつ / どこで
- 著者: Kevin Farrugia, Colin Layfield, Lonneke van der Plas(マルタ大学ほか)
- タイトル: "Demystifying the Scribes behind the Voynich Manuscript using Computational Linguistic Techniques"
- 媒体: CEUR-WS Vol-3313(マルタ国際会議 2022)paper5。

### 主張・手法・主要な貢献
**自動著者推定(authorship attribution)の手法**を応用し、ページ上の
文字シーケンスに基づく計算言語学モデルでページを「筆者(scribe)」ごとに分類。
手稿の内容がどう分割されているか(筆者と内容の対応)を計算的に検討。

### 具体例・根拠
- 古文書学者 Lisa Fagin Davis(2020)が筆者の手を視覚的に複数(5名)同定したのと、
  計算的な筆者分類を突き合わせる方向の研究。
  ※ 「5名」という具体的人数の再現可否は原論文(CEUR paper5)に当たる必要あり。
  本ファイルでは Davis の古文書学的同定を計算手法で検証する系統の研究、と位置づける。

### 批判・評価・現在の位置づけ
- 解読ではなく「構造(誰がどこを書いたか)」の計量的同定。Sterneck らのトピック分類とも
  整合する方向。**支持**(構造研究として有用)。

### 出典
- CEUR-WS Vol-3313 paper5 https://ceur-ws.org/Vol-3313/paper5.pdf (取得日 2026-06-25)
- 会議全体: https://ceur-ws.org/Vol-3313/

---

## 8. CEUR-WS Vol-3313 その他の計算・統計論文(2022 マルタ会議)

同会議録には、上記以外にも計量・暗号系の論文が複数収録されている(実在確認済み)。

- Alexander Boxer: "Fingerprinting Gibberish: A Quantitative Comparison of the Voynich and Sloane MS 3188"(でたらめ文書との定量比較)
- Andrew Caruana, Colin Layfield, John Abela: "An Analysis of the Relationship between Words within the Voynich Manuscript"(語間関係の解析)
- Luke Lindemann: "Crux of the MATTR: Voynichese Morphological Complexity"(MATTR 指標による形態的複雑度)
- Massimiliano Zattera: "A new Transliteration Alphabet brings new Evidence of Word Structure and Multiple 'languages'"(新転写アルファベットと語構造)
- Katie Painter, Claire Bowern: "Examining the history of Voynich Glyphs using Phylogenetic Methods"(系統発生学的手法でグリフ史を解析)
- Patrick Feaster: "Rightward and Downward Grapheme Distributions in the Voynich Manuscript"(グラフェムの空間分布)
- Jürgen Hermes: "Polygraphia III: The Cipher that Pretends to be an Artificial Language"(人工言語を装う暗号という仮説)

### 位置づけ
- arXiv ではなく CEUR-WS(査読付きオープンアクセス会議録)だが、
  **2020年代前半の計量ヴォイニッチ研究が最も集まった場**。動向把握に必須。

### 出典
- CEUR-WS Vol-3313 一覧 https://ceur-ws.org/Vol-3313/ (取得日 2026-06-25)

---

## 9. Jama (2025): "The Voynich Codex Decoded"(arXiv プレプリント・未検証の解読主張)

### 誰が / いつ / どこで
- 著者: Suhaib A. Jama
- タイトル: "The Voynich Codex Decoded: Statistical Symbolism and Scroll-Wide Logic"
- 媒体: arXiv:2505.02261(cs.SC / cs.CR)。2025年4月14日投稿。

### 主張・手法
音韻的解釈ではなく、**グリフの「構造的役割」と「空間配置」によるデコード**を主張。
カイ二乗検定スイート、ブール論理、素数グルーピング、フィボナッチ・クラスタリング、
黄金比配列などを用い、特定フォリオ(f57v, f88v, f91r 等)でパターンを実証したとする。

### 批判・評価・現在の位置づけ
- **arXiv プレプリントで査読を経ていない**。タイトルは "Decoded" を掲げるが、
  数秘術的(素数・フィボナッチ・黄金比)な枠組みは、学界では「後付けでパターンを
  見いだしやすい」典型として懐疑的に見られやすい。
- 2026年6月時点で**学術的承認・追試の確認はできていない。否定的/未検証**。
  「解読が広く認められたか」を問う予測市場でも、2026年末時点の科学的承認は
  否定的見通しが優勢(下記参照)。

### ヴォイニッチ解読への含意
「解読した」系プレプリントの典型例。実在は確認できるが、再現性・反証可能性の
担保が弱く、解読の前進とは見なされていない。

### 出典
- arXiv:2505.02261 https://arxiv.org/abs/2505.02261 (取得日 2026-06-25)

---

## 10. Greshko (2025): Naibbe 暗号(暗号仮説の proof-of-concept 復権)

### 誰が / いつ / どこで
- 著者: Michael A. Greshko(独立研究者)
- タイトル: "The Naibbe cipher: a substitution cipher that encrypts Latin and Italian as Voynich Manuscript-like ciphertext"
- 媒体: Cryptologia(2025年11月オンライン公開)。査読誌。GitHub `greshko/naibbe-cipher` に実装。
  ※ arXiv ではないが、2025年の最重要の計算的・暗号論的研究として収録。

### 主張・手法・主要な貢献
**「Naibbe 暗号」**(15世紀の道具で手作業可能な、冗長的・同音異字的置換暗号)を提案。
ラテン語・イタリア語の平文を、ヴォイニッチ語に似た暗号文へ変換する。
名称は14世紀後半イタリアのカードゲームに由来。1文字を複数の異なる
ヴォイニッチ・グリフ列に写像する(verbose homophonic substitution)。

### 具体例・根拠
- 幅広いラテン語・イタリア語平文を暗号化すると、結果は**完全に復号可能**でありつつ、
  ヴォイニッチ手稿の主要統計特性(記号頻度、典型的「語」長、位置依存パターン等)を
  **同時に・安定して再現**する。
- 「手作業で実行可能な暗号でも、ヴォイニッチ語のそれらしさを作れる」という実証。

### 批判・評価・現在の位置づけ
- ヴォイニッチが実際にこの暗号で書かれたという主張ではなく、
  **「暗号文である可能性は統計的に十分ありうる」という存在証明(proof of concept)**。
- Lindemann & Bowern の低エントロピー問題や、Timm/Schinner の無意味説に対する
  バランサーとして注目。**支持(方法論として)/未決(実際の解法かは不明)**。

### ヴォイニッチ解読への含意
「統計的特徴の再現=無意味の証拠」ではないことを示し、
暗号仮説を計量的に復権させた。ただし具体的な平文復元には至っていない。

### 出典
- Cryptologia https://www.tandfonline.com/doi/full/10.1080/01611194.2025.2566408 (取得日 2026-06-25)
- GitHub: https://github.com/greshko/naibbe-cipher
- 解説(Schneier on Security 2025-12): https://www.schneier.com/blog/archives/2025/12/substitution-cipher-based-on-the-voynich-manuscript.html

---

## 11. 範囲外だが文脈として: Hauer & Kondrak (2016)

2020-2026 の範囲外だが、近年の AI 解読主張報道の原点としてしばしば言及されるため注記。

- 著者: Bradley Hauer, Grzegorz Kondrak(アルバータ大学)
- タイトル: "Decoding Anagrammed Texts Written in an Unknown Language and Script"
- 媒体: Transactions of the ACL(TACL)、2016年。
- 主張: アルゴリズム的にヴォイニッチの言語を**ヘブライ語**と推定(アナグラム置換暗号という前提)。
- 評価: 前提となる「アナグラム暗号説」に学界の支持がなく、**否定的**。
  「AI が解読」と報道されたが、研究者・古文書学者から強い疑義が出た代表例。
- 出典: TACL https://direct.mit.edu/tacl/article/doi/10.1162/tacl_a_00084/43346/ (取得日 2026-06-25)

---

## 総合評価(2026年6月時点)

| 立場 | 主な近年研究 | 状態 |
|---|---|---|
| 自然言語/暗号化された言語 | Bowern & Lindemann 2021、Sterneck ら 2021、Bowern & Gaskell "Enciphered after all?" 2022 | 支持〜未決 |
| 無意味/悪戯(hoax) | Timm & Schinner 2014/2020、Gaskell & Bowern "Gibberish after all?" 2022、Boxer 2022 | 有力な対抗仮説・未決 |
| 暗号文(手作業可能) | Greshko Naibbe 2025 | 存在証明として注目・未決 |
| 「解読した」主張 | Jama 2025(arXiv)、Hauer&Kondrak 2016(ヘブライ語)、各種 Old Turkish 説 | 未検証/否定 |

### 結論
- **2020年代の正統な arXiv / 計量研究の主流は「解読」ではなく「性質の特定」**。
  Bowern グループ(Yale)が arXiv に堅実なプレプリントを出し、
  2022年マルタ会議(CEUR-WS Vol-3313)が研究のハブになった。
- **決定的解読は2026年6月時点で存在しない**。統計的特徴だけでは
  「自然言語/暗号/人間製の無意味テキスト」を区別できないことが、
  むしろ近年の重要な(否定的)知見である。
- 「解読した」と銘打つ arXiv プレプリント(例: arXiv:2505.02261)は実在はするが、
  査読・追試・学界承認のいずれも確認できず、解読の前進とは評価されていない。

### 未確認・留保事項
- Farrugia ら 2022(CEUR paper5)の「筆者5名」という具体的人数の計算的再現可否は、
  原論文 PDF の本文に直接当たって確認する必要がある(本調査では会議録の存在と
  研究の方向性まで確認、具体数値は未確認)。
- 「Old Turkish(古テュルク語)説」(2020-2025 に複数の主張あり)は報道・自費出版系が中心で、
  本調査では査読付き arXiv プレプリントとしての一次資料を確認できなかった。**未確認**。
- 2024-2026 の「大規模言語モデル(LLM)でヴォイニッチを解読」と称する査読付き arXiv 論文は、
  本調査では一次資料として確認できなかった(ブログ・報道レベルの言及に留まる)。**未確認**。

---

## 主要出典一覧(取得日 2026-06-25)

- arXiv:2010.14697 (Lindemann & Bowern 2020) https://arxiv.org/abs/2010.14697
- arXiv:2107.02858 (Sterneck, Polish & Bowern 2021) https://arxiv.org/abs/2107.02858
- arXiv:1407.6639 (Timm 2014) https://arxiv.org/abs/1407.6639
- arXiv:2505.02261 (Jama 2025) https://arxiv.org/abs/2505.02261
- Annual Review of Linguistics 7:285-308 (Bowern & Lindemann 2021) https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613
- CEUR-WS Vol-3313 (マルタ国際会議 2022) https://ceur-ws.org/Vol-3313/
- Cryptologia 44(1) (Timm & Schinner 2020) https://www.tandfonline.com/doi/full/10.1080/01611194.2019.1596999
- Cryptologia (Greshko Naibbe 2025) https://www.tandfonline.com/doi/full/10.1080/01611194.2025.2566408
- TACL (Hauer & Kondrak 2016, 文脈用) https://direct.mit.edu/tacl/article/doi/10.1162/tacl_a_00084/43346/
- Claire Bowern 業績ページ https://campuspress.yale.edu/clairebowern/voynich/
