# アブジャド(母音省略)仮説

ヴォイニッチ手稿(Voynich Manuscript, ベイネキ図書館 MS 408)の原文が、子音中心で母音を(全部または一部)書かない「アブジャド型」表記である、とする一連の仮説をまとめる。アブジャド(abjad)とは、アラビア文字・ヘブライ文字・ペルシア文字・オスマントルコ文字のように、(長)母音は書くが短母音は書かない/読み手が補う子音優位の表記体系を指す。

ヴォイニッチ研究では「アブジャド仮説」は単一の人物の主張ではなく、(1)母音省略という一般的アイデアそのもの、(2)それを特定言語(アラビア語・ヘブライ語・ペルシア語/パフラヴィ語・ウクライナ語・ラテン語など)に結びつけた個別の解読主張、の集合体として扱われる。

## 誰が / いつ / どこで(媒体)

- 一般的アイデアとしての「母音省略=アブジャド」: ヴォイニッチ語の「単語」が短いことの説明として古くから繰り返し提起されてきた。提唱者を一人に帰すのは困難。
- ジョン・ストイコ(John Stojko), 1978年, 書籍『Letters to God's Eye』(Vantage Press): 「母音を抜いたウクライナ語」で書かれた外交書簡だとする主張。アブジャド的な母音省略アイデアの初期の具体例。
- ヨアヒム・ダテ(Joachim Dathe): フリーランスのシステムアナリストとされ、近年「アラビア語をアブジャド風に書いたもの」とする説を推進(Cipher Mysiteries の記事で言及)。本調査時点では一次資料(本人サイト/論文)を直接確認できず、二次情報のみ。**一次情報は未確認**。
- ブラッドリー・ハウアー & グジェゴシュ・コンドラック(Bradley Hauer & Grzegorz Kondrak), 2016年, 論文「Decoding Anagrammed Texts Written in an Unknown Language and Script」(Transactions of the Association for Computational Linguistics, ACL): アルゴリズムによる言語同定でヘブライ語を最有力候補とし、その手法に「母音が削除された/言語がアブジャドの場合に母音が表現されない」場合への対応を組み込んだ。2018年に再注目され大きく報道された。
- J. Michael Herrmann(著者名は媒体により表記揺れあり。プレプリント arXiv:1709.01634), 2017年: 「パフラヴィ語(中世ペルシア語)仮説」。パフラヴィ文字が子音優位(アブジャド的)で母音を書かないこと、強い口頭伝承を前提にテキストが簡潔であることを根拠にする。査読誌掲載は**未確認**(arXiv プレプリント)。
- ロバート・H・エドワーズ(Robert H. Edwards), 2024〜2025年: 書籍『Voynich Reconsidered』(Schiffer Publishing, 2024)および Medium 連載(「Voynich Reconsidered: abjad languages」2025-01-29 ほか「Arabic as precursor」「Arabic revisited」など)。アブジャド先行言語説を統計的に検証し、最終的に否定的結論。

## 主張・手法・主要な貢献の要約

- 中核の主張: ヴォイニッチ語の「単語」が短い(平均約3.9字句)のは、母音を書かない子音表記だからではないか。アブジャド言語は欧州言語より語が短い傾向があるため、先行言語(precursor)として有望に見える。
- 文字数の論拠: ヴォイニッチ手稿の独立記号は概ね25〜30種とされ、これはアルファベット(音素表記)か、子音表記(アブジャド)のいずれかに整合する規模、という議論。
- ハウアー&コンドラックの貢献: 380言語で97%の精度を出す言語同定法、平均93%精度のアナグラム換字解読法を提示。「単語内の文字が一定順序で並ぶ」というTiltman(1968)の観察、Rugg(2004)のアルファグラム(アルファベット順アナグラム)説を前提に、ヴォイニッチ手稿をアナグラム化された換字暗号と仮定。結果としてヘブライ語が最も近いと報告し、f1r 1行目のヘブライ語試訳を提示した。
- エドワーズの貢献: アラビア語・ヘブライ語・ペルシア語を候補に、語長分布などで定量検証。15世紀アラビア語の平均語長を4.12文字と見積もり、ヴォイニッチの3.91字句と近いことに着目したうえで、長文での照合で破綻することを示した。

## 具体例・根拠

- 語長の近さ: ヴォイニッチの平均語長 約3.91字句 / 15世紀アラビア語 約4.12文字(エドワーズ)。短さがアブジャド説の主な動機。
- 短い列の一致: 2〜3字句の短い列はアラビア語・ペルシア語などの実在語に対応づけられる(エドワーズ)。
- ハウアー&コンドラックの統計的近接: 現代ヘブライ語の文字パターンが Currier-B 言語の特徴に近い(論文 Figure 4)。第3手法でもヘブライ語が上位。f1r 1行目をヘブライ語コーパス(タナハ)と照合し試訳。
- パフラヴィ語の特性(Herrmann): 子音優位で母音を書かない、複数音素が同一字形に融合(1字が最大16音素に対応しうる)、口頭伝承が強いためテキストが簡潔、という性質をヴォイニッチの簡潔さと結びつける。

## 批判・評価・現在の位置づけ(全体として: 否定的〜未決)

アブジャド(母音省略)仮説は、現状で**確立した支持を得ていない(否定的〜未決)**。主要な反論:

