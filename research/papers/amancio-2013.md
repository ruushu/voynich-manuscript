# Amancio ら: 複雑ネットワーク解析 (2013)

## 提唱者・著者 / 発表年 / 媒体

- **著者**:
  - Diego R. Amancio（ディエゴ・ラファエル・アマンシオ）— サンパウロ大学サンカルロス物理学研究所（Institute of Physics of São Carlos, USP, ブラジル）。本論文発表時は応用計算物理学の博士課程修了直後（PhD 2013）。現在は USP サンカルロス校コンピュータ科学科の准教授。専門は複雑ネットワーク・自然言語処理・機械学習・科学計量学。本論文の筆頭著者かつ責任著者。
  - Eduardo G. Altmann（エドゥアルド・アルトマン）— マックス・プランク複雑系物理学研究所（MPIPKS, ドレスデン, ドイツ）。
  - Diego Rybski（ディエゴ・リプスキ）— ポツダム気候影響研究所（PIK, ドイツ）。
  - Osvaldo N. Oliveira Jr.（オスヴァルド・オリヴェイラ）— USP サンカルロス物理学研究所。
  - Luciano da F. Costa（ルチアーノ・ダ・フォントウラ・コスタ）— USP サンカルロス物理学研究所。複雑ネットワーク研究の重鎮。
- **論文タイトル**: "Probing the Statistical Properties of Unknown Texts: Application to the Voynich Manuscript"（未知テキストの統計的性質を探る：ヴォイニッチ手稿への応用）
- **発表年**: 2013年7月2日（受理 2013年5月17日、投稿 2013年3月7日）。プレプリント arXiv:1303.0347 は 2013年3月。
- **媒体**: PLOS ONE（査読付きオープンアクセス誌）, vol. 8, no. 7, e67310
- **DOI**: 10.1371/journal.pone.0067310
- **位置づけ**: 同じ 2013年に PLOS ONE で発表された Montemurro & Zanette（情報理論的・意味ネットワーク）と並ぶ「物理学・複雑系の手法で VMS を統計的に分析した代表的研究」のひとつ。両者は独立だが結論（VMS はランダムでなく自然言語と互換）は概ね一致する。

## 主張・手法の要約

中心的主張は2点。(1) 単語の意味やアルファベットを一切知らなくても、テキストの統計的性質だけで「そのテキストが自然言語と互換か／無意味なランダム列か」を判定し、さらに「どの言語に近いか」を推定するための一般的フレームワークを構築できる。(2) このフレームワークをヴォイニッチ手稿（VMS）に適用すると、VMS は「ランダムなシャッフル列とは非互換」かつ「多くの指標で自然言語と互換」であり、無意味な記号列ではなく意味を持つテキストである可能性が高い。

手法は3系統・計29指標を組み合わせる。
- **(i) 一次統計量（first-order statistics）**: 語彙サイズ M（異なり語数）、各語の出現頻度 N_i、頻度分布のべき乗則指数（Zipf 指数 γ_N）、選択性 selectivity（後述）、選択性のべき指数 γ_s、連続して2回現れる語の数（重複バイグラム）B など。
- **(ii) 複雑ネットワーク指標（network metrics）**: テキストを「単語＝ノード、隣接出現＝有向リンク」の共起ネットワークで表現し、その位相を測る。具体的には次数相関（assortativity, r）、平均次数（degree, k）、平均最短経路長（shortest path, L）、直径（diameter, d）、クラスタリング係数（clustering, C）、媒介中心性（betweenness, B）、および13種のネットワークモチーフ（部分グラフ m_A〜m_M）。未知言語ではストップワード除去・見出し語化（lemmatization）ができないため、あえて前処理せず生テキストでネットワークを構築している点が特徴。
- **(iii) 間欠性（intermittency / burstiness）**: テキストを時系列とみなし、各語の再出現間隔のばらつき（変動係数）を間欠性 I_i として測る。ランダム配置では I_i≒1、特定領域に集中する「キーワード的な語」では I_i>1 となる。

