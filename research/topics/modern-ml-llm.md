# 近年の機械学習・LLM によるアプローチ (2020s)

ヴォイニッチ手稿（VMS）に対する 2010 年代後半〜2020 年代の計算機的研究は、大きく分けて (1)**教師なし単語埋め込み（word embeddings）**による語彙構造の解析、(2)**トピックモデル／行列分解**による文書構造の解析、(3)**深層学習による文字形状・言語系統の比較**、(4)**Transformer／大規模言語モデル（LLM）**による生成・翻訳の試み、の4系統に整理できる。これらに共通する特徴は、「VMS のテキストが統計的に *言語のような* 振る舞いをすること（＝完全なデタラメではないこと）」を強く支持する一方で、「では何語で何が書いてあるのか」という**意味内容の解読には一つも成功していない**点である。つまり 2020 年代の機械学習は「VMS は中身のある構造を持つ」という方向の証拠を積み増しているが、「解読」そのものには到達していない、というのが現状の到達点である。

なお、本トピックは「2020 年代の手法動向と限界」を焦点とするが、その直接の先行研究として 2016 年の Hauer & Kondrak（機械学習による言語特定）と 2018 年の Merrill（教師なし埋め込み）が頻繁に参照されるため、文脈として併記する。

## 提唱者・著者 / 発表年 / 媒体

系統別に主要なものを挙げる。

- **Bradley Hauer & Grzegorz Kondrak（2016）** — カナダ・アルバータ大学。査読論文「Decoding Anagrammed Texts Written in an Unknown Language and Script」を計算言語学の主要誌 *Transactions of the Association for Computational Linguistics (TACL)* に発表。2018 年 1 月に大学広報・報道で大きく取り上げられ「AI が VMS をヘブライ語と特定」と喧伝された。**2020 年代研究の直接の先行研究**。
- **William Merrill（2018, "Voynich2Vec"）** — 当時 Yale 大学の学部生（後に NLP 研究者）。個人ブログ（lambdaviking.com）で公開。fastText による教師なし単語埋め込みの先駆け。
- **Rachel Sterneck ほか（2021, "Topic Modeling in the Voynich Manuscript"）** — Yale 大学。2019 年の Yale の授業「Linguistics of the Voynich Manuscript」（Claire Bowern 教授ら）の成果。arXiv（arXiv:2107.02858）にプレプリント公開。
- **EPFL（スイス連邦工科大学ローザンヌ校）機械学習講義の学生プロジェクト（2022）** — 「Word Embeddings for the Morphosyntactic Analysis of the Voynich Manuscript」。word2vec / fastText で接尾辞クラスタリングを検証。査読論文ではなく講義レポート。
- **「Softcomputing in identification of the origin of Voynich manuscript by comparison with ancient dialects」（2023）** — 査読誌 *Applied Soft Computing*（Elsevier）掲載。深層学習ネットワークで VMS の文字形状を古インド系文字（Hindi, Khojki, Konkani, Panjabi, Urdu）と比較し、**Khojki 文字との類似が最も強い**と主張。
- **ChatGPT / GPT 系 LLM による試み（2023〜）** — 査読研究ではなく、個人ブログ・コメント欄・ニュース記事ベースの実験群。代表例として暗号研究家 Nick Pelling のブログ Cipher Mysteries（2023-02）が ChatGPT 応用の限界を検証。
- **"GPT-0"（oklo / Greg, 2025-03）** — 個人ブログ oklo.org。nanoGPT（GPT-2 系・約15万パラメータ）を VMS テキストで訓練し「VMS 風の新規テキスト」を生成、低エントロピー性を観察した実験。査読研究ではない。

媒体の信頼度は (TACL / Applied Soft Computing / arXiv の査読系) ＞ (講義レポート・個人ブログ) ＞ (LLM のチャット実験) の順で大きく異なる点に注意。

## 主張・手法の要約

### (1) 機械学習による言語特定 — Hauer & Kondrak (2016)
- **手法**: 世界人権宣言の 380 言語訳を教師データとして「文字頻度・文字パターンから原言語を当てる」分類器を学習。VMS に適用。さらに「VMS は各単語内で文字をアルファベット順に並べ替えた（alphagram / アナグラム）暗号」と仮定し、並べ替えを戻して既存言語の単語に対応させようとした。
- **主張**: 当初アラビア語を予想していたが、分類器の出力は**ヘブライ語が最有力**。VMS の単語の 80% 超がヘブライ語辞書に存在し、文頭をヘブライ語と仮定して綴りを補正・Google 翻訳に通すと「彼女は祭司・家の主人・私・人々に勧めをした」という一文が得られたと報告。

