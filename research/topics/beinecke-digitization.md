# デジタル化と一次資料(Beinecke/IIIF)

ヴォイニッチ手稿（VMS）の唯一にして公式な一次資料は、**米イェール大学バイネキ稀覯本・写本図書館（Beinecke Rare Book & Manuscript Library）所蔵の MS 408**（通称「Cipher manuscript」）である。本トピックは、この物理原本がどのようにデジタル公開されてきたか（2004年の初回スキャン → 2016年ファクシミリ → 2020年デジタルライブラリ全公開 → 2024年マルチスペクトル画像公開）と、現在の閲覧基盤である IIIF（International Image Interoperability Framework）・LUX を整理する。VMS研究のほぼすべての解読・統計・古文書学的分析は、このバイネキ提供画像を「共通の観測対象」として成立しており、画像の質・公開条件は研究全体の土台にあたる。

## 提唱者・著者 / 発表年 / 媒体

「説」ではなく機関による資料公開・インフラ整備の連鎖であるため、提唱者は個人ではなく**イェール大学バイネキ図書館およびイェール大学図書館（デジタル化主体）**である。主要な担い手と年表は以下。

- **所蔵・寄贈**: 古書商 Hans P. Kraus（クラウス）が1969年にイェール大学へ寄贈し、バイネキ図書館で **MS 408** として目録化された（寄贈年・整理年とも1969年。英語Wikipedia）。
- **2004年: 高解像度デジタルスキャンの初回オンライン公開**。バイネキが「zoom viewer」上で全頁の高解像度画像を一般公開した最初の節目（Yale News 2016, Medieval Histories ほか）。VMS研究のオンライン化の起点。
- **2016年: フォトファクシミリ版（印刷）刊行**。Yale University Press × Beinecke。価格約50ドル。実物の物理体験は再現できないとしつつ、ウェブの高解像度画像を補完する位置づけ（Yale News 2016-10-31）。
- **2020年: イェール大学が全頁をデジタルライブラリ上で公開**（"In 2020, Yale University published the entire manuscript online in its digital library"。英語Wikipedia 冒頭）。現行の collections.library.yale.edu / LUX 基盤への移行・整備期にあたる。
- **2014年撮影 → 2024年9月公開: マルチスペクトル画像（10葉）**。撮影は Lazarus Project が2014年に実施、約10年後の2024年9月に古文書学者 **Lisa Fagin Davis** の調整で一般公開（後述）。
- **公開・解説の二次的担い手**: 研究者 **René Zandbergen** の voynich.nu が画像アーカイブ史・派生コピーの所在を整理。Internet Archive（archive.org/details/voynich 等）が高解像度スキャンのミラーを保持。

## 主張・手法の要約

「主張」というより、原本へのアクセスを保証する**デジタル化・公開手法**の積み上げ。

- **対象資料の同定**: MS 408 = 子牛皮（calfskin / vellum）製のコデックス。羊皮紙は放射性炭素測定で1404〜1438年（別トピック参照）。物理寸法は約 23.5 × 16.2 × 5 cm（Yale News では高さ約10インチ×幅約7インチと概数表記）。
- **デジタル化手法（可視光）**: 全葉を高解像度でスキャンし、ウェブの zoom viewer（タイル配信型ビューア）でズーム閲覧・ダウンロードを提供。バイネキは「全ファイルをダウンロードする選択肢がある」と明記（Yale Library FAQ）。
- **配信基盤＝IIIF**: 現行のイェール・デジタルコレクションでは、**すべてのデジタルオブジェクトに対応する IIIF マニフェスト（JSON）が存在**し、Image API による画像配信と Presentation API によるメタデータ・ページ順の記述を行う。マニフェストは `https://manifests.collections.yale.edu/` 系のURLパターンで取得でき、Mirador 等の IIIF 準拠ビューアや外部ツールで横断利用できる（iiif.io / Yale 公式ヘルプ）。これにより、研究者が自前のアノテーション・他機関資料との並置を行える。
- **横断検索基盤＝LUX**: イェールは博物館・図書館・アーカイブを横断する **LUX: Yale Collections Discovery**（lux.collections.yale.edu）を運用。1700万件超を Linked Open Data（Linked Art 仕様）で公開し、API 連携を可能にしている（Yale News 2025-02-24）。
- **マルチスペクトル手法（2014撮影/2024公開）**: 紫外・可視・赤外の複数波長で10葉を撮影し、褪色・消去・汚損で可視光では読めない情報を引き出す。撮影葉は **1r, 8r, 17r, 26r, 47r, 70v1, 71r, 93r, 102v1, 116v**。

## 根拠と具体例

