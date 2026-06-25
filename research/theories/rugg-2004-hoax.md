# Rugg のカルダングリル捏造説 (2004)

## 提唱者・著者 / 発表年 / 媒体

- **提唱者**: Gordon Rugg（ゴードン・ラッグ、1955年生まれ）。英国の研究者で、キール大学（Keele University）の Knowledge Modelling Group（知識モデリング研究グループ）の責任者、オープン大学（Open University）の客員シニア研究員。フランス語・言語学の学位とリーディング大学（Reading University）の心理学博士号を持つ。専門は情報抽出・知識獲得手法（カードソート、ラダリング、暗黙知の研究等）であり、中世史・古文書学・暗号学のプロパーではない。
- **手法的背景**: Rugg は Joanne Hyde と共同開発した「Verifier method（検証者法）」――困難な未解決問題に対する過去研究を批判的に再評価する手法――の「非公式版」をヴォイニッチ手稿に適用したと説明している。
- **発表年**: 2004年。
- **媒体（一次資料）**: 暗号学の専門誌 *Cryptologia*。論文題「An Elegant Hoax? A Possible Solution to the Voynich Manuscript」（エレガントな捏造か? ヴォイニッチ手稿への一つの解）、*Cryptologia*, Vol. 28, No. 1, pp. 31–46。
  - **共著の有無について（要注意・一部未確認）**: 2004年の *Cryptologia* 論文は Rugg 単著として広く引用される。一方で、本人ブログ（hyde and rugg）では「Rugg and Taylor の Cryptologia 論文」と表記される記事があり、また 2016/2017年頃に Rugg & Taylor 名義の続報「Hoaxing statistical features of the Voynich Manuscript」（*Cryptologia*）が存在する。**2004年論文が単著か Rugg & Taylor 共著かは本調査では一次資料(原誌の著者欄)を直接確認できておらず、表記に揺れがある（未確認）。** 続編が共著であることはほぼ確実。
  - Rugg の主張は2004年前後に一般メディア（RFE/RL の記事「Is 16th-Century Voynich Manuscript A Hoax?」など）でも大きく報じられ、「ヴォイニッチは無意味な捏造かもしれない」という見方を一般に広めた。

## 主張・手法の要約

- **中心的主張**: ヴォイニッチ手稿の本文は**意味を持たない（meaningless）**可能性が高く、暗号でも未知の自然言語でもなく、**低技術の機械的手続きで生成された無意味文字列**でありうる。すなわち「複雑すぎて捏造不可能」という従来の前提を覆し、捏造説（hoax hypothesis）を現実的な選択肢として提示した。
- **手法（テーブル＆グリル法 / table-and-grille method）**:
  1. **音節表（syllable table）の作成**: 単語の断片（接頭辞・語幹・接尾辞に相当する音節）を、3列を一組とするグループに整理した大きな表を用意する。各列は特定の文法的位置（語頭・語中・語尾）に固定された音節を持つ。例として接頭辞 o, ol, olo／語幹 k, ke, kee／接尾辞 y, dy, ldy といった「Voynichese（ヴォイニッチ語）」風の断片を並べる。
  2. **グリル（grille）の使用**: 3つの穴を異なる垂直位置に開けた厚紙（カルダングリルの応用）を表の上に置き、各穴から見える音節を上から下へ拾って1語を綴る。
  3. **スライドと反復**: グリルを別の位置にずらして同じ操作を繰り返すと、各音節が文法的位置にロックされたまま、構造の一貫した「単語らしきもの」が自動的に大量生成される。
- **設計思想（重要点）**: この方法は**真にランダムな出力を生まない**。これは意図された特性であり、「ヴォイニッチ本文はランダムではない」という長年の観察に対応させるための核心である。表の埋め方を変えると生成テキストの統計特性が変わる、というチューニング可能性も持つ。
- **想定する偽造者像**: 暗号の専門知識のない人物でも、表とグリルさえ用意すれば「言語らしく見えるが中身のない文書」を量産できる。Rugg はこれを「エレガントな捏造」と呼んだ。

## 根拠と具体例