### (2) 教師なし単語埋め込み — Merrill (2018) / EPFL (2022) / liushang ほか
- **手法**: word2vec（skip-gram / CBOW）や fastText で、VMS の各「単語」を多次元ベクトルに変換（＝埋め込み）。fastText は単語を部分文字列（n-gram）に分解してベクトル化するため、低リソース言語に比較的強い。教師ラベルを一切使わない**完全教師なし**手法。
- **主張・観察**: 共通の接尾辞を持つ VMS 単語が埋め込み空間で近くに集まる傾向（＝形態素＝語の語尾変化のような規則性の存在を示唆）。一部の似た接尾辞同士も近接し、「同じ形態素の異なる表記揺れ」の可能性。EPFL 版も「一部の接尾辞は明確にクラスタを作るが、作らないものもある」と報告。liushang らの NLP プロジェクトは、生成モデルでテキストを水増し（データ拡張）した上で、同義語候補ペアのベクトル間角度が近いことを観察。

### (3) トピックモデル／行列分解 — Sterneck/Yale (2021)
- **手法**: 潜在ディリクレ配分（LDA）、潜在意味解析（LSA）、特に**非負値行列因子分解（NMF）**で、VMS の各ページを「トピック」へクラスタリング。tf-idf（語の重み付け）も併用。
- **主張**: 計算で得たページのクラスタが、**挿絵の主題分類および筆写者（scribe）の分類とよく一致**した。「言語のように、語彙がテーマごとに偏って出現する」ことを意味し、VMS が**意味のある内容を持つ**側の証拠とされる。

### (4) 深層学習による文字・言語系統の比較 — Applied Soft Computing (2023)
- **手法**: 深層学習ネットワーク（および古典的手法）で、VMS の個々の文字字形を、複数の古い文字体系の字形と画像的に比較し類似度を測る。
- **主張**: 古インド系 7 文字のサンプル中、**Khojki（コージュキー）文字との類似が最も強い**。

### (5) Transformer / LLM — ChatGPT (2023〜) / GPT-0 (2025)
- **手法（GPT-0）**: nanoGPT（GPT-2 アーキテクチャ、約15万パラメータの極小モデル）を、(a) カポーティ『冷血』の英文 22.8 万字、(b) VMS の 22.8 万字、でそれぞれ訓練し、生成と学習曲線（loss）を比較。
- **主張（GPT-0）**: VMS で訓練したモデルは「VMS 風の未見テキスト」（例: chor.chokol.s.shor.char.daiinchom…）を生成できた。学習曲線から **VMS は英語より「次の文字が予測しやすい＝低エントロピー」**であり、複雑な暗号や高エントロピー自然言語というより「より規則的な構造」を持つ可能性を示唆。
- **手法・主張（ChatGPT 系）**: VMS の翻字を ChatGPT 等に与え、辞書・翻字規約・復号鍵を与えれば翻訳が出せるはず、という発想で対話的に試行。

## 根拠と具体例

- **「言語のような統計性」の側の証拠**: Sterneck/Yale (2021) の NMF クラスタが挿絵主題・筆写者と一致したこと、Merrill (2018) や EPFL (2022) で接尾辞が埋め込み空間にクラスタを作ること、GPT-0 (2025) が学習可能で VMS の低エントロピー性を再現したこと。いずれも「VMS は内部に統計的規則性・主題構造を持つ」方向の独立した観察であり、相互に整合的。
- **低エントロピーという具体的特徴**: GPT-0 の学習曲線分析（2025）は、René Zandbergen が以前から指摘していた「VMS のバイグラム・エントロピーが自然言語に比べ異常に低い」という古典的な統計的特異性と符合する。これは VMS テキストが「単純な置換暗号ではうまく説明できない」という難問の一部でもある。
- **解読に至らない側の事実**: Hauer & Kondrak (2016) の「翻訳文」は、ネイティブのヘブライ語話者が「文として成立していない」と評価した。GPT-0 も「生成はできるが意味は出ない／秘密は重みの中に握られたまま」と著者自身が結論。ChatGPT は実在しない図書館・文献を捏造（ハルシネーション）する例が Pelling により多数示された。

## 批判・反証・現在の学術的評価（支持/否定/未決）

総合評価: **「VMS が言語的構造を持つ」という間接的結論は概ね支持。一方、特定の言語比定や『解読した』という主張はすべて否定または未決。**

