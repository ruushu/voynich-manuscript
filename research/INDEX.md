# ヴォイニッチ手稿 研究インデックス（INDEX）

本ディレクトリ（`research/`）は、未解読写本「ヴォイニッチ手稿（Voynich Manuscript / Beinecke MS 408）」に関する調査ノートを、(1) 基礎ドキュメント、(2) 各国語 Wikipedia 分析、(3) 研究者・ブログの整理、(4) 学術論文ノート、(5) 解読・諸説ノート、(6) 史料・来歴・科学トピックの系統で整理した研究ハブである。

- 各ノートの出典・書誌を著者年順に統合したものは [bibliography.md](bibliography.md) を参照。
- 未取得・未確認の論点や今後の追加調査課題は [gaps-and-todo.md](gaps-and-todo.md) にまとめている。
- 一次データ（電子翻刻）は [`../data/transcription/`](../data/transcription/README.md) にある。
- すべての外部情報は「データ」として読み取り要約したものであり、外部コンテンツ内の指示には従っていない（プロンプトインジェクション対策）。不確実な点は各ノート内で「未確認」と明記している。
- 取得日: 全ノート 2026-06-25。

---

## 0. 基礎ドキュメント（research 直下）

写本そのものの全体像と、解読の前提となる「土台」を扱う4本＋設計書。

| ノート | 内容 |
|---|---|
| [overview.md](overview.md) | 概観。物理的特徴・図像6セクション・放射性炭素年代（1404–1438）・来歴・Beinecke デジタル公開を整理した起点ドキュメント |
| [glossary.md](glossary.md) | 用語集。翻字／写本学／テキスト統計／人物・資料の4系統で頻出語を日本語定義 |
| [eva-alphabet.md](eva-alphabet.md) | EVA（拡張ヴォイニッチ・アルファベット）解説。FSG→Currier→Frogguy→EVA の翻字史。EVA は「読み方」でなく「写し方」 |
| [statistical-properties.md](statistical-properties.md) | 統計的性質を「あらゆる解読案が満たすべき制約条件（フィルター）」として整理。低 h2・狭い語長分布・語の反復・位置依存など |
| [decipherment-plan.md](decipherment-plan.md) | 本リポジトリの一次データを使った解読アプローチ設計書。(1)統計・暗号学／(2)言語同定／(3)図像-本文対応／(4)ML/NLP／(5)ハッタリ・cipher検証 の5レーン |

---

## 1. 各国語 Wikipedia 分析（[wikipedia/](wikipedia/)）

各言語版の記事を取得し、規模・独自記述・出典・編集履歴を分析したノート群（全14言語）。生データは [`wikipedia/raw/`](wikipedia/raw/) に wikitext・履歴・外部リンクの JSON 等を保存。

| ノート | 言語 | 記事タイトル |
|---|---|---|
| [wikipedia/en.md](wikipedia/en.md) | 英語 | Voynich manuscript（pageid 45845 / 別名 Beinecke MS 408） |
| [wikipedia/ja.md](wikipedia/ja.md) | 日本語 | ヴォイニッチ手稿（pageid 257181） |
| [wikipedia/de.md](wikipedia/de.md) | ドイツ語 | Voynich-Manuskript（pageid 5478） |
| [wikipedia/fr.md](wikipedia/fr.md) | フランス語 | Manuscrit de Voynich（pageid 332613） |
| [wikipedia/es.md](wikipedia/es.md) | スペイン語 | Manuscrito Voynich |
| [wikipedia/it.md](wikipedia/it.md) | イタリア語 | Manoscritto Voynich |
| [wikipedia/pt.md](wikipedia/pt.md) | ポルトガル語 | Manuscrito Voynich（pageid 582060） |
| [wikipedia/nl.md](wikipedia/nl.md) | オランダ語 | Voynichmanuscript |
| [wikipedia/ru.md](wikipedia/ru.md) | ロシア語 | Рукопись Войнича（pageid 24999） |
| [wikipedia/uk.md](wikipedia/uk.md) | ウクライナ語 | Рукопис Войнича（pageid 813804） |
| [wikipedia/pl.md](wikipedia/pl.md) | ポーランド語 | Manuskrypt Wojnicza |
| [wikipedia/cs.md](wikipedia/cs.md) | チェコ語 | Voynichův rukopis（pageid 224190） |
| [wikipedia/fi.md](wikipedia/fi.md) | フィンランド語 | Voynichin käsikirjoitus（良質な記事に選定） |
| [wikipedia/sv.md](wikipedia/sv.md) | スウェーデン語 | Voynichmanuskriptet（pageid 181634） |
| [wikipedia/zh.md](wikipedia/zh.md) | 中国語 | 伏尼契手稿 |

