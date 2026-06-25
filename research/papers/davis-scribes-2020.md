# Lisa Fagin Davis: 5人の筆写者 (2020)

ヴォイニッチ手稿（VMS, Beinecke MS 408）の文字（Voynichese）を、暗号解読や統計言語学ではなく**古文書学（パレオグラフィ＝筆跡・書字の学）**の正攻法で分析し、「この写本は何種類の字（グリフ）で書かれ、何人の手（筆写者）によるものか」という最も基礎的な問いに答えた研究。デジタル古文書学ツール Archetype を用い、**5人の筆写者（Scribe 1〜5）**を識別し、Prescott Currier が1970年代に提唱した「言語A/B（方言A/B）」との対応関係を更新・拡張した。professional に訓練された中世写本古文書学者が VMS の筆跡を体系的に再検討した、Currier 以来初めての本格的研究という位置づけ。

## 提唱者・著者 / 発表年 / 媒体

- 著者: **Lisa Fagin Davis（リサ・フェイギン・デイヴィス）**
  - アメリカの中世学者・写本学者（codicologist）・古文書学者（paleographer）
  - **Medieval Academy of America（アメリカ中世学会）事務局長（executive director）**
  - 1993年 Yale 大学にて中世学の博士号（PhD in Medieval Studies）取得
  - 個人ブログ「Manuscript Road Trip」を主宰
- 発表年: **2020年（Spring 2020）**。なお予備的結果は **2019年の International Congress on Medieval Studies（Kalamazoo, Michigan）**で口頭発表されている。
- 媒体: 学術誌 **Manuscript Studies: A Journal of the Schoenberg Institute for Manuscript Studies, Vol. 5, No. 1 (Spring 2020), Article 6**, pp. 164–180. University of Pennsylvania Press 刊。ISSN 2381-5329。掲載区分は研究論文（Articles）ではなく「Annotations（注解）」枠。オープンアクセス（UPenn ScholarlyCommons）。
- 論文タイトル: **"How Many Glyphs and How Many Scribes? Digital Paleography and the Voynich Manuscript"**（「いくつのグリフと、何人の筆写者か？ デジタル古文書学とヴォイニッチ手稿」）
- 位置づけ: 著者自身が本文中で繰り返し「preliminary results（予備的結果）」「ongoing study（進行中の研究）」と明記する、暫定報告の性格を持つ。「訓練を受けた古文書学者が筆跡・方言・冊子構造の関係を見直すべき」という Currier 本人および VMS 第一人者 René Zandbergen の呼びかけに応える形で着手された。

## 主張・手法の要約

中心的な主張は2点。

1. **VMS は5人の筆写者（5つの手）によって書かれた。** Currier が確実に識別していた Scribe 1・Scribe 2 に加え、新たに Scribe 3・Scribe 4・Scribe 5 を識別した。Currier は植物（botanical）セクション以外の筆跡識別を「中途半端（incomplete, halfhearted）」にしか行っておらず、その後40年以上、訓練を受けた古文書学者が再検討していなかった。Davis は手稿全体（116葉）について筆写者を割り当てた。
2. **5人は協働（collaboration）していた。** 各筆写者の担当が「ページ」「冊子（quire）」単位ではなく「**二つ折り紙葉（bifolium）単位**」で混在している箇所があり、複数の筆写者が同一の制作プロジェクトに同時並行で関与した「実践共同体（community of practice）」だったことを示す。単独の狂人や近代の贋作者の作ではない、という結論につながる。

手法（デジタル古文書学）:
- **Archetype（旧 DigiPal）** ――画像注釈（annotation）＋カスタマイズ可能なデータモデル＋検索エンジンを統合したオンライン・デジタル古文書学ツール。本プロジェクトは "VoynichPal" と名付けられ、著者の PC 上の Docker イメージとして運用（オンライン非公開）。
- 補助ツールとして **VisColl**（冊子構造＝collation の可視化）、**Mirador**（共有キャンバス型画像ビューア）を併用。
- グリフは機械可読でないため、転写スキームのうち **v101**（EVA より字種が多く、bench-gallows などを独立グリフとして扱う）を採用してタグ付け。EVA は要素合成型でタグに不向きとして退けた。
- 古文書学の3技能（(1)書体史による年代・出自推定＝attribution、(2)字を読み略号を展開する＝literacy、(3)字形・書字特徴の記述による筆跡の分類・識別＝description）のうち、VMS では (1)(2) が不可能（唯一例で先行モデルなし・未解読）なため、**(3) description（記述）に特化**。各グリフの **ductus（運筆の順序・方向）** を分析し、筆写者ごとの固有特徴を抽出する、ラテン語・俗語古文書学と同じ方法論を VMS の独自グリフに適用した。

