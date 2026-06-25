# 条件付きエントロピー研究 (Bennett ほか)

焦点: 低い h2（2次条件付き文字エントロピー）と「文字の予測可能性」の研究。
ヴォイニッチ語（Voynichese）の文字は、直前の文字が分かるとほぼ次が読めてしまうほど予測可能で、この性質は自然言語としては異常に低い値を示す。

## 提唱者・著者 / 発表年 / 媒体

この項目は単一論文ではなく、半世紀にわたる複数研究者の系譜である。中心人物は William Ralph Bennett Jr.（条件付きエントロピーでこの異常性を最初に指摘）、その後 Stallings、Stolfi、Landini が精密化し、Bowern & Lindemann が現代的な大規模比較で再確認した。

- **William Ralph Bennett Jr.（ウィリアム・ラルフ・ベネット・ジュニア, 1930–2008）**
  - イェール大学の物理学者（レーザー物理の先駆者。ヘリウムネオンレーザーの共同発明者として著名）。
  - 著書 **"Scientific and Engineering Problem-Solving with the Computer"**（Englewood Cliffs, NJ: Prentice-Hall, **1976年**）の中で、計算機による情報理論・暗号の例題としてヴォイニッチ手稿のテキストを取り上げ、その条件付き文字エントロピーが異常に低いことを指摘した。これがこの研究系譜の起点。
- **Dennis Stallings（デニス・スタリングス）**
  - "Understanding the Second-Order Entropies of Voynich Text"（1998年5月11日, Ixoloxi.com で公開された Web 論考）。Bennett の議論を再検証・修正した二次研究。
- **Jorge Stolfi（ホルヘ・ストルフィ）**
  - ブラジル・カンピーナス州立大学（UNICAMP）の計算機科学者。"A grammar for Voynichese words"（2000年, Web）などで、低エントロピーを生む単語の内部構造（prefix–midfix–suffix の層状文法／"crust-mantle-core" モデル）を定式化。ローカルエントロピー可視化なども試みた。
- **Gabriel Landini（ガブリエル・ランディーニ）**
  - "Evidence of linguistic structure in the Voynich manuscript using spectral analysis"（Cryptologia, 2001）。スペクトル解析で言語的構造を示した文脈で、文字統計の特異性に関与。
- **Claire L. Bowern & Luke Lindemann（クレア・バウアーン & ルーク・リンデマン）**
  - イェール大学の言語学者。レビュー論文 **"The Linguistics of the Voynich Manuscript"**, *Annual Review of Linguistics*, **2021**, vol. 7, pp. 285–308（DOI: 10.1146/annurev-linguistics-011619-030613）。および基礎データ論文 Lindemann & Bowern, "Character entropy in modern and historical texts: comparison metrics for an undeciphered manuscript"（2020）。Bennett 以来の主張を 250 言語の大規模サンプルで定量的に再確認した、現時点で最も信頼できる一次資料。

## 主張・手法の要約

中心的主張は「ヴォイニッチ語の **2次条件付き文字エントロピー（h2）が、既知のほぼ全ての自然言語より顕著に低い** ＝ 直前の1文字が分かると次の文字がほぼ決まってしまうほど文字列が予測可能である」というもの。

手法の核（条件付き文字エントロピー h2）:
- **エントロピー（情報量）** = テキスト1文字あたりの平均的な「予測不能さ（情報量）」をビット（シャノン）で測る指標。Shannon (1949) に由来。
- **1次エントロピー h1** = 各文字の単純な出現頻度から計算する、直前文脈を無視した1文字あたりの不確実性。
- **2次条件付きエントロピー h2** = 直前の1文字が与えられたときの、次の文字の不確実性（条件付きエントロピー H(X|Y)）。Bowern & Lindemann が示す式:
  `H(X|Y) = Σ_{i,j} P(x_i, y_j) · log2( P(y_j) / P(x_i, y_j) )`
  - 直感例: 英語では q の後はほぼ必ず u が来るので、bigram "qu" の条件付き確率は約1（＝予測可能＝エントロピー寄与が小さい）。ヴォイニッチ語はこの「予測可能なペア」が言語全体を支配している。
