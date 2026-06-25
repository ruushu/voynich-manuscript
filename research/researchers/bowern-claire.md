# Claire Bowern (計算言語学)

> 取得日: 2026-06-25。本ファイルはヴォイニッチ手稿研究の一論者の整理であり、断定的な定説ではない。本人サイト・査読付き論文・プレプリント・一般向け解説をもとにする。引用した統計値・主張はいずれも当該論文・媒体由来であり、本ファイルが新たに検証したものではない。

## 誰が / いつ / どこで(媒体)

- **人物**: Claire L. Bowern。米イェール大学 言語学部 教授(Professor of Linguistics)。専門は言語記録(language documentation)・歴史言語学・言語再建で、とくにオーストラリア先住民諸語を主フィールドとする。生物学(系統学・進化)由来の計算手法を歴史言語学に持ち込むことで知られる研究者であり、ヴォイニッチ研究はその計算言語学的手法をテキストへ応用した一連の仕事のひとつ。
- **立場・経歴**: アカデミックな所属(終身在職権を持つ大学教授)を持つ点で、本リポジトリの他の多くの独立系・アマチュア論者とは性格が異なる。ヴォイニッチを学部講義の題材として継続的に扱い、研究プロジェクト(Beinecke MS 408)として本人サイトにまとめている。
- **主な共同研究者**: Luke Lindemann(イェールの言語学者。多くのヴォイニッチ統計研究で共著)。
- **主要媒体**:
  - 査読付き論文「The Linguistics of the Voynich Manuscript」(Bowern & Lindemann, *Annual Review of Linguistics*, vol. 7, 2021)。
  - プレプリント「Character Entropy in Modern and Historical Texts: Comparison Metrics for an Undeciphered Manuscript」(Lindemann & Bowern, arXiv:2010.14697, 2020)。
  - lingbuzz プレプリント(Lindemann & Bowern, 2022, lingbuzz/005522。テキスト・正書法・略記がキャラクタ指標に与える影響)。
  - 本人サイト(`campuspress.yale.edu/clairebowern/voynich/` および `…/voynich-resources/`)に出版・講義・リソースを集約。学部講義用 YouTube 再生リストあり。
  - 一般向けの登壇・対談: Yale Alumni Academy 講演(古文書学者 Lisa Fagin Davis、Beinecke 図書館の Ray Clemens との共同 Q&A 等)、言語学ポッドキャスト Lingthusiasm(ホスト Gretchen McCulloch)への出演(2025年12月公開のエピソードあり)。

## 主張・手法・主要な貢献の要約

### 中心的な立場

- **「無意味な羅列(gibberish/hoax)ではない」**: 統計的性質を根拠に、ヴォイニッチ本文(Voynichese)が単なるでたらめ・近代の悪戯ではない可能性が高いと論じる。彼女の結論は「**符号化された自然言語(encoded natural language)、もしくは人工言語(constructed language/conlang)である可能性が高い**」というもの。ただし「何語か」「内容は何か」は依然として未解読であることを明言する。
- **過度な断定を避ける**: 「自然言語だ」と一足飛びに主張するのではなく、本文が**自然言語と整合する高次の統計的性質**を持つことと、**自然言語とは異なる低次の異常な性質**を持つことの両方を提示し、その緊張関係を記述する姿勢をとる。後の研究では「ある種の符号化(encipherment)とも矛盾しない」とする方向にも踏み込んでおり、立場は固定的な断定ではなく証拠ベースで更新される。

### 方法論

- **計算言語学・統計的テキスト分析**: 生物学の系統学やコーパス言語学で使われる手法(エントロピー測定、n-gram、語彙ネットワーク、トピックモデリング等)をヴォイニッチへ応用する。
- **多言語対照コーパスの構築**: 単独でヴォイニッチを見るのではなく、比較基準となる対照コーパスを整備して相対評価する点が特徴。報告されている構築物として、(1)Currier 言語・筆写者の手・転写体系で区分したヴォイニッチ本文コーパス、(2)Wikipedia から集めた 294 言語サンプルのコーパス、(3)8言語18点の翻刻済み歴史テキストのコーパス。
- **EVA 転写を出発点に分析**: 標準転写体系 EVA(Extensible Voynich Alphabet)に基づいてグリフ列を扱い、転写体系の選択そのものが統計値に与える影響(略記・正書法の効果)も検証対象にする。

