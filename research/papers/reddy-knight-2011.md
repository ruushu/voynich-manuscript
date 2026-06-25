# Reddy & Knight: What We Know (2011)

ヴォイニッチ手稿（VMS）のテキストを統計言語学・自然言語処理（NLP）の道具立てで分析し、「現時点で何が分かっているか」を一連の問いの形で整理した論文。VMS研究を計算言語学コミュニティに開く「招待状」かつ標準的レビューとして、その後の研究で頻繁に引用される基礎文献。

## 提唱者・著者 / 発表年 / 媒体

- 著者: **Sravana Reddy**（当時 University of Chicago / 執筆時は USC 情報科学研究所 ISI に客員）, **Kevin Knight**（USC Information Sciences Institute）
- 発表年: **2011年6月24日**
- 媒体: **Proceedings of the 5th ACL-HLT Workshop on Language Technology for Cultural Heritage, Social Sciences, and Humanities (LaTeCH 2011)**, pages 78–86, Portland, OR, USA. Association for Computational Linguistics（ACL Anthology: W11-1511）
- 助成: NSF Grant 0904684
- 位置づけ: 新説の「主張」というより、既往研究の総括＋独自観察（original observations）を加えたレビュー論文。Kevin Knight は機械翻訳・暗号解読（decipherment）の大家で、未知構造テキストへの教師なし学習の適用例として VMS を扱った。

## 主張・手法の要約

中心的な姿勢は「VMS のテキスト構造は未知だからこそ、教師なし学習アルゴリズムの絶好の対象になる」という点。新しい解読を主張するのではなく、**文字（letter）→ 単語（word）→ 統語（syntax）→ ページ（page）→ 文書全体（document）** という階層ごとに検証可能な問いを立て、英語（WSJ）・アラビア語（クルアーン、Buckwalter転写）・中国語（Sinica Treebank、Pinyin）など同規模の自然言語テキストと統計量を比較した。

主な手法:
- **2状態バイグラム HMM（EM学習）** による文字クラスタリング（母音/子音分離の代替）と単語クラスタリング（Currier言語A/Bの再現）
- **エントロピー／予測可能性**（unigram・bigram、文字・単語レベル）
- **単語長分布**（二項分布かどうか）と **Zipfの法則** の検証
- **教師なし形態素分割**（Goldsmith の Linguistica, MDLベース）で接頭辞+語幹+接尾辞の「シグネチャ」抽出
- **TF-IDF とページ間類似度（AdjPageSim）** によるトピック性・ページ順序の検証
- 行頭・行末の文字分布（Currier の「行は機能単位」の検証）

データは Currier アルファベット転写（A-Z, 0-9, *）。全体で225ページ・8,114語タイプ・37,919語トークン。実験の大半は「VMS B言語」（Biological + Stars セクション、43ページ・3,920語タイプ・17,597語トークン・35文字）に絞って実施。

## 根拠と具体例

