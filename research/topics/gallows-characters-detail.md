# gallows 文字と benched gallows の詳細

ヴォイニッチ手稿（VMS）の文字体系の中でもっとも目立つ「gallows（絞首台）文字」と、その派生形である「benched gallows（台座付き gallows）」についての調査メモ。焦点は EVA 表記の k / t / p / f、benched 形（cth / ckh / cph / cfh）、行頭・段落頭での出現傾向、装飾的に引き伸ばされた gallows。

調査日: 2026-06-25

---

## 誰が / いつ / どこで（媒体）

gallows 文字は特定の一人が発見・命名したものではなく、複数の研究者の議論の蓄積で性格づけられてきた。本メモが直接参照した主な論者と媒体は以下。

- **William F. Friedman / Prescott Currier ら初期の暗号解読者**（1970年代）— Currier (1976) が gallows 文字の位置依存性（段落頭・行頭での偏在）を指摘。文字配置の統計的な制約を最初期に記述した。
- **Mary D'Imperio**（『The Voynich Manuscript: An Elegant Enigma』1978）— split gallows（分割 gallows）が「段落の最初の行とラベルにしか現れない」と記述。
- **EVA（Extensible/European Voynich Alphabet）の考案者 René Zandbergen と Gabriel Landini**（1990年代）— gallows を k / t / p / f、benched 形を ckh / cth / cph / cfh と表記する転写体系を定義。公式解説は voynich.nu（René Zandbergen）。
- **J.K. Petersen**（ブログ Voynich Portal、2016年〜）— gallows の単ループ/二重ループ分類、段落頭での出現頻度集計、pilcrow（段落記号）/ capitula（章節記号）との機能的類比を提示。
- **Nick Pelling**（ブログ Cipher Mysteries）— single-leg gallows（EVA p）の段落頭偏在（"Tiltman behavior"）の定量化（2020-08-29）、gallows の発展段階仮説（2025-07-12）。
- **"JB"**（ブログ Computational Attacks on the Voynich Manuscript、2021-06-24）— gallows と benched gallows の「次の gallows までの介在文字数」の統計分析。

---

## 主張・手法・主要な貢献の要約

### (1) gallows 文字とは何か（EVA 表記と形）

gallows 文字は、他の大多数の文字より上方に高く突き出る（ascender を持つ）4種の基本形で、中世写本の通常の文字・略号には類例が乏しいとされる。EVA 転写では次の対応がある。

- **EVA t / k** — ギリシャ文字 π（パイ）に似た形（左右2本の脚に水平の横棒）。
- **EVA p / f** — 「P」に似た形（脚＋ループ）。p / f は t / k と異なり「カールした横棒（curly crossbar）」を持つ点で視覚的に区別される。

ループ数による分類（J.K. Petersen）:
- **二重ループ形**: EVA p（P 形）と EVA t（π 形）
- **単ループ形**: EVA f（P 形）と EVA k（π 形）

（注意: 「k/t が単ループか二重か」の対応づけは解説者によって表現がぶれる。voynich.nu の標準解説では k=π形の一方・t=π形の他方、p/f=P形の一方/他方、という幾何的な命名であり、ループ数そのものが EVA 文字名を決めるわけではない。Petersen の「単/二重ループ」分類は彼独自の整理として読むのが安全。）

### (2) benched gallows（台座付き gallows）とは

gallows に「bench（ベンチ＝EVA の ch に相当する形）」が組み合わさった派生形。EVA では基本 gallows を c と h で挟む形で表記する。

- benched 形: **cth / ckh / cph / cfh**（= 大文字略記で T / K / P / F とも呼ばれる）
- EVA が「ch」を2つの半文字（c と h）として設計したのは、横棒を貫通させる（struck-through）gallows を c と h で挟んで表記できるようにするため。すなわち T → cth、K → ckh、F → cfh、P → cph。

### (3) 行頭・段落頭での出現と装飾的 gallows

