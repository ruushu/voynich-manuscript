# Timm & Schinner の自己引用生成説 (2019)

## 提唱者・著者 / 発表年 / 媒体

- **著者**: Torsten Timm（トルステン・ティム、独・GSI Helmholtz Centre for Heavy Ion Research の研究者／ソフトウェア技術者。voynich.kereti.de を運営）と Andreas Schinner（アンドレアス・シナー、オーストリア・ヨハネス・ケプラー大学リンツの物理学者）。
- **主要論文**: "A possible generating algorithm of the Voynich manuscript"（ヴォイニッチ手稿の可能な生成アルゴリズム）。
  - 学術誌 **Cryptologia** に掲載。Vol. 44, No. 1, pp. 1–19。
  - オンライン公開は **2019年**（DOI: 10.1080/01611194.2019.1596999）、紙面の巻号は 2020年付。著者・関連文献は通称「2019年論文」として扱う。
- **前段論文（自説の原型）**: Torsten Timm 単著 "How the Voynich Manuscript was created"（2014年に arXiv:1407.6639 に投稿、その後改訂）。ここで「テキストは自分自身の写し（the text is a copy of itself）」とする自己参照（self-referencing）生成法を初めて体系化した。
- **Schinner の前史**: Andreas Schinner "The Voynich Manuscript: Evidence of the Hoax Hypothesis"（Cryptologia, 2007, Vol. 31, No. 2）。統計解析からヴォイニッチ語が自然言語のようには振る舞わないと論じ、贋作（hoax）仮説を支持していた。2019年論文は Timm の生成モデルと Schinner の統計的検証が合流したもの。
- **補足資料リポジトリ**: GitHub「TorstenTimm/SelfCitationTextgenerator」（self-citation text generator。ネットワークグラフ群、生成テキスト、ソースコード、iOS アプリを公開。Zenodo DOI 10.5281/zenodo.2531632）。

## 主張・手法の要約

中心的主張は、**ヴォイニッチ手稿の本文は意味を持たない（無意味な）文字列であり、中世の写字生が「自己引用（self-citation）」＝既に書いた語をコピーして少し変形する作業を繰り返すことで作り出された**、という生成的な贋作（hoax）仮説である。暗号でも未知の自然言語でもなく、「自分自身を写し続けるシステム」がテキストを生んだと見る。

手法の骨子:

- **着眼点**: 手稿では、互いに1グリフだけ違う「よく似た綴りの語」が近接して（同じ行・上下の行・続きのページに）集中して現れる。Timm はこの「類似語の近接出現」を網羅的に数え上げ、それを生成過程の痕跡だと解釈した。
- **ネットワーク解析（語類似グラフ）**: 語をノード、「1グリフだけ違う語どうし」をエッジで結んだグラフを作ると、手稿全体・Currier A・Currier B のいずれでも、頻出語が一つの巨大な連結網を成す。各語は近隣の似た語へと連鎖的につながっており、これが「ある語から次の語を派生させた」連鎖の可視化だとした。
- **編集操作（generation rules）の抽出**: 連続する類似語の実例から、写字生が用いたとされる操作を規則 I〜IX として定式化（後述）。
- **コンピュータ・シミュレーション**: Schinner が、この自己引用アルゴリズムを実装して擬似テキストを生成。生成物がヴォイニッチ手稿の主要な統計的性質（特に Zipf の第一法則・第二法則の両方）を再現することを示した。
- **重要な含意**: この生成法は道具も計算も要らず、中世の写字生が紙とペンだけで実行できる。Rugg (2004) のグリッド／カルダングリル方式のような外部装置を必要としない点を、より「自然な」贋作機構として強調する。

## 根拠と具体例

論文・前段論文（"How the VMS was created"）が提示する具体的な手がかり:

