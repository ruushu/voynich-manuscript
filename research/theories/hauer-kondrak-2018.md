# Hauer & Kondrak のアルゴリズム解読 (2018)

## 提唱者・著者 / 発表年 / 媒体

- 著者: ブラッドリー・ハウアー (Bradley Hauer)、グジェゴシュ（グレッグ）・コンドラック (Grzegorz / Greg Kondrak)。いずれもカナダのアルバータ大学コンピューティングサイエンス学科（ハウアーは当時大学院生、コンドラックは自然言語処理を専門とする教授）。
- 論文タイトル: 「Decoding Anagrammed Texts Written in an Unknown Language and Script（未知の言語・文字で書かれたアナグラム化テキストの解読）」。
- 発表媒体・年: 学術査読誌 *Transactions of the Association for Computational Linguistics (TACL)*, Vol. 4, pp. 75–86。論文自体は **2016年** に出版された。
- 「2018年」と呼ばれるのは、2018年1月にアルバータ大学のプレスリリースをきっかけに「AIがヴォイニッチ手稿を解読した」という見出しで世界的に報道され、爆発的に話題になったため。論文の中身は2016年版と同じで、新たな研究成果が2018年に出たわけではない（媒体の取り上げ方が遅れて発火した）。

## 主張・手法の要約

この論文は本来「ヴォイニッチ解読論文」ではなく、**未知言語の暗号文から元の言語を機械的に同定し、アナグラム（文字並べ替え）暗号を自動で解く一般アルゴリズム**を提案するNLP（自然言語処理）論文である。ヴォイニッチ手稿はその「ケーススタディ（応用例の一つ）」として最後に扱われたにすぎない。

論文の主な3つの貢献:

1. **暗号文の言語同定**: 単一換字式暗号（モノアルファベティック暗号）でかけられた文書について、元の言語を判定する手法を3種類提案。最良の手法で **380言語に対して97%の正解率**を達成したと報告。学習データには「世界人権宣言（Universal Declaration of Human Rights）」の各言語版（約400言語分）を使用。
2. **アナグラム換字暗号の解読**: 単語内の文字が任意に並べ替えられた（アナグラム化された）換字暗号を解くアプローチを提示。5言語・50個の暗号文に対し **平均単語解読精度93%**を達成。
3. **ヴォイニッチ手稿への応用（ケーススタディ）**: 上記の手法を手稿に適用したところ、元の言語として **ヘブライ語**が最有力候補として示唆された、と報告。

ヴォイニッチへの適用が前提とした仮説（先行研究から借用したもの）:
- 手稿は **アルファグラム化**されている、つまり各単語の文字が**アルファベット順に並べ替え**られている（＝アナグラムの一種）。
- 母音が省略されている（子音表記中心。ヘブライ語のアブジャド的性質と整合させるため）。

手順としては、(1) 言語同定アルゴリズムにかけたところ、当初想定したアラビア語ではなく**ヘブライ語**が最有力と出た、(2) 各単語のアナグラムを解くアルゴリズムを冒頭10ページに適用、(3) 復元語のうち **80%超がヘブライ語辞書に存在**した、と主張する。

## 根拠と具体例

- 言語同定: 統計的アルゴリズムが400言語の候補からヘブライ語を最有力として返した。
- 辞書一致率: アナグラムを解いて復元した単語の **80%以上がヘブライ語辞書に登録**されていた（ただし「それらが文として意味をなすかは不明だった」と著者自身が留保）。
- 復元された冒頭の一文（最も有名な例）:
  - 著者らはヘブライ語学者を見つけられず、**ネイティブのヘブライ語話者に渡したが意味の通る訳にならなかった**ため、**Google翻訳**にかけた。
  - その結果、英訳として "She made recommendations to the priest, man of the house and me and people."（「彼女は祭司、家の主人、そして私と人々に提言をした」）という文が得られた。
  - コンドラック自身も「手稿の書き出しとしては妙な文だが、確かに意味は通る (a kind of strange sentence to start a manuscript but it definitely makes sense)」とコメント。
  - ただし、この訳に至る前に著者らは**綴りの修正を数か所（"a couple of spelling corrections"）加えている**ことを論文で認めている。

