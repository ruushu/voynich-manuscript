# ヴォイニッチ手稿 研究インデックス（INDEX）

本ディレクトリ（`research/`）は、未解読写本「ヴォイニッチ手稿（Voynich Manuscript / Beinecke MS 408）」に関する調査ノートを、(1) 基礎ドキュメント、(2) 各国語 Wikipedia 分析、(3) 学術論文ノート、(4) 解読・諸説ノート、(5) 史料・来歴・科学トピックの5系統で整理した研究ハブである。

- 各ノートの出典・書誌を著者年順に統合したものは [bibliography.md](bibliography.md) を参照。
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

## 2. 学術論文ノート（[papers/](papers/)）

査読論文・研究報告を中心とする「専門研究の精読ノート」。統計言語学・暗号学・古文書学が中心。

### 2-1. 研究史の基礎・総覧
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/dimperio-1978.md](papers/dimperio-1978.md) | D'Imperio, 1978（NSA） | 『An Elegant Enigma』。全研究を整理した「最初に読むべき一冊」 |
| [papers/zandbergen-voynich-nu.md](papers/zandbergen-voynich-nu.md) | Zandbergen（voynich.nu） | 事実上の標準リファレンスサイト。来歴研究と EVA で一次的貢献 |
| [papers/reddy-knight-2011.md](papers/reddy-knight-2011.md) | Reddy & Knight, 2011 | NLP の道具立てで「現時点で何が分かっているか」を整理した標準レビュー |

### 2-2. テキスト内部構造・暗号学的分析
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/tiltman-1967.md](papers/tiltman-1967.md) | Tiltman, 1967 | 「単一の換字暗号ではありえないが、語は語根＋接尾辞で規則的」という矛盾を提示 |
| [papers/currier-languages.md](papers/currier-languages.md) | Currier, 1976 | 統計的に区別できる「言語A／B」と複数筆跡を最初に体系化 |
| [papers/stolfi-word-structure.md](papers/stolfi-word-structure.md) | Stolfi（1997–2000） | 語の crust-mantle-core 文法と、語長の二項分布 |
| [papers/davis-scribes-2020.md](papers/davis-scribes-2020.md) | Davis, 2020 | デジタル古文書学で「5人の筆写者」を識別、Currier の言語A/Bを更新 |

### 2-3. 統計言語学（エントロピー・Zipf 則・ネットワーク）
| ノート | 著者・年 | 概要 |
|---|---|---|
| [papers/entropy-studies.md](papers/entropy-studies.md) | Bennett ほか（1976–2021） | 異常に低い2次条件付き文字エントロピー h2 の研究系譜（Stallings/Stolfi/Landini/Bowern & Lindemann） |
| [papers/landini-zipf.md](papers/landini-zipf.md) | Landini, 2001 | スペクトル解析による言語的構造の証拠（Zipf 則） |
| [papers/montemurro-zanette-2013.md](papers/montemurro-zanette-2013.md) | Montemurro & Zanette, 2013 | 情報理論的分析。語の共起・キーワード構造に「実メッセージ」の兆候 |
| [papers/amancio-2013.md](papers/amancio-2013.md) | Amancio ほか, 2013 | 複雑ネットワーク解析で未知テキストの統計的性質を測定 |

---

## 3. 解読・諸説ノート（[theories/](theories/)）

「自分はこう読んだ／こう作られた」と主張する個別の説。学界での評価別に分類した。

### 3-1. 解読・部分解読を主張する説（言語比定系）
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

### 3-2. アルゴリズム・計算機による解読主張
| ノート | 著者・年 | 主張 |
|---|---|---|
| [theories/hauer-kondrak-2018.md](theories/hauer-kondrak-2018.md) | Hauer & Kondrak, 2016/2018 | アナグラム化されたヘブライ語とするアルゴリズム解読（言語学者は懐疑） |

### 3-3. 暗号方式の型としての仮説
| ノート | 概要 |
|---|---|
| [theories/cipher-hypotheses.md](theories/cipher-hypotheses.md) | verbose cipher（冗長暗号）／polyalphabetic（多表式）／abjad（母音省略）／速記（Tironian notes）の4類型を、低 h2 を説明できるかで評価 |

### 3-4. 否定・ハッタリ（hoax）説／統計的ハッタリ整合性
| ノート | 提唱者・年 | 主張 |
|---|---|---|
| [theories/rugg-2004-hoax.md](theories/rugg-2004-hoax.md) | Rugg, 2004 | カルダングリル（Cardan grille）で無意味テキストを量産できるとする捏造説 |
| [theories/schinner-2007-stat.md](theories/schinner-2007-stat.md) | Schinner, 2007 | ランダムウォーク的解析で「ハッタリでも統計的に説明できる」ことを示す |
| [theories/timm-schinner-2019.md](theories/timm-schinner-2019.md) | Timm & Schinner, 2019/2020 | 自己引用（self-citation）生成アルゴリズムでテキストを再現 |