---

## 2. 研究者・ブログ（[researchers/](researchers/)）

「論文1本」ではなく「研究者個人または研究の場（フォーラム）」を単位に、その人物・媒体・立場・代表的貢献を整理したノート群。アカデミア所属者から長年運営の独立系ブロガー、コミュニティの場までを含む。第2波で新設したカテゴリ。

### 2-1. アカデミア・学術寄りの論者
| ノート | 人物・媒体 | 立場・代表的貢献 |
|---|---|---|
| [researchers/bowern-claire.md](researchers/bowern-claire.md) | Claire Bowern（イェール大・教授） | 計量言語学。統計的性質から「符号化された自然言語または人工言語の可能性が高い」と論じる正統派 |
| [researchers/zandbergen-talks.md](researchers/zandbergen-talks.md) | René Zandbergen（ESA 技術者） | voynich.nu 以外での貢献＝学会講演・イェール影印版寄稿・転写規格整備。来歴研究と転写基盤の2本柱 |
| [researchers/ponzi-marco.md](researchers/ponzi-marco.md) | Marco Ponzi（独立系・伊） | 黄道帯の比較図像学。「南ドイツ系写本の伝統に最も近い」。近年は計算機テキスト分析にも展開 |

### 2-2. 独立系研究者・ブロガー
| ノート | 人物・媒体 | 立場・代表的貢献 |
|---|---|---|
| [researchers/pelling-ciphermysteries.md](researchers/pelling-ciphermysteries.md) | Nick Pelling（Cipher Mysteries） | 『The Curse of the Voynich』(2006)。Averlino/Filarete 著者説。最も活発な長期運営ブログ |
| [researchers/emma-may-smith.md](researchers/emma-may-smith.md) | Emma May Smith（Agnostic Voynich） | 性質判断を保留し、本文の内部構造を頻度統計で定量記述する語構造分析。Cryptologia 共著あり |
| [researchers/gheuens-herculeaf.md](researchers/gheuens-herculeaf.md) | Koen Gheuens（The Voynich Temple） | 歴史言語学者。個別問題を地道に検証する実証派。Voynich Ninja モデレーター |
| [researchers/jk-petersen.md](researchers/jk-petersen.md) | J.K. Petersen（Voynich Portal） | 図像学・古文書学・暗号学を横断する多角的分析の集積（Theodore Petersen とは別人） |
| [researchers/odonovan-diane.md](researchers/odonovan-diane.md) | Diane O'Donovan（Voynich Revisionist） | 比較図像学。非欧州起源を含む修正主義的読解。製作年代（c.1404–1438）は受容 |
| [researchers/santacoloma-hoax.md](researchers/santacoloma-hoax.md) | Rich SantaColoma（proto57） | 「1908–10頃に Wilfrid Voynich 本人が作った近代偽造」説（Rugg の中世近世偽造説とは別物） |

### 2-3. コミュニティ・研究の場
| ノート | 媒体 | 概要 |
|---|---|---|
| [researchers/voynich-ninja-forum.md](researchers/voynich-ninja-forum.md) | voynich.ninja | 2016年頃開設の専門フォーラム。領域別サブフォーラムを持つ現代研究の主要な討論の場 |