- **abjad（子音表記）仮説**: 2状態HMMを文字に適用すると、英語などでは2クラスが母音/子音にほぼ対応するのに対し、VMSでは「各単語の最後の文字」と「それ以外」に分かれ、語の文法が **a\*b** になるという特異現象を発見。母音を除いた英語・アラビア語（無母音符）でも 2状態HMMが類似の文法 **a\*b+** を学習することから、VMSは**アブジャド（セム語系のように母音を省く表記）**の可能性が高い、と論じた。Sukhotin アルゴリズム（Guy 1991）でも O, A, C, G が母音として弱く分離。
- **単語長分布**: VMSは狭い二項分布で、英語・ラテン語など欧語の幅広い非対称分布とは異なる。これは従来「自然言語でない/暗号」の論拠とされたが、Pinyin中国語・チベット語・ベトナム語（Stolfi）や、無母音化した英語・Buckwalterアラビア語も二項分布になることを示し、特にアラビア語との一致がabjad仮説を補強。
- **Zipfの法則**: 単語頻度分布はZipfに従う（ただし「言語らしさの必要条件であって十分条件ではない」と明記）。単語unigramエントロピーも他言語並み（VMS B 9.666 bit / 英9.645–10.31）。
- **文字の予測可能性が異常に高い**: 直前1文字を条件にした文字予測の正答率が VMS B 40.02%（英22.62%, アラビア24.78%, Pinyin38.92%）。Pinyinに近い。語末文字のエントロピーが極端に低く、ほぼ語末にしか現れない文字がある。
- **形態構造の存在**: Linguistica で接頭辞+語幹+接尾辞のシグネチャが抽出され、同一シグネチャの語幹に構造的類似がある（Tiltman の root+suffix、Stolfi の prefix-midfix-suffix / core-mantel-crust 説と整合）。
- **弱い語順**: 反復するバイグラム/トライグラムが極端に少ない一方、`4OFCC89 4OFCC89 4OFC89 4OFC89 4OFCC89 E89` のような同語・類似語の連続反復がある。直前語を条件にしても予測改善はわずか（VMS改善率8.85% / 英151% / アラビア252%）。長距離相関もほぼなし（PMI測定）。
- **ページにトピックがある**: 単語をシャッフルした対照版と比べTF-IDFのバーストが見られ、ページはトピックを持つ（強度は英語未満・クルアーン以上）。**AdjPageSim**（隣接ページが最類似である割合）が VMS B 38.8%・VMS全体15.6%（シャッフル版0%、WSJ1.34%）で、ページは概ね正しい順序にある。
- **行は機能単位**: 低頻度文字は行末に、高頻度文字は行頭に偏る（Currier観察を確認）。
- **gallows文字・句読点**: gallows（F,B,P,V）は大文字でもnull記号でもなく相互に文脈的に類似。伝統的な意味での句読点は存在しない可能性が高い。
- **言語/暗号/ホークスの整理**: 既存の解読主張（Newbold＝Roger Bacon、Feely＝略式ラテン、Sherwood＝イタリア語アナグラム等）は恣意的で反証不能と退け、Rugg のCardan Grilleホークス説・Schinner のホークス説についても「自然言語と異なる性質を示すだけでホークスの証明ではない」と慎重に評価。結論として VMS には**自然言語的な特徴（語長・頻度分布、形態、ページトピック）と非言語的な異常（反復バイグラムの欠如、行末文字分布）が混在**し、断定はできないとした。

## 批判・反証・現在の学術的評価（部分的支持 / abjad仮説は未決〜否定寄り）

現在の評価は **「VMSの統計的事実の記述・NLP的アプローチの提示としては高く評価され広く引用されるが、目玉のabjad仮説そのものは後続研究で支持されず未決〜否定的」** というもの。

- **Nick Pelling（Cipher Mysteries）の批判（2013）**: 統計分析の前提となる「転写そのものの信頼性」を問題視。古いCurrier転写に依存し、EVAストロークをどう1文字に束ねるかという**パース（解析）以前の問題**や、ステガノグラフィ・空白転置・Nealキー・行末句読点・`4o`の扱いなどを考慮していないと指摘。「入力前の問題を無視している」ため結果の有用性に疑問、とする批判的立場。
- **Bowern & Lindemann (2021) "The Linguistics of the Voynich Manuscript"（Annual Review of Linguistics）による評価**: Reddy & Knight を主要文献として繰り返し引用しつつ、abjad仮説には複数の反論を提示。
  - **a\*b 構造の別解釈**: HMMの2クラス分離は「abjadだから」ではなく、`m, n, g, v` のような**語末専用の位置異形（positional variants）**に駆動されているだけかもしれない。
  - **abjadらしくない**: 本物のabjadでは全単語が母音字を含むとは限らないが、VMSではほぼ全単語が母音候補文字を含む（abjadの挙動と食い違う）。
  - **エントロピー問題（最重要の反証）**: 母音を除いた言語はVMSより**条件付きエントロピーが高くなる**はずだが、VMSのエントロピーは異常に低い。glyph合成や転写の操作を加えてもVMSの低い条件付きエントロピーを自然言語水準に揃えられず、この「異常な予測可能性」は特定の表記体系・転写・下層言語・換字暗号のいずれにも帰せられない、とする。これはabjad（=自然言語の表記）説に不利。
  - 総説の総合的立場は「VMSはホークスではなく**自然言語を下層に持つ**証拠が強い（形態・音韻・構造に統計的議論ができる）。ただし内容は依然解読不能」というもの。
- **Hauer & Kondrak (2016)** は Reddy & Knight の「abjad示唆」を着想源に、VMSを換字＋語内アナグラムされたヘブライ語と主張したが、文法的・意味的に整合する文を生成できず「証明されていない／説得力なし（unconvincing）」と評価されている（abjad仮説の系譜が解読に結実していない傍証）。
- voynich.nu（Zandbergen）でも、語長分布が無母音英語/アラビア語/Pinyinに似るという観察を紹介しつつ、「無母音言語は通常VMSよりエントロピーがずっと高い」という問題点を併記。

