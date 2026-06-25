# 「自然言語か」を検定する統計研究

ヴォイニッチ手稿（VMS）のテキスト（ヴォイニッチ語）が、(1) 何らかの自然言語（暗号化・文字置換を含む）か、(2) 人工言語か、(3) 無意味な捏造（ホークス）か——を、語の頻度分布・エントロピー・語順・長距離相関・関数語/トピック分布などの統計量で検定しようとした研究群をまとめる。本ファイルは横断的な総説で、個別論文は同ディレクトリの各ファイル（`research/papers/reddy-knight-2011.md`、`research/papers/montemurro-zanette-2013.md`、`research/papers/amancio-2013.md`、`research/papers/bowern-lindemann-2021.md`、`research/papers/entropy-studies.md`、`research/papers/landini-zipf.md` ほか）に詳述。

取得日: 2026-06-25

---

## 誰が / いつ / どこで（媒体）

「自然言語性の統計検定」という枠組みに該当する主要な研究は、おおむね次のとおり（実在を確認できたもののみ列挙）。

- **Reddy, Sravana & Knight, Kevin（2011）**「What We Know About The Voynich Manuscript」。Proceedings of the 5th ACL-HLT Workshop on Language Technology for Cultural Heritage, Social Sciences, and Humanities, pp.78–86, Portland, OR（Association for Computational Linguistics）。計算言語学の立場から、自然言語に「似ている特徴」と「外れている特徴」を体系的に検定した代表的論文。
- **Montemurro, Marcelo A. & Zanette, Damián H.（2013）**「Keywords and Co-Occurrence Patterns in the Voynich Manuscript: An Information-Theoretic Analysis」。PLOS ONE 8(6): e66344（2013-06-21）。情報理論（相互情報量）でキーワードを検出し、語の共起ネットワークから「本物のメッセージ」の存在を主張。
- **Amancio, Diego R.; Altmann, Eduardo G.; Rybski, Diego; Oliveira, Osvaldo N. Jr.; da F. Costa, Luciano（2013）**「Probing the Statistical Properties of Unknown Texts: Application to the Voynich Manuscript」。PLOS ONE 8(7): e67310（2013-07-02）。語頻度・複雑ネットワーク・間欠性（バースト性）で「シャッフル文と有意に異なる＝有意味テキスト」と結論。
- **Bowern, Claire L. & Lindemann, Luke（2021）**「The Linguistics of the Voynich Manuscript」。Annual Review of Linguistics 7: 285–308（オンライン先行公開 2020-11-11）。音韻・形態・統語の統計的議論をまとめた総説で、「（中世であれ近代であれ）ホークスより自然言語として扱うべき論拠がある」と評価。
- **Schinner, Andreas（2007）**「The Voynich Manuscript: Evidence of the Hoax Hypothesis」。Cryptologia 31(2)。ランダムウォーク写像とトークン/音節の反復統計から「言語の暗号化ではなく確率過程で生成された」と主張する反対側（ホークス支持）の統計研究。

> 注: 古典的な前史として、Zipf の法則の検証（Landini ほか、`research/papers/landini-zipf.md`）、文字レベルの条件付きエントロピー測定（Bennett 1976、Stolfi 2005、`research/papers/entropy-studies.md`）、Currier による A/B 二言語の発見（`research/papers/currier-languages.md`）がある。これらは本テーマの土台。

---

## 主張・手法・主要な貢献の要約

### 1. Reddy & Knight（2011）——「似ている特徴」と「外れている特徴」の体系的棚卸し
教師なし手法で、Currier の B 言語（生物セクション+星セクション、43ページ・約17,600語トークン・35文字）を、英語（WSJ）・アラビア語（クルアーン Buckwalter 転写）・中国語（Sinica Treebank）と比較。主な検定:

- **Zipf の法則**: 語頻度分布は Zipf に従う（「言語らしさの必要条件だが十分条件ではない」と明記）。語長の Zipf 則（Landini 2001）も成立。
- **ユニグラム語エントロピー**: VMS-B = 9.666 bit、英語 10.07、アラビア語 9.645、中国語 10.31 と同程度（≒言語らしい）。
- **文字内予測可能性が高すぎる（外れ特徴）**: Bennett（1976）が「VMS の二次エントロピーは欧州言語より低い」と指摘。文字の予測精度はバイグラム文脈で 40.02%（英語 22.62%、アラビア語 24.78%、ピンイン 38.92%）と異常に高い。語末文字のエントロピーが極端に低い。
- **語長分布が二項分布（外れ特徴）**: 英語・ラテン語の非対称分布と違い、VMS の語長は二項分布。ただし母音を除いた（devoweled）アラビア語・英語やピンインも二項分布になるため、これ自体は「アブジャド（子音文字）的表記」とも説明可能と注意喚起（「だから言語比較は複数言語の幅で行うべき」と本文で警告）。
- **形態構造の存在**: 教師なし形態素分割（Linguistica/Goldsmith 2001）で接頭辞+語幹+接尾辞に分割でき、同じ「署名（signature）」を共有する語幹群が現れる＝形態論があるように見える。
- **語順がほぼ無い（最重要の外れ特徴）**: 反復するバイグラム/トリグラムが極端に少ない一方、同一語・類似語の連続反復が多い。バイグラム文脈による語の予測改善はわずか 8.85%（英語 151%、アラビア語 252%、中国語 19.7%、ハンガリー語 123%）。「語順がほぼ無い」点が自然言語と最も乖離。
- **長距離相関がほぼ無い**: 距離 d 離れた語ペアの平均ポイントワイズ相互情報量（collocationness）は d>1 でほぼ消える（図5）。「弱いバイグラム語順は、テキストがスクランブルされたか、ユニグラム過程で生成されたか、複数テキストをインターリーブした結果でも生じうる」と解釈。
- **ページにトピックがある（似ている特徴）**: TF-IDF で語がページ内でバースト（集中）する。トピック性指標 1−T/T_rand は VMS=0.033 で、英語(WSJ 0.037)より弱いがクルアーン(0.025)より強い＝ページは独立でなく主題を持つ。
- **行が機能単位（line as a functional unit）**: 低頻度文字が行末に、高頻度文字が行頭に偏る（Currier の観察を再確認）。行内で語をシャッフルするとこの偏りが消える＝行が構造単位。これは通常の散文には見られない異常。
- **ページの順序性**: 隣接ページの語の余弦類似度（AdjPageSim）が VMS-B=38.8%（シャッフルで 0%）。ページはほぼ順序立っているが、ハーブ/薬学セクションの非連続やA/B言語の交互配置から、大きな塊単位で再配列された痕跡もあるとする。

結論（Reddy & Knight）: 「行末の文字分布」「反復バイグラムの欠如」など**言語的に異常な特徴**がある一方、「語長・頻度分布」「形態論らしさ」「ページレベルのトピック」など**自然言語に合致する特徴**もある。よって「ホークスとは断定できないが、自然言語そのものとも言い切れない」と中立的。

### 2. Montemurro & Zanette（2013）——情報理論的キーワード抽出で「本物のメッセージ」を主張
- 各語の「セクション間の分布の偏り」を相互情報量で測り、下地の言語を仮定せずに内容語（キーワード）を検出。
- 情報量が最大化される語数は約 807 語で、自然言語の典型（600–800語）に近いと報告。
- 上位30の情報語はセクション特異性が強く、語空間ベクトルの余弦類似度で意味的クラスタ（同じ接頭辞/接尾辞を共有する語の網）を抽出。テキスト構造が挿絵（セクション）と相関。
- 結論: 語の分布が実言語列と整合する複雑な組織を持つ。「これはホークス仮説の余地を厳しく狭める」「本物のメッセージの存在を支持する」。ただし**起源と意味の謎は未解決**と明記。
- 詳細は `research/papers/montemurro-zanette-2013.md`。

### 3. Amancio ほか（2013）——複雑ネットワーク+間欠性で「シャッフル文と有意に異なる」
- 三系統の統計: (a) 一次統計（語頻度・語彙サイズ・選択性）、(b) 複雑ネットワーク（隣接語を有向辺で結び、次数相関/クラスタ係数/最短経路/直径/モチーフ）、(c) 間欠性・バースト性（再帰時間で語の偏在を定量）。
- 主張: VMS は多くの指標でシャッフル版と有意に異なり、自然言語の統計と整合する＝「無意味な文字列ではなく有意味テキスト」。報道等で広まった「90%のケースで既知の書物と類似＝実在言語」という要約はこの研究に由来。
- 限界（著者自ら明記）: 各言語につき新約聖書1本しか使えず（広く翻訳された対照テキストの不足）、言語同定はできない。バイグラム反復など一部指標は自然言語パターンから乖離。
- 詳細は `research/papers/amancio-2013.md`。