## 批判・反証・現在の学術的評価（否定が支配的）

現在の学術的評価は **「解読の成功ではない（否定的）」が圧倒的多数**。著者自身も論文内で結果に強い留保をつけており、「解読した」と断定したのは主にメディアの見出しであって論文ではない点に注意が必要。

著者自身の留保（最重要）:
- 論文は「これらの結果は、ヘブライ語がVMSの元言語であることの**魅惑的な手がかり**とも解釈できるし、**アナグラミングと言語モデルの組合せ的威力が生んだ単なるアーティファクト（人工的副産物）**とも解釈できる」と明記している。つまり著者自身「解読した」とは主張していない。
- コンドラック「古ヘブライ語の歴史家がいなければ、手稿の完全な意味は謎のまま」と述べ、確定的解読を主張していない。

主な批判（研究者別）:

- ルネ・ザントベルヘン (René Zandbergen, voynich.nu):
  - **アルファベットの不一致**: ヘブライ語は22文字、ヴォイニッチ（Currier翻字）は約35字。両者の対応づけが説明されておらず、一致が有意なのか不明。
  - **エントロピー問題**: ヴォイニッチは文字バイグラム（2文字連接）のエントロピーが異常に低い。アナグラム化だけではこの低さを説明できない。
  - **検証の欠落**: 「ヘブライ語＋単一換字＋アナグラム化」という想定手順を**実際のヘブライ語テキストに適用してヴォイニッチ風の統計が再現できるか**を著者は示していない。
  - **適用範囲の偏り**: 分析は手稿の約6割を占めるCurrier-B言語のみが対象。翻字方式（FSG, EVA, v101等）を変えれば結果が変わりうる。別の翻字での再現を強く推奨。

- ニック・ペリング (Nick Pelling, Cipher Mysteries):
  - 翻字の信頼性、トークン化（単語区切り）、候補言語の代表性、追加変換の未検証、変換手法の正当化不足、可読出力への過度な期待——という基礎的論点を**すべて飛ばしている**と指摘。
  - 先行研究（Philip Neal）が既に「ヴォイニッチ語は厳密なアルファベット順に従っていない」「自然言語に合わない文字反復パターンを示す」というアルファグラム説の致命的問題を指摘していた点を軽視している。
  - Google翻訳が未知の歴史テキストの信頼できる解釈を生めるのか、主観的修正を要し文法的にぎこちない出力を手稿の書き出しとするのは無理がある、と批判。

- 言語学者（Wellformedness ブログ, Kyle Gorman ら）:
  - 「母音なしヘブライ語＋アナグラム＋換字」という前提自体に**証拠がなく「方法なき信仰の飛躍 (method-free leap of faith)」**。
  - 最大の欠陥は **「MTデコーダがこの文を出すまで出力を後編集 (post-edit) した」** こと。現代の機械翻訳は「劣化した入力から局所的に整った文を生成する」のが得意なので、整った英文が出たこと自体は何も証明しない。
  - 著者自身が「手がかり or アーティファクト」と保留していることを引き、「ここには（解読の根拠は）何もない (there is nothing here)」と結論。

- ネイティブ/ヘブライ語学者の反応: 冒頭文をヘブライ語専門家が見たところ「一貫した文とは言えない」とされ、別解として「戒律と祭司（コーエン）が彼女のために行った、彼にとっての男、家へ、彼と彼の民の上に」など複数の読みが可能で確定しないと指摘された。

評価の総括: **学術的コンセンサスは「解読は成立していない（否定）」**。一般アルゴリズム（言語同定・アナグラム解読）としてのNLP的貢献は査読誌掲載相応に評価されるが、ヴォイニッチに関する結論部分は (1) 検証されていないアルファグラム仮説への依存、(2) 後編集とGoogle翻訳による後付け、(3) 統計的異常（低エントロピー）の未説明、により支持されていない。

## ヴォイニッチ解読への含意（この研究が土台にどう効くか）