- **比較ベンチマーク**: Bennett は4つの近代ヨーロッパ言語と比較。Bowern & Lindemann は250言語（ラテン・キリル・ギリシャ・ゴート・グルジア文字＝アルファベット、ヘブライ・アラビア・シリア＝アブジャド等）と比較し、文字集合サイズ vs h2 の散布図で位置づけた。
- **代替仮説の検証（Bowern & Lindemann）**: 速記略号・母音脱落（devoweling）・文字分割の変え方（q と o を別字とみなす等）などの「ありうる操作」でヴォイニッチ語の低 h2 を再現できるかを系統的に試した。

## 根拠と具体例

- **Bennett (1976) の中核所見**: ヴォイニッチ語の条件付きエントロピーは4近代ヨーロッパ言語より「はるかに小さい」。すなわち単語内の文字列が異常に予測可能で、特定の文字は語頭・語末のみ、あるいは特定の文字の後にのみ現れる。Bennett はこの値を **ハワイ語など小さな音素目録・限られた音節構造をもつポリネシア系言語** に匹敵すると指摘した（＝低 h2 を示す数少ない自然言語）。
- **具体的な数値（出典別）**:
  - **voynich.nu（René Zandbergen, Stolfi のデータに基づく4種転写の平均）**
    - 1次エントロピー h1: ヴォイニッチMS ≈ **3.829 ± 0.044**。比較: ラテン語(Mattioli) 4.036 / ラテン語(Plinius) 3.998 / イタリア語(Dante) 4.014 / ドイツ語(Tristan) 4.022。差は約0.19でヴォイニッチが一貫して低い。
    - 2次の上乗せ分（条件付き、h2−h1 に相当）: ヴォイニッチMS ≈ **1.84〜2.12**。比較: ラテン語(Mattioli) 3.234 / ラテン語(Plinius) 3.266 / イタリア語 3.126 / ドイツ語 3.039。差は「劇的（spectacular）」と評される。
    - 近い値の自然言語: ハワイ語 ≈ 2.544（Bennett 指摘）、タガログ語 ≈ 2.372、ミン方言(中国語) ≈ 2.390、スコットランド・ゲール語 ≈ 2.642。
  - **Bennett の3次までの値（voynich.nu/a2_char に引用）**: 通常言語 h1=3.91–4.14 / h2=3.01–3.37 / h3=2.12–2.62 に対し、ヴォイニッチ ≈ h1=3.66 / h2=2.22 / h3=1.86。
  - **Bowern & Lindemann (2021) の h2 値（EVA転写ベース、最も新しい一次値）**: ヴォイニッチA **h2 ≈ 2.17**、ヴォイニッチB **h2 ≈ 2.01**。自然言語は概ね h2 = 3〜4。A と B の差は主に接辞 `qo-`（語頭）と `-dy`（語末）の頻度差に由来し、この2接辞を両者から削除すると h2 はほぼ一致する（A=2.23 / B=2.24）。
- **文字の位置制約（低 h2 の正体）**: ある文字は語頭にのみ（例: EVA `q`）、ある文字は語末にのみ（例: EVA `m`, `g`, `r`, `n`）現れる。さらに母音的字と子音的字の組み合わせが極端に限定される。Stolfi の文法はこれを「単語＝接頭部＋中核部＋接尾部」の層構造としてモデル化し、組合せが少数に固定されることで予測可能性が生じると説明する。
- **置換暗号では説明できない（Bowern & Lindemann の重要結論）**: 速記略号・母音脱落・文字分割の変更などの「ありうる操作」では h2 をヴォイニッチ水準まで下げられない。唯一それを実現するのは「音素的区別の系統的な潰し込み（例: 全母音を1文字に統合、文字をアルファベット前半/後半でコード化、単語内の文字をアルファベット順に並べ替える）」など、極端な変換だけだった。原文要旨: *"the very low conditional entropy values are not simply a result of misparsing Voynich characters"* / *"Voynichese has much lower conditional entropy than other texts and languages to which it has been compared. Its entropy ... may provide a clue to the type of encipherment used."*
- **略号でも説明できない**: 中世写字生が使った一般的な略号は、むしろ条件付きエントロピーをわずかに「上げる」（例: 略号入りラテン語 Secreta Secretorum 3.4 vs 平文 3.2）。