総じて、記述的・方法論的貢献（VMSのZipf性、低エントロピー・高予測可能性、二項単語長、弱い語順、ページトピック、形態シグネチャ）は**確立した事実として継承**される一方、abjad仮説は**決定的支持を得ておらず、後続の権威ある総説ではむしろ難点が指摘されている**。

## ヴォイニッチ解読への含意（この研究が解読の土台にどう効くか）

- **「解こうとする前にテキストの統計的素性を客観計測せよ」という規律**を提供。Zipf性・語長・エントロピー・予測可能性・語順・ページトピックといった**反証可能な指標**を多言語比較で測る枠組みは、以後の標準ツールキットになった。
- **教師なし学習（HMM, EM, MDL形態素分割, TF-IDF）でラベルなしの未知文字テキストを解析する手本**を示し、解読対象を「歴史的未解読文字一般」へ一般化する道を開いた（Knight の decipherment 研究系譜）。
- **abjad仮説**は、後続のセム語系（ヘブライ語）解読試行の着想源になった点で解読史に影響した。ただし当該試行は成功せず、abjad仮説自体もエントロピー上の難点で揺らいでおり、「下層言語の同定」という解読の核心はこの論文では未解決のまま。
- **どんな解読案も満たすべきハードル**を明確化した意義が大きい。すなわち、提案された暗号/言語モデルは、(1) 反復バイグラムの欠如、(2) 異常に低い条件付きエントロピー／高い文字予測可能性、(3) 二項型の語長分布、(4) 行頭末の文字偏在、(5) ページレベルのトピック性、を**同時に再現**できなければならない。Reddy & Knight はこの「合格基準」を統計的に定式化したという点で、解読の土台（評価軸）として効いている。
- 注意点として、Pelling が指摘するとおり、用いた転写（Currierベース）の解釈・グリフ統合の妥当性は前提依存であり、転写が変われば一部の統計結論が動きうる（この限界は本論文自身も「より多くの言語・文字との比較が必要」と認めている）。

## 出典（URL・書誌） ※すべて取得日 2026-06-25

- 原論文（ACL Anthology ページ）: https://aclanthology.org/W11-1511/
- 原論文 PDF（本文を直接精読）: https://aclanthology.org/W11-1511.pdf
- 書誌: Sravana Reddy and Kevin Knight. 2011. "What We Know About The Voynich Manuscript." Proceedings of the 5th ACL-HLT Workshop on Language Technology for Cultural Heritage, Social Sciences, and Humanities, pp. 78–86, Portland, OR, USA. Association for Computational Linguistics.
- Semantic Scholar: https://www.semanticscholar.org/paper/What-We-Know-About-The-Voynich-Manuscript-Reddy-Knight/10a189136d01bb8b6b3d57303fe4cb0545204c10
- ACM Digital Library: https://dl.acm.org/doi/abs/10.5555/2107636.2107647
- 解説（Medievalists.net, 2012）: https://www.medievalists.net/2012/03/what-we-know-about-the-voynich-manuscript/
- 批判（Nick Pelling, Cipher Mysteries, 2013）: https://ciphermysteries.com/2013/03/09/this-week-a-talk-at-stanford-on-the-voynich-manuscript
- 後続総説（評価・反論の根拠, 本文PDF精読）: Claire Bowern and Luke Lindemann. 2021. "The Linguistics of the Voynich Manuscript." Annual Review of Linguistics 7:285–308. 公開PDF: https://alumniacademy.yale.edu/sites/default/files/2021-07/The%20Linguistics%20of%20the%20Voynich%20Manuscript.pdf ／ DOI: https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613 （DOIページは取得時HTTP 403で本文未取得＝公開PDF版で代替）
- Zandbergen, voynich.nu（語の分析・abjad/エントロピー観察）: https://www.voynich.nu/a4_word.html
- 関連（abjad示唆を受けたヘブライ語説）: Bradley Hauer and Grzegorz Kondrak. 2016.（Bowern & Lindemann 2021 経由で確認、原典は未直接確認）

## 未確認・留意点

- Annual Review の DOI 正式版本文はアクセス制限（HTTP 403）のため未取得。評価・引用は同一論文のYale公開PDF版から取得しており内容は同一と判断したが、ページ番号等の最終確定は「未確認」。
- Hauer & Kondrak (2016) は二次情報（Bowern & Lindemann 2021）経由での参照であり、原論文は未直接確認。
- 本ファイルの統計数値はすべて Reddy & Knight 原論文 PDF（W11-1511.pdf）本文から直接転記。比較対象コーパスの選定や VMS B 限定の方法論的前提に依存する値である点に留意。