- **近接する類似語の連鎖（実ページからの抜粋）**:
  - f53r: `ykody → ykchdy（o を除き ch を追加）→ ykchody（除いた o を戻す）→ ykeeod（ch を ee に置換し末尾 y を除去）`
  - f93v: `qoteeo → qotchol → qocKhol → qokchol → qotchol` と1ステップずつ変形が連鎖。
  - f112v: `qokeedy → qoteedy → chykeedy → qokeedy → qokeeey → qoeeey` のように上下の行で少しずつ変化。
- **写字生の操作規則（rule I〜IX、Timm 2014 の定式化）**:
  - I. 既出の語をコピーし、1個以上のグリフを似た形のグリフに置換（例: dain → dail → dair）。
  - II. 語をコピーしグリフを追加（例: okedy → qokedy → qokeedy）。
  - III. 語をコピーしグリフを削除（例: lkeeedy → lkeedy → lkedy）。
  - IV. 2語を結合して新語を作る（ol + chedy → olchedy）。
  - V. 規則IVで作った語を分割して2語にする（olchedy → ol chedy）。
  - VI. 語や部分を複製する（chey → chechey）。
  - VII. 何も変えずそのまま写す（qokain を3行連続でそのまま）。
  - VIII. 段落の最初の語には gallows 字母（p, f など）が付きやすい。
  - IX. 規則 I〜VI と VIII の組み合わせ。
- **「自己写し」を裏づける観察**:
  - よく使われる語ほど、ほぼ全ての綴りバリエーションが出現する（変形を繰り返したため）。
  - 7回・8回出現する語は、同一見開きの裏表（5回）より「続きのシート」（37回）で再出現する方が多く、写字生が直前に完成したシートを「種本（ソース）」にしていた痕跡だとする。
  - 行頭・行末効果や、上の語に対し下の語が書字方向（右）にずれて並ぶ配置も、「書きながら見える語を写して生成していた」ためと説明。
  - Currier A と Currier B の語彙差も、同一の生成機構が時間とともに変質した（変形を繰り返すと語の性格が漂流する）ものとして整合的に説明できるとする。
- **統計的再現**: 生成テキストが Zipf の両法則を満たすこと、語長分布などヴォイニッチ手稿の鍵となる統計量を再現できることを、贋作仮説の積極的根拠とする。

## 批判・反証・現在の学術的評価（支持／否定／未決の明示）

**評価: 未決（学術的に有力で広く引用されるが、確定的に証明されたわけではない仮説）。** 贋作・無意味文字列という解釈陣営の中では最も精緻で経験的根拠の厚いモデルの一つとされる一方、決定打にはなっていない。

- **支持・追い風となる事実**:
  - 後続の独立研究も「無意味に生成された可能性」と整合する方向の証拠を出している（例: 2022年の Yale の研究者らの議論など。整合的だが本説を「証明」するものではない）。
  - グリッド装置を必要とする Rugg (2004) より、現実の写字過程として無理がない機構である点が評価される。
  - Cryptologia という査読誌に掲載され、ヴォイニッチ研究で標準的に引用される。
- **批判・限界**:
  - 局所的な類似語パターンと Zipf 両法則は再現するが、**多層的な話題構造（テーマ別セクション差）、写字生・Currier 間の相関、行内位置効果などの大域的・多尺度の性質については検証が相対的に手薄**との指摘がある（本説への一般的な批判点）。
  - 「無意味」を直接証明したわけではなく、「無意味でも作れる」ことを示したにとどまる。意味のあるテキストが結果的に類似語連鎖を生む可能性を排除できない、という反論余地が残る。
  - René Zandbergen（HistoCrypt 2019 招待講演に基づく論文 "No News about the Voynich Manuscript?"）は、Rugg と並べて Timm & Schinner を「他の研究者とは異なる前提（暗号でない可能性）に立つ少数派」と位置づけ、本文が有意か無意味かを含む基本的問いはなお未解決だとする慎重な立場を取る。本説を否定も全面支持もしていない。
  - 反対陣営（自然言語・暗号説、例: Bax 2014、Cheshire 2019 等）は無意味説そのものに反対する。決着はついていない。
