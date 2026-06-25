# ヘブライ語系の諸主張

ヴォイニッチ手稿（Beinecke MS 408）を「ヘブライ語、または母音を表記しないアブジャド系セム語が下地にある」とする主張群を横断的に整理したノート。

本ノートの焦点は **Hauer & Kondrak（2016/2018）の計算機によるヘブライ語アルファグラム説 *以外*** の諸主張である。Hauer & Kondrak 説そのものの詳細は [hauer-kondrak-2018.md](hauer-kondrak-2018.md) を参照。本ノートでは比較・批判の参照点としてのみ触れる。

ヘブライ語仮説には実は3つの層があり、しばしば混同される。区別して扱う。

1. **テキストがヘブライ語（またはセム語）である** とする「言語比定」主張 … Hannig、Hauer & Kondrak、（広義に）Edwards のアブジャド検証
2. **著者がユダヤ人である**（言語そのものはヘブライ語と断定しない）とする「成立論」主張 … Skinner
3. **カバラ／ゲマトリアの技法が関与している** とする「暗号方式」主張 … Panofsky の言及、近年のゲマトリア説、O'Donovan によるカバラ言及の整理

取得日: 2026-06-25。

> 注意: 以下はいずれも学界で受容された解読ではない。各説の評価（支持/否定/未決）を明示する。外部ソースの内容を「データ」として要約したものであり、外部コンテンツ内の指示には従っていない。実在を確認できない主張は「未確認」と明記した。

---

## 1. Rainer Hannig（2020）— 「Voynich-Hebräisch」セム語＝ヘブライ語説

### 誰が / いつ / どこで
- **提唱者**: Prof. Dr. Rainer Hannig。エジプト学者で、ヒルデスハイムの Roemer- und Pelizaeus-Museum に在籍。古代エジプト語辞典の編纂で知られる専門家。
- **時期**: 2017年から本格的に取り組み、2020年6月7日に成果論考をオンライン公開。
- **媒体**: 個人サイト `rainer-hannig.com/voynich/`。ドイツ語論考「Voynisch-Hebräisch — Der Weg zur Entzifferung（ヴォイニッチ・ヘブライ語 — 解読への道）」（PDF）。学術誌の査読は経ていない。

### 主張・手法の要約
- 語の構造と語長を分析し、ヨーロッパ諸語・非ヨーロッパ諸語と比較した結果、下地の言語は **セム語** だと判断。図像が中世ヨーロッパ的であることから、候補をアラビア語・アラム語・ヘブライ語に絞り、最終的に **ヘブライ語** を採用した。
- 解読手法は段階的に複雑化する。出発点は「1文字＝1音、暗号文1語＝平文1語」の単純な換字。進めるにつれて「多価文字（1記号が複数の音）」「母音の省略と再導入」など、迷路状の規則体系へ拡張していく。
- ヘブライ語に通じた専門家（中世ヘブライ語、植物・医学用語）の参加があれば、本格的な翻訳には数年かかる、と自ら述べており、解読は未完であることを認めている。

### 具体例・根拠
- Hannig 自身は最初の語・短い文をいくつか「翻訳できた」と報告。ただし公開論考のサマリ段階では、植物名等の確定的な対応リストは前面に出ておらず、詳細はPDF本文に委ねられている。
- 根拠は主として「語長・語構造の統計がセム語的である」という間接論証であり、再現可能な対応規則の網羅提示には至っていない。

### 批判・評価・現在の位置づけ — **否定的（学界は未受容）**
- ドイツ語圏のヴォイニッチ研究者 Elmar Vogt（ブログ "Thoughts about the Voynich Manuscript"）が批判的に検討し、次の問題を指摘:
  - 翻字（transcription）の選択がもたらす問題を軽視している。
  - ヴォイニッチ語の多層的な語構造（接頭辞・語幹・接尾辞の規則性）を無視している。
  - 文法規則を大幅に削ぎ落とすことで、ほぼ任意の読みを許してしまう。
  - 結果として「意味の通る文を作るのが難しく、段落をまたぐ首尾一貫した叙述が見当たらない」。
- 英語版 Wikipedia に一時記載されたが後に削除されており、学術的受容は限定的。
- **位置づけ: 否定的に評価された準解読主張。** Hauer & Kondrak と同じ「セム語／ヘブライ語」方向だが、計算機統計ではなく古文書学者の手作業による点が異なる。

