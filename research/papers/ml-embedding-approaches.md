# 機械学習・単語埋め込みによる解析

> 焦点: 2018-2026 の word2vec / fastText / 単語埋め込み / 教師なしクラスタリング・トピックモデリングによるヴォイニッチ手稿(Voynichese)解析。複数の論文・プロジェクトを横断的に整理する。
> 取得日: 2026-06-25。出典 URL は各節末尾と文末「出典」にまとめる。

---

## この分野の概観

ヴォイニッチ手稿は未解読のため「正解(平文)」が存在しない。したがって、教師あり機械翻訳のような手法は基本的に使えない。そこで 2010 年代後半以降、主に次の3系統の「教師なし」「分布的」手法が試みられてきた。

1. **単語埋め込み(word embeddings)系** — word2vec / fastText でヴォイニッチ語の各単語をベクトル化し、似た文脈に出る単語を空間的に近づける。接尾辞・接頭辞などの**形態論(morphology)**が埋め込み空間に現れるか、また「言語A/言語B(Currier 言語)」が分離するかを見る。
2. **トピックモデリング・キーワード抽出系** — TF-IDF / NMF(非負値行列因子分解) / 情報理論的キーワード抽出でページを束ね、図像セクションや筆者(scribe)と相関するか調べる。
3. **言語同定・文字クラス誘導系** — HMM や n-gram 言語モデルで文字を母音/子音などのクラスに分類し、既知言語(ヘブライ語等)との近さを推定する。

これらは「**何が書いてあるか**(解読)」ではなく、「**自然言語らしい統計構造があるか**(=偽書ではないか)」「**内部構造は何か**(形態・トピック・筆者)」を問う方向に収束している点が重要。解読そのものに成功した embedding 研究は **2026 年時点で存在しない**(下記いずれも「解読した」とは主張していない)。

---

## (A) Christian Perone「Voynich Manuscript: word vectors and t-SNE」(2016)

### 誰が / いつ / どこで
- **著者**: Christian S. Perone(機械学習エンジニア／ブロガー)
- **発表**: 2016年1月16日、個人ブログ「Terra Incognita」(blog.christianperone.com)
- **媒体**: 個人ブログ(査読なし)。焦点期間(2018-)より少し前だが、word2vec をヴォイニッチに当てた**最初期の公開試行**として後続が必ず参照するため収録。

### 主張・手法
- EVA(European Voynich Alphabet)転写から確実性の高い行のみを抽出し、図名などを除去。
- word2vec で **100次元**の単語ベクトルを学習し、**t-SNE** で2次元に落として可視化。

### 具体例・根拠
- 可視化に**複数の小クラスター**と**2つの大クラスター**が現れた。著者は後者を「言語A・言語B」という既知の2方言(Currier 言語)の反映**かもしれない**と推測。
- 星名 "octhey" の近傍に "qoekaiin" "otcheody" など別の星名候補が並ぶことを実例として示した。

### 批判・評価・位置づけ(参考的・未決)
- 査読論文ではなくブログの探索的デモ。著者自身が「類似性検出にとどまり、実質的な言語理解には Stephen Bax らの既知語対応づけなど追加手法が必要」と限界を明記。
- t-SNE の見かけのクラスターは次元削減の副産物の可能性があり、後続(EPFL)も t-SNE の信頼性に懐疑的(後述)。

### 含意
- 「埋め込み空間が言語A/Bに割れて見える」という観察が後続研究の出発点になった。ただしこれ自体は解読でも言語同定でもない。

---

## (B) Voynich2Vec(William Merrill ほか, 2018)

### 誰が / いつ / どこで
- **著者**: William Merrill(後にニューヨーク大学等、当時 Yale 学部生)、共同に Eli Baum。GitHub アカウント viking-sudo-rm。
- **発表**: 2018年、Yale の **Claire Bowern 教授**のヴォイニッチ手稿セミナーの最終プロジェクト。著者ブログ(lambdaviking.com)とプロジェクト PDF / GitHub(viking-sudo-rm/voynich2vec)で公開。
- **媒体**: 学部セミナー成果(査読なし)+ 個人ブログ。