- **公開実績と利用集中**: バイネキのオンラインコレクションの zoom viewer トラフィックの**約半分が VMS 関連ページ**だと館側が述べている（Yale News 2016）。原本公開が研究・大衆双方の主要観測点であることを示す具体的数値。
- **物理記述の数値**: 現存約240ページ（=葉数約116〜120葉、羊皮紙の枚数として Yale News は「234 leaves of parchment」と記述）。原型は20折丁・272ページと推定され、**少なくとも14葉（28ページ）が欠落**（英語Wikipedia）。欠落葉の存在は、デジタル画像で「ページ番号の飛び」「折込ページ(foldout)の特殊配置」として確認でき、ページ順序復元という解読関連課題に直結する。
- **マルチスペクトルの具体的発見**（Lisa Fagin Davis, Manuscript Road Trip 2024-09-08）:
  - **f1r 下欄**: 1914年頃の薬品処理で損傷した署名が「**Jacobi à Tepenecz**（ヤコブス・ホルチツキー＝デ・テペネツ、ルドルフ2世の侍医、初期所有者）」として再判読可能に。
  - **f1r の3列アルファベット（新発見）**: (1)ローマ字 a–z、(2)それに対応づけたヴォイニッチ文字、(3)1文字ずれたローマ字、の3列が並ぶ。Davis はこの筆跡を **Johannes Marcus Marci（1595–1667）** のものと比定し、Marci 所有期（1662–1665年頃）に追記された可能性を指摘（あくまで著者の比定・推定）。これは**「過去にこの手稿の文字を対応表で読もうとした初期の試み」の物証**。
  - **f116v（最終葉）**: 不可解な周縁文字がより明瞭に。
  - **f26r / f70v1**: 「hidden text（消えた本文）」「offset（こすれ移り）」「show-through（裏写り）」の3類型を区別でき、見かけ上の「文字」の一部が物理的アーティファクトだと判定可能に。
  - **f71r / f93r / f102v1**: 顔料の波長応答差から、星図の彩色や染みの正体（花と同じ顔料か等）を区別。X線蛍光分析（XRF）の有用性を示唆。
- **撮影葉の選定理由は記録喪失**: Davis 自身が「なぜこの10葉が選ばれたか、10年経って誰も正確には思い出せない」と述べている（一次資料の限界として明記すべき点）。
- **マルチスペクトル画像の配布形態**: Google Drive 共有フォルダで viewable / freely downloadable（`Lab_True_color_TIFF` / `Processed_Images` / `Raw TIFFs` / `RGB_true_color_JPEGs` の構成）。引用時は「The Lazarus Project and The Chester F. Carlson Center for Imaging Science at RIT」＋「Beinecke MS 408」を明記するよう要請。**注記: この10葉分は本稿執筆時点でバイネキ本体の IIIF マニフェストには統合されておらず、別配布のもよう（未確認、要追跡）。**

## 批判・反証・現在の学術的評価(支持/否定/未決のいずれか明示)

- **資料の真正性・公開そのもの**: **強く支持（確立事実）**。MS 408 が物理的に実在し、放射性炭素・インク分析（別トピック）と整合する本物の15世紀写本であること、バイネキが全頁を高解像度＋IIIF で公開していることは争いがない。デジタル一次資料の信頼性は VMS 研究で最も合意された土台である。
- **マルチスペクトルの「解読」への寄与**: **限定的（著者自身が留保）**。Davis は「新たな文字・歴史的証拠は加わるが、これらは手稿を『読む』鍵ではない」と明言。理由として、研究者（Claire Bowern ら）が「単純換字暗号ではほぼ確実にない」ことを確立済みである点を挙げる。つまり画像の高度化は**データ増には資するが、解読の決定打ではない**というのが現在の慎重な共通理解。
- **f1r 筆跡の Marci 比定**: **未決（提案段階）**。Davis の古文書学的比定は説得的だが本人も慎重で、独立検証は途上。確定とはみなされていない。
- **画像由来のアーティファクト混入リスク**: マルチスペクトルが「show-through / offset / hidden text」を分離したことは、**逆に言えば過去の可視光画像ベースの転写（EVA等の文字起こし）に物理ノイズ由来の誤読が混入し得た**ことを意味する。これは解読側への重要な是正点で、画像基盤の精緻化が転写品質の検証を可能にした、という形でポジティブに評価される。
- **公開の網羅性に関する留保**: 2024年マルチスペクトルは**10葉のみ**。全葉のマルチスペクトル化は未実施で、Davis も追加撮影の価値を指摘。**未完（今後の課題）**。

## ヴォイニッチ解読への含意(この説/研究が解読の土台にどう効くか)

- **共通基盤としての一次資料**: 高解像度・IIIF 公開によって、世界中の研究者が**同一の精密画像**を観測対象として共有できる。解読の主戦場である(1)文字の正確な転写（EVA, v101 等の字母体系）、(2)統計・言語学的分析（Bowern ら）、(3)挿絵の同定（植物・天文）は、すべてこのバイネキ画像なしには成立しない。デジタル一次資料は「解読の前提条件インフラ」である。
- **IIIF/アノテーション基盤の意義**: IIIF マニフェストにより、転写・推定読み・挿絵注釈を画像座標に重ねて共有・相互参照できる。解読の協働・再現性（誰の転写がどの画素に対応するか）を担保し、「読めた」という主張の検証可能性を上げる。
- **マルチスペクトルの寄与経路**: (a)褪色文字・署名の再判読 → 来歴（テペネツ、Marci）と**過去の解読試行の物証**を提供、(b)show-through/offset の分離 → **転写データのノイズ除去**（誤った「文字」を排除し、統計分析の母数の質を上げる）、(c)顔料分析 → 挿絵の制作工程・年代手がかり。いずれも「直接読む鍵」ではなく、**解読の土台データの精度を底上げする**形で効く。
- **限界の明示**: 画像がどれほど精細でも、テキストが何の言語/暗号/または無意味かという核心問題は画像だけでは解けない。デジタル一次資料は必要条件であって十分条件ではない、というのが学術的に妥当な位置づけ。