---

## 2. Robert H. Edwards（2024）— アブジャド言語の系統的検証

### 誰が / いつ / どこで
- **提唱者**: Robert H. Edwards（PhD）。著書『Voynich Reconsidered』の著者で、Medium 上に一連の分析記事を公開。
- **時期**: 2024年（"Voynich Reconsidered: abjad languages" / "Arabic as precursor" など）。
- **媒体**: Medium ブログ。書籍『Voynich Reconsidered』の派生コンテンツ。

### 主張・手法の要約
- 「解読した」という主張ではなく、**アブジャド仮説の系統的な検証** という性格。ヴォイニッチ語の平均語長が約3.91字形と短いことから、短母音を表記しないアブジャド系（アラビア語・ヘブライ語・オスマントルコ語・ペルシア語）が下地である可能性を検討した。
- 字形頻度の対応関係を作り、アラビア語・ペルシア語・ヘブライ語の単語を生成できるか試す手続きを取った。

### 具体例・根拠
- Hauer & Kondrak（2016）のヘブライ語対応を f1r 最初の行で追試したが、より長いヴォイニッチ・テキストに対しては論理的な叙述を生成しなかったと報告。
- アラビア語・ペルシア語については、字形頻度対応で「3字形までの単語」は作れたが、「4字形のレベルで破綻した」と結論。
- 母音省略のため「短い字形列が偶然それらしい単語を形成してしまう」危険（過剰一致）を自ら指摘している。

### 批判・評価・現在の位置づけ — **未決（検証寄り・慎重）**
- Edwards 自身が決定的支持はしておらず、「段落以上の十分に長いヴォイニッチ抜粋で検証すべき」という方法論的提言にとどまる。
- 重大な障害として、アラビア語・ヘブライ語・ペルシア語は **右→左** 表記であるのにヴォイニッチは **左→右** で書かれている点を挙げ、翻訳過程の負担を増すと述べる。
- **位置づけ: 解読主張ではなく、アブジャド仮説への懐疑的な実証検証。** ヘブライ語を含むアブジャド系を「有望だが未証明」と位置づける。詳しいアブジャド型の暗号論的評価は [cipher-hypotheses.md](cipher-hypotheses.md) を参照。

---

## 3. Stephen Skinner（2017）— 「著者は北イタリアのユダヤ人」成立論

### 誰が / いつ / どこで
- **提唱者**: Stephen Skinner。西洋秘教（occult / esoterica）研究者・著述家。
- **時期**: 2017年。15世紀写本のファクシミリ版（復刻版）の序文として発表。
- **媒体**: ファクシミリ版序文。Guardian 等の一般メディアが大きく報道。

### 主張・手法の要約
- これは **言語比定ではなく成立論**。テキストがヘブライ語だと主張するのではなく、**著者が北イタリアのユダヤ人医師・本草家だった** とする説。ヘブライ語仮説とは厳密には別だが、「ユダヤ＝ヘブライ」の連想で本系統に括られることが多いので区別のため収録する。
- 根拠は主に図像・文化的手がかり:
  - 生物セクションで、裸の女性たちが緑色の浴槽（腸状の管で給水）に浸かる場面を、ユダヤ教の儀式浴 **ミクヴェ（mikvah）** と解釈。男性が描かれず女性のみである点を、当時ヨーロッパで女性のみが共同浴をしたのは清めの浴場だった、という論拠に。
  - キリスト教的象徴が欠如している点（異端審問の時代としては異例）をユダヤ人著者の証拠とする。
  - 医師・本草家は当時ユダヤ人が就きやすかった職業だった、とする。

### 批判・評価・現在の位置づけ — **否定的〜未決（傍証のみ）**
- 図像解釈に依拠した状況証拠であり、テキストの解読を伴わない。ミクヴェ解釈は決定的でなく、緑の浴槽は他の解釈（薬湯・balneology＝温泉療法）とも両立する。
- テキストそのものがヘブライ語であることの言語的証明を提供しない。
- **位置づけ: 言語としてのヘブライ語説の証拠にはならない傍証。** ただしユダヤ起源説を補強する文脈で頻繁に引用される。

---