- **Hauer & Kondrak (2016) のヘブライ語説 → 否定的評価が優勢**。
  - René Zandbergen（voynich.nu）の批判: (a) ヘブライ語22文字 vs Currier 翻字35文字の**字数不一致**を説明していない、(b) 分析対象が Currier-B 言語のみに偏る、(c) 翻字方式（Eva / Currier / FSG / v101）で統計が大きく変わるのに他方式で未検証、(d) 既知のヘブライ語に同手法を逆適用して VMS の統計を再現する検証がない、(e) **現代言語で訓練した分類器を 15 世紀の文書に適用できる保証がない**（中世学者からの根本批判）。著者自身も「アナグラムと言語モデルが絡み合った副産物かもしれない」と慎重に留保しており、報道の過熱が内容を超えていた、というのが学界の受け止め。
- **教師なし埋め込み（Merrill / EPFL / liushang）→ 「構造の発見」としては支持、「解読」ではないと明確に限定**。
  - 最大の制約は**データの希少性（low-resource）**。word2vec/fastText は本来「巨大コーパス」前提で、VMS は約 3.5 万語・語彙約 8 千語と桁違いに小さい。Merrill 自身、教師なし言語対応付け（MUSE）が失敗したと報告。EPFL 版も接尾辞クラスタが不完全と認める。つまり「接尾辞らしき規則性がある」までは言えるが、「その意味」は出せない。
- **Sterneck/Yale (2021) → 方法・結論ともに比較的堅実と評価**。挿絵・古文書学（筆写者識別）という**外部の独立証拠**と突き合わせて一致を示した点が強く、「VMS に意味内容がある」側の代表的な計算機的証拠として参照される。ただしこれも「内容の解読」ではなく「内容があることの傍証」にとどまる。
- **深層学習による Khojki 文字比較（Applied Soft Computing 2023）→ 未決〜慎重**。査読は通っているが、「字形が似ている」ことと「その言語で書かれている」ことは別問題であり、字形類似だけでは言語比定の決定打にならない。VMS 研究では字形・系統の主張は過去にも多数出ては退けられており、追試・独立検証が乏しい段階。
- **ChatGPT / LLM による翻訳 → ほぼ全面的に否定**。
  - Nick Pelling の評価: ChatGPT は「事実より *もっともらしく見える答え* を作る」装置であり、本質的にエンタメ。質問の形式が回答の形式を規定してしまい、空白を捏造で埋める。実在しない本草書を架空の図書館に配置し、矛盾を指摘されると謝罪して別の架空文献を出す、というハルシネーションを繰り返した。**復号鍵が未知の文書に対して LLM は原理的に翻訳できない**（学習データに「正解の対訳」が存在しないため）。
- **GPT-0 等の自前 Transformer → 「言語モデルとして VMS を学習できる」ことの実証としては妥当だが、解読力はゼロ**。著者自身が意味抽出に失敗したと明言。低エントロピーという観察は価値があるが、これは「VMS が何語か」ではなく「VMS の生成過程がどんな統計的性質を持つか」という別レイヤーの知見。

## ヴォイニッチ解読への含意（この研究群が解読の土台にどう効くか）

- **「言語 vs ホークス（無意味な捏造）」論争の天秤を、ゆるやかに『言語側』へ傾けた**。NMF のトピック一致・埋め込みの接尾辞クラスタ・Transformer が学習可能であることは、いずれも「VMS は単なるランダム文字列ではなく、内部に再現可能な統計的・主題的構造を持つ」ことの独立した傍証になる。これは解読を志す者にとって「解く価値のある対象である」という前提を強める。（ただし 2022 年の Yale の別実験では、被験者に無意味テキストを作らせると VMS と同じ統計特性が出たという「ホークス可能性」側の結果もあり、論争は決着していない。）
- **「どんな手法が *効かない* か」を明確化した**ことが、逆説的に最大の実用的貢献。すなわち (a) **現代言語で訓練した分類器を中世文書に当てる**のは危険、(b) **巨大コーパス前提の埋め込み手法**は VMS の希少データでは限界がある、(c) **復号鍵が未知の文書に LLM 翻訳は原理的に無力**、という3点は、今後の研究が踏むべきでない地雷を示す。
- **エントロピー・字形・トピック構造といった「測れる特徴量」を解読の制約条件として与える**。低エントロピー性は「採用しうる暗号・言語モデルの候補を絞り込む」フィルタとして機能する。将来、人手の古文書学・暗号学的仮説（翻字規約、語の境界、行頭効果など）と機械学習を組み合わせる際、これらの統計指標が「仮説が正しければ満たすべき性質」のチェックリストになりうる。
- **総じて、2020 年代の機械学習・LLM は『解読の鍵』ではなく『解読対象の性質を精密に記述する道具』として効く**。単体で答えを出す段階にはなく、外部証拠（放射性炭素年代＝15世紀初頭、挿絵、筆写者識別、古文書学）と統合して初めて意味を持つ、というのが現時点の学術的コンセンサスに最も近い見方である。