### 主張・手法
- **fastText 埋め込み**を採用。fastText は単語を部分文字列(n-gram)に分割して各 n-gram のベクトルを学習し、合算して単語ベクトルを作る。よって**形態論(接辞)が表に出やすい**という前提に立つ。
- 主な狙いは3つ: (1) 形態統語(接尾辞)の分析、(2) ページのトピックモデリング、(3) ヴォイニッチ語とラテン語の**教師なし対応づけ(cross-lingual alignment)**。

### 具体例・根拠
- **(1) 形態統語**: 共通接尾辞を持つ単語が埋め込み空間でクラスターを形成。具体的に **-aiin, -oiin, -iiin, -edy, -ody は接尾辞**として振る舞い、**-or, -ar は接尾辞ではない**と結論づけた(※この結論は後続 EPFL に部分的に否定される、後述)。一部の接尾辞は「同じ形態素の異なる表層実現(綴り字異体)」の可能性が示唆された。
- **(2) トピックモデリング**: ページ/セクション内で部分的なクラスタリングは見えたが**決定的ではなかった**。
- **(3) cross-lingual alignment**: Facebook の **MUSE** 法でラテン語との対応づけを試みたが**失敗**。ヴォイニッチ語とラテン語の間に有意な対応は得られなかった。

### 批判・評価・位置づけ
- 解読には到達していないと著者自身が明言。データ希少性(「各動詞の全活用形を見ることはおそらく永遠にない」)が最大の制約。
- 最も有望な方向は「埋め込みから形態論を誘導してヴォイニッチ語の完全な形態プロファイルを作ること」と総括。
- この **fastText で接辞を見る枠組み**が EPFL 研究(下記C)に直接引き継がれた点で影響が大きい。

### 含意
- 「ヴォイニッチ語には埋め込みで検出できる規則的形態論がある」という主張を強めた。一方で「他言語(ラテン語)と機械的に橋渡しできる」という解読への近道は否定された。

---

## (C) EPFL「Word Embeddings for the Morphosyntactic Analysis of the Voynich Manuscript」(2022)

### 誰が / いつ / どこで
- **著者**: Adrien Schurger-Foy(計算機科学), Faustine Rossi(生命科学工学), Alexandre Tkatch(マイクロエンジニアリング) — いずれも **EPFL(スイス連邦工科大学ローザンヌ校)**。
- **発表**: 2022年、EPFL の機械学習講義(MLO ラボ系の course paper)。**学生コースペーパー(査読なし)**。
- **媒体**: EPFL MLO ラボ公開 PDF(crpmlcourse-paper1311.pdf)。Voynich2Vec(B)の**明示的な拡張**。

### 主張・手法
- Voynich2Vec が接尾辞中心だったのに対し、**接頭辞(prefix)** を含む形態統語パターンを埋め込みで捉えることを目標。
- **fastText** を使用(B と同じ)だが、アーキテクチャは **skip-gram ではなく CBOW** を採用(ここが B との重要な相違)。
- **評価の工夫(ここが方法論的に堅実)**:
  - 同規模の既知ラテン語文献「Secreta Secretorum」(約39,400語, 語彙1,237)を**参照テキスト(対照群)**にして手法を較正。ヴォイニッチは約28,893語, 語彙991。
  - ラテン語側に**偽の形態素(brl-, -prl 等、実在しない接辞)を人工的に注入**し、「偽接辞はクラスターしてはいけない/本物の接辞はクラスターすべき」という基準で最良モデルを選ぶ。
  - クラスター度を **distinctness(クラス間距離 ÷ クラス内距離, コサイン距離)**で定量化。ランダム集合1000回の分布と比較して「偶然では出ない高さ」を判定。
  - t-SNE は次元削減で情報が落ちるため**信頼せず、学習率調整のサニティチェック用途に限定**(B より慎重)。
- 最終モデル: dim=50, minn=3, maxn=6, CBOW。

### 具体例・根拠
- **skip-gram は不採用**: skip-gram では偽接辞 brl- を排除できるモデルが minn=maxn=3 の場合だけで、接辞長に依存してしまうため棄却。これは「同じ skip-gram を使った B の結果に疑問符を付ける」根拠とされた。
- **ヴォイニッチ側の発見**:
  - **cho-** が最も distinctness が高く、形態素である強い証拠(接頭辞かどうかは不確定)。
  - **l-, a-** で始まる語(各 34語/49語)も distinctness ≈ 2 で、真の接頭辞でなくとも何らかの関連を持つ語群らしい。
  - 長い(3-4文字)高 distinctness の接頭辞は、接頭辞というより**語根(root)**である可能性が高い。
