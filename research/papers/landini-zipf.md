# Landini の Zipf 則解析

## 提唱者・著者 / 発表年 / 媒体

- **著者**: Gabriel Landini（ガブリエル・ランディーニ）
  - バーミンガム大学 歯学部（School of Dentistry, University of Birmingham）の分析病理学（Analytical Pathology）教授。口腔病理学ユニット長。本業は画像解析・フラクタル幾何・数理形態学を用いた病理組織の定量解析（口腔がん診断等）で、その数理・画像解析の専門性をヴォイニッチ研究に持ち込んだアマチュア研究者でもある。
  - ヴォイニッチ研究界では、René Zandbergen（ルネ・ザントベルヘン）とともに 1998年に **EVA（European Voynich Alphabet）転写アルファベット** を開発したことで知られる。これは手稿のテキストをコンピュータで統計処理するための事実上の標準転写規格となり、後続の統計研究（Zipf 則解析を含む）の基盤になった。
- **主要論文**: Landini, G. (2001) "Evidence of Linguistic Structure in the Voynich Manuscript Using Spectral Analysis"（スペクトル解析を用いたヴォイニッチ手稿における言語的構造の証拠）
- **発表年**: 2001年
- **媒体**: *Cryptologia*（クリプトロジア、暗号研究の査読付き専門誌）, vol. 25, no. 4, pp. 275–295
- **DOI**: 10.1080/0161-110191889932
- **関連**: voynich.nu（René Zandbergen の解説サイト）は、Landini に "Zipf's law in the Voynich Manuscript" という題の別稿があると記載しているが、これはオンライン未公開とされ、本文・書誌詳細は**未確認**。「Zipf 則解析」の中核は上記 2001年 *Cryptologia* 論文と、メーリングリスト等で共有された一連の統計分析にあると見られる。

## 主張・手法の要約

中心的主張は「ヴォイニッチ手稿のテキストは、自然言語に共通する複数の統計的性質（特に Zipf 則）を満たす。よって、文字をでたらめに並べたランダムな羅列ではなく、何らかの言語的・構造的な秩序を持つ」というもの。

手法:
- **Zipf 則（第一法則）の検証**: 単語（トークン）を出現頻度の高い順に並べたとき、頻度は順位にほぼ反比例する（頻度 ∝ 1/順位）。Landini はヴォイニッチ語のトークン集合がこの滑らかなべき乗則（power law）に従うことを示した。これは英語・ラテン語など自然言語に普遍的に見られる性質。
- **Zipf 第二法則（頻度の頻度）**: 「ちょうど n 回出現する単語の種類数」もべき乗則的に分布する。後続の批判文脈（Timm & Schinner 2019）で「両方の Zipf 則が満たされる」と整理されており、Landini 系の解析が第一法則だけでなく第二法則的な性質にも及んでいたことが示唆される。※Landini 原典でどこまで第二法則を明示的に扱ったかの逐語的範囲は**未確認**。
- **スペクトル解析（spectral analysis）**: 2001年論文の表題手法。テキストを信号とみなしてフーリエ的・自己相関的に解析し、(1) 単語区切り（スペース）の正確な符号化に依存せずにトークン長の最頻値（modal token length）を推定でき、(2) テキストに周期構造・長距離相関（long-range correlation）が存在することを示した。さらに Currier の観察「テキスト行（line）が機能的な単位である可能性」を裏づける統計的指標を与えた。
- **エントロピー解析**: 単語あたりの情報量（word entropy）を測り、自然言語と整合する値であることを示した。

要するに「意味の中身は読めていないが、テキストの統計的『指紋』は自然言語のそれと一致する」という、解読そのものではなく**言語性の傍証**を提示した研究である。

## 根拠と具体例

- **Zipf 則の成立**: 単語頻度を順位に対してプロットすると、滑らかでほぼ反比例（log-log でほぼ直線、傾き約 −1）の関係になる。これは natural language に典型的で、構造のないランダム文字列では（少なくとも素朴には）期待しにくいとされた。
- **単語エントロピー**: 単語トークンあたりのエントロピーが、英語・ラテン語など同規模テキストと近い水準にあると報告されている。二次情報では、レシピ部の先頭約8000語で約9.9ビット／語、手稿全体では約11ビット／語といった値が引用される（これらの具体値は voynich.nu 等の二次情報経由で、Landini 原典の数値との逐語一致は**未確認**）。
- **modal token length（最頻トークン長）**: スペクトル解析により、スペースの正確な符号化に頼らずに「ヴォイニッチ語の単語は特定の長さに集中する」ことを抽出。これは別系統の観察（単語長が短すぎ・長すぎを欠く狭い二項分布に近い＝自然言語ともアブジャドとも異なる特異性）とも整合する。
- **行（line）の機能性**: 行頭・行末で文字の振る舞いが変わるという Currier の指摘を、周期・相関の観点から統計的に補強。これは後年「LAAFU（Line as a Functional Unit）」として知られる現象の早期の定量的裏づけにあたる。