## 根拠と具体例

- **グリフ数の推定**: 最頻グリフは約30種（v101 で頻度を数えた最頻34字を提示、出現頻度15%〜0.1%。英語の e≒12%・z≒0.07% と似た頻度レンジ）。さらに15〜20の極めて稀な記号があり、これらを別字とみなすか・異体字か・数字か・略号かは未確定。bench-gallows グリフ（ch 系の「bench」と gallows 字の合成）を EVA は二重字（bigraph）、v101 は独立グリフと扱うため、字種数は転写系で変わる、と問題を整理（断定はしない）。
- **筆跡識別の具体的着目点**: まず **v101 で "h" と呼ばれる single-loop gallows グリフ**（単環ゴシック「足台」字）一字に注釈を集中。faceted search で未知の手と既知サンプル（Scribe 1/2）を比較し、Lightbox 上で字形特徴ごとに分類した。判別の問いは例えば「両縦画の下端に foot（足）があるか」「縦画は真っ直ぐか斜めか」「1画か2画か」「crossbar（横棒）は弓なりか水平か」「loop（環）は大小・円形か楕円か」。
- **5筆写者の字形特徴（[h] と語末 [m]/[n] による弁別）**:
  - **Scribe 1**: [h] は第1縦画上端で運筆方向が変わる鋭角、弓なりの横棒、円い環、第2縦画基部にごく僅かな足。語末 [m]/[n] は最後から2本目の minim まで届く後ろ向きの装飾。書字は端正（neat）・字間広め・行は水平。＝**方言A**。
  - **Scribe 2**: Scribe 1 より窮屈（cramped）でやや傾く。水平で真っ直ぐな横棒、楕円の環、上向きの最終 tick。語末 [m]/[n] の後ろ画は短く最終 minim を僅かに越える程度。行は狭く右上がり。＝**方言B**。
  - **Scribe 3**: [h] は Scribe 1 に似るがやや小ぶり。[m]/[n] の最終画が自身に巻き戻り最終 minim 上端にほぼ触れる。
  - **Scribe 4**: [h] は横棒が垂直（perpendicular crossbar）、環が特大、最終の足が顕著。[m]/[n] の最終画は背が高く曲率は僅か。
  - **Scribe 5**: [h] は背が高く細い、縦画上端から始まる弓なり横棒、第2縦画基部に微小な tick。[m] は低く長い finial が最後から2本目の minim 上で終わる。
- **筆写者・セクション・冊子の対応（本文 Table 1 より要約）**:
  - 植物（Botanical）Quire 1–3 = 全て Scribe 1。
  - 植物 Quire 4–7 = Scribe 1 と 2 が **bifolium 単位で混在して協働**（例: Quire 4 の最外二折 fols.25/32 は全て Scribe 1、次の二折 fols.26/31 は全て Scribe 2）。さらに **Quire 6 の1二折（fols.41/48）は Scribe 5**（Currier が Scribe 2 と誤認、従来通説を覆す新発見）。
  - Quire 8 = Scribe 1（fol.57v）と Scribe 5（57r, 66r, 66v）が1二折を分担、別二折（58/65）は Scribe 3。
  - 天文・黄道帯（Zodiac/Astronomy）Quire 9–12 = Scribe 4。
  - 水浴（Balneology）Quire 13 = Scribe 2。
  - 「Rose」折込（Quire 14）= 片面6パネルが Scribe 2、反対面の9区画 Rose が（断定でなく）Scribe 4。
  - Quire 15 = Scribe 1、Quire 16 = Scribe 1 と Scribe 3、レシピ Quire 17 = Scribe 1。
  - 星印段落（Starred paragraphs）Quire 18 = Scribe 3（ただし fol.115r の最初の12行のみ Scribe 2）。