## 批判・反証・現在の学術的評価（評価: 観測事実は確立／解釈は未決）

「ヴォイニッチ語の h2 が異常に低い＝文字が異常に予測可能」という**観測事実そのものは、半世紀の独立研究で繰り返し再現されており、学術的にほぼ確立している**。論争は「その異常性が何を意味するか（暗号か・人工言語か・偽書か・転写の人為か）」という解釈段階にある。

- **Stallings (1998) による Bennett への技術的修正（最重要）**: Bennett が比較対象に使ったハワイ語テキストは、母音の長短や声門閉鎖音（ʻokina）を区別しない簡略正書法だった。これらを潰すと当然エントロピーは下がるため、「ヴォイニッチ語 ≈ ハワイ語」という対応はやや誇張されている可能性がある。また Stallings は次数間エントロピーを Bennett の「比」ではなく「差」で扱うべきと提案。→ ハワイ語との具体的同一視は割り引いて評価すべき、というのが現在の通説。
- **転写・文字分割への依存性**: 条件付きエントロピー値は「どこで1文字を区切るか（EVA か Currier か、`qo` を1字とみなすか）」に依存する。例えば語末頻出列 `-iin` は EVA では3文字、Currier では1文字。Bowern & Lindemann は分割を変えても h2 は下がりうるがヴォイニッチ水準には達しないと示し、「転写の人為だけでは説明不能」と結論。ただし「正しい転写単位が未確定」という不確実性自体は残る（**未確定**）。
- **偽書（ホークス）説との関係**: 低エントロピー・高い反復性（Stolfi が指摘）は「無意味テキスト生成（Cardan グリル様の準ランダム法、Rugg 2004; Schinner 2007; Timm & Schinner 2019）」でも再現可能、との反論がある。すなわち低 h2 単独では「本物の言語/暗号」を証明しない。一方 Bowern & Lindemann は、文字レベルは異常だが単語・行レベルは自然言語の範囲内であり、より高次の構造は人為的に作るのは非常に困難だとして、自然言語の暗号化説を支持寄りに評価する。
- **総合評価**:
  - 観測事実（低 h2 / 文字の予測可能性）= **支持・確立**。
  - 「ハワイ語/ポリネシア語と同類の自然言語」という Bennett の示唆 = **否定寄り（正書法の人為が混入）／未決**。
  - 「低 h2 が指し示す暗号化の種類」= **未決**（Bowern & Lindemann も「手がかりにはなるが特定はできていない」とする）。

## ヴォイニッチ解読への含意（この研究が解読の土台にどう効くか）

- **解読仮説に課す最重要の「フィルター条件」になる**: どんな解読案（単純置換暗号・既知自然言語の直読・人工言語）も、まず「なぜ h2 がここまで低く、文字が位置で強く制約されるのか」を説明できなければならない。Bowern & Lindemann は、文字が1対1でない（構造非保存的）暗号・予測可能性を生み出す書記体系に今後の研究を絞るべきだと提言する。単純な1対1置換暗号説は、これだけで強く否定される。
- **「読み下しそのまま（face value）」アプローチの限界を示す**: Bax らの部分解読は文字を額面通り読むが、低エントロピーという特徴を説明しない、と Bowern & Lindemann に批判される。解読は文字記号と背後の単語構造を切り分ける必要がある。
- **単語内部構造（形態論）研究への橋渡し**: 低 h2 の正体が「接辞 `qo-`/`-dy` と層状の単語テンプレート」にあると分かったことで、Stolfi の文法・Currier の A/B 言語・Reddy & Knight (2011) のフィールド分割など、単語形態論の研究と直結する。解読は「文字の暗号解読」ではなく「単語生成規則の解明」に近い問題だと位置づけられる。
- **偽書説の反証材料にはならない（が決定打でもない）**: 低エントロピーは「本物のメッセージ」を保証しない。準ランダム生成でも再現可能なため、解読の土台としては「自然言語/暗号の証拠」ではなく「解の制約条件」として使うのが妥当。