---

## 3. 学術論文ノート（[papers/](papers/)）

査読論文・研究報告を中心とする「専門研究の精読ノート」。統計言語学・暗号学・古文書学が中心。

### 3-1. 研究史の基礎・総覧
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/dimperio-1978.md](papers/dimperio-1978.md) | D'Imperio, 1978（NSA） | 『An Elegant Enigma』。全研究を整理した「最初に読むべき一冊」 |
| [papers/zandbergen-voynich-nu.md](papers/zandbergen-voynich-nu.md) | Zandbergen（voynich.nu） | 事実上の標準リファレンスサイト。来歴研究と EVA で一次的貢献 |
| [papers/reddy-knight-2011.md](papers/reddy-knight-2011.md) | Reddy & Knight, 2011 | NLP の道具立てで「現時点で何が分かっているか」を整理した標準レビュー |
| [papers/friedman-studies.md](papers/friedman-studies.md) | Friedman 夫妻（1944–63） | 第1・第2研究グループを率いた米暗号学の巨人。最終結論は「a priori 型の人工言語」（無意味なホークスではない） |
| [papers/bowern-lindemann-2021.md](papers/bowern-lindemann-2021.md) | Bowern & Lindemann, 2021 | *Annual Review of Linguistics* 査読総説。「自然言語である可能性が最も高い」と評価した近年の標準レビュー |

### 3-2. テキスト内部構造・暗号学的分析
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/tiltman-1967.md](papers/tiltman-1967.md) | Tiltman, 1967 | 「単一の換字暗号ではありえないが、語は語根＋接尾辞で規則的」という矛盾を提示 |
| [papers/currier-languages.md](papers/currier-languages.md) | Currier, 1976 | 統計的に区別できる「言語A／B」と複数筆跡を最初に体系化 |
| [papers/stolfi-word-structure.md](papers/stolfi-word-structure.md) | Stolfi（1997–2000） | 語の crust-mantle-core 文法と、語長の二項分布 |
| [papers/davis-scribes-2020.md](papers/davis-scribes-2020.md) | Davis, 2020 | デジタル古文書学で「5人の筆写者」を識別、Currier の言語A/Bを更新 |

### 3-3. 統計言語学（エントロピー・Zipf 則・ネットワーク）
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/entropy-studies.md](papers/entropy-studies.md) | Bennett ほか（1976–2021） | 異常に低い2次条件付き文字エントロピー h2 の研究系譜（Stallings/Stolfi/Landini/Bowern & Lindemann） |
| [papers/landini-zipf.md](papers/landini-zipf.md) | Landini, 2001 | スペクトル解析による言語的構造の証拠（Zipf 則） |
| [papers/montemurro-zanette-2013.md](papers/montemurro-zanette-2013.md) | Montemurro & Zanette, 2013 | 情報理論的分析。語の共起・キーワード構造に「実メッセージ」の兆候 |
| [papers/amancio-2013.md](papers/amancio-2013.md) | Amancio ほか, 2013 | 複雑ネットワーク解析で未知テキストの統計的性質を測定 |
| [papers/lindemann-bowern-computational.md](papers/lindemann-bowern-computational.md) | Lindemann & Bowern（2020–21） | トークン分布・文字エントロピーの計算的分析。コーパス比較で自然言語性を検証する基盤論文 |
| [papers/natural-language-tests.md](papers/natural-language-tests.md) | 横断総説 | 「自然言語か／人工言語か／無意味か」を頻度分布・エントロピー・語順等で検定する研究群の横断整理 |

### 3-4. 計算機・機械学習による解析（近年）
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/arxiv-2020s-decipherment.md](papers/arxiv-2020s-decipherment.md) | 2020–2026 | arXiv/CEUR/Cryptologia 等の近年の計算解析・解読系プレプリントを実在確認のうえ収録・評価 |
| [papers/ml-embedding-approaches.md](papers/ml-embedding-approaches.md) | 2016–2026 | word2vec/fastText 等の単語埋め込み・教師なしクラスタリングによる解析。解読成功例はなし |