## 出典(URL・書誌) ※取得日 2026-06-25

- イェール大学図書館 デジタルコレクション目録「Cipher manuscript」(MS 408): https://collections.library.yale.edu/catalog/2002046 （取得時、本文レンダリング空で詳細抽出は未確認）
- Beinecke 公式ハイライト「Voynich Manuscript」: https://beinecke.library.yale.edu/collections/highlights/voynich-manuscript （来歴・6セクション・f1r 紫外線署名の記述）
- Yale Library FAQ「Can I view the Voynich Manuscript online?」: https://ask.library.yale.edu/faq/174994 （高解像度画像URL `https://brbl-dl.library.yale.edu/vufind/Record/3519597`、全ファイルDL可の記述）
- Yale Library FAQ「Can I view the Voynich Manuscript?（実物閲覧）」: https://ask.library.yale.edu/faq/174903
- Yale News「Mysterious Voynich Manuscript reborn in facsimile edition」(2016-10-31): https://news.yale.edu/2016/10/31/mysterious-voynich-manuscript-reborn-facsimile-edition （ファクシミリ約50ドル、2004年デジタル化、zoom viewer トラフィック約半分が VMS、234葉、子牛皮）
- Lisa Fagin Davis "Multispectral Imaging and the Voynich Manuscript" (Manuscript Road Trip, 2024-09-08): https://manuscriptroadtrip.wordpress.com/2024/09/08/multispectral-imaging-and-the-voynich-manuscript/ （撮影2014/公開2024、Lazarus Project メンバー、10葉、f1r 3列アルファベット、Tepenecz/Marci 比定、解読への留保、配布フォルダ構成）
- René Zandbergen, voynich.nu「List of Archives」: https://www.voynich.nu/archive.html （全頁デジタル化済み、関連書簡・派生コピーの所在、LUX 言及）
- René Zandbergen, voynich.nu「Picture Gallery」: https://www.voynich.nu/gallery.html
- 英語Wikipedia「Voynich manuscript」: https://en.wikipedia.org/wiki/Voynich_manuscript （Kraus が1969年寄贈・MS 408、2020年デジタルライブラリ全公開、寸法23.5×16.2×5 cm、現存約240ページ・原型272ページ・14葉以上欠落）
- IIIF 公式ガイド「Yale University Library」: https://iiif.io/guides/guides/collections.library.yale.edu/ （Yale デジタルコレクションの IIIF 概説。Presentation/Image API バージョン等の詳細はページ上では未確認）
- IIIF Tools Workshop「Finding Yale Manifests」: https://training.iiif.io/advanced_iiif/basics/finding_yale.html
- Yale News「Breaking digital silos to share cultural heritage collections」(2025-02-24): https://news.yale.edu/2025/02/24/breaking-digital-silos-share-cultural-heritage-collections （LUX、1700万件超、Linked Open Data / Linked Art）
- LUX: Yale Collections Discovery: https://lux.collections.yale.edu/
- Internet Archive「Voynich Manuscript - High Resolution Scans」: https://archive.org/details/voynich （バイネキ高解像度スキャンのミラー）
- 二次解説: Boing Boing (2024-09-10) https://boingboing.net/2024/09/10/multispectral-imaging-of-the-voynich-manuscript.html / Medievalists.net (2024-09) https://www.medievalists.net/2024/09/hidden-secrets-of-the-voynich-manuscript-revealed-through-cutting-edge-scans/ / The Art Newspaper (2024-09-25) https://www.theartnewspaper.com/2024/09/25/voynich-manuscript-scans-reveal-early-decoding-attempt

### 未確認・要追跡事項
- MS 408 の具体的な IIIF マニフェスト URL（`manifests.collections.yale.edu/...` の MS 408 個別ID）は本調査では特定に至らず（**未確認**）。
- イェールの IIIF Presentation API バージョン（v2 か v3 か）・採用ビューア（Mirador/UV）の現行構成は、ガイドページのレンダリング不全により**未確認**。
- 2024年マルチスペクトル10葉が現在バイネキ本体の IIIF に統合されているか、Google Drive 別配布のままかは**未確認**。
- 2004年初回公開の正確な月・初期配信先（仏 sid.fr 経由ミラー説など）は**未確認**（voynich.nu 本文の詳細レンダリングが得られず）。