- **B との不一致(重要)**: B が接尾辞と結論づけた **-ody は distinctness が 1 未満**で「クラスターを全く作らない=接尾辞でない」と逆の結論。さらに B が「接尾辞でない」とした **-or, -ar は十分高い distinctness を示し、棄却できない**とした。
- 全体として「**埋め込みは接頭辞より語根に敏感**」という傾向を観察。

### 批判・評価・位置づけ
- データが小さく**過学習リスク**を著者自身が警告。次元を下げすぎると接辞が検出されなくなる(barplot が平坦化)ため dim=50 を採用。
- 学生コースペーパーであり査読を経ていない。ただし**対照テキスト+偽接辞注入+定量指標(distinctness)**という設計は、ブログ系より方法論的に堅い。
- 今後の課題として言語学知識の補強、出現頻度・文脈窓(ws)の調整、GloVe など他アーキテクチャの試行を挙げる。

### 含意
- ヴォイニッチ語の「接辞らしきもの」が何かは、**手法(アーキテクチャ・指標)依存で結論がぶれる**ことを実証した。B の接尾辞リストを再現できなかったのは、この分野の**頑健性の弱さ**を示す重要な留保点。

---

## (D) トピックモデリング系: Sterneck & Bowern (2020) ほか

### 誰が / いつ / どこで
- **Sterneck & Bowern (2020)**: R. Sterneck, Claire Bowern, "Topic modeling in the Voynich manuscript", Working Paper, Yale University。
- 関連先行: **Reddy & Knight (2011)**(USC/ISI、HMM・近傍ページ分析)、**Montemurro & Zanette (2013)**(情報理論的キーワード抽出, PLOS ONE)、**Amancio et al. (2013)**(複雑ネットワークによる談話分析)。本リポジトリに各々別ファイルあり。
- 学術的整理は **Bowern & Lindemann (2021)** "The Linguistics of the Voynich Manuscript"(Annual Review of Linguistics 7:285-308, 査読あり)が決定版的レビュー。

### 主張・手法
- Sterneck & Bowern (2020): 各ページ内の40語チャンクに **TF-IDF 重み付き頻度**を当て、**NMF(非負値行列因子分解)によるトピッククラスタリング**でページを束ね、図像セクション・言語A/B・筆者(scribe)の区分と照合。

### 具体例・根拠
- トピッククラスターが**図像から推定される主題セクション**(草本・薬学・天文等)とおおむね一致。
- **Davis (2020) が別筆者と同定したページが、TF-IDF 解析でも別トピックとして浮上**。すなわち「トピック・筆者・セクション」の3クラスタリングが相関(Bowern & Lindemann 2021 の図10)。著者ごとに暗号化戦略や主題が違った可能性を示唆。
- Reddy & Knight (2011): トピックモデリングで近傍となるページは**物理的に隣接**する傾向 → ランダム偽書では説明しにくく自然言語的。
- Montemurro & Zanette (2013): 草本セクションと薬学セクションの言語的類似が高い=図像と本文が対応している傾向。

### 批判・評価・位置づけ(自然言語説を補強する方向だが、解読ではない)
- これらは「ヴォイニッチが**自然言語的なトピック構造を持つ=単純なランダム偽書とは考えにくい**」を支持する材料。ただし Gordon Rugg 系の「準ランダム生成(Cardan グリル様)でも構造は出る」反論があり、**偽書説を完全には排除しない**(Montemurro 2013 のファイル参照)。
- Bowern & Lindemann (2021) は全体として「**内容は解読不能のままでも、音韻・形態・構造について統計的議論はできる**」「自然言語(あるいは自然言語を基にした暗号)として扱うのが妥当」と総括。embedding/トピックモデリングをその統計的議論の道具立てとして位置づける。

---

## (E) 言語同定系: Hauer & Kondrak (2016) ── 教師なしアルゴリズムによる「ヘブライ語」推定

### 誰が / いつ / どこで
- **著者**: Bradley Hauer, Grzegorz Kondrak — **アルバータ大学(University of Alberta, カナダ)**。
- **発表**: 2016年、"Decoding Anagrammed Texts Written in an Unknown Language and Script"、Transactions of the ACL(TACL, 査読あり, MIT Press)。2018年初頭にメディアが「AI が600年の謎を解いた」と大々的に報じて再注目。
- **媒体**: 査読付き計算言語学論文。embedding ではなく **n-gram 言語モデル+アルゴリズムによる言語同定**だが、「ML による Voynich 解析」の代表例として収録。

