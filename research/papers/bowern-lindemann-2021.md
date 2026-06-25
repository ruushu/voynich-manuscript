# Bowern & Lindemann: The Linguistics of the Voynich Manuscript (2021)

> 取得日: 2026-06-25 / 原典PDF全文（Yale 配布版）を精読のうえ作成。後続研究・批判書評も一次資料に当たって反映した。

## 誰が / いつ / どこで（媒体）

- 著者: Claire L. Bowern（イェール大学言語学部）、Luke Lindemann（イェール大学 Center for Medical Informatics）
- 媒体: *Annual Review of Linguistics*, Volume 7, pp. 285–308（2021年）
  - 「Review in Advance」としての初出は 2020年11月11日
- DOI: 10.1146/annurev-linguistics-011619-030613
- 種別: 査読付き総説（レビュー論文）。新解読の主張ではなく、既存研究の整理と評価が目的。
- 位置づけ: 同号には Noam Chomsky の巻頭エッセイ等が並ぶ、言語学の主要総説誌。Bowern 本人が自身のサイトで「最も重要な出版物」「正式な査読版」と位置づけている。

著者 Claire Bowern は本来オーストラリア先住民諸語の記述言語学・歴史言語学が専門で、イェールで学部講義「The Mystery of the Voynich Manuscript」（2018春・2019秋）を持っており、その成果が本論文の土台になっている。

## 主張・手法・主要な貢献の要約

### 中心的な主張（要約ポイント、論文末尾の Summary Points）

1. ヴォイニッチ語（Voynichese）は**自然言語である可能性が最も高い**（無意味なデタラメ＝hoax/gibberish ではない、というのが本論文時点の立場）。
2. **単純換字式暗号でも多表式（polyalphabetic）暗号でもない**可能性が高い。
3. **現存する「解読できた」という主張はすべて明らかに問題がある**（どれも証明されていない）。
4. それでも、意味は読めなくても言語の性質について多くを語れる。統計的に見ると「ある程度の形態論を持つが、過度に複雑ではない」言語のパターンを示す。

### 手法上の立場

- 伝統的な暗号解読（Currier 1976, D'Imperio 1978）ではなく、**記述言語学者・類型論学者としての手法**を採る。
- 2つの比較テストを行う:（1）既知言語との比較、（2）既知言語を様々に暗号化したテキストとの比較。
- これにより特定言語への直接一致は期待しないが、形態論や暗号化手法に対する各指標の感度がわかり、言語族の「除外・候補化」ができる。
- 比較コーパスは歴史資料＋Wikipedia 由来のクリーニング済み言語データ（詳細は Lindemann & Bowern 2020, arXiv:2010.14697）。
- 翻字は EVA（Extensible Voynich Alphabet、高橋による機械可読転写）を採用。EVA は便宜的・ラテン語寄りの近似にすぎず、文字を過少分化している（例: `d` の2変種を同一視）、`ch` のように単一字を二重字にしている等の限界を著者自身が明記している。

### 前提として置いている事項

- 羊皮紙の放射性炭素年代から物理的な冊子は **1404–1438年**。本物の中世の品で、近代の贋作ではない（近代偽造説は、年代測定法が確立する前の時代に未来の検査をかいくぐる細工を仮定する不合理がある）。
- 中世の hoax 説も、製作コストと関与人数の大きさから「だますためだけ」には不合理として退ける。
- 写字生（hands）は **最低4人、おそらく5人**（Davis 2020 のパレオグラフィに依拠）。
- 「言語A（Voynich A）」と「言語B（Voynich B）」の2系統が存在（Currier 1976 以来）。Davis の筆跡と Currier の言語が同型対応し、写字生1が A、写字生2–5が B を書く。

## 具体例・根拠

### 文字レベル: 異常に低い条件付きエントロピー h2