各指標は同テキストのシャッフル版（語頻度を保ったまま語順をランダム化）で正規化し、正規化値が 1 から有意に離れる指標だけを「有益（informative）」とみなす。判定は4つの条件 f1〜f4（シャッフルと区別できるか／自然言語と互換か／どの言語に近いか／文体に依存しないか）として形式化されている。

## 根拠と具体例

- **比較コーパス**: 15言語の新約聖書（人工言語エスペラントを含む。これにより「構築言語」仮説にも触れる）、および英語・ポルトガル語の小説各15冊。さらに各テキストのシャッフル版を null モデルとして用いた。
- **どの指標が有益か（f1）**: シャッフルと実テキストを区別できる指標として assortativity（次数相関）、degree（次数）、selectivity（選択性）が特に有益と判定された。一方、最短経路 L・直径 d・クラスタリング C・一部モチーフは（全語平均では）シャッフルと区別しきれず、これは「著者推定で有用とされた指標が、前処理なしの生テキストでは効かない」という意外な結果だった（前処理＝ストップワード除去＋見出し語化の有無が効くことの裏返し）。
- **VMS はシャッフル列と非互換（Q1）**: VMS の指標値はほぼすべて、シャッフル版で期待される「正規化値1」を信頼区間に含まない。論文 Table 3 では、特に間欠性（I, I*）とネットワーク指標（k, L*）でシャッフルからの距離 D が大きい（例: I*で D≒61、k で D≒51、L で D≒47）。著者は「VMS の語順は偶然ではなく構造を持つ」と結論。
- **VMS は多くの指標で自然言語と互換（Q2）**: Table 4 で、assortativity・最短経路 L・L*・クラスタリング C・C*・間欠性 I・選択性 s・選択性指数 γ_s などが自然言語の分布と整合（互換性 c>0.05）。
- **2つの例外（自然言語と「ずれる」指標）**: (a) 重複バイグラム B — VMS では同じ単語が2回連続する（例: "qokeedy qokeedy"）頻度が自然言語よりはるかに高い。(b) 最頻語の間欠性 I* — VMS では自然言語より高い。著者はこの I* の高さを「VMS が草本・天文・生物・薬学など複数トピックの寄せ集め（compendium）であるためではないか」と推測している（図版の主題が多岐にわたることと符合）。
- **どの言語に近いか（Q3）は失敗**: 言語特定は成功しなかった。検証用の英語・ポルトガル語テキストでも正解言語を当てられず（英語は類似度6位、ポルトガル語は2位）、各言語の例が新約聖書1冊しかないことが原因と著者自身が明言。VMS の言語推定は「現状のデータセットでは信頼できる予測は得られない」とする。
- **キーワード候補の抽出**: tf-idf やエントロピー法は「同言語の比較文書集合」や「章・節分割」を必要とし VMS には使えないため、間欠性 I を用いた独自の重要度 V_i =（I_i −1)·√(log10 N_i) を定義。新約聖書で "begat"（英）/"nasceu"（葡）等の妥当なキーワードが抽出できることで手法を検証したうえで、VMS のキーワード候補として **cthy, qokeedy, shedy, qokain, chor, lkaiin, qol, lchedy, sho, qokaiin, olkeedy, qokal, qotain, dchor, otedy** を提示（EVA転写）。これらは「解読の手掛かり」として将来の暗号研究者に焦点を絞らせるためのもの。
- **選択性の定義（具体）**: 語 i の選択性 s_i = 2N_i / t_i（t_i は i の直前直後に現れる異なり語数）。強い選択性の語は常に同じ隣接語と共起する。

## 批判・反証・現在の学術的評価（評価: 未決 — 「自然言語と互換」の主張自体は概ね受容されるが、「だから意味がある」という含意には強い反証がある）

