# Schinner の統計的ハッタリ整合性 (2007)

> ここでいう「ハッタリ整合性」は、本手稿の本文が「中身のあるテキストを装った見せかけ（ハッタリ＝ホアックス／hoax）」でありながら、自然言語に似た統計的特徴をもつ、という整合性（hoax hypothesis との適合）を指す。Schinner はその「ハッタリでも統計的に説明できる」ことを、ランダムウォーク的な統計解析で示そうとした。

## 提唱者・著者 / 発表年 / 媒体

- **著者**: Andreas Schinner（アンドレアス・シナー）。オーストリアの物理学者（physicist）で、リンツのヨハネス・ケプラー大学（Johannes Kepler University Linz）に所属していたと二次資料は伝える。職業的な暗号学者・言語学者ではなく、統計物理・数値解析の手法をテキストに応用した立場である（所属の詳細は本調査では一次資料で完全には確認できておらず、肩書きの一部は **未確認**）。
- **発表年**: 2007年（オンライン公開 2007年3月22日）。
- **媒体**: 暗号学の査読誌 *Cryptologia*（クリプトロジア）。
  - 書誌: Andreas Schinner, "The Voynich Manuscript: Evidence of the Hoax Hypothesis," *Cryptologia*, Vol. 31, No. 2 (2007), pp. 95–107. DOI: 10.1080/01611190601133539。
  - Gibbs（TLS）や Cheshire（査読の弱い媒体）の事例と異なり、これは暗号学の専門査読誌に載った正規の論文である点が重要。
- **後続の関連研究**: 同じ Schinner は、後年 Torsten Timm と共著で「自己引用（self-citation）」生成アルゴリズム説を発表している（Timm & Schinner, "A possible generating algorithm of the Voynich manuscript," *Cryptologia* Vol. 44, No. 1, 2020、初出は 2019年のプレプリント）。2007年論文の「確率過程で生成された」という見立てを、具体的な生成手順として肉づけしたものと位置づけられる（後述）。

## 主張・手法の要約

- **中心的主張**: ヴォイニッチ手稿の本文（Voynichese）の統計的性質は、ラテン語や中世ドイツ語などの自然言語テキストよりも、**準確率的（quasi-stochastic）な手続きで生成された無意味な文字列（ホアックス）**とよく一致する。すなわち「中身のある暗号文・自然言語の暗号化」ではなく、「確率過程による生成」の方が観測データを説明する、という結論。
- **手法（統計解析の柱）**:
  1. **ランダムウォーク・マッピング（random walk mapping）**: テキスト中のトークン（語）や記号の系列を、ある規則で平面・空間上の歩み（ステップ）に写像し、その軌跡の統計的ふるまい（拡散の仕方、相関の伸び方）を、自然言語テキストや既知のホアックス生成法のそれと比較する。これにより「テキスト系列の長距離の自己相関構造」を可視化・定量化する。
  2. **トークン／音節の反復統計（token / syllable repetition statistics）**: 同じ語・音節が、どのくらいの間隔（距離）を置いて再出現するか、その分布や相関の減衰を調べる。Voynichese は語の反復が極端に多く、近接した位置で類似語が繰り返される傾向が強いことが知られており、その「反復の構造」を統計量として取り出す。
- **比較対象**: 自然言語サンプル（ラテン語・中世ドイツ語など）、および Gordon Rugg が提案した Cardan grille（カルダンの格子＋接頭辞・語幹・接尾辞の対応表）による疑似テキスト生成法。
- **論理の組み立て**: 「Voynichese の統計は自然言語とずれ、むしろ単純な確率的生成（Rugg 流の機械的手続き）で再現しやすい」 → ゆえに「中身のある言語を符号化したもの」とする諸説（とくに音節構造に基づく『中国語説』など）は支持されにくくなる、という形で**解の候補空間を狭める**ことを狙った（論文の要旨は「possible interpretations の境界を著しく狭める／significantly tighten the boundaries」と述べる）。

## 根拠と具体例

- **自己相関の異常な強さ**: 二次資料・関連解析によれば、Voynichese ではおよそ距離 l < 400（語）程度のスケールで正の相関が積み上がり、その相関の強さは通常のテキストより一桁（an order of magnitude）強い。そしてこの相関は数千ステップ後にようやく減衰する、とされる。すなわち「近い位置では似た語が異常に出やすく、しかしその効きが普通の文章よりずっと強い」という特徴である。
  - Schinner はこの「極端な予測可能性（extreme predictability）」を、自然言語らしくない＝確率的生成物らしい兆候として重視した（後年の総説も「Schinner (2007) は Voynichese の極端な予測可能性ゆえに自然言語ではなさそうだと論じた」と要約している）。
