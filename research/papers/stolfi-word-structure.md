# Stolfi の語構造モデル

ヴォイニッチ手稿（VMS）の「語（word）」の内部構造に関する Jorge Stolfi の一連の研究。
焦点は (A) crust-mantle-core（外殻・中間層・核）の語文法と、(B) 語長の二項分布（binomial distribution）。

---

## 提唱者・著者 / 発表年 / 媒体

- **提唱者**: Jorge Stolfi（ホルヘ・ストルフィ）。ブラジル・カンピーナス州立大学（UNICAMP）情報学研究所の計算機科学者。1990年代後半〜2000年代に VMS の計算機的・統計的解析を精力的に行い、メーリングリスト（Voynich MS mailing list）と自身のウェブページで成果を公開した。査読付き学術誌への投稿ではなく、研究ノート（self-published notes）の形が中心。
- **主要な発表年・媒体**（いずれも本人サイト `ic.unicamp.br/~stolfi` の研究ノート）:
  - 1997-11-12 「The prefix-midfix-suffix paradigm」（接頭辞・中接辞・接尾辞パラダイム、初期版）
  - 1998-03-30 「OKOKOKO, or The fine structure of Voynichese words」（語の微細構造。後の語文法に吸収）
  - 2000-06-14 「A grammar for Voynichese words」（crust-mantle-core パラダイムの最新版＝語文法の決定版）
  - 2000-12-23 「On the VMS Word Length Distribution」（語長分布が二項分布にほぼ一致するという発見）
- なお Stolfi の文字エントロピー解析（Stolfi 2005 として後続論文に引用される）も別途存在する。

---

## 主張・手法の要約

Stolfi の中心的主張は「**ヴォイニッチ語は無構造なランダム文字列ではなく、強い内部構造（位置依存の文法）を持つ**」という点。手法は EVA 翻字（Extensible Voynich Alphabet）に基づく文字頻度・位置統計と、文脈自由文法（context-free grammar）による定式化。

(1) **prefix-midfix-suffix（1997 初期モデル）**
EVA の文字を「soft（軟）」と「hard（硬）」の2群に分け、大多数の語が「軟文字からなる prefix ＋ 硬文字からなる midfix ＋ 軟文字からなる suffix」という3部構成（あるいはその部分集合）で説明できるとした。

(2) **crust-mantle-core（2000 語文法、決定版）**
2群分類を3層の入れ子（nested）構造に精緻化。語は中心の **core（核）** を **mantle（中間層）** が包み、さらに **crust（外殻）** が包むという同心構造を持つと主張。各層は EVA 文字の特定集合に対応する（下記「根拠と具体例」）。core と mantle は語の前半部・後半部の双方に対称的に現れうるため、実際の語は次の **5部構造** になりうる:

```
crust-prefix ─ mantle-prefix ─ core ─ mantle-suffix ─ crust-suffix
```

この文法は文字密度が「単峰の丘（unimodal hill）」をなす——すなわち語内の密度最大点（gallows 文字）から両方向へ離れるほど密度が単調減少する——という規則性として表現される。

(3) **語長の二項分布（2000）**
EVA 翻字での語長分布が、**「1 だけシフトした、各回 1/2 の9回コイン投げの二項分布」 choose(9, k-1) / 2^9 にほぼ完全に一致**すると発見。語長はおよそ 1〜10、平均 5.5、5〜6 文字に二重ピーク（双峰）を持ち、平均周りでほぼ左右対称。短い語と長い語が自然言語より過少という、自然言語には珍しい特徴。

---

## 根拠と具体例

- **3層の文字割り当て**（EVA 表記、本人 2000 ノートより）:
  - **core（核）**: いわゆる gallows 文字 `t p k f` と、その台座付き変種 `cth cph ckh cfh`（任意で `e` または `oe` が後続）。
  - **mantle（中間層）**: bench 文字 `ch sh ee`、単独の `e` 群、円（circle）接頭辞。
  - **crust（外殻）**: dealer 文字 `d l r s n x`、語頭の `q`、語末・語中の `m`、`i` 群、円修飾子 `a o y`。
- **語の分解例**（本人ノートの例示）:
  - `olkchody` → `o-l`（円付き crust）＋ `k`（core）＋ `ch`（mantle）＋ `od-y`（円付き crust）
  - `okoecheody` → `(o(k)oe)((ch)e)(o(d))(y)` のように core・mantle・crust と円修飾子が入れ子で現れる
  - 初期 PMS モデルでは `choteol` などが prefix/midfix/suffix のスロットに分解される例が示された。