- **論文自体への一次的評価**: 手法は方法論的に堅実で、VMS が「単純なランダム列ではない（強い構造を持つ）」点は Montemurro & Zanette (2013)、Reddy & Knight (2011) など独立の研究とも一致しており、この限りでは広く支持されている。著者自身も「VMS の解読を意図したものではない」「言語特定はできていない」と限界を明示しており、過剰な主張を避けている。
- **最大の論点＝「統計的に自然言語と互換」≠「意味がある」**: 自然言語に似た統計（Zipf則・単語長分布・間欠性・共起構造）は、無意味でも人為的アルゴリズムで再現可能であることが複数の研究で示されている。したがって「自然言語と統計的に互換」という結果だけでは、VMS が意味のあるテキストか巧妙なホークス（偽書）かを決定できない。これが Amancio らの結論の含意（「意味を持つ可能性が高い」）に対する最も本質的な反論である。
  - **Gordon Rugg（2003, 2016 Rugg & Taylor）**: カルダングリル（Cardan grille）と音節表を使う16世紀技術レベルの手法で、Zipf 的な単語頻度分布・対称的な単語長分布・語/音節の不均一分布など VMS の主要な定量的特徴を再現できると示し、「低技術ホークスで説明可能」と主張。
  - **Torsten Timm & Andreas Schinner（2014 "A possible generating algorithm"、2019 / Cryptologia 2017 "Hoaxing statistical features"）**: 「自己引用（self-citation）」=既出の語を少し変形しながら書き写す中世写字生でも実行可能な生成過程で、VMS を自然言語から区別づける指標も含めた統計的特徴（両方の Zipf 則を含む）を再現できると示した。
  - 近年のまとめ（英語版 Wikipedia 等）でも「gibberish（無意味な文字列）の統計的性質は非常に幅広く、Zipf則を含むほぼ全ての指標で自然言語にも Voynichese にも合わせられる」とされ、統計単独での決着は不可能という見方が定着している。
- **方法論上の弱点（著者も一部認める）**: (1) 言語特定（Q3）が機能しなかった—各言語1サンプルでは分類器として不十分。(2) 重複バイグラム B と最頻語間欠性 I* が自然言語からずれる点は、むしろ Timm らの「自己引用／反復生成」説と整合的に解釈もでき、ホークス説に有利な材料にもなりうる。(3) 多アルファベット暗号（poly-alphabetic）の効果は分析対象外と明記しており、もし VMS がそのように暗号化されていれば結論は変わりうる。
- **総合評価**: 「VMS はランダム列ではなく強い内部構造を持つ」という部分は支持され定着。しかし「ゆえに自然言語の意味あるテキストである可能性が高い」という解釈は、人工生成でも同じ統計が出せるという反証により**未決**。VMS が（a）暗号化された自然言語、（b）未知/構築言語、（c）統計を模倣した無意味な人工テキスト、のいずれかは本研究では区別できていない。

## ヴォイニッチ解読への含意（この研究が解読の土台にどう効くか）

- **「解読する価値があるか」の前提づくり**: VMS がシャッフル列（完全な無意味）とは統計的に明確に異なることを定量的に示した点で、「少なくとも何らかの規則・構造を持つ対象」として解読努力を正当化する土台になる。ただし「規則を持つ」ことと「意味を持つ」ことは別であり、ホークス説を排除はできない。
- **キーワード候補の提供**: 間欠性に基づく重要語ランキング（cthy, qokeedy, shedy 等）は、暗号解読者が最初に注目すべき高情報量の語の当たりを付けるための実用的な出発点になりうる。tf-idf が使えない「1文書しかない未知言語」という制約下でキーワードを取り出した方法論自体が、他の未解読テキストにも転用可能。
- **「複数トピックの寄せ集め」仮説の補強**: 最頻語の間欠性 I* が高いことを「複数主題のコンペンディウム」と解釈した点は、図版の主題区分（草本・天文・生物・薬学・レシピ）と整合し、セクションごとに言語/暗号系が異なる可能性（＝一様な単一暗号として攻めると失敗する）を示唆する。
- **言語特定はまだ不可能**: 本研究の枠組みでは「どの自然言語に最も近いか」を当てられなかった。これは「VMS の基盤言語を多数言語の対訳コーパスとの照合で特定する」アプローチの難しさを示し、解読には言語特定以外の手掛かり（図像・羊皮紙年代測定・暗号構造分析）との併用が必要であることを裏づける。
- **限界の明示**: 著者自身が「解読を目的としていない」「補助情報の提供にとどまる」と述べており、本研究は解読の最終手段ではなく、対象の性質を絞り込む前処理・健全性チェックの位置づけ。