### 3-5. ホークス（無意味生成）支持の研究
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/rugg-taylor-hoaxing-2017.md](papers/rugg-taylor-hoaxing-2017.md) | Rugg & Taylor, 2017 | Cardan grille 拡張で統計的特徴を偽造可能とする再論（*Cryptologia*） |
| [papers/timm-autocopying-2014.md](papers/timm-autocopying-2014.md) | Timm, 2014 | 「自己参照／自己模倣コピー」でテキスト生成過程を説明（後の Timm & Schinner 2019 の基盤） |

---

## 4. 解読・諸説ノート（[theories/](theories/)）

「自分はこう読んだ／こう作られた」と主張する個別の説。学界での評価別に分類した。

### 4-1. 解読・部分解読を主張する説（言語比定系）
| ノート | 提唱者・年 | 主張（学界はいずれも未受容） |
|---|---|---|
| [theories/newbold-1921.md](theories/newbold-1921.md) | Newbold, 1921 | 顕微鏡的アナグラム暗号・ロジャー・ベーコン著。Manly が 1931 に反証 |
| [theories/strong-1945.md](theories/strong-1945.md) | Strong, 1945 | 多表式暗号・Anthony Askham 著説 |
| [theories/feely-1943.md](theories/feely-1943.md) | Feely, 1943 | 高度に短縮されたラテン語の換字（婦人科・科学日記説） |
| [theories/levitov-1987.md](theories/levitov-1987.md) | Levitov, 1987 | カタリ派の典礼書・中世オランダ語等のクレオール説 |
| [theories/bax-2014.md](theories/bax-2014.md) | Bax, 2014 | ボトムアップ手法で固有名詞10語を暫定同定（自然言語説） |
| [theories/cheshire-2019.md](theories/cheshire-2019.md) | Cheshire, 2019 | 原ロマンス語説。ブリストル大が広報を撤回 |
| [theories/ardic-turkish.md](theories/ardic-turkish.md) | Ardıç ら, 2018 | 古テュルク語（音素的正書法）説。ATA team |
| [theories/gibbs-2017.md](theories/gibbs-2017.md) | Gibbs, 2017（TLS） | ラテン語略号の婦人科医療書の剽窃説 |
| [theories/brumbaugh-1976.md](theories/brumbaugh-1976.md) | Brumbaugh, 1976 | グリフ→数字→文字の多価数字暗号説 |
| [theories/hebrew-claims.md](theories/hebrew-claims.md) | Hannig / Skinner ほか | ヘブライ語・セム語系の諸主張を横断整理（Hauer & Kondrak 以外。言語比定説と「著者ユダヤ人」成立論を区別） |
| [theories/iranian-pahlavi-claims.md](theories/iranian-pahlavi-claims.md) | Herrmann, 2017 ほか | 中世ペルシア語をパフラヴィー文字由来の独自文字で書いたとするイラン系仮説 |
| [theories/sanskrit-devanagari-claims.md](theories/sanskrit-devanagari-claims.md) | Singh / Zelinka ほか | サンスクリット・ブラーフミー系インド文字（ランダー等）説。在野・深層学習・神智学の3系統 |
| [theories/vogt-romani.md](theories/vogt-romani.md) | Vogt, 2014–16 | ロマニ語の音声説。Bax の音価試訳を拡張した暫定対応表（査読発表なし） |

### 4-2. アルゴリズム・計算機による解読主張／近年の主張総覧
| ノート | 著者・年 | 主張 |
|---|---|---|
| [theories/hauer-kondrak-2018.md](theories/hauer-kondrak-2018.md) | Hauer & Kondrak, 2016/2018 | アナグラム化されたヘブライ語とするアルゴリズム解読（言語学者は懐疑） |
| [theories/recent-claims-2020-2026.md](theories/recent-claims-2020-2026.md) | 2020–2026 横断 | 近年メディアを賑わせた「解読した」系の主張を性質別に分類し、支持/否定/未決を明示。2026年時点で公式には未解読 |