- h2（2次条件付き文字エントロピー、直前の文字を所与とした次文字の予測しにくさ）。自然言語は概ね **3〜4**、一方 Voynichese は **約2** と著しく低く、文字の並びが異常に予測可能。
  - Voynich A の h2 ≈ **2.17**、Voynich B ≈ **2.01**（Bの低さは `qo-` 接頭辞・`-dy` 接尾辞の高頻度が主因）。
  - その2つの接辞を除去すると A=2.23, B=2.24 とほぼ一致する。
- Bennett (1976) は Voynichese のエントロピーがハワイ語などポリネシア諸語に近いと指摘したが、それは簡略正書法による効果だと Stallings (1998) が反論。
- 文字の分け方を変えたり、母音の畳み込みや脱母音化など妥当な操作をしても、自然言語並みまで h2 は上がらない。Voynich 並みの低さに達するのは「全母音を1文字に統合」「アルファベット前半/後半で再符号化」「単語内の文字をアルファベット順に並べ替え」といった音韻区別の系統的な潰し込みだけ。
- → エントロピーの低さは転写ミスや文字の誤分割の産物ではなく、**用いられた暗号化方式の手がかり**になりうる。

### 文字種・スクリプト

- 一般的なグリフは21〜22種＋同程度の希少字形。母音/子音判定（Sukhotin アルゴリズム）では全体で `a, o, e, h, i` の5母音が母音候補（うち a, o, i はラテン文字の母音に類似）。
- 段落初頭の約**85%**が gallows 文字（t, k, f, p）で始まる。これらは語そのものの一部ではなく段落の開始マーカーらしい（`tchor/chor`, `pol/ol`, `tchedy/chedy` のような最小対）。

### 単語レベル: 3フィールド構造（接頭辞・語幹・接尾辞）

- 接頭辞例: `qo-, o-, y-, ch-, sh-, d-`／語幹例: `p, t, k, f, e, ee, o, a`／接尾辞例: `-y, -dy, -l, -r, -m, -iin, -in`。
- 最頻語: Voynich A は `daiin`（4.5%）、Voynich B は `chedy`（2.1%）。上位10語の合計頻度は A=15.7%、B=14.5% で自然言語の範囲内。

### 単語分布: Zipf の法則に従う

- 両言語とも語頻度が Zipf 分布に従う（Landini 2001, Reddy & Knight 2011）。ただし著者は Reddy & Knight を引いて「Zipf 適合は言語性の**必要条件であって十分条件ではない**」と明確に留保している。

### 形態論的複雑さの推定: MATTR と上位10語比率

- MATTR（Moving-Average Type–Token Ratio、2,000語窓、Gheuens 2019）と上位10語比率から、Voynichese は **「中程度の形態論的複雑さ」** を持つと推定。
- 最も近いのは **ゲルマン語族・イラン語族**（次いでロマンス語）。逆に最も遠いのはトルコ語族・ドラヴィダ語族・カルトヴェリ語族（＝膠着的で形態が複雑な言語群）。
- 全単語反復率は A=0.84%、B=0.94%（コーパス平均0.63%、関連語族はもっと小さい）で、やや高めだが自然言語の範囲内。

### 語より上のレベル

- 行＝文に近い機能単位（Currier 1976）。語の位置（段落頭/行頭/行末/任意位置）によって字形が変わる「活字的（typographical）」現象が多く、句読点の代わりに字形変種で構造を作っている可能性。
- トピックモデリング（Reddy & Knight 2011, Montemurro et al. 2013, Amancio et al. 2013, Sterneck & Bowern 2020）で、近いページが物理的にも隣接し、挿絵の主題と本文が対応する等、自然言語の文書に整合する高次構造が見つかる。著者はこれを「gibberish では作れない構造」とし、無意味説を退ける主要根拠にしている。

## 既存「解読」主張への評価（すべて否定的）

著者は「現行の言語説はどれも証明されておらず、特に有望でもない」と総括。共通の方法論的欠陥として「ひらめき（aha）で解読」「確証バイアス」「証拠提示が極端に少ない」「語彙ばかりで形態論・統語論を無視」を挙げる。