## 批判・反証・現在の学術的評価（評価: 未決 — 「言語性の傍証」としては有効だが「言語である証明」としては否定寄り）

Landini の Zipf 則解析は、ヴォイニッチ統計研究の古典的・基礎的な仕事として広く引用され、転写規格 EVA と並んで後続研究の土台になっている。ただし「Zipf 則を満たす＝本物の言語」という解釈は、現在では強く相対化されている。

- **Zipf 則そのものの限界（最重要）**: Wentian Li (1992, *IEEE Transactions on Information Theory* 38(6):1842–1845) が、文字とスペースを一様ランダムに打ち込んだ「ランダムテキスト」でも Zipf 則様の頻度分布が現れることを示した（短い語ほど出やすい、という指数→べき乗変換の副産物）。つまり Zipf 則の成立は**言語であることの十分条件ではなく、せいぜい必要条件**にすぎない。Zipf 則は「信号があること」は示しても「何を意味するか」も「真の言語か否か」も決めない。
  - ※Li のランダムテキスト論にも反批判（Ferrer-i-Cancho ら：3種の統計検定でランダムテキストの順位分布は実言語の真の Zipf 分布と統計的に一致しないと主張）があり、「ランダムでも完全に同じ Zipf になる」と単純化するのは行き過ぎという論点も存在する。この応酬自体が未決。
- **準ランダムな偽書生成法でも Zipf 則が再現できる**:
  - **Gordon Rugg (2004)** の「テーブル＆グリル法（Cardan グリル様の準ランダム生成）」: 語片の表に穴あきカードを滑らせて単語を綴る機械的手法で、非ランダムだが無意味なテキストを大量生成でき、ヴォイニッチ的な統計を模倣しうると主張。
  - **Torsten Timm & Andreas Schinner (2019)** "A possible generating algorithm of the Voynich manuscript"（*Cryptologia* 44(1)）: 既出語をコピーして少し変異させる「自己引用（self-citation）」法は、中世の写字生が道具なしで実行可能でありながら、単語長・**Zipf の両法則（第一・第二）**・局所的な類似語クラスターまで再現する。これにより「Zipf 則を満たす精巧な統計構造」は偽書でも作れることが具体的アルゴリズムで実証された。
  - 関連して Andreas Schinner (2007, *Cryptologia*) は、準確率的に生成した無意味テキストの方がラテン語・中世ドイツ語よりヴォイニッチ語の統計に近いとして偽書説を補強。
- **論点整理（Rugg の批判文脈）**: 「テキストが非ランダムである」という発見自体は Landini・Stolfi・Perakh らで既知であり新規ではない。問題は、非ランダムで Zipf 則を満たすことが「実在言語」を含意しない点にある。
- **位置づけ**: 現在の主要レビュー（Bowern & Lindemann 2021 *Annual Review of Linguistics* 「The Linguistics of the Voynich Manuscript」等）や Wikipedia は、Landini の Zipf 則／スペクトル解析を「ヴォイニッチ語が言語に似た統計を持つことを示した基礎研究」として尊重しつつ、それを偽書説の否定や言語性の証明とは結びつけず、中立に並置している。

総合評価: **未決**。「ヴォイニッチ語が Zipf 則を満たし、自然言語に似た統計的構造を持つ」という Landini の**観測事実は広く受け入れられている**。一方で、その含意を「本物の言語である／偽書ではない」と読む解釈は、ランダムテキスト（Li）・準ランダム偽書（Rugg, Timm & Schinner）でも同じ Zipf 則が再現される以上、決定打にならない。Zipf 則は解読の出発点を与えるが、真偽・意味の決着はつけられない。

## ヴォイニッチ解読への含意（この研究が解読の土台にどう効くか）

- **「統計的に扱う対象」としての基盤整備**: Landini が Zandbergen と作った EVA 転写と、Zipf 則・スペクトル解析という定量的枠組みは、ヴォイニッチ研究を「神秘の絵物語」から「計算機で統計処理できるコーパス」へと移行させた。以後ほぼ全ての統計的解読研究（Montemurro & Zanette 2013、Timm & Schinner、各種 NLP 的解析）はこの土台の上に立つ。
- **解読の前提（情報が符号化されている可能性）への後押し**: 「Zipf 則を満たす＝でたらめではない＝何らかの秩序（言語か、構造を持つ偽書か）がある」ことを示し、「解読する価値がある対象」だという最低限の前提を支える。
- **解読の手がかりとしての構造指標**: 最頻トークン長・単語長分布の特異性・行（line）の機能性・長距離相関は、ヴォイニッチ語の単位（形態素・音節・語）や生成規則を推定する具体的な制約条件になる。特に「行が機能単位」という指摘は、語の意味を行内位置と切り離して読めない可能性を示し、解読モデル設計に影響する。
- **限界（土台として使うときの注意）**: Zipf 則の成立は**言語性の証明ではない**。同じ統計を準ランダム偽書が再現できる以上、Landini の結果を「これは本物の言語だから解読できるはず」という前提として無批判に採用すると、偽書（自己引用法等）を実在言語と取り違えるリスクがある。解読の土台にするなら、(1) Zipf 則は必要条件にすぎないと割り切る、(2) Rugg／Timm & Schinner の生成モデルと統計的に弁別できる検定（Zipf 則を超えた高次の構造、意味と図像の対応など）とセットで使う、ことが要件になる。