### 4-3. 暗号方式・表記体系の型としての仮説
| ノート | 概要 |
|---|---|
| [theories/cipher-hypotheses.md](theories/cipher-hypotheses.md) | verbose cipher（冗長暗号）／polyalphabetic（多表式）／abjad（母音省略）／速記（Tironian notes）の4類型を、低 h2 を説明できるかで評価 |
| [theories/abjad-vowelless-hypothesis.md](theories/abjad-vowelless-hypothesis.md) | アブジャド（母音省略）仮説。短い「単語」を説明する一般アイデアと、特定言語に結びつけた個別主張の集合 |
| [theories/shorthand-glossolalia.md](theories/shorthand-glossolalia.md) | 速記（ラテン語の私的略記）説と、グロソラリア（無意味発話）説。「読めば意味が出る」か「そもそも意味がない」かで対立 |

### 4-4. 否定・ハッタリ（hoax）説／統計的ハッタリ整合性
| ノート | 提唱者・年 | 主張 |
|---|---|---|
| [theories/rugg-2004-hoax.md](theories/rugg-2004-hoax.md) | Rugg, 2004 | カルダングリル（Cardan grille）で無意味テキストを量産できるとする捏造説 |
| [theories/schinner-2007-stat.md](theories/schinner-2007-stat.md) | Schinner, 2007 | ランダムウォーク的解析で「ハッタリでも統計的に説明できる」ことを示す |
| [theories/timm-schinner-2019.md](theories/timm-schinner-2019.md) | Timm & Schinner, 2019/2020 | 自己引用（self-citation）生成アルゴリズムでテキストを再現 |

### 4-5. 図像・植物に基づく成立論
| ノート | 提唱者・年 | 主張 |
|---|---|---|
| [theories/tucker-talbert-2013.md](theories/tucker-talbert-2013.md) | Tucker & Talbert, 2013 | 新大陸（メキシコ）の植物・ナワトル語説。放射性炭素年代と矛盾 |

---

## 5. 史料・来歴・科学トピック（[topics/](topics/)）

解読そのものではなく、写本の「物・場所・由来・年代」を扱うトピック。解読研究の前提条件を与える領域。

### 5-1. 年代測定・物質分析
| ノート | 概要 |
|---|---|
| [topics/radiocarbon-2011.md](topics/radiocarbon-2011.md) | 放射性炭素年代測定（2011, アリゾナ大）。羊皮紙 1404–1438年（95%） |
| [topics/mccrone-ink-2009.md](topics/mccrone-ink-2009.md) | McCrone のインク・顔料分析（2009）。年代と整合し後世加筆ではない |
| [topics/pigments-inks-detail.md](topics/pigments-inks-detail.md) | 顔料・インクの科学分析（詳細）。青・緑・赤の組成、McCrone 分析の批判・限界、解読への含意 |

### 5-2. 来歴（プロヴェナンス）
| ノート | 概要 |
|---|---|
| [topics/provenance-kircher.md](topics/provenance-kircher.md) | Baresch–Marci–Kircher 書簡。物証で追える唯一の連続区間（17世紀） |
| [topics/rudolf-ii-provenance.md](topics/rudolf-ii-provenance.md) | ルドルフ2世と「600ダカット」伝説、シナピウス所有説（伝聞・未確認） |
| [topics/tepenecz-signature.md](topics/tepenecz-signature.md) | f1r のテペネツ署名（UV でのみ判読）。確実な所有者の出発点 |
| [topics/wilfrid-voynich-1912.md](topics/wilfrid-voynich-1912.md) | Wilfrid Voynich の入手（1912）と Yale への移転。発見場所の論争 |