- ラテン語/ロマンス語説（Cheshire 2018 の「Proto-Romance」、D'Imperio 1978、Gibbs 2017）: Gibbs のラテン語「翻訳」は2行のみ公開、文法的に誤りで一般化もせず「全く説得力がない」。
- ヘブライ語説（Hauer & Kondrak 2016、アナグラム＋換字を仮定）: 文法的に正しく意味の通る文を1つも作れていない。「証明されていない、より正確には説得力がない」。
- ナワトル語説（Janick & Tucker 2018）: 炭素年代から中米起源は時代的に不可能。言語的比較もナワトル語文法を無視した表層的なもので「論外（nonstarter）」。
- Stephen Bax の「未知言語」説（5語の暫定解読、2014）: 他説より方法は手堅い（ラベルやキー語からの推論）が、エントロピーの異常など奇妙な特徴を説明しておらず、前提（ページ最初の語＝ラベル）も f15v 等で破綻。Indo-European 系を示唆する程度。

## 批判・評価・現在の位置づけ（支持／否定／未決を明示）

### 本論文が確立したと言える点（広く受容）

- **暗号解読の前に言語学・情報理論の統計指標で「土俵を整える」**という方法論を主流誌で確立した点は高く評価され、以後の議論の共通基盤になっている。
- 「単純換字でも多表式でもない」「現行の全解読主張は不成立」という整理自体は、専門家コミュニティでおおむね共有されている（＝**支持される到達点**）。

### 否定・論争となっている点

- **批判書評**: Torsten Timm & Andreas Schinner, "Review of *The linguistics of the Voynich manuscript* by Claire Bowern and Luke Lindemann," *Cryptologia* 45(5): 434–438 (2021)。本論文に「重大な欠陥がある」と批判。Timm & Schinner は別論文（Cryptologia 2020, "A possible generating algorithm…"）で、直前のテキストから語を写して少し変える「自己引用（self-citation/auto-copying）」型の生成アルゴリズムで Voynichese の統計的特徴の多くが再現できると主張しており、本論文がこの「人為的生成だが非ランダム」という可能性を十分に扱っていない、と問題視している。
- **Rugg & Taylor (2016)** の Cardan グリル（grille）法でも大規模な特徴の多くが再現でき、無意味説が完全には排除できないとの指摘も残る。

### 最重要: 著者自身による立場の相対化（未決へ）

- **Daniel E. Gaskell & Claire L. Bowern, "Gibberish after all? Voynichese is statistically similar to human-produced samples of meaningless text," International Conference on the Voynich Manuscript 2022（マルタ大学）, CEUR-WS Vol-3313, paper 4。**
  - 共著者は本論文と同じ Bowern。**42人のボランティアに「それっぽい無意味文（gibberish）」を書かせ**、Voynich 各転写・大規模言語コーパスと統計比較した。
  - 結論: 直感的な gibberish は**有意に非ランダム**で、Zipf 則を含むほぼ全指標で、サンプル次第で自然言語にも Voynichese にも化ける。gibberish は概して総情報量が低く、語・文字の反復（三連反復含む）が多く、行内の字配置・節内の語配置の偏りが大きく、語長に正の自己相関があり、Zipf 適合が弱め——これらの多くは Voynichese にも観察される。
  - 機械学習分類器は**多くの Voynich 転写を「有意味テキストより gibberish に近い」と判定**した。
  - → 著者らは「VMS の低次構造が無意味であるには非ランダムすぎる、という論法は反駁される」と結論。ただしサンプルが短く、ページ・帖（quire）レベルの**高次構造まで gibberish で作れるかは未検証**と留保。
- つまり 2021年論文の「自然言語であって hoax ではない」という比較的強い結論は、**2022年に著者自身が「hoax/glossolalia 説も統計的には十分ありうる」と大きく後退・相対化**している。Bowern 本人サイトも「2022年論文で、Voynich 語は人が作った無意味テキストと統計的に類似と報告」と記している。

### 総合評価

