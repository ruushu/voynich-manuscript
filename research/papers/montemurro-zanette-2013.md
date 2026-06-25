# Montemurro & Zanette: 意味ネットワーク (2013, PLOS ONE)

## 提唱者・著者 / 発表年 / 媒体

- **著者**:
  - Marcelo A. Montemurro（マルセロ・モンテムッロ）— マンチェスター大学 生命科学部（Faculty of Life Sciences, University of Manchester）。理論物理学者。
  - Damián H. Zanette（ダミアン・ザネッテ）— アルゼンチン国立科学技術研究評議会（CONICET）／バリローチェ原子力センター（Centro Atómico Bariloche）。
- **論文タイトル**: "Keywords and Co-Occurrence Patterns in the Voynich Manuscript: An Information-Theoretic Analysis"（ヴォイニッチ手稿におけるキーワードと共起パターン：情報理論的分析）
- **発表年**: 2013年6月21日
- **媒体**: PLOS ONE（査読付きオープンアクセス誌）, vol. 8, no. 6, e66344
- **DOI**: 10.1371/journal.pone.0066344

## 主張・手法の要約

中心的主張は「ヴォイニッチ手稿のテキストは、実在の自然言語に見られるのと同様の複雑な単語分布の組織構造（long-range structure）を持つ。これは手稿に本物のメッセージ（genuine message）が含まれていることを支持し、無意味な偽書（ホークス）仮説の余地を狭める」というもの。

手法（情報理論ベース）:
- **単語分布の長距離構造分析**: 単語が本文中でどのように偏って分布するかを情報量（エントロピー／情報利得）で定量化。内容語（content words）は特定のトピック・セクションに集中し、機能語（structural words）はテキスト全体に均一に分布する、という自然言語の性質を統計的に切り分ける。
- **相互情報量／情報量による内容語（キーワード）の自動抽出**: 各単語が「どれだけ特定の領域に偏って出現するか」をスコア化し、最も情報量の大きい単語（＝意味を担うと推定されるキーワード）をランク付け。
- **共起パターンに基づく意味ネットワーク構築**: ベクトル空間モデル的な手法で、似た分布（共起）パターンを持つ単語同士を結び、意味的に関連する単語のクラスター（semantic word-networks）を抽出。
- **セクション間の親和性分析**: 抽出した単語ネットワークを使い、手稿の各セクション（草本・薬学・天文／占星術・レシピ等）間の言語的な結びつきの強さを測る。

## 根拠と具体例

- **情報量のスケール依存性**: 単語分布の情報量は、約600〜800語規模のスケールで最大に達する。これは自然言語テキストに見られる挙動と類似する（任意ランダム配置では生じにくい）。※情報量の絶対値（語あたり約0.6ビット未満で英語より低く中国語よりさらに低い等）の細部は要確認。
- **形態と意味の相関**: 抽出された意味ネットワークでは、関連の強い単語が形態的（接頭辞・接尾辞）類似性を共有する傾向が確認された。論文・報道で挙げられた例として「chol / chor」（接頭辞共有）、「chedy / shedy」（接尾辞共有）などがクラスターを形成。Montemurro本人のコメント: "The semantic networks we obtained clearly show that related words tend to share structure similarities. This also happens to a certain degree in real languages"。
- **セクション間の言語的結合と図像の符合**: 言語構造のみから測ったセクション間親和性が、図版（イラスト）の内容的近さと一致する傾向が示された（例: 薬学セクションと草本セクションの結びつき等）。※どのセクションが最も強く結びつくかの具体的順位は二次情報由来のため一部未確認。
- **時代的論拠**: Montemurroは「これらの高度な構造を偽書をリアルに見せるために意図的に『組み込んだ』とは考えにくい。なぜなら必要となる学術的知識（情報理論的・言語統計的な理解）は当時存在しなかったから」と主張。"After this study, any new support for the hoax hypothesis should address the emergence of this sophisticated structure explicitly"（今後ホークス説を支持するなら、この洗練された構造の出現を明示的に説明する必要がある）と述べた。

## 批判・反証・現在の学術的評価（評価: 未決 — 否定寄りの強い反論あり）

この論文は「本物のメッセージ説」を統計的に補強したものとして注目を集めたが、決定打とは見なされていない。主な批判:

- **Gordon Rugg による批判（最重要）**: Ruggは PLOS ONE のコメント欄に "Misunderstandings in the Montemurro & Zanette paper" を投稿し、ブログ（hyde and rugg）でも詳述。要点:
  - (1) 「テキストが非ランダムである」という発見は新規ではない。Landini, Stolfi, Perakh らの先行研究で既知。
  - (2) M&Z はホークス仮説を「ランダムなテキストを生成するもの」と誤解している。Ruggが2004年に提示した **テーブル＆グリル法（Cardanグリル様の準ランダム生成）** は、意図的に「非ランダムで構造を持つ」無意味テキストを生み出す。よって統計的構造の存在は偽書説を否定しない。
  - (3) 準ランダム生成の副作用として、音節頻度の急変・単語長の偏った分布・単語が同一ページに偶然集中する共起パターンなどが自然に生じうる。
  - (4) 「未知の実在言語」仮説に対する大量の既知反論（単語順序の不規則性、"daiin" や "qokedy" 等の異常な反復、行構造の特異性、A言語/B言語の曖昧な共存、訂正痕跡の欠如）に論文が触れていない。