## 出典（取得日: 2026-06-25）

- William R. Bennett Jr., *Scientific and Engineering Problem-Solving with the Computer*, Prentice-Hall, 1976（条件付きエントロピーによる最初の指摘）。書誌・全文: https://archive.org/details/scientificandeng0000benn ／ https://books.google.com/books/about/Scientific_and_Engineering_Problem_solvi.html?id=ccpWAAAAMAAJ
- Claire L. Bowern & Luke Lindemann, "The Linguistics of the Voynich Manuscript", *Annual Review of Linguistics* 7 (2021): 285–308. 公開PDF: https://alumniacademy.yale.edu/sites/default/files/2021-07/The%20Linguistics%20of%20the%20Voynich%20Manuscript.pdf ／ https://www.info-quest.org/documents/PDF/Bowern-2021-The-linguistics-of-the-voynich-manu.pdf ／ 抄録: https://www.annualreviews.org/content/journals/10.1146/annurev-linguistics-011619-030613
- Luke Lindemann & Claire Bowern, "Character Entropy in Modern and Historical Texts: Comparison Metrics for an Undeciphered Manuscript", 2020. PDF: https://alumniacademy.yale.edu/sites/default/files/2021-07/Character%20Entropy%20in%20Modern%20and%20Historical%20Texts%20Comparison%20Metrics%20for%20an%20Undeciphered%20Manuscript.pdf
- Dennis Stallings, "Understanding the Second-Order Entropies of Voynich Text", Ixoloxi.com, 1998-05-11: http://ixoloxi.com/voynich/mbpaper.htm （Bennett のハワイ語比較への修正）
- Jorge Stolfi, "A grammar for Voynichese words", 2000: https://www.ic.unicamp.br/~stolfi/EXPORT/projects/voynich/ ／ ローカルエントロピー可視化: http://www.ic.unicamp.br/~stolfi/voynich/98-07-09-local-entropy/
- Gabriel Landini, "Evidence of linguistic structure in the Voynich manuscript using spectral analysis", *Cryptologia* 25(4), 2001.
- René Zandbergen, voynich.nu — "What we learn from entropy": https://www.voynich.nu/extra/sol_ent.html ／ "Character statistics": http://www.voynich.nu/a2_char.html ／ "From bigram entropy to word entropy": http://www.voynich.nu/extra/wordent.html （Bennett の4言語比較表・具体的数値）
- Wikipedia, "Voynich manuscript"（Statistical patterns 節, h2≈2 vs 自然言語 3–4 の記述）: https://en.wikipedia.org/wiki/Voynich_manuscript
- 補助・二次解説: "Entropy Hunting"（The Voynich Temple, Koen Gheuens）: https://herculeaf.wordpress.com/2019/09/22/entropy-hunting/ ／ "Entropy of the Voynich text"（Computational Attacks blog）: https://voynichattacks.wordpress.com/2015/05/26/entropy-of-the-voynich-text/

## 未確認・留意点

- Bennett 原典（1976）の該当章・節番号やハワイ語比較の生数値そのものは、原書本文を直接確認できておらず、二次引用（Bowern & Lindemann, voynich.nu, Stallings）に依拠している。**原書の該当ページ数値は未確認**。
- voynich.nu の数値（h1≈3.83 等）と Bowern & Lindemann の数値（A=2.17/B=2.01 等）は、転写法（EVA か否か）・対象範囲・h2 の定義（絶対値か h2−h1 の上乗せ分か）が異なるため**直接の数値比較は不可**。本文では出典ごとに併記した。
- 「ヴォイニッチ語が低 h2 を示す」観測事実は確立だが、「Hawaiian/Polynesian と同類」というラベルは正書法の人為で割り引く必要がある（Stallings）。