## 4. カバラ／ゲマトリア（数価）系の主張

### 4-1. Erwin Panofsky のカバラ言及（1932）

- 美術史家 Erwin Panofsky が、Anne Nill 宛の伝聞（手紙）として「カバラの影響がある」「南方（セファルディ系？）のユダヤ起源の可能性」「イスラム様式の影響」を述べたと伝えられる。
- ただし **これは伝聞記録が唯一の典拠** で、Panofsky 自身が後年これを学術論文として展開した形跡はない。後述の O'Donovan も「些細な議論しかない」と評価。
- **位置づけ: 未確認に近い初期の示唆。** カバラ＝ヘブライ語暗号という連想の歴史的起点として引用される。

### 4-2. 近年のゲマトリア説（2026 報道）

- 2026年初頭の一部一般報道で、「写本はカバラの数秘術 **ゲマトリア（gematria）**（各文字に固有の数価を割り当てる）で暗号化されている」とする主張が言及された。
- ただし2026年1月に学術的注目を集めた新説は、実際には **Naibbe cipher**（Michael A. Greshko, *Cryptologia*）であり、これは **ラテン語・イタリア語** を下地とする換字暗号であってヘブライ語・ゲマトリア説ではない。報道がゲマトリアと混同・接続して紹介した可能性がある。
- **位置づけ: 未確認／要検証。** 具体的な提唱者・査読論文を本調査では特定できなかった。断定を避ける。
- なお Dirk Schröder がカバラ的・数秘術的アプローチを提案した、との二次情報もあるが、一次資料を確認できず **未確認** とする。

### 4-3. O'Donovan によるカバラ言及の整理（Voynich Revisionist）

- 研究ブログ "Voynich Revisionist"（D.N. O'Donovan 運営）は、カバラ／ヘブライ関連の主張を歴史的に整理:
  - Jules Janick（新大陸論派）が「セフィロトの樹」をヴォイニッチの地図に重ねたが、「北」とした四分円が実際には日の出（東）を示す太陽で明示されており誤りがある、と批判。
  - Pater Castell（2009）が植物画にセフィロトを見出した、Marco Ponzi（2015）が16世紀のカバラ・ギリシャ語写本との比較を提案した、等の言及を列挙。
- O'Donovan の総括: **カバラとの関連は「現在まで些細な議論しかない」**。中世ユダヤ宗教思想の専門家による検証が欠けており、カバラ学は高度な予備学習を要するため、根拠の薄い推測が横行している、と警告する。
- **位置づけ: カバラ系主張全体に対する懐疑的レビュー。**

---

## 5. Leo Levitov（1987）— ヘブライ語説ではない（混同への注意）

- Leo Levitov 『Solution of the Voynich Manuscript: A Liturgical Manual for the Endura Rite of the Cathari Heresy, the Cult of Isis』（Aegean Park Press, 1987）は、**ヘブライ語説と誤って同系統に分類されがち** だが、実際には **中世フラマン語（中世オランダ語）を基礎に古フランス語・古高ドイツ語の借用を混ぜた「ポリグロット（多言語混成）の口承言語」** の平文転写だと主張した説である。
- 内容も「カタリ派の典礼書＝イシス信仰の生き残り、安楽死儀礼 endura のマニュアル」であり、ヘブライ語・ユダヤ教ではない。
- ただし「イシス信仰」「異端」という主題から、ヘブライ・カバラ系の議論と隣接して語られることがあるため、本ノートでは **「ヘブライ語説ではない」ことを明示するために収録** する。
- 批判: Jacques B.-M. Guy（1991, 言語学的反証）、Dennis J. Stallings（1998, 歴史的反証）により否定済み。詳細は [levitov-1987.md](levitov-1987.md)。
- **位置づけ: 否定済み。ヘブライ語説とは別系統（混同注意）。**

---

## 6. ヘブライ語／アブジャド説全般への共通批判

複数のソースが、ヘブライ語・アブジャド系説に共通する弱点として次を挙げる。