### 主要な貢献

- ヴォイニッチを「未解読のまま統計的に語れる対象」として、音韻論・形態論・語順・語彙構造のレベルで論じる枠組みを、査読付きレビュー論文の形で一般言語学の読者に提示したこと(*Annual Review of Linguistics* 掲載)。
- 「gibberish 説」「単純な換字暗号説」を統計的根拠から退ける議論を体系化したこと。
- Currier 言語 A / B を「2つの別言語」ではなく**連続体(continuum)**として捉え直す語彙ネットワーク分析を提示したこと。

## 具体例・根拠

- **条件付きキャラクタ・エントロピー(h2)**: 自然言語の2次条件付きエントロピー h2 は概ね 3〜4 に収まるのに対し、ヴォイニッチ本文の h2 は約 2。つまり**次の文字が異常に予測しやすい**(自然言語より文字列の規則性・冗長性が高い)。これは Voynichese の「低次レベルの異常」を示す中心的証拠。
- **グリフ合成・転写・換字では説明しきれない**: グリフの分解・合成のしかたを大きく変えたり、別の転写体系や別の想定基底言語を仮定したり、単純な換字暗号を仮定しても、この低い条件付きエントロピーを自然言語の水準まで引き上げることはできない、と論じる。すなわち異常な予測しやすさは特定のスクリプト/転写/換字に帰せられない。
- **高次レベルでは自然言語的**: 一方で語の長さ分布、語頻度の偏り(Zipf 的振る舞い)、語の位置依存性などの**より高い組織レベルでは自然言語に似た性質**を示す。この「低次は異常・高次は自然言語的」という二面性が、純粋な乱数生成(gibberish)説や単純換字説を退ける根拠になる。
- **語の3部構造(形態論)**: 単語が「接頭部(prefix)+ 語根/中核部(root/midfix)+ 接尾部(suffix)」という一貫した3部構造を持つ傾向を指摘し、意味を担う言語的内容が背後にあるとする仮説を支える。
- **Currier A / B = 連続体**: ネットワーク分析により Currier 言語 A と B の語彙が重なり合うことを示し、従来「2つの別個の言語/方言」と見なされてきたものを、むしろ連続的な変異(同一体系内の差)として再解釈する。本人の整理では Voynich A はおおむね本草・薬学セクション、Voynich B は水浴(balneological)・天文セクションに対応し、語彙が大きく異なる。
- **「少なくとも1つの自然言語を2つの方法で符号化」した可能性**: 上記の A/B の差や符号化の性質から、書き手は少なくとも1つの自然言語を(2通りの符号化方式で)書き留めた可能性を示唆する。
- **年代と来歴の確実な点(一般向け対談での整理)**: 羊皮紙の放射性炭素年代は1400年代初頭。既知の初期の暗号・人工言語・コードのいずれともパターンが一致しない、という前提を一般向けに説明している。

## 批判・評価・現在の位置づけ(支持/否定/未決を明示)

- **位置づけ(総括)**: ヴォイニッチ研究の中では**学術的に最も信頼される統計分析の一つ**として扱われ、English Wikipedia 等の標準的な解説でも彼女らのエントロピー分析と結論(「無意味ではなく、符号化された自然言語か人工言語の可能性」)が引用される。査読付き・大学教授・対照コーパス整備という点で方法論的な厳密さは高く評価される。
- **支持される点**: gibberish 説・単純換字説を定量的に退けた議論は、コミュニティでも有力な反証として参照される。Currier A/B を連続体とみる見方も影響力がある。
- **未決・限界(本人も明言)**: いずれの分析も**内容の解読には至っていない**。「自然言語の符号化」か「人工言語」かの最終判定は未決であり、本人もどちらか一方を断定していない。後続研究(Lindemann & Bowern 2022 等)では「語レベルのテキスト指標は、ある種の符号化(encipherment)とも矛盾しない」とする方向や、「無意味テキストの人為的サンプルと統計的に類似しうるか」を検証する方向にも進んでおり、結論は依然オープン。
- **批判・異論**: 本論文には書評(Bowern & Lindemann 2021 に対するレビュー)が存在する。本調査では当該書評本文(ResearchGate/Academia.edu)が 403 で取得できず**内容は未確認**(賛否の詳細は確認できていない)。一般に、エントロピー指標は転写体系・略記・語境界の取り方に敏感であり、「低い h2」をどう解釈するか(言語の特徴か、書記/転写のアーティファクトか)については研究者間で見解が分かれうる論点である。
- **2025年12月の最新動向**: Lingthusiasm への出演(2025-12 公開)で、コード・暗号・古代言語記録などを一般向けに語っている。インタビューの逐語的内容は公開ページ上では要約のみで、**詳細は未確認**(エピソード本体の参照が必要)。