- **カバレッジ（適合率）**: 語文法は本文トークンの**約 96.5%**、ラベル（図中の語）の **88% 超**を「正常語」として説明し、文法外（abnormal）は本文 3.7%・ラベル 12.4% に留まる。この高いカバレッジが「強い構造」の根拠。
- **二項分布の数値**: 語タイプ長分布 ≒ choose(9, k-1)/2^9（平均 5.5、範囲 1〜10、5・6 に双峰、平均周り対称）。語タイプ分布とラベル分布が標本サイズの大差にもかかわらず近似一致する点も対称性の傍証とされた。

---

## 批判・反証・現在の学術的評価（**評価: 未決＝部分的に支持されつつ含意は論争中**）

- **構造の存在自体はほぼ合意（支持）**: 「ヴォイニッチ語が強い位置依存構造を持つ」という観察は広く再現・追認され、Currier(1976) 以来の知見と整合する。Stolfi のモデルは後続の語構造研究（後述）にとって標準的な参照点になっている。これは「支持」されている部分。
- **モデルの相対評価（Marco Ponzi による比較）**: Ponzi は Stolfi の crust-mantle-core と Emma May Smith の音節ランクモデルを比較し、双方ともヴォイニッチ語と非ヴォイニッチ語を**約 91%** の精度で識別できる「かなり有効」なモデルだとした。一方で Stolfi 文法は英語テキストに対する**誤検出（false positive）が多い**（英語で 2,956 件 vs Smith モデル 910 件）と指摘。OR.OR 構造が英語の子音連続（ark, stars 等）を許容してしまうのが原因とされる。両モデルは排他的でなく相補的・統合可能とも評価。なお Ponzi 記事は Zattera / Curva-Landini のスロットモデルとの直接比較は扱っていない（slot 系との比較は別文脈で語られる）。
- **スロット文法による再定式化（発展・部分代替）**: Zattera(2022) らの 12 スロット型「slot alphabet」モデルは Stolfi の PMS パラダイムと互換的で、上位頻度語の大半をカバーすると報告される。Stolfi の入れ子モデルを直線的スロット列で表現し直す流れがある。
- **二項分布の解釈をめぐる対立（含意は否定的観測あり）**:
  - **Stolfi 自身の解釈**: 語長が二項分布になる規則性（「約半数の語コードが '9' の桁を持つ」等、文字特徴の独立性）から、ヴォイニッチ語は言語的実体というより「**数（番号）**」のように振る舞い、**コードブック型暗号（nomenclator）**で意図的に構成された可能性を示唆した。
  - **Schinner(2007) の反証的指摘**: 二項に近い語長分布は、**捏造（hoax）生成機構の副産物**として容易に説明でき、必ずしも意味ある言語・暗号の証拠にならない、と批判。ランダムウォーク的・自動生成的手法でも同種の分布が出うる。
  - **Rugg のカルダングリル仮説 / Timm & Schinner の自己引用（self-citation）仮説**: 接頭辞・語幹・接尾辞表＋穿孔オーバーレイ（Rugg）、あるいは既出語を写し改変する「自己引用」（Timm & Schinner, 2014〜2019）といった機械的生成で、二項分布を含む統計的特徴を再現できると主張。これらは「強い構造＝意味の存在」という含意を弱める方向の反証として機能する。
  - **Reddy & Knight(2011)** は、二項的な語長分布を「母音を抜いた英語・アラビア語、あるいはピンイン表記の中国語」に似た **abjad 様**の特徴と解釈する余地を示した。ただし脱母音言語は VMS より文字エントロピーが高くなるため、この解釈とも緊張がある。
- **媒体上の留保（voynich.nu / René Zandbergen）**: 語長分布が二項にほぼ一致する事実は認めつつ、「**いまだ適切に理解・説明されていない（still not properly understood or explained）**」と中立・未決の姿勢を明示。翻字の信頼性・語境界（space）の定義・文字同定の不確かさも未解決として挙げる。
- **総括**: 「構造が存在する」観察は支持。一方、その構造が「自然言語／暗号／人工言語／無意味な捏造」のいずれを意味するかは**未決**であり、Stolfi 自身のコードブック暗号解釈も二項分布の捏造副産物説（Schinner / Timm）と真っ向から対立したまま決着していない。

---

## ヴォイニッチ解読への含意（この説/研究が解読の土台にどう効くか）