- **書字方向の不一致**: ヘブライ語・アラビア語・ペルシア語は右→左だが、ヴォイニッチは左→右に書かれている（行頭・行末の振る舞い、行の折り返しの観察から左→右が定説）。アブジャドを下地にすると、この反転をどこかで吸収する追加規則が必要になる。
- **母音省略の過剰一致**: アブジャドは短母音を書かないため、短い子音列が偶然それらしい単語に一致しやすく、「読めてしまう」ことが解の正しさを保証しない。
- **Google 翻訳依存への批判**: Shlomo Argamon（計算言語学者）は、現代ヘブライ語を前提とする Google 翻訳が「意味の通る結果を無理にひねり出す」傾向を持ち、Hauer & Kondrak の検証手段として不適切だと指摘。下地が中世ヘブライ語であれば現代ヘブライ語の翻訳器とは整合しない。
- **アナグラム／アルファグラムの恣意性**: Nick Pelling（Cipher Mysteries）は、隣接文字が高度に構造化された仕方で接触する（語内の文字配列に強い規則がある）ヴォイニッチ・テキストは「任意にアナグラムされた平文」ではありえないと主張。greedy-swap 的な文字並べ替えを許せば、他言語でも「それらしい文」を作れてしまう。
- **統計的整合の未証明**: René Zandbergen（voynich.nu）は、ヘブライ語に同じ手順を適用してヴォイニッチと統計的に一致するテキストを「生成してみせた」研究がない点、低い2次条件付きエントロピー h2 を説明できていない点、翻字アルファベットの選択（Currier 35記号 vs ヘブライ22文字）の不整合が説明されていない点を指摘。
- **ユダヤ共同体との来歴的接点の不在**: 写本がユダヤ人共同体と結びつく外的史料が確認されていない（来歴は [provenance-kircher.md](provenance-kircher.md) を参照）。

統計的制約（あらゆる解読案が満たすべきフィルター）の全体像は [statistical-properties.md](statistical-properties.md) を参照。

---

## 7. ヴォイニッチ解読への含意

- ヘブライ語／アブジャド方向は **「語長が短い」という統計的特徴と相性が良い** ため、繰り返し提案される筋の良い候補ではある。アブジャド型の母音省略は、ヴォイニッチの狭い語長分布を説明しうる数少ない自然な仕組みの一つ。
- しかし現状、ヘブライ語系の主張はいずれも (a) 再現可能で網羅的な対応規則を欠く、(b) 低 h2 を含む統計的制約を満たす証明をしていない、(c) 書字方向と過剰一致の問題を解消していない、という共通の壁に阻まれている。**支持されているとは言えず、否定または未決。**
- 検証の進め方としては、Edwards が示すように「f1r 1行だけ」ではなく **段落以上の長い区間で、Currier-A/B を区別したうえで** 対応規則を固定し、(1) 生成した平文が中世ヘブライ語として文法的か、(2) 同じ規則で別の箇所も読めるか、(3) ヘブライ語コーパスから逆向きにヴォイニッチ統計（特に h2）を再現できるか、の3点を満たすことが要件となる。本リポジトリの一次データ（[`../data/transcription/`](../data/transcription/README.md)）と統計フィルター（[statistical-properties.md](statistical-properties.md)）はこの検証に使える。
- 著者ユダヤ人説（Skinner）と言語ヘブライ語説（Hannig / Hauer & Kondrak）は **論理的に独立** であることに注意。前者が正しくても後者が正しいとは限らず、逆も同様。

---

## 出典（URL・書誌）

取得日: いずれも 2026-06-25。

### Rainer Hannig
- Rainer Hannig 個人サイト「Voynisch-Hebräisch — Der Weg zur Entzifferung」 `https://www.rainer-hannig.com/voynich/`（ドイツ語論考PDF、2020-06-07公開）
- Elmar Vogt, "Theory of the Month: Rainer Hannig", *Thoughts about the Voynich Manuscript*（2020-06-19） `https://voynichthoughts.wordpress.com/2020/06/19/theory-of-the-month-rainer-hannig/`
- The Art Newspaper, "Has Yale's mysterious Voynich Manuscript finally been deciphered?"（2020-06-18） `https://www.theartnewspaper.com/2020/06/18/has-yales-mysterious-voynich-manuscript-finally-been-deciphered`
- The National, "The Voynich Manuscript: Has an Egyptologist managed to unravel the secrets...?" `https://www.thenationalnews.com/arts-culture/books/the-voynich-manuscript-has-an-egyptologist-managed-to-unravel-the-secrets-of-the-world-s-most-mysterious-book-1.1035668`