## 出典（取得日: 2026-06-25）

- 原論文（書誌・出版社ページ、本文は有料／取得時 HTTP 403）: Landini, G. (2001) "Evidence of Linguistic Structure in the Voynich Manuscript Using Spectral Analysis," *Cryptologia* 25(4): 275–295. https://www.tandfonline.com/doi/abs/10.1080/0161-110191889932 ／ DOI: https://doi.org/10.1080/0161-110191889932
- 書誌（バーミンガム大学 Research Explorer）: https://research.birmingham.ac.uk/en/publications/evidence-of-linguistic-structure-in-the-voynich-manuscript-using-/
- 書誌（Semantic Scholar）: https://www.semanticscholar.org/paper/EVIDENCE-OF-LINGUISTIC-STRUCTURE-IN-THE-VOYNICH-Landini/6cfa154695934bc609a2279bfa3545ffe547ea45
- 書誌（ResearchGate）: https://www.researchgate.net/publication/238835985_Evidence_of_Linguistic_structure_in_the_Voynich_manuscript_using_spectral_analysis
- Landini 本人プロフィール（バーミンガム大学）: https://www.birmingham.ac.uk/staff/profiles/clinical-sciences/landini-gabriel
- Landini 業績一覧（Google Scholar）: https://scholar.google.com/citations?user=mzlzwcEAAAAJ
- 単語統計・Zipf 則の解説（René Zandbergen, voynich.nu, Analysis 4/5 Word statistics）: https://www.voynich.nu/a4_word.html
- Zipf 則と単語長分布の解説（FMJ Lang, "Zipf's Law and Word Length Distributions"）: https://www.fmjlang.co.uk/voynich/VoynichZipf.html
- 一般解説（IFLScience, "The Voynich Manuscript Appears To Follow Zipf's Law…"）: https://www.iflscience.com/the-voynich-manuscript-appears-to-follow-zipfs-law-could-it-be-a-real-language-79136
- Zipf 則の限界（ランダムテキスト）: Li, W. (1992) "Random Texts Exhibit Zipf's-Law-Like Word Frequency Distribution," *IEEE Trans. Inf. Theory* 38(6): 1842–1845. https://www.semanticscholar.org/paper/Random-texts-exhibit-Zipf's-law-like-word-frequency-Li/515072b98cf20362ff865c03cd7c49416c412a7e
- 反証（偽書でも Zipf 則を再現）: Timm, T. & Schinner, A. (2019/2020) "A possible generating algorithm of the Voynich manuscript," *Cryptologia* 44(1). https://www.tandfonline.com/doi/abs/10.1080/01611194.2019.1596999
- 反証文脈（偽書説）: Schinner, A. (2007) "The Voynich Manuscript: Evidence of the Hoax Hypothesis," *Cryptologia*. https://www.researchgate.net/publication/220615584_The_Voynich_Manuscript_Evidence_of_the_Hoax_Hypothesis
- 学術レビュー（位置づけ）: Bowern, C. & Lindemann, L. (2021) "The Linguistics of the Voynich Manuscript," *Annual Review of Linguistics*. https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613
- 関連統計研究（同じ系譜）: Montemurro, M. A. & Zanette, D. H. (2013) "Keywords and Co-Occurrence Patterns in the Voynich Manuscript," *PLOS ONE* 8(6): e66344. https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0066344

### 注記（未確認・留意点）

- *Cryptologia* 2001年論文の本文 PDF は有料（取得時 HTTP 403）で逐語精読していない。アブストラクト・主要結論は出版社書誌・Semantic Scholar・voynich.nu 等の二次情報で確認したが、図表の具体値（エントロピーの正確なビット数、Zipf 指数、modal token length の具体値）は二次情報依存で一部「未確認」。
- voynich.nu が言及する別稿 "Zipf's law in the Voynich Manuscript" は「オンライン未公開」とされ、独立した論文か上記論文の通称・メーリングリスト稿かを確定できておらず「未確認」。
- 引用したエントロピー数値（約9.9〜11ビット／語）は voynich.nu 等の二次情報由来で、Landini 原典の数値との逐語一致は未確認。
- EVA を「Landini と Zandbergen が 1998年に開発」とする記述は複数の二次情報で一致するが、寄与の正確な分担（提唱・実装の役割）は逐語的には未確認。