## 出典（URL・書誌）

取得日: いずれも 2026-06-25。

- Bradley Hauer & Grzegorz Kondrak, "Decoding Anagrammed Texts...", TACL（2016）の概説と批判 — René Zandbergen, voynich.nu: http://www.voynich.nu/misc/misc_01.html （Zandbergen による Hauer & Kondrak の手法・批判の整理）
- Hauer & Kondrak のヘブライ語説に対する学界の懐疑（Lisa Fagin Davis ら中世学者のコメント）— Artnet News: https://news.artnet.com/art-world/ai-decode-voynich-manuscript-1241105
- 同・報道と native speaker による否定的評価 — The Times of Israel: https://www.timesofisrael.com/scientists-claim-to-crack-an-elusive-centuries-old-code-and-its-hebrew/
- 同・大学広報 — University of Alberta: https://www.ualberta.ca/en/science/news/2018/january/ai-used-to-decipher-ancient-manuscript.html ／ Phys.org: https://phys.org/news/2018-01-ai-uncover-mystery-voynich-manuscript.html
- William Merrill, "Voynich2Vec: Word2Vec Analysis of the Voynich Manuscript"（2018, fastText 教師なし埋め込み）: https://lambdaviking.com/blog/2018/voynich2vec/
- Rachel Sterneck ほか（Yale）, "Topic Modeling in the Voynich Manuscript"（2021, LDA/LSA/NMF）— arXiv:2107.02858: https://arxiv.org/pdf/2107.02858 ／ ResearchGate: https://www.researchgate.net/publication/353067029_Topic_Modeling_in_the_Voynich_Manuscript
- EPFL 機械学習講義プロジェクト, "Word Embeddings for the Morphosyntactic Analysis of the Voynich Manuscript"（2022, word2vec/fastText・接尾辞クラスタ）: https://www.epfl.ch/labs/mlo/wp-content/uploads/2022/10/crpmlcourse-paper1311.pdf （注: PDF 本文の自動抽出は未確認。タイトル・所在のみ確認）
- "Analysis of Voynich Manuscript Based on NLP Approaches"（liushang, word2vec＋データ拡張・同義語ベクトル角度）: https://liushang1997.github.io/voynich.html
- "Softcomputing in identification of the origin of Voynich manuscript by comparison with ancient dialects"（2023, Applied Soft Computing, 深層学習による字形比較・Khojki 類似）— ScienceDirect: https://www.sciencedirect.com/science/article/pii/S1568494623002351 ／ HAL（全文PDF）: https://hal.science/hal-04572644v1/file/1-s2.0-S1568494623002351-main.pdf
- Nick Pelling, "ChatGPT and the Voynich Manuscript..."（2023, LLM の限界・ハルシネーション批判）— Cipher Mysteries: https://ciphermysteries.com/2023/02/18/chatgpt-and-the-voynich-manuscript
- oklo / Greg, "The Voynich Manuscript"（2025, nanoGPT による "GPT-0"・低エントロピー観察）: https://oklo.org/2025/03/02/the-voynich-manuscript/
- 深層学習による Khojki 文字類似・Yale の構造分析等の二次的整理 — Voynich manuscript, Wikipedia（英語版）: https://en.wikipedia.org/wiki/Voynich_manuscript

### 不確実・未確認の注記
- EPFL の PDF（crpmlcourse-paper1311.pdf）は本文を機械抽出できず、タイトル・テーマ・所在のみ確認。著者個人名・正確な数値結果は**未確認**。
- liushang のプロジェクトは**著者名・発表年がページ上に明記されておらず未確認**（個人の学習プロジェクトと推定）。
- "GPT-0"（oklo.org）および各種 ChatGPT 実験は**査読を経ていない個人実験・ブログ**であり、学術的に検証された結果ではない点に留意（手法・観察の紹介として扱い、結論を断定しない）。
- Applied Soft Computing (2023) の Khojki 類似は査読済みだが、独立した追試・反証の有無は**未確認**。
- 「Old Turkish（古テュルク語）で解読された」「medieval Galician で解読された」等の *特定言語での解読成功* を謳う 2020 年代の主張（検索で散見）は、いずれも主流学界での査読・受容が**未確認**であり、本稿では「解読成功」として採用しない。