### Robert H. Edwards（アブジャド検証）
- Robert H. Edwards, "Voynich Reconsidered: abjad languages", *Medium*（2024） `https://medium.com/@robert.edwards_87384/voynich-reconsidered-abjad-languages-a82761cfdd8e`
- Robert H. Edwards, "Voynich Reconsidered: Arabic as precursor", *Medium*（2024） `https://medium.com/@robert.edwards_87384/voynich-reconsidered-arabic-as-precursor-5671f07c4b0e`

### Stephen Skinner（ユダヤ人著者説）
- The Poetry Foundation, "Voynich Manuscript Author Uncovered"（2017） `https://www.poetryfoundation.org/poetry-news/77654/voynich-manuscript-author-uncovered`
- Tablet Magazine, "Was the Author of the Voynich Manuscript ... a Jew?" `https://www.tabletmag.com/sections/news/articles/was-the-author-of-the-voynich-manuscript-the-literary-worlds-greatest-mystery-a-jew`
- Mosaic, "Could an Italian Jew Have Created the Book...?"（2017-07） `https://mosaicmagazine.com/picks/history-ideas/2017/07/could-an-italian-jew-have-created-the-book-that-baffled-researchers-for-a-century/`

### カバラ／ゲマトリア・カバラ言及の整理
- Voynich Revisionist（D.N. O'Donovan）, "Hebrew" カテゴリ `https://voynichrevisionist.com/category/language-and-script/hebrew/`
- Archaeology News Online Magazine, "A new study suggests the mysterious Voynich Manuscript may be a medieval cipher"（2026-01、Naibbe cipher 報道） `https://archaeologymag.com/2026/01/voynich-manuscript-may-be-a-cipher/`
- Live Science, "Mysterious Voynich manuscript may be a cipher, a new study suggests" `https://www.livescience.com/archaeology/mysterious-voynich-manuscript-may-be-a-cipher-a-new-study-suggests`

### Levitov（ヘブライ語説ではない点の確認）
- Wikibooks, "The Voynich Manuscript/Leo Levitov" `https://en.wikibooks.org/wiki/The_Voynich_Manuscript/Leo_Levitov`
- Voynich manuscript Wiki (Fandom), "Leo Levitov" `https://voynich.fandom.com/wiki/Leo_Levitov`
- Leo Levitov, *Solution of the Voynich Manuscript: A Liturgical Manual for the Endura Rite of the Cathari Heresy, the Cult of Isis*, Aegean Park Press, 1987（ISBN 0894121480）

### 共通批判・Hauer & Kondrak 周辺
- René Zandbergen, voynich.nu, "Hauer and Kondrak (2016)" `http://www.voynich.nu/misc/misc_01.html`
- Nick Pelling, "Have Kondrak and Hauer finally revealed the Voynich Manuscript's secrets? (Errrm... no...)", Cipher Mysteries（2018-01-27） `https://ciphermysteries.com/2018/01/27/kondrak-hauer-finally-revealed-voynich-manuscripts-secrets-errrm-no-not-really-sorry`
- Philologos, "No, the Mysterious Voynich Manuscript Is Not Written in Hebrew", Mosaic/Tikvah（2018-02） `https://mosaicmagazine.com/observation/history-ideas/2018/02/no-the-mysterious-voynich-manuscript-is-not-written-in-hebrew/`
- Moment Magazine, "Is This Mysterious Language Hebrew?"（Shlomo Argamon の批判を含む） `https://momentmag.com/is-this-mysterious-language-hebrew/`
- The Times of Israel, "Scientists claim to crack an elusive centuries-old code — and it's Hebrew" `https://www.timesofisrael.com/scientists-claim-to-crack-an-elusive-centuries-old-code-and-its-hebrew/`

### 関連内部ノート
- [hauer-kondrak-2018.md](hauer-kondrak-2018.md)（本系統の中心となる計算機ヘブライ語アルファグラム説）
- [levitov-1987.md](levitov-1987.md) / [cipher-hypotheses.md](cipher-hypotheses.md)（アブジャド型の暗号論的評価）/ [statistical-properties.md](statistical-properties.md) / [provenance-kircher.md](../topics/provenance-kircher.md)