### 主張・手法
- 単一換字式暗号の**原言語を当てる手法**を提案し、380言語で最良97%精度。さらに**語内文字がアナグラム(並べ替え)された暗号**の復号法で5言語・50暗号文に対し平均93%の語精度。
- これをヴォイニッチに適用 → **原言語はヘブライ語**が最有力(2位は大きく離れてマレー語)、かつ各語が**アルファベット順アナグラム**されているという仮説を提示。冒頭行を機械復号すると(校正後)ヘブライ語として一部読めると主張。

### 批判・評価・位置づけ(否定寄り・学術的合意なし)
- **著者自身が留保**: 結果は「ヘブライ語原言語の魅力的な手がかり」とも「アナグラム+言語モデルの組合せ的威力が生んだ単なる人工物」とも解釈できる、と明記。
- **René Zandbergen(voynich.nu)の批判**(取得 2026-06-25):
  - 文字数の不整合 — ヘブライ語は22文字だが Currier 転写は35文字。この差の処理が未説明。
  - 結果が **Currier 転写**に依存。他の主要転写でも同結果が出るか未検証。
  - bigram エントロピーが異常に低いという特徴を、提案された暗号化シナリオが説明できない。
  - 検証すべき逆方向(ヘブライ語に同処理をかけてヴォイニッチと同じ統計が出るか)を試していない → 「説得力を欠く」。
- 「アナグラム前提」自体が学術的合意を得ていない。**解読としては受け入れられていない**(疑似解読の一例とする評者多数)。

### 含意
- 「ML が言語を同定した」という報道は誇張で、実際は**仮説の一候補提示**にとどまる。ヴォイニッチに対する自動言語同定は、前処理(転写・トークン化)の選択で結論が大きく動くという教訓を残した。

---

## (F) 近年(2023-2026)の動向 ── 一部「未確認」

- **Transformer / BERT 系の転移学習**: 多言語事前学習モデルの埋め込みを使い、ヴォイニッチ語とラテン語・イタリア語・ヘブライ語・ドイツ語の埋め込みを比較して原言語の手がかりを探る、という解説が一般向けブログ(WordLift, 2024年10月)で紹介されている。**ただし査読論文としての原典は本調査では確認できず(未確認)**。手法概念の紹介レベルとして扱うべき。
- **トポロジカル解析(位相的データ解析)**: 言語データの多様体構造を比較し「ヴォイニッチに最も近い多様体はロシア語」とする結果が言及される(Fitz, "Topological Structure in Natural Language Data", PMLR v196, 2022 が関連と思われる)。**ヴォイニッチを主対象とした主結果かどうかは原典未精査のため未確認**。embedding そのものではないが分布的手法として参考。
- **NLP プロジェクト集(liushang1997.github.io 等)**: word2vec で単語埋め込みを作り類似度評価、データセット拡張を主貢献とする学生/個人プロジェクトが複数存在。**著者・所属・年が明示されておらず、詳細は未確認**。

> 注: 2018年に「アルバータ大が AI で解読」と報じられたのは上記 (E) Hauer & Kondrak のこと。新たな別チームの解読成功ではない。2020-2023 に喧伝された「古テュルク語で解読」等の主張は embedding/ML 手法ではなく、本ファイルの対象外かつ学術的に受容されていない。

---

## 分野横断の総合評価(現在の位置づけ)

- **解読への直接的成果**: なし。word2vec / fastText / トピックモデリング / 言語同定のいずれも「**何が書いてあるか**」を明らかにしていない。「解読した」と主張する embedding 論文は確認できない。
- **コンセンサスに近い到達点(支持されている)**:
  - ヴォイニッチ語には埋め込みやトピックモデリングで検出可能な**規則的な内部構造(接辞らしき形態・トピックのまとまり・言語A/Bの分離傾向)**がある。
  - その構造は**図像セクションや筆者の区分と相関**する(Sterneck & Bowern 2020 など)。
  - これらは「**単純なランダム偽書ではない**」を支持する方向に働く。