### 4. Bowern & Lindemann（2021）——総説としての到達点
- Yale 大学の言語学者による Annual Review 総説。音韻・形態・統語の各層で「統計的議論は可能」とし、**ホークスより自然言語（暗号化された既知言語、または未記載の言語）として扱う論拠がある**という立場。
- Zipf 則は A・B 両言語で成立。一方、二次条件付きエントロピー h2 は自然言語の典型 3〜4 に対し VMS は約 2 と低く（文字列が予測可能すぎる）、これが「単純な文字置換暗号ではない」最大の難点とされる。高次の組織（語・ページ・トピック）では自然言語的特徴を示す。
- 結論として「下地の言語に学界の合意はない（no consensus）」が、ジャンルとしては自然言語/暗号の線が有力と整理。
- 詳細は `research/papers/bowern-lindemann-2021.md`、`research/papers/lindemann-bowern-computational.md`。

### 5. Schinner（2007）——反対側（ホークス支持）の統計研究
- ランダムウォーク写像とトークン/音節反復統計を適用。「類似語が距離 d で反復する確率が幾何分布に従う」「文字に長距離相関（行長 ≒ 72文字超）」があると報告。
- 結論: テキストは言語の暗号化/暗号ではなく**確率過程（stochastic process）で生成された**＝ホークス仮説を支持。中国語説は弱まると主張。

---

## 具体例・根拠（数値）

| 指標 | VMS-B | 英語 | アラビア語 | 中国語/その他 | 出典 |
|---|---|---|---|---|---|
| ユニグラム語エントロピー (bit) | 9.666 | 10.07 | 9.645 | 10.31(中) | Reddy & Knight 2011 表1 |
| 文字の予測精度（バイグラム文脈） | 40.02% | 22.62% | 24.78% | 38.92%(ピンイン) | 同 表2 |
| 語の予測のバイグラム改善率 | 8.85% | 151% | 252% | 19.7%(中)/123%(ハンガリー) | 同 表4 |
| ページのトピック性 1−T/T_rand | 0.033 | 0.037(WSJ) | 0.025(クルアーン) | 0.069(Genesis) | 同 表6 |
| 隣接ページ類似 AdjPageSim | 38.8%（シャッフルで0%） | 1.34%(WSJ) | 27.5%(クルアーン) | 25.0%(Genesis) | 同 表7 |
| 情報量最大化の語数 | 約807語 | （自然言語 600–800） | — | — | Montemurro & Zanette 2013 |
| 二次条件付きエントロピー h2 | 約2 | （自然言語 3〜4） | — | — | Bowern & Lindemann 2021 ほか |

- 語順の弱さの具体例（Reddy & Knight）: 生物セクション冒頭に同一語が並ぶ行 `4OFCC89 4OFCC89 4OFC89 4OFC89 4OFCC89 E89.`（反復が多く語順情報が乏しい典型）。
- 長距離相関: collocationness は距離 d>1 でほぼ消失（同 図5）。一方 Schinner は文字レベルで行長付近の長距離相関を「ホークスの痕跡」と解釈し、解釈が真逆。

---

## 批判・評価・現在の位置づけ（支持/否定/未決）

**位置づけ: 未決（partially supportive, contested）。** 「ヴォイニッチ語は無作為なゴミではない（何らかの構造・トピック・形態論がある）」という点はかなり広く共有される。しかし「だから自然言語（の暗号）である」という強い主張には有力な反論があり、決着していない。

- **Montemurro & Zanette への批判（Gordon Rugg, hyde and rugg ブログ 2013）**:
  - 「言語らしい統計パターンの発見」自体は目新しくない（先行研究多数）。
  - 著者はホークスが「真の乱数」だと誤解している。Rugg の table-and-grille（Cardan グリル）法は**意図的に準乱数（quasi-random）＝非ランダムな規則性**を生む。よって統計的規則性の存在はホークス仮説を否定しない。
  - 「実言語に似ている」と「実言語と同一/本物の意味の証明」は別物。語順の欠如・語の高頻度反復・二項語長分布など**自然言語から外れる特徴**を M&Z は無視している。
- **Montemurro & Zanette への批判（Nick Pelling, Cipher Mysteries 2013）**:
  - M&Z が挙げた「最も情報量の高い30語」は、Pelling から見れば実は**最も情報量が乏しい語**である。
  - 統計機構が捉えているのは「容器層（cipher の枠組み／メタトークン）」であって意味内容ではない。ページ内転置などの撹乱機構を特定しない限り、統計的知見は表層的。
  - セクションの均質性を仮定しているが、A/B言語やハーブ細分類など文書内の差異を見落としている。