- **方法論的な前進**: 「未知言語の暗号から元言語を機械的に同定する」「アナグラム暗号を自動で解く」という汎用NLP手法を確立した点は、ヴォイニッチに限らず暗号解読研究の道具立てとして有用。後続研究が「言語同定→候補絞り込み」を機械的に行う際の参照点になる。
- **しかし解読の土台にはならない**: ヴォイニッチへの結論（ヘブライ語＋アルファグラム）は前提自体が未検証で、後編集とGoogle翻訳に依存しているため、これを「解読の足場」として積み上げるのは危険。むしろ本件は **「強力な言語モデル＋並べ替えの自由度があれば、どんな入力からでも“それっぽい”平文が作れてしまう（過剰適合）」** という偽解読の典型例として、後続の解読主張（Cheshire 2019 等）を評価する際の**警告事例・反面教師**として機能する。
- **示唆される本筋の課題**: 批判者が共通して指摘するのは、派手なAI解読より先に「正しいトークン化、Currier方言の対応、行頭文字の信頼性、翻字方式の影響、低エントロピーの説明」という地味な基礎問題を詰めるべき、という点。ヴォイニッチ研究の真の土台はここにある。

## 出典（取得日: 2026-06-25）

- 原論文（ACL Anthology）: Bradley Hauer & Grzegorz Kondrak, "Decoding Anagrammed Texts Written in an Unknown Language and Script", TACL 4 (2016), pp. 75–86. https://aclanthology.org/Q16-1006/
- 原論文（MIT Press / TACL）: https://direct.mit.edu/tacl/article/doi/10.1162/tacl_a_00084/43346/Decoding-Anagrammed-Texts-Written-in-an-Unknown
- 原論文（Semantic Scholar, PDF含む）: https://www.semanticscholar.org/paper/Decoding-Anagrammed-Texts-Written-in-an-Unknown-and-Hauer-Kondrak/2ac74c8b9ee318444a0ae5d4cf54fe909d8529a5
- René Zandbergen, voynich.nu「Hauer and Kondrak (2016)」: http://www.voynich.nu/misc/misc_01.html
- Nick Pelling, Cipher Mysteries（批判記事, 2018-01-27）: https://ciphermysteries.com/2018/01/27/kondrak-hauer-finally-revealed-voynich-manuscripts-secrets-errrm-no-not-really-sorry
- Wellformedness ブログ「Another pseudo-decipherment of the Voynich manuscript」（言語学者による技術批判）: https://www.wellformedness.com/blog/another-pseudo-decipherment-voynich-manuscript/
- Phys.org「Using AI to uncover mystery of Voynich manuscript」（2018-01、冒頭文の英訳・コンドラック発言）: https://phys.org/news/2018-01-ai-uncover-mystery-voynich-manuscript.html
- Artnet News「Did Artificial Intelligence Really Decode the Voynich Manuscript? Some Leading Scholars Doubt It」: https://news.artnet.com/art-world/ai-decode-voynich-manuscript-1241105
- The Times of Israel「Scientists claim to crack an elusive centuries-old code -- and it's Hebrew」: https://www.timesofisrael.com/scientists-claim-to-crack-an-elusive-centuries-old-code-and-its-hebrew/
- CBC News（アルバータ大の主張報道）: https://www.cbc.ca/news/canada/edmonton/computer-scientist-claims-clues-to-deciphering-mysterious-voynich-manuscript-1.4503571
- University of Alberta / Folio（大学プレス記事、HTTP 403で本文直接取得は未確認、検索抜粋で内容確認）: https://www.ualberta.ca/en/folio/2018/01/using-ai-to-uncover-the-mystery-of-an-ancient-manuscript.html

### 未確認・留意点
- 原論文PDFの本文（数式・実装詳細・全例文一覧）は二次情報と抜粋で確認しており、全文精読による細部（例: アナグラム解法のスコアリング式の正確な定義）は未確認。
- アルバータ大Folio記事は取得時にHTTP 403で本文直接取得ができず、内容は検索結果の抜粋で補完した（一次本文の逐語確認は未完）。
- 「80%超がヘブライ語辞書に一致」「97%/93%の精度」は著者・報道の数値であり、本ファイルでは再計算・独立検証はしていない。