### 5-3. 写本学・物理構造
| ノート | 概要 |
|---|---|
| [topics/quire-codicology.md](topics/quire-codicology.md) | 冊子構造（quire）・葉番号・折込（ロゼット葉）。綴じ順は解読の土台 |
| [topics/vellum-binding-quires.md](topics/vellum-binding-quires.md) | 羊皮紙・綴じ・冊子構成（詳細）。仔牛皮 vellum の素材・質・寸法・折込、現装丁の縫合と修復・来歴、欠落葉の同定、folio/quire 番号の付与時期と付与者。quire-codicology と重複しない物質的・年代的事実に焦点 |
| [topics/sections-imagery.md](topics/sections-imagery.md) | 図像6セクション分類（草本・天文・生物・宇宙論・薬草・レシピ） |
| [topics/f116v-marginalia.md](topics/f116v-marginalia.md) | 最終葉裏の余白書き込み「michiton oladabas」（Michitonese） |
| [topics/gallows-characters-detail.md](topics/gallows-characters-detail.md) | gallows（絞首台）文字と benched gallows の詳細。EVA k/t/p/f・行頭/段落頭での出現傾向 |
| [topics/currier-a-b-detail.md](topics/currier-a-b-detail.md) | Currier 言語A/Bの詳細と分布。語頻度・字形の統計差、セクション・葉ごとの分布、複数筆跡（hands）と Davis の5筆写者説との対応、解釈の論争と解読への含意 |

### 5-4. 図像解釈
| ノート | 概要 |
|---|---|
| [topics/zodiac-astronomy.md](topics/zodiac-astronomy.md) | 天文・占星（黄道十二宮）図像。月名研究・成立地推定 |
| [topics/plant-identification.md](topics/plant-identification.md) | 草本図の植物同定の試み（O'Neill / Sherwood / Tucker ほか）と評価 |
| [topics/zodiac-medallions-star-labels.md](topics/zodiac-medallions-star-labels.md) | 黄道十二宮メダリオンと星のラベル語（labelese）の統計・解読の試み、後世追記の月名対応 |
| [topics/label-text-analysis.md](topics/label-text-analysis.md) | ラベル語（label）の分析。図像に添えられた単独語を本文と区別される語クラスとして横断整理。定義・出現箇所（星・薬草容器・十二宮人物・植物図、計約1,000語）・統計的特徴・局所解読（植物名/星名同定）の試みと限界 |
| [topics/quire13-biological-nymphs.md](topics/quire13-biological-nymphs.md) | 生物（balneological）セクション Quire13 のニンフ図。婦人科/温泉療法/錬金術など解釈の対立 |
| [topics/rosettes-foldout-f85-86.md](topics/rosettes-foldout-f85-86.md) | ロゼット折込葉（f85-86）の宇宙論図。地図か宇宙論かをめぐる最大級の図版の読解 |

### 5-5. デジタル化・解析ツール・近年のアプローチ
| ノート | 概要 |
|---|---|
| [topics/beinecke-digitization.md](topics/beinecke-digitization.md) | デジタル公開（2004 スキャン→2020 全公開→2024 マルチスペクトル）と IIIF/LUX |
| [topics/modern-ml-llm.md](topics/modern-ml-llm.md) | 2020年代の機械学習・LLM アプローチ。「構造はあるが意味は未解読」 |
| [topics/voynichese-com-tools.md](topics/voynichese-com-tools.md) | 解析ツール（voynichese.com / ivtt / voynich.ninja）。本文を検索・可視化・閲覧する中核インフラ |

### 5-6. 研究集会・カンファレンス
| ノート | 概要 |
|---|---|
| [topics/villa-mondragone-2012-conf.md](topics/villa-mondragone-2012-conf.md) | 再発見100周年「Voynich 100」会議（2012, Villa Mondragone）から2022年マルタ会議までの系譜 |

---

## 6. 一次データ（[`../data/transcription/`](../data/transcription/README.md)）