## 出典（取得日 2026-06-25）

- Amancio DR, Altmann EG, Rybski D, Oliveira ON Jr, Costa LdF (2013) "Probing the Statistical Properties of Unknown Texts: Application to the Voynich Manuscript." PLoS ONE 8(7): e67310. DOI: 10.1371/journal.pone.0067310 — 原論文（本文・図表を直接精読）: https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0067310 ／ 印刷用PDF: https://journals.plos.org/plosone/article/file?type=printable&id=10.1371/journal.pone.0067310
- プレプリント（arXiv:1303.0347, 2013年3月）: https://arxiv.org/abs/1303.0347 ／ PDF: https://arxiv.org/pdf/1303.0347
- PubMed 書誌（PMID: 23844002）: https://pubmed.ncbi.nlm.nih.gov/23844002/
- USP 機関リポジトリ版PDF: https://repositorio.usp.br/directbitstream/8e498102-9cb1-4b82-a65a-b70b66a8dc3d/PROD021170_2397906.pdf
- Revista Pesquisa FAPESP（二次解説、研究の背景と Stolfi の留保コメント）: https://revistapesquisa.fapesp.br/en/the-voynich-manuscript/
- 著者プロフィール（Diego R. Amancio, USP サンカルロス・コンピュータ科学科）: https://www.researchgate.net/profile/Diego-Amancio-2 ／ FAPESP: https://bv.fapesp.br/en/pesquisador/80507/diego-raphael-amancio/
- 英語版 Wikipedia「Voynich manuscript」（Amancio らの記述、ならびに統計の限界・ホークス説の対抗証拠）: https://en.wikipedia.org/wiki/Voynich_manuscript
- 関連・対照研究: Montemurro MA, Zanette DH (2013) "Keywords and Co-Occurrence Patterns in the Voynich Manuscript: An Information-Theoretic Analysis." PLoS ONE 8(6): e66344. https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0066344
- 反証（ホークス説で統計再現）:
  - Rugg G & Taylor G (2016) "Hoaxing statistical features of the Voynich Manuscript." Cryptologia 41(3). https://www.tandfonline.com/doi/full/10.1080/01611194.2016.1206753
  - Timm T & Schinner A (2014/2019) "A possible generating algorithm of the Voynich manuscript." https://www.researchgate.net/publication/333382525_A_possible_generating_algorithm_of_the_Voynich_manuscript
- レビュー（書誌のみ確認、本文は 403 で未取得＝未確認）: Bowern C & Lindemann L (2021) "The Linguistics of the Voynich Manuscript." Annual Review of Linguistics. https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613

## 未確認・留保事項

- 英語版 Wikipedia は本研究を「In 2014」と記載しているが、原論文の正式な公開は **2013年7月2日**（PLOS ONE / DOI）であり、本ファイルは原典に従い 2013 とした。Wikipedia の年表記は誤りと判断（要注意点として記録）。
- Bowern & Lindemann (2021) のレビュー本文は出版社サイトが 403 を返したため直接確認できず、Amancio 論文への具体的な評価コメントの引用は**未確認**。本ファイルの「学術的評価」は原論文・Wikipedia・ホークス再現研究群から再構成したもの。
- 上記キーワード候補リストは原論文 Table 5 の VMS 列から転記。EVA 転写の正確性（例: olkeedy / qokaiin の綴り）は原典表記に依拠しており、転写系の細部は要再確認。