### 3-5. 図像・植物に基づく成立論
| ノート | 提唱者・年 | 主張 |
|---|---|---|
| [theories/tucker-talbert-2013.md](theories/tucker-talbert-2013.md) | Tucker & Talbert, 2013 | 新大陸（メキシコ）の植物・ナワトル語説。放射性炭素年代と矛盾 |

---

## 4. 史料・来歴・科学トピック（[topics/](topics/)）

解読そのものではなく、写本の「物・場所・由来・年代」を扱うトピック。解読研究の前提条件を与える領域。

### 4-1. 年代測定・物質分析
| ノート | 概要 |
|---|---|
| [topics/radiocarbon-2011.md](topics/radiocarbon-2011.md) | 放射性炭素年代測定（2011, アリゾナ大）。羊皮紙 1404–1438年（95%） |
| [topics/mccrone-ink-2009.md](topics/mccrone-ink-2009.md) | McCrone のインク・顔料分析（2009）。年代と整合し後世加筆ではない |

### 4-2. 来歴（プロヴェナンス）
| ノート | 概要 |
|---|---|
| [topics/provenance-kircher.md](topics/provenance-kircher.md) | Baresch–Marci–Kircher 書簡。物証で追える唯一の連続区間（17世紀） |
| [topics/rudolf-ii-provenance.md](topics/rudolf-ii-provenance.md) | ルドルフ2世と「600ダカット」伝説、シナピウス所有説（伝聞・未確認） |
| [topics/tepenecz-signature.md](topics/tepenecz-signature.md) | f1r のテペネツ署名（UV でのみ判読）。確実な所有者の出発点 |
| [topics/wilfrid-voynich-1912.md](topics/wilfrid-voynich-1912.md) | Wilfrid Voynich の入手（1912）と Yale への移転。発見場所の論争 |

### 4-3. 写本学・物理構造
| ノート | 概要 |
|---|---|
| [topics/quire-codicology.md](topics/quire-codicology.md) | 冊子構造（quire）・葉番号・折込（ロゼット葉）。綴じ順は解読の土台 |
| [topics/sections-imagery.md](topics/sections-imagery.md) | 図像6セクション分類（草本・天文・生物・宇宙論・薬草・レシピ） |
| [topics/f116v-marginalia.md](topics/f116v-marginalia.md) | 最終葉裏の余白書き込み「michiton oladabas」（Michitonese） |

### 4-4. 図像解釈
| ノート | 概要 |
|---|---|
| [topics/zodiac-astronomy.md](topics/zodiac-astronomy.md) | 天文・占星（黄道十二宮）図像。月名研究・成立地推定 |
| [topics/plant-identification.md](topics/plant-identification.md) | 草本図の植物同定の試み（O'Neill / Sherwood / Tucker ほか）と評価 |

### 4-5. デジタル化・近年のアプローチ
| ノート | 概要 |
|---|---|
| [topics/beinecke-digitization.md](topics/beinecke-digitization.md) | デジタル公開（2004 スキャン→2020 全公開→2024 マルチスペクトル）と IIIF/LUX |
| [topics/modern-ml-llm.md](topics/modern-ml-llm.md) | 2020年代の機械学習・LLM アプローチ。「構造はあるが意味は未解読」 |

---

## 5. 一次データ（[`../data/transcription/`](../data/transcription/README.md)）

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
| 解読主張（言語比定・暗号解） | newbold-1921, strong-1945, feely-1943, levitov-1987, bax-2014, cheshire-2019, ardic-turkish, gibbs-2017, brumbaugh-1976, hauer-kondrak-2018 |
| 否定・ハッタリ（hoax）説 | rugg-2004-hoax, schinner-2007-stat, timm-schinner-2019 |
| 統計言語学 | entropy-studies, landini-zipf, montemurro-zanette-2013, amancio-2013, currier-languages, stolfi-word-structure, reddy-knight-2011, statistical-properties |
| 史料・来歴 | provenance-kircher, rudolf-ii-provenance, tepenecz-signature, wilfrid-voynich-1912 |
| 年代測定・物質分析 | radiocarbon-2011, mccrone-ink-2009 |
| 図像・写本学 | sections-imagery, quire-codicology, zodiac-astronomy, plant-identification, f116v-marginalia |
| 総覧・基礎 | dimperio-1978, zandbergen-voynich-nu, tiltman-1967, davis-scribes-2020, eva-alphabet, glossary, overview |