- **未確認の点**:
  - Cryptologia 誌に対する正式な反論論文・追試の網羅状況は本調査では原典まで確認しきれていない（**未確認**）。
  - 2022年 Yale 関連研究の具体的な著者・論文名は本調査で原典を直接確認していない（**未確認**。Wikipedia 記述に基づく言及）。

## ヴォイニッチ解読への含意（この説／研究が解読の土台にどう効くか）

- **「解読できない理由」を構造的に説明する仮説**: 本説が正しければ、ヴォイニッチ語には平文も鍵も対応せず、**そもそも解読すべき意味内容が存在しない**。100年以上の解読失敗を、暗号の難しさではなく「中身が無いから」と説明する。
- **解読研究への帰無仮説（ヌルモデル）として機能**: 自己引用生成器は「無意味でもヴォイニッチ的統計が出る」ことを示すため、**ある解読主張が単に類似語連鎖の副産物を拾っているだけでないか**を検定するベースラインになる。新説（自然言語説・暗号説）はこの帰無仮説を超える説明力を示す責任を負う。
- **統計指標の使い方への警鐘**: Zipf 法則の充足や語長分布の自然言語らしさを「意味がある証拠」として使う議論は、本説により単独では弱められる（無意味生成でも満たせるため）。解読の論拠は統計の一致だけでなく、可逆性・意味の整合まで示す必要がある。
- **検証可能・再現可能な土台**: アルゴリズム・生成テキスト・ソースコードが公開されており、追試・反証・拡張が可能。解読研究の方法論を「反証可能な形で競わせる」基盤を提供している点が、解読論争全体への最大の貢献。

## 出典（取得日: 2026-06-25）

- Torsten Timm & Andreas Schinner, "A possible generating algorithm of the Voynich manuscript," Cryptologia, Vol. 44, No. 1 (2019 online / 2020), pp. 1–19. DOI: 10.1080/01611194.2019.1596999. https://www.tandfonline.com/doi/abs/10.1080/01611194.2019.1596999
- Academia.edu 掲載 PDF（同論文）: https://www.academia.edu/39257842/A_possible_generating_algorithm_of_the_Voynich_manuscript
- Semantic Scholar（同論文ページ）: https://www.semanticscholar.org/paper/A-possible-generating-algorithm-of-the-Voynich-Timm-Schinner/433faf3e7d2c30941f61cc8625198961a6591665
- Torsten Timm, "How the Voynich Manuscript was created," arXiv:1407.6639（自己参照生成法・規則 I〜IX の原型）: https://arxiv.org/pdf/1407.6639
- GitHub: TorstenTimm/SelfCitationTextgenerator（補足資料・ネットワークグラフ・生成器ソース・iOS アプリ。Zenodo DOI 10.5281/zenodo.2531632）: https://github.com/TorstenTimm/SelfCitationTextgenerator
- Andreas Schinner, "The Voynich Manuscript: Evidence of the Hoax Hypothesis," Cryptologia (2007): https://www.semanticscholar.org/paper/The-Voynich-Manuscript:-Evidence-of-the-Hoax-Schinner/fef198034bf45615a26622ad00d871e4ca69501a
- René Zandbergen, "No News about the Voynich Manuscript?"（HistoCrypt 2019 招待講演ベース、2019-07-02）: https://www.voynich.nu/papers/NoNews_RZ_2019.pdf
- 後続の議論 "The Voynich manuscript: discussion of text creation hypotheses," Cryptologia, Vol. 48, No. 4 (2023): https://www.tandfonline.com/doi/abs/10.1080/01611194.2023.2225716
- Wikipedia（英語）"Voynich manuscript"（self-citation 説の概況・後続研究への言及）: https://en.wikipedia.org/wiki/Voynich_manuscript