- **Schinner（2007）vs 言語派**: Schinner は「確率過程生成＝ホークス」を統計で支持。Reddy & Knight は Schinner の長距離相関・幾何分布の観察を「テキストが何らか非自然言語的に生成された可能性を確認するが、必ずしもホークスを証明しない」と相対化。
- **Amancio ほかの自認する限界**: 対照テキストが各言語1本のみで言語同定不能、一部指標（バイグラム反復）が乖離。
- **共通の方法論的注意（Reddy & Knight が脚注で強調）**: 二項語長分布のように「単一の統計が言語/非言語を分けない」。**複数言語・複数指標の幅で比較しないと結論を出せない**。VMS の難しさは「文字レベルでは予測可能すぎ（低エントロピー）、語レベルでは規則性が弱い（語順なし）」という二層の矛盾にある。

総じて: 統計検定は「ヴォイニッチ語は単純な乱数ではない（構造あり）」を強く示すが、「自然言語の暗号である」と「精巧なホークス/疑似言語生成である」を分離するには**統計だけでは不十分**、というのが2026年時点の妥当な整理。Bowern & Lindemann は自然言語寄り、Rugg/Schinner はホークス寄りで、合意なし。

---

## ヴォイニッチ解読への含意

- 「ゴミ説（純粋な乱数）」はほぼ排除できる。よって解読を試みる価値はある（無意味列を解くことになる可能性は低い）。
- ただし「自然言語の単純な文字置換暗号」は **h2≒2 の異常な低エントロピー**で強く反証される（普通の置換暗号なら下地言語のエントロピーが保存される）。したがって、もし言語なら「アブジャド的表記」「verbose cipher（1語=複数記号）」「音節/語の再配列を含む転置」など、文字-音素の対応を歪める層が介在している可能性が高い。
- **語順の欠如・反復の多さ・行が機能単位**という特徴は、生成手順（テンプレート/グリル/表引き）か、強い書字規則（語形が位置に依存）かを示唆。解読アルゴリズムは「逐語的な解読」より「語生成規則の逆解析」を重視すべき、という方向性を与える。
- ページ/セクションにトピック性がある＝挿絵と本文が無相関ではない。よって**セクション別・挿絵連動の解析**（薬草名と図、星図と本文の対応探索）が有望な攻め筋。
- 方法論的教訓: 単一統計での「言語だ/ホークスだ」断定は危険。複数言語・複数指標・シャッフル対照を必須とする評価設計が、以後の VMS 計算研究のスタンダードになった。

---

## 出典（URL・書誌）

取得日はいずれも 2026-06-25。

- Reddy, S. & Knight, K. (2011) "What We Know About The Voynich Manuscript." ACL-HLT LaTeCH Workshop, pp.78–86. https://aclanthology.org/W11-1511/ ／ PDF: https://aclanthology.org/W11-1511.pdf
- Montemurro, M. A. & Zanette, D. H. (2013) "Keywords and Co-Occurrence Patterns in the Voynich Manuscript: An Information-Theoretic Analysis." PLOS ONE 8(6): e66344. https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0066344
- Amancio, D. R. et al. (2013) "Probing the Statistical Properties of Unknown Texts: Application to the Voynich Manuscript." PLOS ONE 8(7): e67310. https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0067310
- Bowern, C. L. & Lindemann, L. (2021) "The Linguistics of the Voynich Manuscript." Annual Review of Linguistics 7: 285–308. https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613 ／ DOI: 10.1146/annurev-linguistics-011619-030613 ／ 公開PDF: https://www.info-quest.org/documents/PDF/Bowern-2021-The-linguistics-of-the-voynich-manu.pdf
- Schinner, A. (2007) "The Voynich Manuscript: Evidence of the Hoax Hypothesis." Cryptologia 31(2). https://www.tandfonline.com/doi/full/10.1080/01611190601133539
- Rugg, G. (2013) "The Montemurro and Zanette Voynich Manuscript article: A detailed discussion." hyde and rugg（ブログ）. https://hydeandrugg.wordpress.com/2013/06/23/the-montemurro-and-zanette-voynich-manuscript-article-a-detailed-discussion/
- Pelling, N. (2013) "Montemurro Voynich paper and the 'genuine message'…" Cipher Mysteries（ブログ）. https://ciphermysteries.com/2013/06/26/montemurro-voynich-paper-and-the-genuine-message
- 背景文献: Bennett (1976), Stolfi (2005), Currier (1976), Landini (2001) — 同ディレクトリの `research/papers/entropy-studies.md`・`research/papers/currier-languages.md`・`research/papers/landini-zipf.md` を参照。

> 留意: 本ファイルの数値・主張は上記一次資料（PLOS ONE 全文、ACL 配布 PDF 本文、Annual Review 冒頭、各ブログ）に当たって確認したもの。Schinner（2007, Cryptologia）はペイウォール越しのため、本文は検索結果由来の要約に依拠しており、細部は原典で要確認（未確認の箇所はその旨を明記した）。