- **Rugg のホアックス生成法との整合**: Rugg（2003〜2004）の Cardan grille 法は、「接頭辞・語幹・接尾辞」の表を格子で組み合わせるだけで、Voynichese に似た語形・反復パターンをもつ無意味テキストを大量生成できることを示していた。Schinner は、自分が測った統計量が、自然言語よりこの種の機械生成テキストの側に寄ることを示し、ホアックス仮説に統計的裏づけを与えた。
- **「中国語説」への打撃**: 論文要旨は、この統計結果により「いわゆる中国語説（Chinese theory）が説得力を失う」と明記している。音節分割を前提とする言語仮説が、観測された反復・相関構造と整合しにくいという含意である。
- **取得データの出所**: Schinner は翻字（transcription）データの取得元として voynich.nu（2007年2月20日アクセス）を引用しているとされる。使用した翻字（EVA など）・対象とした手稿セクションの厳密な範囲や、ランダムウォークの具体的な写像規則の細部は、本調査では一次論文本文を直接確認できておらず **未確認**（査読誌の本文は有料で、二次要約に依拠している箇所がある）。
- **後続の具体化（自己引用説）**: Timm & Schinner（2019/2020）は、語/トークンの類似性ネットワークを統計的に解析し、「先に書いた語をコピーして少し変形する＝自己引用」という、中世の写字生でも道具なしに実行可能な単純アルゴリズムを提示。その生成サンプルが Voynichese の主要統計量（ジップの第一・第二法則など）を再現したと報告した。これは 2007年の「確率的生成」見立ての具体的メカニズムを与えるものである。

## 批判・反証・現在の学術的評価

**評価: 未決（決着していない）。ホアックス仮説を統計面から強く後押しした有力研究として広く引用される一方、同等以上に厳密な統計研究が「自然言語と整合的・ランダムとは非整合」と反論しており、学界は割れている。**

- **位置づけ（支持側）**: Schinner 論文は査読誌掲載で方法論が明示的なため、Rugg のホアックス説に対する最も強い量的裏づけの一つと評価される。Rugg & Taylor（2016, "Hoaxing statistical features of the Voynich Manuscript", *Cryptologia*）など、後続のホアックス支持研究にもつながっている。後年の Timm & Schinner の自己引用説は、Schinner 自身による 2007年見立ての発展形である。
- **真っ向からの反証（自然言語派）**:
  - **Montemurro & Zanette（2013, PLoS ONE 8(6): e66344）**「Keywords and Co-Occurrence Patterns in the Voynich Manuscript」: 情報理論的な語の分布・共起解析により、Voynichese は実在言語に整合する複雑な語分布構造をもち、意味的な語ネットワーク（semantic word-networks）が抽出できると主張。「ホアックス仮説ではこの意味的パターンを説明できない」「必要となる学術知識は手稿成立当時には存在しなかった」として、中身のあるメッセージの存在を支持した。
  - **Amancio et al.（2013）**: 別系統の統計指標（複雑ネットワーク等）を用い、「Voynich 手稿はおおむね自然言語と整合的で、ランダムテキストとは非整合（incompatible with random texts）」と結論。Schinner の「確率的生成物」という結論と正面から対立する。
- **論点の核心（なぜ決着しないか）**:
  - Schinner（および Timm & Schinner）は主に**語レベルの一次・二次統計**（個々の語の反復・近距離相関＝低水準の構造）に注目する。一方、Montemurro/Zanette や Amancio らは**より大きな単位（段落・節・トピック）での組織化・長距離の語分布**に注目する。同じ手稿でも「どのスケール・どの統計量を見るか」で結論が反転しうるため、両派は別の現象を測っている可能性がある。
  - すなわち「自然言語に似た高次構造がある（だから中身がある）」と「単純な機械的手続きでその統計まで再現できてしまう（だからホアックスでも矛盾しない）」が並立してしまうのが現状で、統計だけでは一意に決まらない。