## ヴォイニッチ解読への含意

- **解読対象としての正当化**: 「無意味な羅列ではない」という統計的根拠は、解読を試みること自体が無駄ではない(背後に言語的内容がある蓋然性が高い)という方向づけを与える。
- **単純換字暗号アプローチの否定**: 異常に低い条件付きエントロピーが単純換字・多表式換字では説明できないため、1対1の文字置換で平文に戻す古典的アプローチは見込みが薄いことを示唆する。解読は、より複雑な符号化(略記・音節単位・語生成規則を伴うもの)か、人工言語の生成規則の解明を要する可能性が高い。
- **「まず構造、次に内容」**: ヒエログリフや線文字Bの解読で有効だった手法(対訳・固有名詞の足がかり等)がヴォイニッチでは効いていない、という整理は、内容に直接迫る前に**音韻・形態・語生成規則という内部構造**を統計的に固める必要があることを含意する。
- **A/B 連続体観の実務的含意**: Currier A と B を別言語ではなく連続体として扱うべきなら、解読・統計分析はセクション横断で語彙を統合して扱える余地があり、コーパス設計の前提に影響する。

## 出典(URL・書誌)。取得日 2026-06-25。

- Claire Bowern 本人サイト(Voynich プロジェクト): https://campuspress.yale.edu/clairebowern/voynich/ (取得済み)
- 同(Voynich リソース一覧・出版/講義リンク): https://campuspress.yale.edu/clairebowern/voynich-resources/ (取得済み)
- Bowern, C. L. & Lindemann, L. (2021). "The Linguistics of the Voynich Manuscript." *Annual Review of Linguistics*, 7. https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613 (アクセス時 HTTP 403。書誌情報は他ソースで確認)
- 同論文 SSRN 版: https://papers.ssrn.com/sol3/papers.cfm?abstract_id=3778500 (アクセス時 HTTP 403、未取得)
- 同論文 PDF(Yale Alumni Academy 配布): https://alumniacademy.yale.edu/sites/default/files/2021-07/The%20Linguistics%20of%20the%20Voynich%20Manuscript.pdf (ファイルサイズ上限超過で本文未取得。存在は確認)
- Lindemann, L. & Bowern, C. (2020). "Character Entropy in Modern and Historical Texts: Comparison Metrics for an Undeciphered Manuscript." arXiv:2010.14697. https://arxiv.org/abs/2010.14697
- 同 PDF(Yale Alumni Academy 配布): https://alumniacademy.yale.edu/sites/default/files/2021-07/Character%20Entropy%20in%20Modern%20and%20Historical%20Texts%20Comparison%20Metrics%20for%20an%20Undeciphered%20Manuscript.pdf
- Lindemann, L. & Bowern, C. (2022). lingbuzz/005522(テキスト・正書法・略記とキャラクタ指標)。 https://ling.auf.net/lingbuzz/005522
- Lindemann, L. "Crux of the MATTR: Voynichese Morphological Complexity"(関連研究): https://ceur-ws.org/Vol-3313/paper9.pdf
- Yale Alumni Academy "Unsolved Mysteries: The Voynich Manuscript": https://alumniacademy.yale.edu/unsolved-mysteries-voynich-manuscript
- Yale Linguistics ニュース「Claire Bowern gives Voynich interview」(2025-12-06): https://ling.yale.edu/posts/2025-12-06-claire-bowern-gives-voynich-interview (取得済み、要約のみ)
- Lingthusiasm Bonus 106(Voynich 回): https://www.patreon.com/posts/bonus-106-with-144558456
- English Wikipedia "Voynich manuscript"(Bowern/Lindemann のエントロピー分析・結論の引用箇所): https://en.wikipedia.org/wiki/Voynich_manuscript (取得済み)
- 書評: "Review of The linguistics of the Voynich manuscript by Claire Bowern and Luke Lindemann"(ResearchGate publication 351433471 / Academia.edu 48826627)。**本文は 403 で未取得・内容未確認**。