- 段落はほぼ必ず gallows 文字で始まる。Petersen は「段落の **94%** が gallows 文字で始まった」と集計（herbal 系を中心とした観察）。
- 段落頭の冒頭文字はしばしば通常より大きく書かれ、追加のカール（curl）や点（dot）で装飾される。一部の gallows は「意味的というより装飾的に見える余分なループ」を持つ。
- 一部の gallows は複数文字にまたがって横に引き伸ばされる（"stretch over several letters"）。Petersen はこれを、中世写本の capitula が強調や紙面調整のため複数文字にまたがる慣行に類比した。
- **split gallows（分割 gallows）**: D'Imperio (1978) によれば段落の最初の行とラベルにのみ現れる、極めて限定的な分布。
- **ligature（合字）**: Currier の観察として「合字は段落頭には決して現れず、行頭にもほとんど現れない」。gallows 本体とは逆の分布を示す。

---

## 具体例・根拠

### 段落頭での gallows 種別の頻度（J.K. Petersen, fol.1r–57r, 219段落）

- EVA-p: 85回
- EVA-t: 66回
- EVA-k: 40回
- EVA-f: 15回

→「二重ループの gallows は単ループのものより段落頭で多く出る」。最も装飾的な形ほど多い、という観察。

### single-leg gallows（EVA p）の段落頭偏在（Nick Pelling, 2020）

- Quire 20 では「段落が EVA p で始まる確率 = 161/292 = 55.14%」。一方、それ以外の位置では p は全グリフの約 1.03% に過ぎない。
- すなわち EVA p は「Q20 段落の最初のグリフとして現れる確率が、他の位置の約 55倍」。
- この「段落の最初の行に偏在し、それ以外ではめったに現れない」挙動を Pelling は暗号解読者 John Tiltman にちなみ "Tiltman behavior" と呼ぶ。手稿の段落のある全セクションで持続する。
- いわゆる Neal keys（p を含む語が隣接して対になる現象）は上段で約 5.4%（統計的期待値の約2倍）だが、Pelling はこれを隣接そのものより段落頭偏在の副産物と解釈。

### gallows 間の介在文字数（"JB", 2021・計算的攻撃ブログ）

行をまたがず、空白を除いて「ある gallows から次の gallows までの介在グリフ数」を集計。

- **非 benched（裸の）gallows**: 最頻値は文字種で異なり、EVA p / f は 7 / 6、t / k はともに 5。半値全幅（FWHM）はおよそ 6 前後に集まる。0個（gallows 隣接）は「英語で大文字が連続するように非常に稀」。
- **benched gallows**: 次の gallows までの介在グリフ数は最頻値 **3**、FWHM は 3〜4。裸の gallows（典型 5〜7）より明確に短い。
- 非 benched では「curly crossbar の有無（p/f か t/k か）」が分布に相関するが、benched では相関しない。

### pilcrow / capitula 仮説（J.K. Petersen）

gallows が「ある場面では文字グリフ、別の場面では pilcrow（段落記号）や capitula（章節記号）のような構造マーカーとして二重機能している」可能性を提起。論拠の一つは、もし純粋にアルファベット文字なら、50〜100ページ超の中世の一覧・暦・索引でももっと多様性が出るはずなのに、段落頭が4種の gallows に集中しすぎている、という点。

### 発展段階仮説（Nick Pelling, 2025）

gallows（EVA t/k/p/f）が15世紀の暗号システムの進化・融合として段階的に生じたとする思弁的仮説（5段階）。要点は (1) t/k が「暗号アルファベット選択子」として段落頭の飾りに偽装、(2) p/f が攪乱用のダミー選択子、(3) k が行頭の縦方向転置トークンに、(4) t が段落中心の転置トークンに発展、(5) 円形図のページは行・段落構造が使えないため別系統の冗長暗号（ok/yk/ot/yt）を要した、というもの。あくまで仮説。

---

## 批判・評価・現在の位置づけ（支持/否定/未決）

- **事実として広く支持**:
  - gallows 文字（4基本形）と benched 形の存在、EVA 表記（k/t/p/f と ckh/cth/cph/cfh）は転写の標準として確立。**支持（確立）**。
  - gallows が段落頭・最初の行に強く偏在すること、装飾的に大きく/引き伸ばして書かれる例があることは、Currier 以来繰り返し再現された観察。**支持（強い経験的裏づけ）**。
  - single-leg gallows（p）の段落頭偏在（Tiltman behavior）は定量的に再現性が高い。**支持**。
- **解釈は未決**:
  - gallows が「文字」なのか「構造マーカー（pilcrow/capitula）」なのか、あるいは両方かは未解決。Petersen 自身も問いの形で提示しており断定していない。**未決**。
  - benched gallows が裸の gallows の単なる字形変種なのか、別の言語的/暗号的単位なのかは未確定。介在文字数の差（3 vs 5〜7）は機能差を示唆するが、原因は不明。**未決**。
  - Pelling の発展段階仮説は単独研究者の思弁であり、外部証拠による裏づけは乏しい。**未確認（仮説段階）**。