- **未決・係争点**:
  - 「**自然言語か、構造を持つ精巧な偽書(準ランダム生成)か**」は決着していない。Rugg 系の反論により、構造の存在だけでは自然言語を証明できない。
  - **原言語の同定(ヘブライ語等)は受容されていない**(Hauer & Kondrak は仮説止まり)。
  - **手法依存性が高い**: 同じ fastText でも skip-gram/CBOW で接辞の判定が逆転する(B vs C)。転写・トークン化の選択でも結論が動く。**頑健性・再現性が分野全体の弱点**。
- **方法論上の最重要教訓**: 正解のない未解読テキストでは、(i) 同規模の**既知言語を対照群**に置く、(ii) **偽の構造(偽接辞)を注入して偽陽性を検出**する、(iii) **t-SNE の見かけのクラスターを鵜呑みにせず定量指標で測る**、という設計(EPFL が実践)が信頼性の鍵。ブログ系の「クラスターが見えた」だけの主張は慎重に扱う必要がある。

## ヴォイニッチ解読への含意

1. **embedding は「解読器」ではなく「構造探査器」**。語の意味は与えてくれないが、形態論・トピック・筆者という内部構造の地図を描ける。次の解読作業(語根・接辞の同定、セクション別の語彙差の利用)の足場になる。
2. **言語A/Bの分離が埋め込みで再現される**なら、解読は「2つの異なる体系」を別々に扱うべきという実務的示唆になる。
3. **cross-lingual alignment(MUSE 等)で既知言語に橋渡しする近道は、現時点で失敗**(Voynich2Vec)。意味の埋め込みが既知言語に揃わない以上、純粋な分布情報だけからの解読は困難という現実を示す。
4. **手法依存で結論がぶれる**ため、単一の embedding 結果を解読の証拠に使うのは危険。複数手法・複数転写での再現性確認が前提。

---

## 出典(取得日: 2026-06-25)

- Christian S. Perone, "Voynich Manuscript: word vectors and t-SNE visualization of some patterns", Terra Incognita blog, 2016-01-16. https://blog.christianperone.com/2016/01/voynich-manuscript-word-vectors-and-t-sne-visualization-of-some-patterns/
- William Merrill (and Eli Baum), "Voynich2Vec: Word2Vec Analysis of the Voynich Manuscript", lambdaviking.com, 2018(Claire Bowern の Yale ヴォイニッチ手稿セミナー最終プロジェクト). https://lambdaviking.com/blog/2018/voynich2vec/ / リポジトリ: https://github.com/viking-sudo-rm/voynich2vec
- Adrien Schurger-Foy, Faustine Rossi, Alexandre Tkatch, "Word Embeddings for the Morphosyntactic Analysis of the Voynich Manuscript", EPFL course paper, 2022. https://www.epfl.ch/labs/mlo/wp-content/uploads/2022/10/crpmlcourse-paper1311.pdf
- R. Sterneck, C. Bowern, "Topic modeling in the Voynich manuscript", Working Paper, Yale University, 2020(Bowern & Lindemann 2021 経由で参照)。
- Claire L. Bowern, Luke Lindemann, "The Linguistics of the Voynich Manuscript", Annual Review of Linguistics 7:285-308, 2021(査読あり). https://doi.org/10.1146/annurev-linguistics-011619-030613
- Bradley Hauer, Grzegorz Kondrak, "Decoding Anagrammed Texts Written in an Unknown Language and Script", Transactions of the ACL, 2016. https://aclanthology.org/Q16-1006/ / https://direct.mit.edu/tacl/article/doi/10.1162/tacl_a_00084/
- René Zandbergen, "Hauer and Kondrak (2016)", voynich.nu. http://www.voynich.nu/misc/misc_01.html
- (参考・二次情報)WordLift Blog, "Unraveling the Mystery of the Voynich Manuscript", 2024(transformer/BERT 概念紹介、原典未確認). https://wordlift.io/blog/en/unraveling-the-mystery-of-the-voynich-manuscript/
- (参考・未確認)liushang1997.github.io, "Analysis of Voynich Manuscript Based on NLP Approaches"(著者・年不明). https://liushang1997.github.io/voynich.html
- (関連・本リポジトリ内)research/papers/reddy-knight-2011.md(HMM・文字クラス・近傍ページ)、research/papers/montemurro-zanette-2013.md(情報理論的キーワード抽出)、research/papers/amancio-2013.md(複雑ネットワーク談話分析)、research/papers/davis-scribes-2020.md(筆者同定)。