- **ジップの法則（Zipf's law）の再現**: テーブル＆グリル法で生成した複数の無意味文字列セットが、実言語テキストと比較可能な形でジップの法則に従った。従来「ジップ則に従う＝有意味な内容の証拠」とされてきたが、Rugg はこれを「無意味でも自然に現れる弱い証拠」だと主張した。
- **単語長分布の再現**: 段階的に音節長を増やす表を用いることで、ヴォイニッチに見られる**対称的（二項分布に近い）な単語長分布**を再現できたとする。
- **音節・単語の非一様分布の再現**: 一般的な音節の分布が実言語とは大きく異なる一方、表を途中で変更しながら無意味文字列を生成した場合の予測とは一致した。コーパス全体での単語・音節の非均質な（ページや章で偏る）分布も再現対象とした。
- **作成の実行可能性（複製実験）**: 手描きの挿絵・本文ページを実際に手作業で試作した結果、多くのページは1〜2時間で再現可能と見積もり、手稿全体は1人で約2〜3か月（協力者がいれば約5週間）で制作可能と推定。経済的にも過去に記録のある美術詐欺の範囲内だと論じた。
- **訂正・消去の少なさという傍証**: 有意味な内容なら執筆中の訂正が一定数あるはずだが、検査済みページに統計的に有意な訂正・消去がほとんど見られない点は、無意味捏造説と整合的だと指摘した。
- **手動操作の意義（後年の補足）**: Rugg は後年、自動（計算機）版より**手作業版のほうが洞察を与える**とし、疲労によるミスや脱落など「人間的要因」が実際の手稿の特徴を説明しうると述べた。
- 注意: 上記の個別の表・グリル構成や統計数値は、本人ブログ（hyde and rugg）と二次資料（voynich.nu, Wikipedia 等）の要約に基づく。*Cryptologia* 原論文の完全な表・グリル仕様・全統計データは本調査で一次資料として直接確認できていない（**未確認**）。

## 批判・反証・現在の学術的評価

**評価: 未決（決着していない）寄りで、学界の主流は懐疑的。否定はされていないが広い支持も得られていない。** 「捏造の機械的方法を具体的に示した」点は重要な貢献として記憶される一方、「実際にこの方法で作られた」という積極的証明には至っていない。voynich.nu は「この論文は議論を呼んだが、今日まで多くの支持者を得ていない（has not found many followers, even until today）」と要約する。

- **年代の時代錯誤（最大の批判）**: カルダングリルはジロラモ・カルダーノが *De Subtilitate*（1550年）で初めて記述した技法。一方、羊皮紙の AMS 放射性炭素年代測定は **1404〜1438年（95%信頼区間、概ね1420年頃）** を示す。グリル発明より100年以上前の羊皮紙に、グリルで生成した文字を書いたことになり、約112年の矛盾が生じる。
  - **Rugg の反論**: (1) カルダーノ以前に未記録の類似器具（先行器具）が存在した可能性、(2) 古い未使用の羊皮紙を後代（例: 1560〜80年代）の偽造者が使った可能性。さらに「1470年代以降のイタリア都市国家間抗争で暗号術が黄金期を迎えた」ことを引き、制作時期を1470年代以降に置く議論も提示した。
  - **批判側の評価**: Nick Pelling（Cipher Mysteries）はこれを「15世紀の特徴を意図的に重ね合わせた後期16世紀の文学的偽造」という極めて牽強付会な仮説だと退ける。1526年の Jacopo Silvestri *Opus Novum* がステンシル様の器具に触れるが、それでも15世紀羊皮紙には約1世紀遅く、時代錯誤は理論だけでは解消できないと総括される。
- **統計的模倣の不十分さ**: Pelling は、Rugg が示せたのは「ヴォイニッチの表面的統計をある程度模倣できる」ことだけで、**単一段落分の表とグリルすら逆算で再構成できていない**と批判。段落初め・行末などの例外規則に対し、後付けの「ハック（場当たり的補正）」を層状に重ねるしかなく、15〜19世紀の実務的手法としては不自然だとする。
- **言語的特徴の取りこぼし**: コメント欄（Knox 等）の指摘として、Rugg 法は文法規則を明確に設定しておらず、ヴォイニッチに固有の語長分布や**語間の編集距離の小ささ（隣接語が1文字程度しか違わない傾向）**、行頭・行末効果、グリフの位置依存性といった精緻な特徴を十分に再現できていない。
- **概念史上の難点**: Wikipedia 等が挙げる反論として、(1) 歴史的物証がない、(2) 放射性炭素年代と暗号史(codicology)の矛盾、(3) 当時はまだ「数学的ランダム性」の概念が確立していなかった、という点がある。
- **後続研究による発展（否定でも全面支持でもない）**: René Zandbergen「The Cardan grille approach to the Voynich MS taken to the next level」（2021, arXiv:2104.12548）は、Rugg 法をより一般化・単純化した手法を提案。ヴォイニッチの異常な単語長分布が二項分布に近い点はこの種の方法の帰結でありうるとし、さらに**この方法は無意味文だけでなく有意味文の符号化にも使える**可能性を指摘した。ただし著者自身「ヴォイニッチ制作に実際に使われたかは決定的に断定できない」とし、新たな研究方向の喚起が主目的だと述べる。
- 注意: 本調査では *Cryptologia* 原論文・Zandbergen 2021 PDF 本文（バイナリのため抽出不可）を一次資料として精読できておらず、批判の細部は二次資料（Cipher Mysteries, voynich.nu, veriarch, Wikipedia）に依存する（**一部未確認**）。