- **Andreas Schinner（2007, Cryptologia）**: M&Z より前の研究だが文脈上重要。準確率的（quasi-stochastic）手法で生成した無意味テキストの方が、ラテン語・中世ドイツ語よりヴォイニッチ語の統計的性質に近いとして偽書説を支持。Ruggはこれを根拠に「適切な検定をすれば実言語よりも準ランダムな無意味テキストに似る」と主張。
- **後続研究**: Wikipedia は M&Z を「Hoax（偽書）」議論の文脈に置き、Rugg & Taylor（2016）、Timm & Schinner（2019）等が「ランダムでない複雑な統計的特性は意図的な偽造でも生成可能」と実証したと並置。いずれの見解も決定的ではないとして中立的に扱っている。

著者ら自身も、手稿の起源・目的・内容の謎は未解決のままであり、暗号化言語・東アジア言語のアルファベット符号化・洗練された暗号・ホークスのいずれも完全には排除できないと認めている（＝統計的特性の提示にとどまり、実際の解読＝意味の復元には至っていない）。

総合評価: **未決**。「単語分布に自然言語類似の組織構造がある」という観測自体は広く受け入れられているが、それが「本物のメッセージの存在」を示すという解釈は、偽書（準ランダム生成）でも同じ構造が生じうるという反論によって強く相対化されており、決着していない。

## ヴォイニッチ解読への含意（この研究が解読の土台にどう効くか）

- **「解読する価値がある対象」であることの統計的後押し**: 単語が無秩序ではなく、内容語／機能語の区別やトピック集中といった言語的組織を持つことを定量的に示した。これは「全くの無意味な落書きではない可能性」を高め、解読研究の前提（情報が符号化されている）を支える材料になる。
- **キーワード・意味クラスターの提示**: 情報量の大きい単語や共起クラスター（chol/chor、chedy/shedy 等）は、将来の解読者が「意味を担う候補語」「形態素の単位」を絞り込む出発点になりうる。形態と意味の相関は、ヴォイニッチ語が形態素ベースで意味を構成している可能性を示唆する。
- **図像とテキストの整合の手がかり**: 言語構造から測ったセクション親和性が図版内容と符合するなら、図版（草本・天文等）を解読の文脈的手がかり（bilingual的な対応物）として使える可能性を補強する。
- **限界（土台としての注意）**: 本研究は「意味の中身」を一切復元しておらず、文字・単語の音価や言語の同定には踏み込んでいない。さらに同じ統計的構造が準ランダム偽書でも再現できる以上、この研究単独を「本物のメッセージである」という解読の前提として無批判に採用するのは危険。解読の土台にするなら、Ruggらの偽書生成モデルを統計的に弁別できる検定とセットで扱う必要がある。

## 出典（取得日: 2026-06-25）

- 原論文（PLOS ONE, オープンアクセス）: Montemurro MA, Zanette DH (2013) "Keywords and Co-Occurrence Patterns in the Voynich Manuscript: An Information-Theoretic Analysis." PLOS ONE 8(6): e66344. https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0066344
- PubMed 書誌: https://pubmed.ncbi.nlm.nih.gov/23805215/
- マンチェスター大学 Research Explorer（書誌）: https://research.manchester.ac.uk/en/publications/keywords-and-co-occurrence-patterns-in-the-voynich-manuscript-an-/
- 報道（著者コメント引用あり）: Sci-News "Voynich Manuscript Has Real Message After All, Say Scientists" https://www.sci.news/othersciences/linguistics/science-voynich-manuscript-message-01195.html
- 批判（PLOS ONE 公式コメント, Gordon Rugg）: "Misunderstandings in the Montemurro & Zanette paper" https://journals.plos.org/plosone/article/comment?id=10.1371/annotation/b3e47a06-fa43-4d89-b73d-4615f3311657
- 批判・詳細議論（hyde and rugg ブログ, Gordon Rugg）: https://hydeandrugg.wordpress.com/2013/06/23/the-montemurro-and-zanette-voynich-manuscript-article-a-detailed-discussion/
- 批判（searchvisualizer ブログ）: https://searchvisualizer.wordpress.com/2013/06/22/the-montemurro-and-zanette-paper-on-the-voynich-manuscript/
- 学術的位置づけ（中立並置）: Wikipedia "Voynich manuscript" https://en.wikipedia.org/wiki/Voynich_manuscript
- 関連反証（文脈）: Andreas Schinner (2007) "The Voynich Manuscript: Evidence of the Hoax Hypothesis," Cryptologia（ResearchGate 経由で確認）https://www.researchgate.net/publication/220615584_The_Voynich_Manuscript_Evidence_of_the_Hoax_Hypothesis

### 注記（未確認・留意点）
- 情報量の具体的数値（語あたりビット数、最大化スケールの正確な語数）と Table 1 の具体的単語ランキング、Figure 4 のセクション親和性の正確な順位は、本文図表を直接精読しておらず二次情報・要約に依存するため一部「未確認」。原論文 PDF の図表精読で確定すべき。
- 引用した英語コメントは報道・ブログ経由のもので、原論文本文・公式コメントとの逐語一致は概ね確認したが完全な照合は未実施。