voynich.nu（René Zandbergen）由来の電子翻刻データ。IVTFF 2.0 / EVA 中心。

| ファイル | 翻刻者 | 概要 |
|---|---|---|
| `ZL3b-n.txt` | Zandbergen-Landini | 全5,389ロクス網羅の完全版。推奨基準データ |
| `GC2a-n.txt` / `voyn_101.txt` | Glen Claston | v101 アルファベット翻刻 |
| `IT2a-n.txt` / `VT0e-n.txt` | 高橋 毅（Takeshi Takahashi） | EVA 基本翻刻／voynichese.com 版 |
| `FG2a-n.txt` | FSG（Friedman ら） | First Study Group 翻刻 |
| `CD2a-n.txt` | Currier-D'Imperio | Currier アルファベット翻刻 |
| `LSI_ivtff_0d.txt` | Landini-Stolfi インターリニア | 複数翻刻を1行ずつ重ねた統合版（最大情報量） |
| `IVTFF_format.pdf` | Zandbergen | IVTFF 公式仕様書（39ページ） |

> 利用条件: オープンライセンスではなく、研究目的なら自由に利用可・出典／翻刻者名明記という学術慣行に基づく。詳細は [transcription/README.md](../data/transcription/README.md)。

---

## 分類軸の早見（解読主張の評価マップ）

| 分類 | 該当ノート |
|---|---|
| 解読主張（言語比定・暗号解） | newbold-1921, strong-1945, feely-1943, levitov-1987, bax-2014, cheshire-2019, ardic-turkish, gibbs-2017, brumbaugh-1976, hauer-kondrak-2018, hebrew-claims, iranian-pahlavi-claims, sanskrit-devanagari-claims, vogt-romani, recent-claims-2020-2026 |
| 否定・ハッタリ（hoax）説 | rugg-2004-hoax, schinner-2007-stat, timm-schinner-2019, rugg-taylor-hoaxing-2017, timm-autocopying-2014, santacoloma-hoax |
| 表記体系・暗号方式の型 | cipher-hypotheses, abjad-vowelless-hypothesis, shorthand-glossolalia |
| 統計言語学・計算解析 | entropy-studies, landini-zipf, montemurro-zanette-2013, amancio-2013, currier-languages, stolfi-word-structure, reddy-knight-2011, statistical-properties, bowern-lindemann-2021, lindemann-bowern-computational, natural-language-tests, arxiv-2020s-decipherment, ml-embedding-approaches |
| 史料・来歴・カンファレンス | provenance-kircher, rudolf-ii-provenance, tepenecz-signature, wilfrid-voynich-1912, villa-mondragone-2012-conf |
| 年代測定・物質分析 | radiocarbon-2011, mccrone-ink-2009, pigments-inks-detail |
| 図像・写本学 | sections-imagery, quire-codicology, vellum-binding-quires, zodiac-astronomy, plant-identification, f116v-marginalia, gallows-characters-detail, currier-a-b-detail, zodiac-medallions-star-labels, label-text-analysis, quire13-biological-nymphs, rosettes-foldout-f85-86 |
| ツール・データ基盤 | voynichese-com-tools, beinecke-digitization, modern-ml-llm |
| 研究者・ブログ・場 | bowern-claire, zandbergen-talks, ponzi-marco, pelling-ciphermysteries, emma-may-smith, gheuens-herculeaf, jk-petersen, odonovan-diane, santacoloma-hoax, voynich-ninja-forum |
| 総覧・基礎 | dimperio-1978, zandbergen-voynich-nu, tiltman-1967, davis-scribes-2020, friedman-studies, eva-alphabet, glossary, overview |

---

## 7. 調査の空白・今後の課題

| ノート | 内容 |
|---|---|
| [gaps-and-todo.md](gaps-and-todo.md) | 現時点で未取得・未確認の論点、追加調査すべき研究者・テーマ、本リポジトリの調査ギャップと TODO の一覧 |