- **ホアックス説そのものへの一般的反論**: ホアックス仮説に対しては、(1) 14世紀末〜15世紀の羊皮紙（放射性炭素年代）に、数百ページにわたり一貫した語形・反復構造を「無意味に」書き続ける労力・動機の説明が難しい、(2) 複数の写字生（筆跡）にまたがる統計的一貫性が単純な無作為生成では出にくい、といった批判が併存する（これらは Schinner 個別というより、ホアックス説全般への論点）。
- **総合**: Schinner 2007 は「ホアックスでも観測統計と矛盾しない」ことを示した点で重要だが、「ホアックスである」ことの証明ではない（確率的生成で再現可能＝必ず無意味、とは論理的に言えない）。反対派の自然言語整合研究も同程度に堅牢で、2026年時点でも本文が有意味か無意味かは **未決**。

## ヴォイニッチ解読への含意

- **「解読」志向ではなく「解読不能性」志向の研究**: Schinner の研究は、平文を取り出す（=解読する）ものではなく、「そもそも取り出すべき中身があるのか（暗号文か、無意味な生成物か）」という土台の問いに統計で答えようとするもの。解読の前提（解くべき言語・暗号が存在するか）を検証する役割を担う。
- **解の候補空間を狭める働き**: 自然言語の符号化を前提とする諸説（とくに音節依存の言語仮説＝中国語説など）に対して統計的な逆風を与え、解読仮説の取捨選択に影響する。逆に言えば、解読を主張する説は「Schinner の指摘する極端な反復・近距離相関」をどう説明するかの説明責任を負う。
- **生成モデルという別ルート**: Timm & Schinner の自己引用アルゴリズムのように、「人間が無理なく機械的に Voynichese を作れる手順」を具体化することは、解読の代替仮説（中身がない可能性）を実証的に強める。解読研究にとっては、提案する読み方が「単なる自己引用的生成では再現できない構造」を説明できるかどうかが試金石になる。
- **方法論的教訓**: 「どの統計量を、どのスケールで測るか」で結論が反転しうる（Schinner 派 vs Montemurro/Amancio 派）という事実そのものが、ヴォイニッチ研究で統計的証拠を扱う際の最大の落とし穴を示している。単一の統計指標で「有意味／無意味」を断定しない、という規律を後続研究に促した点に意義がある。

## 出典（取得日: 2026-06-25）

- Andreas Schinner, "The Voynich Manuscript: Evidence of the Hoax Hypothesis," *Cryptologia* 31(2): 95–107 (2007). DOI: 10.1080/01611190601133539 — https://www.tandfonline.com/doi/abs/10.1080/01611190601133539 （本文は有料、本調査では要旨・二次要約に依拠／本文未確認）
- Wikipedia "Voynich manuscript"（Schinner 2007、random walk mapping、token/syllable repetition、Rugg、Amancio 2013、Timm & Schinner の記述）— https://en.wikipedia.org/wiki/Voynich_manuscript
- Voynich Manuscript Wiki (Fandom) "Andreas Schinner" — https://voynich.fandom.com/wiki/Andreas_Schinner
- Semantic Scholar 論文ページ（Schinner 2007）— https://www.semanticscholar.org/paper/The-Voynich-Manuscript:-Evidence-of-the-Hoax-Schinner/fef198034bf45615a26622ad00d871e4ca69501a
- Timm & Schinner, "A possible generating algorithm of the Voynich manuscript," *Cryptologia* 44(1) (2020/初出2019) — https://www.tandfonline.com/doi/abs/10.1080/01611194.2019.1596999 ／ ResearchGate: https://www.researchgate.net/publication/333382525_A_possible_generating_algorithm_of_the_Voynich_manuscript
- Montemurro & Zanette, "Keywords and Co-Occurrence Patterns in the Voynich Manuscript: An Information-Theoretic Analysis," *PLoS ONE* 8(6): e66344 (2013) — https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0066344
- Rugg & Taylor, "Hoaxing statistical features of the Voynich Manuscript," *Cryptologia* (2016) — https://www.researchgate.net/publication/308083093_Hoaxing_statistical_features_of_the_Voynich_Manuscript
- Phys. Rev. E 関連（距離自己相関の減衰など、相関構造の参考）— https://link.aps.org/doi/10.1103/PhysRevE.99.062206
- hyde and rugg（Montemurro & Zanette への詳細反論、Rugg 側の議論）— https://hydeandrugg.wordpress.com/2013/06/23/the-montemurro-and-zanette-voynich-manuscript-article-a-detailed-discussion/

> 注: 本ファイルは二次資料・要旨に基づく要約を含む。Schinner 2007 の本文（Cryptologia 有料）でのランダムウォーク写像の具体的規則・対象セクション・使用翻字の厳密な記述、および著者の正確な所属・肩書きは一次資料で未確認の箇所があり、本文中に「未確認」と明記した。