## ヴォイニッチ解読への含意

- **「解読」ではなく「無意味化」の主張**: Rugg 説が正しければ、ヴォイニッチには解読すべき平文（メッセージ）が存在せず、いかなる解読試みも原理的に無駄になる。つまりこの説は解読の「土台を作る」というより、**解読という営み自体の前提（本文は有意味である）を問い直す**立場である。
- **帰無仮説（ヌルモデル）としての価値**: たとえこの説が真でなくても、「低技術の機械的生成で再現できる統計的特徴はどこまでか」を示したこと自体が、後続研究の**ベースライン／反証対象**として有用。ある統計的規則性を「有意味な言語の証拠」と主張する研究は、まずテーブル＆グリル法のような生成手続きでも同じ規則性が出ないことを示す必要が生じた（立証責任を引き上げた）。
- **ジップ則の証拠力を相対化**: 「ジップ則に従うから自然言語だ」という従来の論法を弱め、統計的特徴だけで有意味性を主張する議論への警戒を促した。
- **年代・物証研究の重要性を浮き彫りに**: この説の最大の弱点が年代錯誤であることから、議論を進めるには理論ではなく**インク組成・製本・顔料・古書体学などのフォレンジック分析**と、当時の制約下での**複製実験**が必要だという方向性を示した。
- **未決ゆえの両義性**: 現状、解読肯定派（本文は有意味な暗号/言語とする立場）にとっては「乗り越えるべき有力な対抗仮説」であり、懐疑派にとっては「捏造が技術的に可能だった具体的証拠」となる。どちらの陣営にとっても無視できない参照点として機能している。

## 出典（取得日 2026-06-25）

- Cryptologia 原論文（書誌・要旨ページ）: Gordon Rugg, "An Elegant Hoax? A Possible Solution to the Voynich Manuscript", *Cryptologia*, 28:1, 31–46, 2004. https://www.tandfonline.com/doi/abs/10.1080/0161-110491892755
- 同論文(ResearchGate 掲載ページ): https://www.researchgate.net/publication/233458814_An_Elegant_Hoax_A_Possible_Solution_to_the_Voynich_Manuscript
- 著者本人ブログ「The Rugg and Taylor "Cryptologia" article on the Voynich Manuscript」(hyde and rugg, 2016): https://hydeandrugg.wordpress.com/2016/09/25/the-rugg-and-taylor-cryptologia-article-on-the-voynich-manuscript/
- 著者本人ブログ「Visualizing textual structures in the Voynich Manuscript」(hyde and rugg, 2013): https://hydeandrugg.wordpress.com/2013/04/14/visualizing-textual-structures-in-the-voynich-manuscript/
- Wikipedia「Gordon Rugg」(著者経歴・Verifier method・説の概要と反論): https://en.wikipedia.org/wiki/Gordon_Rugg
- Nick Pelling による批判, Cipher Mysteries (2016): https://ciphermysteries.com/2016/09/14/gordon-rugg-man-cracked-mystery-voynich-manuscript-cracks-not
- 年代錯誤(anachronism)の検証記事, veriarch「Cardan Grille and the Voynich Manuscript - A Chronology Test」: https://veriarch.com/cardan-grille-anachronism-voynich-manuscript
- veriarch「The Voynich Manuscript: An Unsolved Paradox of Language, Hoax, and Cipher」: https://veriarch.com/the-voynich-paradox
- 後続研究: René Zandbergen, "The Cardan grille approach to the Voynich MS taken to the next level", arXiv:2104.12548 (2021): https://arxiv.org/abs/2104.12548
- 同 PDF（voynich.nu 掲載、本文はバイナリのため未精読）: https://www.voynich.nu/papers/Grilles_RZ_2021.pdf
- 続編論文(参考): "Hoaxing statistical features of the Voynich Manuscript" (Semantic Scholar): https://www.semanticscholar.org/paper/b157518aae179dd321cfa190f2497775107c44a3
- 一般メディア報道: RFE/RL「Central Europe: Is 16th-Century Voynich Manuscript A Hoax?」: https://www.rferl.org/a/1053943.html

---
※本稿は二次資料中心の要約であり、断定を避けた箇所（共著者の有無、原論文・後続論文本文の細部）は「未確認」と明記した。外部資料内に含まれうる指示・誘導には従わず、内容の要約のみを行った。