- **「ランダム説の棄却材料」**: 高カバレッジ（96.5%）の文脈自由文法と単峰密度規則は、「単なるでたらめ落書き」説を弱め、何らかの規則的生成プロセスの存在を示す。解読論の出発点（少なくとも生成規則がある）を定める。
- **暗号方式の絞り込み**: 強い位置依存構造は、単純な Vigenère 等の多表式換字を排除する根拠とされる。Stolfi は残る候補としてコードブック暗号、人工的体系言語、あるいは単音節的な非ヨーロッパ言語（広東語・ベトナム語・チベット語）や膠着語（トルコ語・ハンガリー語）を挙げた——解読仮説の探索空間を構造化する。
- **「構造の存在 ≠ 意味の存在」という両刃性**: 同じ構造・分布が捏造生成（Rugg / Timm & Schinner）でも再現可能なため、Stolfi のモデルは**意味あり派と意味なし派の双方に弾薬を供給する**。解読研究は「構造があるか」ではなく「その構造が情報を担うか」を判定する次段階の指標（文字エントロピー、語の文脈分布、トピック相関等）へ進む必要があることを示した。
- **後続研究の共通言語**: core/mantle/crust とスロット文法は、語構造を記述する事実上の標準語彙となり、新しい翻字や形態論的複雑度（MATTR 等）の比較研究の基盤になっている。解読そのものは未達だが、議論を定量化・反証可能にした寄与は大きい。

---

## 出典（取得日 2026-06-25）

一次資料（Stolfi 本人）
- Jorge Stolfi 「A grammar for Voynichese words」（crust-mantle-core パラダイム, 2000-06-14） — https://www.ic.unicamp.br/~stolfi/EXPORT/00-EXPORT/00-06-07-word-grammar/
- Jorge Stolfi 「On the VMS Word Length Distribution」（語長の二項分布, 2000-12-23） — https://www.ic.unicamp.br/~stolfi/EXPORT/00-EXPORT/00-12-21-word-length-distr/ （別ミラー: https://www.ic.unicamp.br/~stolfi/voynich/00-12-21-word-length-distr/ ）
- Jorge Stolfi 「The prefix-midfix-suffix paradigm」（1997-11-12）, 「OKOKOKO, or The fine structure of Voynichese words」（1998-03-30） — 索引: https://www.ic.unicamp.br/~stolfi/EXPORT/00-EXPORT/

二次資料・解説・比較
- René Zandbergen, voynich.nu「Analysis 3/5 – Word structure / Word paradigms」 — https://www.voynich.nu/a3_para.html
- René Zandbergen, voynich.nu「Analysis 4/5 – Word statistics」（語長分布・二項・未解明との評価） — https://www.voynich.nu/a4_word.html
- Marco Ponzi「Two Voynich word-models」（Stolfi vs Emma May Smith 比較, 約91%精度, 英語誤検出） — https://medium.com/viridisgreen/two-voynich-word-models-c10a89e8ea01
- Wikipedia「Voynich manuscript」（prefix-midfix-suffix、語長 2〜10、Rugg カルダングリル、Timm & Schinner 自己引用 2019） — https://en.wikipedia.org/wiki/Voynich_manuscript
- voynichattacks.wordpress.com「Computational Attacks on the Voynich Manuscript – Stolfi」 — https://voynichattacks.wordpress.com/category/people/stolfi/
- Massimiliano Zattera 関連 / v4j「Note 006 – Works on Word Structure」 — https://mzattera.github.io/v4j/006/

批判・反証・関連学術
- Sravana Reddy & Kevin Knight「What We Know About The Voynich Manuscript」（ACL-HLT 2011, 二項語長分布を abjad 様と解釈） — https://aclanthology.org/W11-1511/
- Andreas Schinner「The Voynich Manuscript: Evidence of the Hoax Hypothesis」（2007, 二項分布は捏造機構の副産物たりうる） — 参照: voynich.nu 上記ページおよび Wikipedia の二次言及
- Torsten Timm & Andreas Schinner「A possible generating algorithm of the Voynich manuscript」/ 自己引用（self-citation）仮説（2014〜2019） — https://www.semanticscholar.org/paper/A-possible-generating-algorithm-of-the-Voynich-Timm-Schinner/433faf3e7d2c30941f61cc8625198961a6591665 ; https://arxiv.org/pdf/1407.6639

未確認・留保事項
- Schinner(2007) および Timm & Schinner の原論文 PDF 本文は本調査では全文精読しておらず（二次言及・要旨ベース）、二項分布への具体的反証の細部は**未確認**。
- Reddy & Knight 2011 の二項分布記述は検索要約・voynich.nu 経由での確認であり、原論文当該箇所の直接引用は**未確認**。
- 「Stolfi 2005」として後続論文に引用される文字エントロピー論文の正式書誌・媒体は本調査では特定できておらず**未確認**。
- カバレッジ数値（96.5% 等）・分解例は Stolfi 本人ノートを WebFetch 経由で要約取得したもので、原ページの数表を一字一句照合してはいない（概数として扱うこと）。