- **支持される到達点**: 統計言語学的方法論の確立、単純換字・多表式の否定、既存解読主張の全面的否定。
- **未決（論争中）**: 「自然言語の暗号化」か「人為的だが非ランダムな無意味テキスト（自動筆記・グロソラリア）」か。2021年は前者に傾いたが、批判（Timm & Schinner）と著者自身の2022年研究により、**現在は未決**が正確な評価。
- 解読そのものは依然として誰も達成しておらず、本論文も解読は提示していない。

## ヴォイニッチ解読への含意

1. **解読主張の評価基準を引き上げた**: 語彙の当てはめだけでなく、エントロピー・形態論・統語・高次構造まで説明できねば説得力なし、という反証可能なハードルを設定。
2. **探索範囲の絞り込み**: 単純換字・多表式暗号は除外的。求めるべきは「文字を1対1で保存しない（structure-preserving でない）が、規則的な正書法で語を符号化し、かつ書記系に予測可能性（低エントロピー）を生む」種類の暗号・符号化。これが今後の暗号探索の方向性。
3. **言語族の優先順位**: もし自然言語なら、形態論的複雑さは中程度で、ゲルマン語族・イラン語族が統計的に最も近い候補（あくまで除外/候補化のレベル）。
4. **転写そのものが律速**: EVA の限界が大きく、書記系の正確な理解を伴う転写の改善が最優先課題（Future Issues）。写字生間の言語的変異の解明も次の有望領域。
5. **「非ランダム＝有意味」の前提を捨てる必要**: 2022年の後続研究を踏まえると、解読を試みる側は「無意味でも非ランダムなテキストはありうる」を前提に、低次統計だけで言語性を主張しないことが求められる。

## 出典（URL・書誌）

取得日はいずれも 2026-06-25。

- 原典（一次資料・全文精読）: Bowern, C. L., & Lindemann, L. (2021). The Linguistics of the Voynich Manuscript. *Annual Review of Linguistics*, 7, 285–308. DOI: 10.1146/annurev-linguistics-011619-030613
  - 出版社ページ: https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613
  - 全文PDF（Yale 配布）: https://alumniacademy.yale.edu/sites/default/files/2021-07/The%20Linguistics%20of%20the%20Voynich%20Manuscript.pdf
- 著者本人のヴォイニッチ研究ページ（Claire Bowern, Yale）: https://campuspress.yale.edu/clairebowern/voynich/
- 関連の方法論論文: Lindemann, L., & Bowern, C. (2020/2021). Character Entropy in Modern and Historical Texts: Comparison Metrics for an Undeciphered Manuscript. arXiv:2010.14697. https://arxiv.org/abs/2010.14697
- 批判書評: Timm, T., & Schinner, A. (2021). Review of *The linguistics of the Voynich manuscript* by Claire Bowern and Luke Lindemann. *Cryptologia*, 45(5), 434–438. DOI: 10.1080/01611194.2021.1911875
  - 概要参照: https://www.researchgate.net/publication/351433471
- 著者自身による後続研究（立場の相対化・一次資料として参照）: Gaskell, D. E., & Bowern, C. L. (2022). Gibberish after all? Voynichese is statistically similar to human-produced samples of meaningless text. International Conference on the Voynich Manuscript 2022, University of Malta. CEUR-WS Vol-3313, paper 4. https://ceur-ws.org/Vol-3313/paper4.pdf
- 整理・補助（二次資料）: Wikipedia「Voynich manuscript」 https://en.wikipedia.org/wiki/Voynich_manuscript
- 手稿の基礎情報・転写・書簡など: René Zandbergen の voynich.nu（http://www.voynich.nu/ ）— 本論文が一次参照として多数引用。

### 未確認・留意事項

- Timm & Schinner 2021 の書評本文（4ページ）はペイウォール越しで全文未読。批判の骨子は Gaskell & Bowern 2022 の引用、ResearchGate 概要、Wikipedia の整理から再構成しており、**個々の文言の逐語的正確性は未確認**。
- 図表中の正確な数値（図4・図8・図9 のプロット値）は本文記載の数値のみ転記し、グラフ上の細部は読み取っていない。