- **Currier 言語との対応**: 「Scribe 1 = 方言A、Scribe 2 = 方言B」は Currier の判定を踏襲。**新規の Scribe 3・4・5 も、Currier の方言判定テストに照らすといずれも方言B**。つまり方言Aは Scribe 1 のみ、方言Bは Scribe 2・3・4・5 が共有する。Davis はこの5筆写者分類を言語学者に渡し、5人を別個に分析して更なるパターンを探るよう提案している（その結果は本論文時点では未公表）。
- **「協働＝同時代」の根拠**: 担当が bifolium 単位で混在する（順番が入れ替わっても成立する）こと、Rose 折込が表裏で別筆写者、fol.115r が行途中で Scribe 2 → 3 に交替、という3様の協働形態が観察される。これらの協働は炭素14年代（羊皮紙1404–1438、インク・顔料も中世のレシピと整合）と合わせ、近代贋作説を否定し、同時代の複数人による共同制作だったことを支持する。
- **Scribe 2 主導説**: 上記3つの協働形態すべてに Scribe 2 が関与することから、「Scribe 2 が何らかの形でプロジェクトを統括していた（in charge）のかもしれない」と推測（あくまで suggestion）。

## 批判・反証・現在の学術的評価（おおむね支持・基盤として定着／細部は議論継続中）

- **総合評価: 支持（accepted）寄り。** 「VMS は複数（5人前後）の筆写者の協働による15世紀の本物の写本」という像は、放射性炭素年代（1404–1438）と整合し、近代贋作説・単独著者説を退ける有力な基盤として広く参照されている。VMS の一次情報サイト voynich.nu（René Zandbergen）も、Davis が「全ページについて筆写者を割り当てた点」「認定された専門家による明確で正当化された基準を提示した点」で Currier より進歩したと肯定的に評価している。
- **訓練を受けた古文書学者による初の体系的再検討**という方法論上の意義が大きい。長く統計・暗号アプローチに偏っていた VMS 研究に、写本実物そのものの物理・古文書学的証拠を持ち込んだ。
- **批判・留保点**:
  - **「予備的」という性格**: 著者自身が preliminary・ongoing と明記。単一グリフ（[h]）の ductus を主たる弁別基準にしており、サンプルが少ない／極稀な字が多い葉（例: fol.57v）では判定困難と自認。Scribe 4 帰属の一部（Rose の9区画面）も「断定でない（apparently, but not definitely）」と留保。
  - **筆写者の人数は研究者間で揺れる**: Currier 自身は Hand 1・2 に加え Hand 3・4・5・X・Y まで暫定的に挙げていた箇所があり、「5人」という数字も確定値ではなく、転写系・基準の取り方で変わりうる。
  - **Scribe 2 主導説への反論（Nick Pelling / Cipher Mysteries）**: Pelling は、Scribe 2 にはむしろ "adeeody→odeeody"・"oechedy→orchedy" のような書写ミス（scribal slips）が多く、テキストを十分理解せずに写していた可能性が高いと指摘。Scribe 3・5 の方が誤りが少なく明瞭である、として「Scribe 2 = 著者・統括者」説に否定的（Scribe 2 は『ただの写字生』で、内容を理解していなかったがゆえに写し崩れが多い、と解釈）。また Voynichese を一枚岩で統計処理せず Q13・Q20 等セクション別に扱うべきとも主張。これは Davis の「協働の事実」自体を否定するものではなく、その解釈（誰が主導か）への異論。
  - **後続の独立検証（Robert H. Edwards）**: Davis の5筆写者分類を前提に各筆写者の字形頻度の相関を計算し、「Scribe 1 と Scribe 4 が共通の言語/方言、Scribe 2・3・5 が別の共通方言」という、Davis の「Scribe 1 のみ方言A・他4人は方言B」とはやや異なる内部構造を提示。Davis の枠組みを支持しつつ「方言」概念をさらに精密化すべきとした（＝大枠は採用、細部は修正提案）。
- 総じて、**「5筆写者・bifolium 単位の協働・5人中4人が方言B」という骨格は VMS 研究の前提として定着しつつあるが、(a) 厳密な人数、(b) 各筆写者と方言の細かな対応、(c) Scribe 2 主導説、の3点は依然として議論継続中（未決）**と整理できる。