- **方法論上の注意**:
  - 統計は転写（EVA など）と対象フォリオ・セクションの取り方に依存し、論者ごとに集計範囲が異なる（例: Petersen は fol.1r–57r、Pelling は Quire 20）。数値の単純比較には注意が必要。
  - 「単ループ/二重ループ」と EVA 文字名の対応づけは解説者により記述がぶれるため、一次的には voynich.nu の幾何的命名（π形=t/k、P形=p/f）を基準にするのが安全。

---

## ヴォイニッチ解読への含意

- gallows の段落頭・行頭への強い偏在は、Voynichese が「自由なテキスト」ではなく、ページ・段落・行という**レイアウト構造に依存した規則**を内包することを示す。これは自然言語の素直な転写説に対する制約条件であり、同時にホークス（hoax）説に対しても「無秩序な落書きではなく規則的」という反証材料になり得る。
- benched gallows と裸の gallows で「次の gallows までの距離」が体系的に異なることは、両者が等価な字形変種ではなく、語構造・行構造の中で異なる役割を担う可能性を示唆する。解読モデルはこの差を説明できる必要がある。
- もし gallows の一部が pilcrow/capitula 的な「構造マーカー」だとすれば、それらは音価を持たない区切り記号として転写・統計から除外すべきことになり、語頻度・エントロピー解析の前処理に影響する。逆に純粋な文字なら、その極端な位置依存は強い綴り規則（あるいは位置依存暗号）の証拠となる。
- 装飾的・引き伸ばされた gallows は、字形の差が必ずしも別の符号を意味しない（書記者の装飾的自由）可能性を示し、字形の細分をどこまで意味の差として扱うか（glyphhood の問題）という転写設計の根本問題に直結する。

---

## 出典（URL・書誌）。取得日 2026-06-25

- René Zandbergen, "Voynich MS - Analysis - Characters", voynich.nu — http://www.voynich.nu/a2_char.html （Currier・D'Imperio の段落頭/行頭・split gallows の記述を含む）
- René Zandbergen, "Voynich MS - Text Analysis - the Writing System", voynich.nu — http://voynich.nu/writing.html （gallows = f/p/k/t、benched/pedestalled = cfh/cph/ckh/cth、Cappelli 1912 との比較）
- "JB", "The Gallows and Benched Gallows", Computational Attacks on the Voynich Manuscript（2021-06-24）— https://voynichattacks.wordpress.com/2021/06/24/the-gallows-and-benched-gallows/ （介在文字数の統計: 裸 5〜7、benched 3）
- Nick Pelling, "The Mystery of the Single Leg Gallows...", Cipher Mysteries（2020-08-29）— https://ciphermysteries.com/2020/08/29/the-mystery-of-the-single-leg-gallows （EVA p の段落頭偏在、Tiltman behavior、Q20 統計）
- Nick Pelling, "Towards a secret history of Voynichese gallows...", Cipher Mysteries（2025-07-12）— https://ciphermysteries.com/2025/07/12/towards-a-secret-history-of-voynichese-gallows （発展段階仮説、思弁）
- J.K. Petersen, "gallows characters" タグ, Voynich Portal — https://voynichportal.com/tag/gallows-characters/ （単/二重ループ分類、段落頭頻度 p85/t66/k40/f15）
- J.K. Petersen, "More About Those Puzzling Pilcrows", Voynich Portal（2016-03-11）— https://voynichportal.com/2016/03/11/more-about-those-puzzling-pilcrows/ （pilcrow/capitula 仮説、装飾的ループ、引き伸ばし gallows、段落の94%が gallows 始まり）
- Mary D'Imperio, "The Voynich Manuscript: An Elegant Enigma"（1978）— split gallows の限定分布（voynich.nu 経由で参照、原典本文は本調査では未確認）
- Prescott Currier の観察（1976）— 合字の段落頭・行頭からの排除、特定文字の段落最初行への90〜95%偏在（voynich.nu 経由で参照）

※ D'Imperio・Currier の一次文献本文は本調査では直接確認しておらず、voynich.nu の引用を介した二次参照である点に注意。