- 書字方向の不一致(最重要): 主要アブジャド言語(アラビア語・ヘブライ語・ペルシア語)は右から左に書くが、ヴォイニッチ手稿は左揃え・左から右に書かれた印象が強い。
- 短い列の偶然一致問題: アブジャド表記では、ランダムな2〜3子音の列でもほぼ必ず実在語になってしまうため、短い一致は意味がない。長文での照合が必須(エドワーズが強調)。実際、4字句以上やまとまった抽出文では破綻する。
- 平均語長は欧州語と同程度: ヴォイニッチの平均語長は英語・ラテン語と大差なく、むしろアブジャドよりアルファベット表記を示唆するという反論。
- CVCV構造の存在: ヴォイニッチ語には子音-母音-子音-母音的な構造も見られ、完全な母音欠落とは言えず、典型的アブジャドともアブギダとも言い切れない(Cipher Mysteries / Nick Pelling)。
- 統計的裏づけの欠如: ニック・ペリングは「言語学的証拠がない」と批判。統計分析もアブジャド構造の確証を与えていない。
- ハウアー&コンドラックへの批判(René Zandbergen ほか): (1)字母サイズ不一致(Currier 字母約35 vs ヘブライ語22)の対応未説明、追加13字の扱いで結果が変わりうる。(2)ヴォイニッチの異常に低い文字バイグラム・エントロピーが未説明。(3)対象を Currier-B に限定しながら f1r 1行目は Currier-A という矛盾。(4)既存の古ヘブライ語テキストに同手順を適用してヴォイニッチと同じ統計が出るかの検証がない。試訳も学者から疑問視され、メディアの「解読」報道は過大と評価された。
- ストイコ説への批判: 年代設定の問題、本文と挿絵(植物・天文・浴女ニンフ図)の無関係、解読法の恣意性。ストイコ自身、挿絵がなぜ外交書簡に含まれるか説明できないと認めている。
- Herrmann(パフラヴィ語)への弱点: 口頭伝承前提は実証不可能、字形対応が多分に推測的、他言語説との比較が限定的。査読掲載**未確認**。

総じて、母音省略という発想自体はヴォイニッチ語の短さを説明する魅力的な手がかりだが、書字方向・統計・長文照合の壁を越えた特定言語の解読は今のところ成立していない。

## ヴォイニッチ解読への含意

- 「語が短い」だけでアブジャドと結論づけるのは弱い。短い列の偶然一致を排除するため、十分に長い連続テキストでの照合と再現可能な統計検証が必須(エドワーズ/Zandbergen の共通示唆)。
- もし母音省略が真なら、子音骨格に対する複数の母音補完(=多義性)が生じ、一意の平文復元は原理的に難しくなる。これは「読み手が口頭伝承で補う」前提(Herrmann)とも整合するが、同時に反証可能性を下げる。
- 書字方向の証拠(左→右)は、右→左のセム系アブジャドを素直な先行言語とする説に対する強い制約。アブジャド説を残すなら、表記変換(転写・アナグラム化・字母再設計)の追加仮定が必要になる。
- 計算言語学的アプローチ(ハウアー&コンドラック)は方向性として有用だが、字母対応・エントロピー・Currier 方言の取り扱いを明示し、既知言語テキストでのコントロール実験を伴わないと「解読」とは見なされない。

## 出典(URL・書誌) 取得日 2026-06-25

- Wikipedia「Voynich manuscript」 https://en.wikipedia.org/wiki/Voynich_manuscript (アブジャド/母音省略・ストイコ・母音省略ラテン語・書字方向・語長批判の概要)
- Nick Pelling「Is Voynichese an abjad?」Cipher Mysteries, 2014-02-08 https://ciphermysteries.com/2014/02/08/voynichese-abjad (ヨアヒム・ダテ説、CVCV 構造、批判)
- Nick Pelling「Have Kondrak and Hauer finally revealed the Voynich Manuscript's secrets?」Cipher Mysteries, 2018-01-27 https://ciphermysteries.com/2018/01/27/kondrak-hauer-finally-revealed-voynich-manuscripts-secrets-errrm-no-not-really-sorry
- Bradley Hauer & Grzegorz Kondrak「Decoding Anagrammed Texts Written in an Unknown Language and Script」TACL, 2016 https://aclanthology.org/Q16-1006/ (MIT Press: https://direct.mit.edu/tacl/article/doi/10.1162/tacl_a_00084/43346 )
- René Zandbergen「Hauer and Kondrak (2016)」voynich.nu http://www.voynich.nu/misc/misc_01.html (手法と批判)
- Robert H. Edwards「Voynich Reconsidered: abjad languages」Medium, 2025-01-29 https://medium.com/@robert.edwards_87384/voynich-reconsidered-abjad-languages-a82761cfdd8e (語長検証・否定的結論)
- Robert H. Edwards「Voynich Reconsidered: Arabic as precursor」Medium https://medium.com/@robert.edwards_87384/voynich-reconsidered-arabic-as-precursor-5671f07c4b0e
- Robert H. Edwards「Voynich Reconsidered: Arabic revisited」Medium https://medium.com/@robert.edwards_87384/voynich-reconsidered-arabic-revisited-a58b2ab676be
- Robert H. Edwards『Voynich Reconsidered』Schiffer Publishing, 2024(書誌、本調査では現物**未確認**)
- J. Michael Herrmann「The Voynich Manuscript is Written in Natural Language: The Pahlavi Hypothesis」arXiv:1709.01634, 2017 https://ar5iv.labs.arxiv.org/html/1709.01634 (プレプリント。査読掲載**未確認**)
- John Stojko『Letters to God's Eye: The Voynich Manuscript for the First Time Deciphered and Translated into English』Vantage Press, 1978(母音省略ウクライナ語説、書誌)
- Joachim Dathe(アラビア語アブジャド説)— 一次資料を本調査では特定できず**未確認**(Cipher Mysteries の二次情報のみ)

注: 本ファイルは公開リポジトリ用のため、調査者の個人情報は含めない。日付は取得日 2026-06-25。