## ヴォイニッチ解読への含意（この研究が解読の土台にどう効くか）

- **「テキストの単位」を再定義する**: もし VMS が5人の協働で、しかも担当が bifolium 単位で混在するなら、統計言語学・NLP 解析は手稿全体や「言語A/B」だけを単位にするのでは粗く、**筆写者別・bifolium 別に分けて分析すべき**ことになる。Reddy & Knight らの「VMS B 言語に絞った解析」をさらに「Scribe 2 の B」「Scribe 3 の B」…と細分する道を開く。Davis 自身、5人を別個に解析するよう言語学者に提案している。
- **「方言A/B」は筆写者差か、言語差か、写本系統差かを切り分ける鍵**: 方言Bを4人が共有し方言Aは1人のみという非対称は、A/B の差が「別言語」ではなく「同一テキスト集団内の写本系統・地域・時期・個人差」由来である可能性を示唆し、Currier 言語の正体（本物の言語か、暗号の鍵切替か、写字癖か）を検討する材料になる。
- **解読の制約条件（境界条件）を確定する**: 著者は結論で「いかなる解読案も、年代・少なくとも2方言の使用・来歴・冊子構造、そして**筆写者数と協働の性質**という確定事実を踏まえねばならない」と述べる。すなわち本研究は、解読そのものではなく、**解読仮説が満たすべき外的制約（誰が・いつ・どう書いたか）を物理証拠で固める土台**を提供する。
- 逆に、テキストの意味解読には直接踏み込まない（Davis は古文書学者であり、内容の読解は範囲外）。「読めるようにする」研究ではなく、「読む前に確定しておくべき事実関係（制作実態）」を整える研究と位置づけられる。

## 出典（取得日: 2026-06-25）

- 一次資料（論文本文・オープンアクセス PDF, UPenn ScholarlyCommons / Internet Archive 経由で全文取得）: Lisa Fagin Davis, "How Many Glyphs and How Many Scribes? Digital Paleography and the Voynich Manuscript," *Manuscript Studies*, Vol. 5, Iss. 1, Art. 6 (Spring 2020), pp. 164–180. https://repository.upenn.edu/mss_sims/vol5/iss1/6
- 論文 PDF（Internet Archive）: https://archive.org/details/digital-paleography-and-the-voynich-manuscript
- Project MUSE（同論文の書誌・抄録）: https://muse.jhu.edu/article/754633
- 著者プロフィール（英語版 Wikipedia）: https://en.wikipedia.org/wiki/Lisa_Fagin_Davis
- 著者ブログ Manuscript Road Trip（筆写者解説・Scribe 1/2 の特徴記述）: https://manuscriptroadtrip.wordpress.com/tag/voynich-manuscript/
- Yale University Library 解説記事（5筆写者・community of practice）: https://library.yale.edu/news/alumna-joins-long-search-unlock-enigmatic-15th-century-manuscript
- Beinecke Rare Book & Manuscript Library（著者と VMS）: https://beinecke.library.yale.edu/article/lisa-fagin-davis-examines-voynich-manuscript
- voynich.nu（René Zandbergen, Currier の手・Davis の拡張の評価）: https://www.voynich.nu/writing.html
- 批判（Scribe 2 主導説への反論）: Nick Pelling, "What mistakes did Scribe 2 never make?," Cipher Mysteries (2021-06-19). https://ciphermysteries.com/2021/06/19/what-mistakes-did-scribe-2-never-make
- 独立検証・修正提案: Robert H. Edwards, "Voynich Reconsidered: scribes and languages," Medium. https://medium.com/@robert.edwards_87384/voynich-reconsidered-scribes-and-languages-f9b1fd2a0996
- 放射性炭素年代（1404–1438）の整合に関する一般的記述: Wikipedia "Voynich manuscript". https://en.wikipedia.org/wiki/Voynich_manuscript

※「未確認」事項: Davis が言語学者に渡した「5筆写者別の言語学的解析」の最終結果は、本論文時点では forthcoming とされており、その後の公表内容は今回の調査では未確認。Edwards の相関分析（Scribe 1+4 / 2+3+5 という分け方）は独立研究者によるもので、Davis 本人の見解とは一致しない点に注意。
