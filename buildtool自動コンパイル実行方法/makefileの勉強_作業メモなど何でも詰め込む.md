# makefile作成作業で得た知見をすべてここにメモとして残す。

[個人メモ(総合的な優先度の高いメモ)](#memo99999)  


<a id="Referenceurl"></a>
## 参考URL
[江添亮のC++入門(2018-02-27)](https://ezoeryou.github.io/cpp-intro/)の[Make: ビルドシステム](https://ezoeryou.github.io/cpp-intro/#make-ビルドシステム)  

* 参考にするか分からないが、とりあえず`makefile`で検索を掛けたら出てきたため、いったん保存の意味で以下に残しておく。  
[東京大学情報基盤センタースーパーコンピューティング部門](https://www.cc.u-tokyo.ac.jp)の[makefile 入門](https://www.cc.u-tokyo.ac.jp/public/VOL6/No5/make-nyuumon.pdf)  

* 備忘：Google社によるMakefileのクローン：[kati](https://github.com/google/kati)  
  使うことはないが、ネタとして記録。  

2013/07/09での青物横丁案件では、リーダが50代だったのに、全く自分の仕事をしない癖して、私に残業をさせたがる人だったな。  
しかも、残業作業を割り振らずに残業だけをさせようとするため、何もせずに過ごさなければならないという・・・さすがに帰った。  
無理だった。  
2013/10/17は、海浜幕張現場になったため、2時間以上かけて通勤する羽目になった(その翌週からはずっとそこが作業場所になるし・・・)。  
何より、その日は、環境構築が成されていないのに行く羽目になったため、ほぼほぼ作業することがなく1日を過ごした記憶がある(ストレスで下痢ピーだったよ)。  
翌週からの作業は、帰宅時間が日付変わるというくそみそな状況だった。  
最終的には、現場のリーダから作業を割り振られなくなり、メンバ全員が定時上がりする結果になるという未来になるとは、そのとき誰が予想しただろうか。  
なぜか、進捗はほぼ進んでおらず、リーダだけは残業しているのだが、仕事しているわけではないため、やっぱり進捗は進まないという・・・。  
⇒なぜ、ここにこのことを記載するかと言えば、リーダの指示に従い、makefileを作成したのだが、バグっているんだよね。  
私は、1つのmakefileで配下のディレクトリ内にある資材をコンパイル対象にしようとしたのだが、それを押しのけて、それぞれのディレクトリにmakefileを作成し、コンパイル後の資材を指定の場所に移動するように指示された。  
本来であれば、makefileでコンパイルした資材は、ファイル更新がなければコンパイルしないのだが、移動させていることにより、最新版の判断ができずじまいで、実行するたびにコンパイル後に移動する仕様になっていた。  
バグだよね。  
私は今でも技術力がなく、そのときももちろんなかった。  
そのため、対処方法がわからず、バグが放置されてしまった。  
リーダは気にしなかったため、問題ないだろうと判断して、今に至っている。  

---
<a id="makefileBuildtool_compile20250505book"></a>
## 本文。
本来であれば、書籍内容に合わせた箇所に記載するのだが、今回は見やすいように自分なりの並べ替えを行う。  

* 目次(私が勝手に作成)。  
  * [依存関係を記述するルール](#makefileBuildtool_compile20250505book1)  
  * [依存関係性の確認](#makefileBuildtool_compile20250505book2)  
  * [コメント](#makefileBuildtool_compile20250505book3)  
  * [変数](#makefileBuildtool_compile20250505book4)  
  * [自動変数](#makefileBuildtool_compile20250505book5)  
  * [拡張子の置換(`$(変数:末尾文字列=置換後)`)](#makefileBuildtool_compile20250505book6)  
  * [PHONYターゲット](#makefileBuildtool_compile20250505book7)  
  * [自動補完](#makefileBuildtool_compile20250505book8)  
  * [パターンマッチング](#makefileBuildtool_compile20250505book9)  
  * 知っておく必要がありそうな項目。  
    * ディレクトリ階層の配下対象のコンパイル。  
    * 他のmakeファイルへの変数引き継ぎ(`export`)。  
    * 条件判断文(`ifeq`・`ifneq`・`ifdef`など)。  
    * 他のファイル内容読み込み。  

* その他
  * コマンド行の実行表示抑止(`@`)  
  * エラー中断なし(`-`)  
  * 条件判断(`ifeq`・`ifneq`・`ifdef`)  
  * MakefileからMakefile読み込み(`include`)  


<a id="makefileBuildtool_compile20250505book1"></a>
### 依存関係を記述するルール
GNU Makeでは、Makefileファイルにルールがある。  

* 3つのルール  
  * ターゲット(target)  
    説明）生成されるファイル名。  
  * 事前要件(prerequisites)・依存ファイル  
    説明）ターゲットを生成するために必要なファイル名。  
  * レシピ(recipes)  
    説明）ターゲットを生成するために必要な動作。  

```makefile
ターゲット:事前要件
[TAB文字]レシピ
```
ターゲットを作成するためのレシピを実行指示するのがユーザの役割になる。  
※文字列として長く続く場合は、バックスラッシュ記号で改行できる。  

以下、実際の作業
```terminal
$ ll boo hoge	←☆現在の状況(booファイルなし)。
ls: boo: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  29  5  2 22:47 hoge
$ cat -n Makefile	←☆booを生成するためのmakeファイルの中身。
     1	boo:hoge	←☆ターゲット・事前要件
     2		cat hoge > boo	←☆レシピ。
$ cat hoge	←☆生成元のhogeファイルの中身。
echo "我はhogeなり。"
$ make	←☆メイク実施(レシピの実行)。
cat hoge > boo
$ ll boo hoge
-rw-r--r--  1 asakunotomohiro  staff  29  5  6 15:33 boo	←☆これが今回のメイクコマンドで生成されたファイル。
-rw-r--r--  1 asakunotomohiro  staff  29  5  2 22:47 hoge
$ cat -n boo	←☆生成ファイルの中身。
     1	echo "朕は国家なり。"
$ make	←☆再実行(最新版であるため、実行不要)。
make: `boo' is up to date.
$ ll boo hoge	←☆実行後の状況(booファイル生成済み)。
-rw-r--r--  1 asakunotomohiro  staff  29  5  6 15:33 boo	←☆前回の状態のまま。
-rw-r--r--  1 asakunotomohiro  staff  29  5  2 22:47 hoge
$
```


<a id="makefileBuildtool_compile20250505book1-1"></a>
#### 応用(複数の事前要件について)。


```makefile
ターゲット:事前要件 事前要件 事前要件
[TAB文字]レシピ
```
この場合、事前要件が左から右の順番に連結されて生成される。  

以下、実際の作業
```terminal
$ head -n 4 hoge boo bar Makefile today
==> hoge <==
echo "朕はhoge[国家]なり。"

==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
yesterday: hoge boo bar	←☆左のhogeファイルからboo・barと続いて実行される。
	cat hoge boo bar > today

head: today: No such file or directory	←☆存在しないファイル。
$ ll hoge boo bar Makefile today   
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  614  5  6 16:04 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  6 15:33 boo
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 22:47 hoge
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ make	←☆実行。
cat hoge boo bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   84  5  6 16:05 today	←☆ファイル生成。
-rw-r--r--  1 asakunotomohiro  staff  614  5  6 16:04 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  6 15:33 boo
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 22:47 hoge
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ head -n 4 hoge boo bar Makefile today
==> hoge <==
echo "朕はhoge[国家]なり。"

==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
yesterday: hoge boo bar
	cat hoge boo bar > today

==> today <==	←☆意図した出力結果(出力内容が順番通り)。
echo "朕はhoge[国家]なり。"
echo "朕はbooなり。"
echo "我はbarなり。"
$ make	←☆最新版だが、実行される。
cat hoge boo bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   84  5  6 16:06 today
-rw-r--r--  1 asakunotomohiro  staff  614  5  6 16:04 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  6 15:33 boo
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 22:47 hoge
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$
```
左から右に実行していくならば、~~上から下に実行していくということなのだろう~~。  
そんなことなく、指定した**ターゲット**のみを実行する。  

`make`コマンドだけでは、ファイルの1番上のターゲットを対象にするようだ。  

<details><summary>無駄な検証。</summary>

以下、実際の作業
```terminal
$ head -n 6 hoge boo bar Makefile today
==> hoge <==
echo "朕はhoge[国家]なり。"

==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
yesterday: hoge bar	←☆これが実行される。
	cat hoge bar > today

boooo: boo	←☆このターゲットは実行されない。
	cat boo >> today

head: today: No such file or directory
$ ll hoge boo bar Makefile today
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  699  5  6 16:17 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   35  5  6 16:09 hoge
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ make	←☆実行。
cat hoge bar > today
$ head -n 6 hoge boo bar Makefile today
==> hoge <==
echo "朕はhoge[国家]なり。"

==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
yesterday: hoge bar
	cat hoge bar > today

boooo: boo
	cat boo >> today

==> today <==	←☆先頭記載のターゲットのみが実行された。
echo "朕はhoge[国家]なり。"
echo "我はbarなり。"
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   61  5  6 16:18 today
-rw-r--r--  1 asakunotomohiro  staff  699  5  6 16:17 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   35  5  6 16:09 hoge
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ make	←☆最新版だが、実行される。
cat hoge bar > today
$
```

</details>


<a id="makefileBuildtool_compile20250505book2"></a>
### 依存関係性の確認
**Makefile**に記載した(指定せずに)2番目のターゲットを実行するには、依存関係から呼び出す必要がある。  

<details><summary>失敗。</summary>

以下、実際の作業
```terminal
$ ll hoge boo bar Makefile today
ls: hoge: No such file or directory
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  699  5  6 16:17 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ head -n 6 hoge boo bar Makefile today
head: hoge: No such file or directory	←☆makefileの先頭記載の依存ファイルが存在していないことになる。
==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
yesterday: hoge bar	←☆先頭記載のため、ここが先に実行されると思っている(しかし依存ファイルが存在しない)。
	cat hoge bar > todaky

boooo: boo	←☆todayファイルを作成する必要があるため、実行できると思っている(呼び元がない)。
	cat boo >> today

head: today: No such file or directory
$ make	←☆実行するが、ターゲット作成前の依存ファイルhogeが存在しないため、エラーで中断される。
make: *** No rule to make target `hoge', needed by `yesterday'.  Stop.
$
```

</details>

依存ファイルは、存在する必用がある。  
しかし、存在しない場合、ターゲット対象として先に生成することになる。  
当然ながら依存ファイル名は、ターゲット名と一致している必要がある。  

以下、実際の作業
```terminal
$ ll hoge boo bar Makefile today
ls: hoge: No such file or directory
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  817  5  6 21:15 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ head -n 7 hoge boo bar Makefile today
head: hoge: No such file or directory	←☆依存によって生成する予定のファイル。
==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
yesterday: hoge bar	←☆このターゲットが実行対象(makeコマンド実行時に最初に呼び出される)。
	cat hoge bar > today

hoge: boo	←☆しかし、上記はhogeファイルが存在しないため、ここのターゲットが最初に実行されることになる。
	echo 'boo生成'
	cat boo > hoge

head: today: No such file or directory
$ make	←☆実行。
echo 'boo生成'
boo生成
cat boo > hoge	←☆依存しているターゲットが先に実行された。
cat hoge bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   52  5  6 21:15 today	←☆新規に作られた。
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 21:15 hoge	←☆依存によって生成した。
-rw-r--r--  1 asakunotomohiro  staff  817  5  6 21:15 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ make	←☆最新版だが、実行される。
cat hoge bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   52  5  6 21:16 today
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 21:15 hoge
-rw-r--r--  1 asakunotomohiro  staff  817  5  6 21:15 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ head -n 7 hoge boo bar Makefile today
==> hoge <==
echo "朕はbooなり。"

==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
yesterday: hoge bar
	cat hoge bar > today

hoge: boo
	echo 'boo生成'
	cat boo > hoge

==> today <==	←☆意図した出力結果。
echo "朕はbooなり。"	←☆hogeファイルが真っ先に実行されている(2番目記載のhogeターゲット実行)。
echo "我はbarなり。"	←☆その次に、yesterdayターゲットが実行されている。
$
```


~~コマンド実行にて、ファイルを新規に作成する状態だったため、だろう~~。  
ターゲットとレシピの実行結果が同じ必要があるようだ。
```terminal
$ ll hoge boo bar Makefile today
ls: hoge: No such file or directory
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  814  5  6 23:08 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ head -n 7 hoge boo bar Makefile today
head: hoge: No such file or directory
==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
today: hoge bar	←☆今まではターゲット名と出力結果のファイル名が異なっていたが、今回一致している。
	cat hoge bar > today

hoge: boo
	cat boo > hoge
	@echo 'boo生成'

head: today: No such file or directory
$ make
cat boo > hoge
boo生成	←☆アットマーク記号付きでレシピを用意しているため、コマンド実行時にコマンド実行出力が抑止されている(結果だけが出る)。
cat hoge bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   52  5  6 23:09 today	←☆最新版
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 23:09 hoge
-rw-r--r--  1 asakunotomohiro  staff  814  5  6 23:08 Makefile
-rw-r--r--  1 asakunotomohiro  staff   26  5  6 16:09 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ head -n 7 hoge boo bar Makefile today
==> hoge <==
echo "朕はbooなり。"

==> boo <==
echo "朕はbooなり。"

==> bar <==
echo "我はbarなり。"

==> Makefile <==
today: hoge bar
	cat hoge bar > today

hoge: boo
	cat boo > hoge
	@echo 'boo生成'	←☆先頭にアットマーク記号を付けたらコマンド出力抑止。

==> today <==
echo "朕はbooなり。"
echo "我はbarなり。"
$ make	←☆最新版があるため、実行不要メッセージが出た。
make: `today' is up to date.
$
```
~~複雑なこと~~混乱するような運用はできないようだ(ターゲット名と出力結果のファイル名の相違は駄目)。  


<a id="makefileBuildtool_compile20250505book3"></a>
### コメント
Perl言語のように、#記号を付けることで、それ以降の文字列がすべてコメント扱いされる。  

以下、実際の作業
```terminal
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff  179  5  2 12:41 Makefile
-rw-r--r--  1 asakunotomohiro  staff   55  5  2 12:36 today
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 hoge
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ cat Makefile	←☆コメントを付けた。
today: hoge bar	# ターゲットを指定しなければ、実行される。
	cat hoge bar > today

hoge: boo	# 依存関係として、先に実行される。
	cat boo > hoge
$ make
make: `today' is up to date.
$
```


<a id="makefileBuildtool_compile20250505book4"></a>
### 変数
他のプログラミング言語のように`変数 = 格納値`として扱うことができる。  
使うときは、`$(変数)`とする。  

以下、実際の作業
```terminal
$ ll hoge boo bar Makefile today
ls: hoge: No such file or directory
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  217  5  2 13:38 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ cat -n Makefile
     1	today = today	←☆変数。
     2	hoge = hoge	←☆変数。
     3	
     4	$(today): hoge bar	# ターゲットを指定しなければ、実行される。
     5		cat hoge bar > $(today)
     6	
     7	$(hoge): boo	# 依存関係として、先に実行される。
     8		cat boo > $(hoge)
$ make
cat boo > hoge
cat hoge bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   55  5  2 13:39 today
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 13:39 hoge
-rw-r--r--  1 asakunotomohiro  staff  217  5  2 13:38 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ make
make: `today' is up to date.
$
```
きちんと実行できた。  


**以下、注意事項など**  

当然だが、変数を使う場合は、宣言及び代入を使用前に行っておく必要がある。  
また、同じ変数に異なる値を代入する場合、直近の代入値が使われる。  

`hoge = `とした場合は、空文字が代入される(存在しない変数を呼び出した場合も空文字に置き換えられる)。  

以下は、再帰呼び出しとなり、エラーになる。
```Makefile
hoge = today
bar = ${hoge}boo
```
その場合は、`bar := ${hoge}boo`とすることで、1度だけ代入が行われるようになる。  

以下、変数の連結。
```Makefile
hoge = today
hoge += yesterday
hoge += lastYear
```
連結するのだが、半角スペース区切りが行われる。  

環境変数が存在する場合は、`hoge = ${LANG}`のように読み込みが可能になる。  


<a id="makefileBuildtool_compile20250505book5"></a>
### 自動変数

* 目次  
  * [$@ ターゲットに置換(する記号)](#makefileBuildtool_compile20250505book5-1)  
  * [$< 先頭の事前要件に置換(する記号)](#makefileBuildtool_compile20250505book5-2)  
  * [$^ すべての事前要件に置換(する記号)](#makefileBuildtool_compile20250505book5-3)  
  * [$* 拡張子を除いたターゲット名に置換(する記号)](#makefileBuildtool_compile20250505book5-4)  
  * [$? 更新が反映されていない事前要件に置換(する記号)](#makefileBuildtool_compile20250505book5-5)  
  * 自動変数の組み合わせ  
  * 以下、自動変数ではないと思う。  
    * シェルの実行結果取得(`$(shell ls /hoge/bar)`)。  
    * ファイル名のワイルドカード(`*`・`?`)  
    * Makefile間の引き継ぎ(`export`)  
    * エラー抑止続行(コマンド先頭にマイナス記号'例）`-rmdir hoge`')

<a id="makefileBuildtool_compile20250505book5-1"></a>
ターゲット名の自動化：`$@`  
ファイル名の生成に、自動化を行うことで、ターゲット名として指定した文字列に置き換えられる。  

以下、実際の作業
```terminal
$ ll hoge boo bar Makefile today
ls: hoge: No such file or directory
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  282  5  2 14:34 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ cat -n Makefile
     1	today = today
     2	variable = hoge	←☆変数の利用及び自動変数として出力ファイルとして付けられる名前。
     3	
     4	$(today): hoge bar	# ターゲットを指定しなければ、実行される。
     5		cat hoge bar > $(today)
     6	
     7	$(variable): boo	# 依存関係として、先に実行される。
     8		cat boo > $@	# 自動変数(ターゲット名に置き換えられる)。
$ make	←☆実行。
cat boo > hoge	# 自動変数(ターゲット名に置き換えられる)。
cat hoge bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   55  5  2 14:34 today
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 14:34 hoge
-rw-r--r--  1 asakunotomohiro  staff  282  5  2 14:34 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ cat -n hoge
     1	echo "朕は国家なり。"
$ cat -n today
     1	echo "朕は国家なり。"
     2	echo "我はbarなり。"
$
```
問題ない。  


<a id="makefileBuildtool_compile20250505book5-2"></a>
<a id="makefileBuildtool_compile20250505book5-3"></a>
ターゲット名の自動化：`$<`・`$^`・`$*`・`$?`  

以下、実際の作業(`$<`・`$^`)
```terminal
$ ll hoge boo bar Makefile today
ls: hoge: No such file or directory
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  413  5  2 15:14 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ cat -n Makefile
     1	today = today
     2	variable= hoge
     3	
     4	$(today): hoge bar	# ターゲットを指定しなければ、実行される。
     5		cat $^ > $(today)	# 自動変数(事前要件のすべての記入が置き換え対象)
     6	
     7	$(variable): boo	# 依存関係として、先に実行される。
     8		cat $< > $@	# 自動変数(ターゲット名に置き換えられる・事前要件の先頭1つの記入箇所が置き換えられる)。
$ make
cat boo > hoge	# 自動変数(ターゲット名に置き換えられる・事前要件の先頭1つの記入箇所が置き換えられる)。
cat hoge bar > today	# 自動変数(事前要件のすべての記入が置き換え対象)
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   55  5  2 15:14 today
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 15:14 hoge
-rw-r--r--  1 asakunotomohiro  staff  413  5  2 15:14 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$
$ cat -n today
     1	echo "朕は国家なり。"
     2	echo "我はbarなり。"
$
```

<a id="makefileBuildtool_compile20250505book5-4"></a>
以下、実際の作業(`$*`)
```terminal
$ cat -n targetName.Makefile
     1	testcfile=$(wildcard *.c)
     2	
     3	# ターゲット:事前要件 事前要件 事前要件
     4	# [TAB文字]レシピ
     5	
     6	test.h:
     7		@echo 'ターゲット名：' $@
     8		@echo 'ターゲット名から拡張子を除く：' $*	←☆確認したい置換記号。
     9		@echo ---------------
    10		@echo '拡張子を除く：' ${testcfile:.c=}
    11	
$ make -f targetName.Makefile
ターゲット名： test.h
ターゲット名から拡張子を除く： test	←☆拡張子部分が取り除かれている。
---------------
拡張子を除く： test-tmp.tmp test
$
```

<a id="makefileBuildtool_compile20250505book5-5"></a>
以下、実際の作業(`$?`)
```terminal
$ ll asakuno.c test.c test
ls: test: No such file or directory
-rw-r--r--@ 1 asakunotomohiro  staff  116  9  7  2021 test.c
-rw-r--r--@ 1 asakunotomohiro  staff   86  9  7  2021 asakuno.c
$ cat -n cfile_Makefile
     1	testcfile=$(wildcard *.c)
     2	cfile=asakuno.c test.c
     3	
     4	# ターゲット:事前要件 事前要件 事前要件
     5	# [TAB文字]レシピ
     6	
     7	test: test.c	←☆ターゲット名及び事前要件
     8		@echo ${testcfile}
     9		@echo ${testcfile:.c=}
    10		@echo ---------------
    11		@echo $?	←☆ターゲットより新しく更新された事前要件があれば表示する。
    12		@echo ---------------
    13		@echo ${cfile}
    14		@echo ${cfile:.c=}
    15	
$ make -f cfile_Makefile
asakuno.c test-tmp.tmp.c test.c
asakuno test-tmp.tmp test
---------------
test.c	←☆ターゲットがそもそも存在しないため、必ず出力(変数置換)される。
---------------
asakuno.c test.c
asakuno test
$
$ ll -tr *c *tmp *h
ls: *h: No such file or directory
-rw-r--r--@ 1 asakunotomohiro  staff   86  9  7  2021 asakuno.c	←☆事前要件(ターゲットより古い)。
-rw-r--r--@ 1 asakunotomohiro  staff  116  9  7  2021 test.c	←☆ターゲット(事前要件より新しい)。
-rw-r--r--@ 1 asakunotomohiro  staff  116  9  7  2021 test-tmp.c.tmp
-rw-r--r--@ 1 asakunotomohiro  staff  157  9  7  2021 makeTest_cc
-rw-r--r--  1 asakunotomohiro  staff  116  5  8 17:13 test-tmp.tmp.c
$ cat -n cfile_Makefile
     1	testcfile=$(wildcard *.c)
     2	cfile=asakuno.c test.c
     3	
     4	# ターゲット:事前要件 事前要件 事前要件
     5	# [TAB文字]レシピ
     6	
     7	test.c: asakuno.c
     8		@echo $?	←☆ターゲットより事前要件が古いため、実行されない想定。
     9	
$ make -f cfile_Makefile test.c
make: `test.c' is up to date.	←☆想定通り、ターゲットが事前要件より新しいため、実行されない。
$
```


<a id="makefileBuildtool_compile20250505book6"></a>
### 拡張子の置換(自動変数ではないと思っている)
拡張子とは言え、区切られた文字列の末尾部分のみに限定される。  

<details><summary>失敗作業。</summary>

以下、実際の作業
```terminal
$ cat -n cfile_Makefile
     1	testcfile=*.c
     2	cfile=asakuno.c test.c
     3	
     4	test:
     5		@echo ${testcfile}
     6		@echo ${testcfile:.c=}
     7		@echo ---------------
     8		@echo ${cfile}
     9		@echo ${cfile:.c=}
    10	
$ make -f cfile_Makefile
asakuno.c test.c	←☆意図した出力結果。
Makefile asakuno.c bar boo botu_Makefile cfile_Makefile clean hoge makeTest_cc makeTest_echo makeTest_hogeboo makeTest_ls test.c test.o today	←☆なぜディレクトリ配下すべて出力される？
---------------
asakuno.c test.c
asakuno test	←☆意図した出力結果(当たり前)。
$
```
ディレクトリ配下すべてが出力対象なのは、`*.c`を取得後に拡張子置換するの**ではなく**、何もない空変数に対して置換後、`*.c`を取得するのだろう(という予想)。  

</details>

以下、実際の作業
```terminal
$ cat -n cfile_Makefile
     1	testcfile=$(wildcard *.c)	←☆拡張子が"c"のファイルのみを取り出すには、ワイルドカード関数を使う必要がある。
     2	cfile=asakuno.c test.c
     3	
     4	test:
     5		@echo ${testcfile}	←☆拡張子が"c"のファイルを取り出している。
     6		@echo ${testcfile:.c=}	←☆拡張子が"c"のファイルから拡張子を取り除く。
     7		@echo ---------------
     8		@echo ${cfile}
     9		@echo ${cfile:.c=}
    10	
$ make -f cfile_Makefile
asakuno.c test.c
asakuno test
---------------
asakuno.c test.c
asakuno test
$
```
意図した結果が出てきた。  

<details><summary>おまけ(区切りについての確認)</summary>

以下、実際の作業
```terminal
$ ll *c *tmp
-rw-r--r--@ 1 asakunotomohiro  staff  157  9  7  2021 makeTest_cc	←☆区切られていないため、対象外。
-rw-r--r--@ 1 asakunotomohiro  staff  116  9  7  2021 test-tmp.c.tmp	←☆末尾がc終わりではないため、対象外。
-rw-r--r--@ 1 asakunotomohiro  staff  116  9  7  2021 test-tmp.tmp.c	←☆今回は、これが対象。
-rw-r--r--@ 1 asakunotomohiro  staff  116  9  7  2021 test.c	←☆今回は、これが対象。
-rw-r--r--@ 1 asakunotomohiro  staff   86  9  7  2021 asakuno.c	←☆今回は、これが対象。
$ cat -n cfile_Makefile
     1	testcfile=$(wildcard *.c)
     2	cfile=asakuno.c test.c
     3	
     4	test:
     5		@echo ${testcfile}
     6		@echo ${testcfile:.c=}
     7		@echo ---------------
     8		@echo ${cfile}
     9		@echo ${cfile:.c=}
    10	
$ make
asakuno.c test-tmp.tmp.c test.c	←☆意図したものが取り出されている。
asakuno test-tmp.tmp test	←☆意図した拡張子部分が取り除かれている。
---------------
asakuno.c test.c
asakuno test
$
```

</details>


<a id="makefileBuildtool_compile20250505book7"></a>
### PHONYターゲット
他の仕組みに惑わされず、Makefileの仕組みを貫く設定のようだ。  

以下、未設定の場合の作業。
```terminal
$ ll hoge boo bar Makefile today
ls: hoge: No such file or directory
ls: today: No such file or directory
-rw-r--r--  1 asakunotomohiro  staff  413  5  2 15:14 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ echo 'hello World!' > hoge	←☆自前でファイルを用意する。
$ ll hoge
-rw-r--r--  1 asakunotomohiro  staff  13  5  2 17:04 hoge	←☆ファイルの新規作成。
$ cat -n Makefile
     1	today = today
     2	variable= hoge
     3	
     4	$(today): hoge bar
     5		cat $^ > $(today)
     6	
     7	$(variable): boo
     8		cat $< > $@	# booファイルの中身がhogeファイルに書き出される。
$ make
cat hoge bar > today
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   39  5  2 17:07 today
-rw-r--r--  1 asakunotomohiro  staff   13  5  2 17:04 hoge	←☆ファイル更新なし。
-rw-r--r--  1 asakunotomohiro  staff  413  5  2 15:14 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ cat -n boo
     1	echo "朕は国家なり。"
$ cat -n today	←☆booファイルの中身が出力されていない。
     1	hello World!
     2	echo "我はbarなり。"
$
```

以下、設定した作業。
```terminal
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff  426  5  2 22:02 Makefile
-rw-r--r--  1 asakunotomohiro  staff   39  5  2 17:07 today
-rw-r--r--  1 asakunotomohiro  staff   13  5  2 17:04 hoge
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ cat -n boo
     1	echo "朕は国家なり。"
$ cat -n hoge	←☆実行前の内容。
     1	hello World!
$ cat -n Makefile
     1	today = today
     2	variable= hoge
     3	
     4	$(today): hoge bar
     5		cat $^ > $(today)
     6	
     7	$(variable): boo
     8		cat $< > $@
     9	
    10	.PHONY: boo	←☆PHONYは、大文字限定。
$ make	←☆実行。
cat boo > hoge
cat hoge bar > today
$ cat -n hoge	←☆きちんと実行されているのがわかる。
     1	echo "朕は国家なり。"
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   55  5  2 22:02 today
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 22:02 hoge
-rw-r--r--  1 asakunotomohiro  staff  426  5  2 22:02 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$
```

最新化した状態から更新するかどうかの確認。  
以下、実際の作業
```terminal
$ cat -n Makefile
     1	today = today
     2	variable= hoge
     3	
     4	$(today): hoge bar
     5		cat $^ > $(today)
     6	
     7	$(variable): boo
     8		cat $< > $@
     9	
    10	.PHONY: boo
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff  449  5  2 22:46 Makefile
-rw-r--r--  1 asakunotomohiro  staff   55  5  2 22:02 today
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 22:02 hoge
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ make
cat boo > hoge	# 自動変数(ターゲット名に置き換えられる・事前要件の先頭1つの記入箇所が置き換えられる)。
cat hoge bar > today	# 自動変数(事前要件のすべての記入が置き換え対象)
$ ll hoge boo bar Makefile today
-rw-r--r--  1 asakunotomohiro  staff   55  5  2 22:46 today
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 22:46 hoge
-rw-r--r--  1 asakunotomohiro  staff  449  5  2 22:46 Makefile
-rw-r--r--  1 asakunotomohiro  staff   29  5  2 12:36 boo
-rw-r--r--  1 asakunotomohiro  staff   26  5  2 12:36 bar
$ make
cat boo > hoge
cat hoge bar > today
$ make
cat boo > hoge
cat hoge bar > today
$
```
最新ファイルに無関係に実行される。  
何でだよ。  
それがこの設定の特性なのかもしれない。  
そもそも**boo**ターゲットは存在しないぞ。  
何が起因になって毎回実行されている？  

本来は、疑似ターゲットと呼ばれており、ファイル作成用に使うのではなく、**clean**ターゲットなどとして、コンパイル後の後始末用だと思って使うのがいいようだ。  


<a id="makefileBuildtool_compile20250505book8"></a>
### 自動補完
Makefile(makeコマンド)には、ユーザが作成しないルールを勝手に補完する機能が備わっている。  

以下、Makefile作成例。
```makefile
hoge: hoge.o
	cc -o hoge hoge.o
```
このファイルで、makeコマンドを実行した場合、**hoge.c**のコンパイルが行われ、**hoge.o**が作成される。  
これは、内部にあるルールにて補完していることに起因する。  

そのため、全体的な(ユーザ作成以外の)ファイル内容全般は以下になる。
```makefile
hoge.o: hoge.c
	cc -c -o hoge.o hoge.c
```
これが上記のユーザ作成に補完されている。  
補完可能一覧は`make -p -f /dev/null`にて確認出来る。  

<a id="makefileBuildtool_compile20250505book8-1"></a>
<details><summary>私の環境一覧結果。</summary>

    $ make -p -f /dev/null
    # GNU Make 3.81
    # Copyright (C) 2006  Free Software Foundation, Inc.
    # This is free software; see the source for copying conditions.
    # There is NO warranty; not even for MERCHANTABILITY or FITNESS FOR A
    # PARTICULAR PURPOSE.
    
    # This program built for i386-apple-darwin11.3.0
    make: *** No targets.  Stop.
    
    # Make data base, printed on Fri May 16 01:18:35 2025
    
    # Variables
    
    # automatic
    <D = $(patsubst %/,%,$(dir $<))
    # automatic
    ?F = $(notdir $?)
    # default
    CWEAVE = cweave
    # automatic
    ?D = $(patsubst %/,%,$(dir $?))
    # environment
    CPPFLAGS = -I/usr/local/opt/openjdk/include
    # automatic
    @D = $(patsubst %/,%,$(dir $@))
    # automatic
    @F = $(notdir $@)
    # default
    PC = pc
    # makefile
    CURDIR := /Users/asakunotomohiro/study勉強用Githubリポジトリ/buildtool/makeTest
    # makefile
    SHELL = /bin/sh
    # default
    RM = rm -f
    # default
    CO = co
    # environment
    _ = /usr/bin/make
    # default
    PREPROCESS.F = $(FC) $(FFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -F
    # default
    LINK.m = $(LINK.c)
    # default
    LINK.o = $(CC) $(LDFLAGS) $(TARGET_ARCH)
    # default
    OUTPUT_OPTION = -o $@
    # default
    COMPILE.cpp = $(COMPILE.cc)
    # makefile (from `/dev/null', line 1)
    MAKEFILE_LIST :=  /dev/null
    # default
    LINK.p = $(PC) $(PFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH)
    # default
    COFLAGS = 
    # default
    CC = cc
    # default
    COMPILE.f = $(FC) $(FFLAGS) $(TARGET_ARCH) -c
    # environment
    __CFBundleIdentifier = com.apple.Terminal
    # environment
    INFOPATH = /opt/homebrew/share/info:
    # environment
    PERLBREW_ROOT = /Users/asakunotomohiro/perl5/perlbrew
    # default
    CHECKOUT,v = +$(if $(wildcard $@),,$(CO) $(COFLAGS) $< $@)
    # default
    LEX.m = $(LEX) $(LFLAGS) -t
    # default
    CPP = $(CC) -E
    # default
    LINK.cc = $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH)
    # environment
    PATH = /Users/asakunotomohiro/perl5/perlbrew/bin:/Users/asakunotomohiro/perl5/perlbrew/perls/perl-5.10.1/bin:/Users/asakunotomohiro/go/bin:/Users/asakunotomohiro/.local/bin:/Users/asakunotomohiro/.rbenv/shims:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/bin:/usr/sbin:/bin:/sbin:/usr/local/bin:/Library/Apple/usr/bin:/opt/homebrew/opt/arm-none-eabi-gcc@9/bin:
    # default
    LD = ld
    # default
    TEXI2DVI = texi2dvi
    # default
    YACC = yacc
    # default
    COMPILE.mod = $(M2C) $(M2FLAGS) $(MODFLAGS) $(TARGET_ARCH)
    # default
    ARFLAGS = rv
    # default
    LINK.r = $(FC) $(FFLAGS) $(RFLAGS) $(LDFLAGS) $(TARGET_ARCH)
    # default
    LINT = lint
    # environment
    PERLBREW_SHELLRC_VERSION = 0.98
    # environment
    PYTHON_CONFIGURE_OPTS = --with-tcltk-includes='-I/usr/local/opt/tcl-tk/include' --with-tcltk-libs='-L/usr/local/opt/tcl-tk/lib -ltcl8.6 -ltk8.6'
    # default
    YACC.m = $(YACC) $(YFLAGS)
    # default
    YACC.y = $(YACC) $(YFLAGS)
    # environment
    LaunchInstanceID = BCC2E33A-3B58-40E9-AF8D-312FDFEBC73A
    # default
    AR = ar
    # environment
    LDFLAGS = -L/opt/homebrew/opt/arm-none-eabi-gcc@9/lib
    # default
    .FEATURES := target-specific order-only second-expansion else-if archives jobserver check-symlink
    # default
    TANGLE = tangle
    # environment
    SSH_AUTH_SOCK = /Users/asakunotomohiro/.gnupg/S.gpg-agent.ssh
    # default
    GET = get
    # automatic
    %F = $(notdir $%)
    # environment
    DISPLAY = /private/tmp/com.apple.launchd.p3wzxx4x8b/org.xquartz:0
    # default
    COMPILE.F = $(FC) $(FFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c
    # default
    CTANGLE = ctangle
    # default
    .LIBPATTERNS = lib%.so lib%.a
    # default
    LINK.C = $(LINK.cc)
    # environment
    PWD = /Users/asakunotomohiro/study勉強用Githubリポジトリ/buildtool/makeTest
    # environment
    HOMEBREW_CELLAR = /opt/homebrew/Cellar
    # default
    LINK.S = $(CC) $(ASFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_MACH)
    # default
    PREPROCESS.r = $(FC) $(FFLAGS) $(RFLAGS) $(TARGET_ARCH) -F
    # environment
    PKG_CONFIG_PATH = /usr/local/opt/tcl-tk/lib/pkgconfig
    # default
    LINK.c = $(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH)
    # environment
    MANPATH = /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/share/man:/Library/Developer/CommandLineTools/usr/share/man:/Library/Developer/CommandLineTools/Toolchains/XcodeDefault.xctoolchain/usr/share/man:/Users/asakunotomohiro/perl5/perlbrew/perls/perl-5.10.1/man:/opt/homebrew/share/man:/usr/local/share/man:/System/Cryptexes/App/usr/share/man:/usr/share/man:/opt/X11/share/man:/usr/local/MacGPG2/share/man:/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/share/man:/Library/Developer/CommandLineTools/usr/share/man
    # default
    LINK.s = $(CC) $(ASFLAGS) $(LDFLAGS) $(TARGET_MACH)
    # environment
    HOME = /Users/asakunotomohiro
    # default
    MAKEFILEPATH = $(shell /usr/bin/xcode-select -print-path 2>/dev/null || echo /Developer)/Makefiles
    # environment
    LOGNAME = asakunotomohiro
    # automatic
    ^D = $(patsubst %/,%,$(dir $^))
    # default
    COMPILE.m = $(COMPILE.c)
    # environment
    XPC_FLAGS = 0x0
    # environment
    HISTFILE = /Users/asakunotomohiro/.zsh_history
    # default
    MAKE = $(MAKE_COMMAND)
    # environment
    SHLVL = 1
    # default
    LINT.c = $(LINT) $(LINTFLAGS) $(CPPFLAGS) $(TARGET_ARCH)
    # default
    AS = as
    # environment
    COHEREDASHBOARD_API = l5Ug4bpbWc1wQ5QZnUESSeaaVX9lSDrgn38BjHqX
    # default
    PREPROCESS.S = $(CC) -E $(CPPFLAGS)
    # default
    COMPILE.p = $(PC) $(PFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c
    # default
    MAKE_VERSION := 3.81
    # environment
    USER = asakunotomohiro
    # environment
    PERPLEXITYAI_API = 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
    # default
    FC = f77
    # makefile
    .DEFAULT_GOAL := 
    # environment
    PERLBREW_VERSION = 0.96
    # environment
    TERM_SESSION_ID = 648573A7-9CE1-4E9C-927B-579FF4E7A4AA
    # environment
    GOBINPATH = /Users/asakunotomohiro/go/bin
    # automatic
    %D = $(patsubst %/,%,$(dir $%))
    # default
    WEAVE = weave
    # default
    MAKE_COMMAND := /Library/Developer/CommandLineTools/usr/bin/make
    # default
    LINK.cpp = $(LINK.cc)
    # default
    F77 = $(FC)
    # environment
    OLDPWD = /Users/asakunotomohiro/study勉強用Githubリポジトリ/buildtool/makeTest
    # environment
    TERM_PROGRAM = Apple_Terminal
    # default
    .VARIABLES := 
    # environment
    TMPDIR = /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/
    # automatic
    *F = $(notdir $*)
    # default
    COMPILE.def = $(M2C) $(M2FLAGS) $(DEFFLAGS) $(TARGET_ARCH)
    # default
    LEX = lex
    # makefile
    MAKEFLAGS = p
    # environment
    MFLAGS = -p
    # automatic
    *D = $(patsubst %/,%,$(dir $*))
    # environment
    TERM_PROGRAM_VERSION = 455
    # default
    LEX.l = $(LEX) $(LFLAGS) -t
    # environment
    XPC_SERVICE_NAME = 0
    # environment
    PERLBREW_HOME = /Users/asakunotomohiro/.perlbrew
    # environment
    HOMEBREW_PREFIX = /opt/homebrew
    # automatic
    +D = $(patsubst %/,%,$(dir $+))
    # default
    COMPILE.r = $(FC) $(FFLAGS) $(RFLAGS) $(TARGET_ARCH) -c
    # automatic
    +F = $(notdir $+)
    # default
    M2C = m2c
    # environment
    HOMEBREW_REPOSITORY = /opt/homebrew
    # environment
    __CF_USER_TEXT_ENCODING = 0x1F5:0x1:0xE
    # default
    MAKEFILES := 
    # environment
    RBENV_SHELL = zsh
    # default
    COMPILE.cc = $(CXX) $(CXXFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c
    # automatic
    <F = $(notdir $<)
    # environment
    PS1 = [$vcs_info_msg_0_%1~%f] $ 
    # default
    CXX = c++
    # environment
    PERLBREW_PATH = /Users/asakunotomohiro/perl5/perlbrew/bin:/Users/asakunotomohiro/perl5/perlbrew/perls/perl-5.10.1/bin
    # environment
    EDITOR = /Applications/MacVim.app/Contents/MacOS/Vim
    # default
    COMPILE.C = $(COMPILE.cc)
    # environment
    SECURITYSESSIONID = 186b2
    # automatic
    ^F = $(notdir $^)
    # default
    COMPILE.S = $(CC) $(ASFLAGS) $(CPPFLAGS) $(TARGET_MACH) -c
    # default
    LINK.F = $(FC) $(FFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH)
    # default
    SUFFIXES := .out .a .ln .o .c .cc .C .cpp .p .f .F .m .r .y .l .ym .lm .s .S .mod .sym .def .h .info .dvi .tex .texinfo .texi .txinfo .w .ch .web .sh .elc .el
    # default
    COMPILE.c = $(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c
    # default
    COMPILE.s = $(AS) $(ASFLAGS) $(TARGET_MACH)
    # default
    .INCLUDE_DIRS = /usr/local/include
    # environment
    MAKELEVEL := 0
    # default
    MAKEINFO = makeinfo
    # default
    TEX = tex
    # environment
    LANG = ja_JP.UTF-8
    # environment
    TERM = xterm-256color
    # default
    F77FLAGS = $(FFLAGS)
    # default
    LINK.f = $(FC) $(FFLAGS) $(LDFLAGS) $(TARGET_ARCH)
    # environment
    PERLBREW_MANPATH = /Users/asakunotomohiro/perl5/perlbrew/perls/perl-5.10.1/man
    # default
    GNUMAKE = YES
    # variable set hash-table stats:
    # Load=137/1024=13%, Rehash=0, Collisions=16/159=10%
    
    # Pattern-specific Variable Values
    
    # No pattern-specific variable values.
    
    # Directories
    
    # SCCS: could not be stat'd.
    # /dev (device 1752404513, inode 333): 371 files, 20 impossibilities.
    # /dev/SCCS: could not be stat'd.
    # /dev/RCS: could not be stat'd.
    # RCS: could not be stat'd.
    
    # 371 files, 20 impossibilities in 5 directories.
    
    # Implicit Rules
    
    %.out:
    
    %.a:
    
    %.ln:
    
    %.o:
    
    %: %.o
    #  commands to execute (built-in):
    	$(LINK.o) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.c:
    
    %: %.c
    #  commands to execute (built-in):
    	$(LINK.c) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.ln: %.c
    #  commands to execute (built-in):
    	$(LINT.c) -C$* $<
    
    %.o: %.c
    #  commands to execute (built-in):
    	$(COMPILE.c) $(OUTPUT_OPTION) $<
    
    %.cc:
    
    %: %.cc
    #  commands to execute (built-in):
    	$(LINK.cc) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.cc
    #  commands to execute (built-in):
    	$(COMPILE.cc) $(OUTPUT_OPTION) $<
    
    %.C:
    
    %: %.C
    #  commands to execute (built-in):
    	$(LINK.C) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.C
    #  commands to execute (built-in):
    	$(COMPILE.C) $(OUTPUT_OPTION) $<
    
    %.cpp:
    
    %: %.cpp
    #  commands to execute (built-in):
    	$(LINK.cpp) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.cpp
    #  commands to execute (built-in):
    	$(COMPILE.cpp) $(OUTPUT_OPTION) $<
    
    %.p:
    
    %: %.p
    #  commands to execute (built-in):
    	$(LINK.p) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.p
    #  commands to execute (built-in):
    	$(COMPILE.p) $(OUTPUT_OPTION) $<
    
    %.f:
    
    %: %.f
    #  commands to execute (built-in):
    	$(LINK.f) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.f
    #  commands to execute (built-in):
    	$(COMPILE.f) $(OUTPUT_OPTION) $<
    
    %.F:
    
    %: %.F
    #  commands to execute (built-in):
    	$(LINK.F) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.F
    #  commands to execute (built-in):
    	$(COMPILE.F) $(OUTPUT_OPTION) $<
    
    %.f: %.F
    #  commands to execute (built-in):
    	$(PREPROCESS.F) $(OUTPUT_OPTION) $<
    
    %.m:
    
    %: %.m
    #  commands to execute (built-in):
    	$(LINK.m) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.m
    #  commands to execute (built-in):
    	$(COMPILE.m) $(OUTPUT_OPTION) $<
    
    %.r:
    
    %: %.r
    #  commands to execute (built-in):
    	$(LINK.r) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.r
    #  commands to execute (built-in):
    	$(COMPILE.r) $(OUTPUT_OPTION) $<
    
    %.f: %.r
    #  commands to execute (built-in):
    	$(PREPROCESS.r) $(OUTPUT_OPTION) $<
    
    %.y:
    
    %.ln: %.y
    #  commands to execute (built-in):
    	$(YACC.y) $< 
    	$(LINT.c) -C$* y.tab.c 
    	$(RM) y.tab.c
    
    %.c: %.y
    #  commands to execute (built-in):
    	$(YACC.y) $< 
    	mv -f y.tab.c $@
    
    %.l:
    
    %.ln: %.l
    #  commands to execute (built-in):
    	@$(RM) $*.c
    	$(LEX.l) $< > $*.c
    	$(LINT.c) -i $*.c -o $@
    	$(RM) $*.c
    
    %.c: %.l
    #  commands to execute (built-in):
    	@$(RM) $@ 
    	$(LEX.l) $< > $@
    
    %.r: %.l
    #  commands to execute (built-in):
    	$(LEX.l) $< > $@ 
    	mv -f lex.yy.r $@
    
    %.ym:
    
    %.m: %.ym
    #  commands to execute (built-in):
    	$(YACC.m) $< 
    	mv -f y.tab.c $@
    
    %.lm:
    
    %.m: %.lm
    #  commands to execute (built-in):
    	@$(RM) $@ 
    	$(LEX.m) $< > $@
    
    %.s:
    
    %: %.s
    #  commands to execute (built-in):
    	$(LINK.s) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.s
    #  commands to execute (built-in):
    	$(COMPILE.s) -o $@ $<
    
    %.S:
    
    %: %.S
    #  commands to execute (built-in):
    	$(LINK.S) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    %.o: %.S
    #  commands to execute (built-in):
    	$(COMPILE.S) -o $@ $<
    
    %.s: %.S
    #  commands to execute (built-in):
    	$(PREPROCESS.S) $< > $@
    
    %.mod:
    
    %: %.mod
    #  commands to execute (built-in):
    	$(COMPILE.mod) -o $@ -e $@ $^
    
    %.o: %.mod
    #  commands to execute (built-in):
    	$(COMPILE.mod) -o $@ $<
    
    %.sym:
    
    %.def:
    
    %.sym: %.def
    #  commands to execute (built-in):
    	$(COMPILE.def) -o $@ $<
    
    %.h:
    
    %.info:
    
    %.dvi:
    
    %.tex:
    
    %.dvi: %.tex
    #  commands to execute (built-in):
    	$(TEX) $<
    
    %.texinfo:
    
    %.info: %.texinfo
    #  commands to execute (built-in):
    	$(MAKEINFO) $(MAKEINFO_FLAGS) $< -o $@
    
    %.dvi: %.texinfo
    #  commands to execute (built-in):
    	$(TEXI2DVI) $(TEXI2DVI_FLAGS) $<
    
    %.texi:
    
    %.info: %.texi
    #  commands to execute (built-in):
    	$(MAKEINFO) $(MAKEINFO_FLAGS) $< -o $@
    
    %.dvi: %.texi
    #  commands to execute (built-in):
    	$(TEXI2DVI) $(TEXI2DVI_FLAGS) $<
    
    %.txinfo:
    
    %.info: %.txinfo
    #  commands to execute (built-in):
    	$(MAKEINFO) $(MAKEINFO_FLAGS) $< -o $@
    
    %.dvi: %.txinfo
    #  commands to execute (built-in):
    	$(TEXI2DVI) $(TEXI2DVI_FLAGS) $<
    
    %.w:
    
    %.c: %.w
    #  commands to execute (built-in):
    	$(CTANGLE) $< - $@
    
    %.tex: %.w
    #  commands to execute (built-in):
    	$(CWEAVE) $< - $@
    
    %.ch:
    
    %.web:
    
    %.p: %.web
    #  commands to execute (built-in):
    	$(TANGLE) $<
    
    %.tex: %.web
    #  commands to execute (built-in):
    	$(WEAVE) $<
    
    %.sh:
    
    %: %.sh
    #  commands to execute (built-in):
    	cat $< >$@ 
    	chmod a+x $@
    
    %.elc:
    
    %.el:
    
    (%): %
    #  commands to execute (built-in):
    	$(AR) $(ARFLAGS) $@ $<
    
    %.out: %
    #  commands to execute (built-in):
    	@rm -f $@ 
    	cp $< $@
    
    %.c: %.w %.ch
    #  commands to execute (built-in):
    	$(CTANGLE) $^ $@
    
    %.tex: %.w %.ch
    #  commands to execute (built-in):
    	$(CWEAVE) $^ $@
    
    %:: %,v
    #  commands to execute (built-in):
    	$(CHECKOUT,v)
    
    %:: RCS/%,v
    #  commands to execute (built-in):
    	$(CHECKOUT,v)
    
    %:: RCS/%
    #  commands to execute (built-in):
    	$(CHECKOUT,v)
    
    %:: s.%
    #  commands to execute (built-in):
    	$(GET) $(GFLAGS) $(SCCS_OUTPUT_OPTION) $<
    
    %:: SCCS/s.%
    #  commands to execute (built-in):
    	$(GET) $(GFLAGS) $(SCCS_OUTPUT_OPTION) $<
    
    # 93 implicit rules, 5 (5.4%) terminal.
    
    # Files
    
    # Not a target:
    .web.p:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(TANGLE) $<
    
    # Not a target:
    .l.r:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LEX.l) $< > $@ 
    	mv -f lex.yy.r $@
    
    # Not a target:
    .dvi:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .ym:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .F.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.F) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .l:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .m:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.m) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .y.ln:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(YACC.y) $< 
    	$(LINT.c) -C$* y.tab.c 
    	$(RM) y.tab.c
    
    # Not a target:
    .o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.o) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .y:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .def.sym:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.def) -o $@ $<
    
    # Not a target:
    .p.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.p) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .p:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.p) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .txinfo.dvi:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(TEXI2DVI) $(TEXI2DVI_FLAGS) $<
    
    # Not a target:
    .a:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .l.ln:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	@$(RM) $*.c
    	$(LEX.l) $< > $*.c
    	$(LINT.c) -i $*.c -o $@
    	$(RM) $*.c
    
    # Not a target:
    .w.c:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(CTANGLE) $< - $@
    
    # Not a target:
    .texi.dvi:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(TEXI2DVI) $(TEXI2DVI_FLAGS) $<
    
    # Not a target:
    .sh:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	cat $< >$@ 
    	chmod a+x $@
    
    # Not a target:
    .m.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.m) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .cc:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.cc) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .cc.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.cc) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .def:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .SUFFIXES: .out .a .ln .o .c .cc .C .cpp .p .f .F .m .r .y .l .ym .lm .s .S .mod .sym .def .h .info .dvi .tex .texinfo .texi .txinfo .w .ch .web .sh .elc .el
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .c.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.c) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .r.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.r) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .r:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.r) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .lm:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .ym.m:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(YACC.m) $< 
    	mv -f y.tab.c $@
    
    # Not a target:
    .info:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .elc:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .l.c:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	@$(RM) $@ 
    	$(LEX.l) $< > $@
    
    # Not a target:
    .out:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .C:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.C) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .r.f:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(PREPROCESS.r) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .S:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.S) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .texinfo.info:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(MAKEINFO) $(MAKEINFO_FLAGS) $< -o $@
    
    # Not a target:
    .c:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.c) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .w.tex:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(CWEAVE) $< - $@
    
    # Not a target:
    .c.ln:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINT.c) -C$* $<
    
    # Not a target:
    .s.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.s) -o $@ $<
    
    # Not a target:
    .s:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.s) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .texinfo.dvi:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(TEXI2DVI) $(TEXI2DVI_FLAGS) $<
    
    # Not a target:
    .el:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .texinfo:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .lm.m:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	@$(RM) $@ 
    	$(LEX.m) $< > $@
    
    # Not a target:
    .y.c:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(YACC.y) $< 
    	mv -f y.tab.c $@
    
    # Not a target:
    .web.tex:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(WEAVE) $<
    
    # Not a target:
    .texi.info:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(MAKEINFO) $(MAKEINFO_FLAGS) $< -o $@
    
    # Not a target:
    .DEFAULT:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .h:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .tex.dvi:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(TEX) $<
    
    # Not a target:
    .cpp.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.cpp) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .cpp:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.cpp) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .C.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.C) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .ln:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .texi:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .txinfo:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .tex:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    /dev/null:
    #  Implicit rule search has been done.
    #  Last modified 2025-05-16 01:18:25
    #  File has been updated.
    #  Successfully updated.
    # variable set hash-table stats:
    # Load=0/32=0%, Rehash=0, Collisions=0/0=0%
    
    # Not a target:
    .txinfo.info:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(MAKEINFO) $(MAKEINFO_FLAGS) $< -o $@
    
    # Not a target:
    .ch:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .S.s:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(PREPROCESS.S) $< > $@
    
    # Not a target:
    .mod:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.mod) -o $@ -e $@ $^
    
    # Not a target:
    .mod.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.mod) -o $@ $<
    
    # Not a target:
    .F.f:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(PREPROCESS.F) $(OUTPUT_OPTION) $<
    
    # Not a target:
    .w:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .S.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.S) -o $@ $<
    
    # Not a target:
    .F:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.F) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .web:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .sym:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    
    # Not a target:
    .f:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(LINK.f) $^ $(LOADLIBES) $(LDLIBS) -o $@
    
    # Not a target:
    .f.o:
    #  Implicit rule search has not been done.
    #  Modification time never checked.
    #  File has not been updated.
    #  commands to execute (built-in):
    	$(COMPILE.f) $(OUTPUT_OPTION) $<
    
    # files hash-table stats:
    # Load=73/1024=7%, Rehash=0, Collisions=388/1471=26%
    # VPATH Search Paths
    
    # No `vpath' search paths.
    
    # No general (`VPATH' variable) search path.
    
    # # of strings in strcache: 1
    # # of strcache buffers: 1
    # strcache size: total = 4096 / max = 4096 / min = 4096 / avg = 4096
    # strcache free: total = 4086 / max = 4086 / min = 4086 / avg = 4086
    
    # Finished Make data base on Fri May 16 01:18:35 2025
    
    $

</details>

以下、C言語に対する標準コンパイル規格。
```
COMPILE.c = $(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c
```
これが自動で記載されているということは、コンパイルフラグだけを個別に設定するだけで、他は標準設定のままコンパイルできるということ。  

<a id="makefileBuildtool_compile20250505book9"></a>
### パターンマッチング
今回は、パターン置換について説明する。  

以下のmakeファイルがあったとする。
```makefile
$(var:pattern=replacement)
```
この場合**pattern**を**%**記号に置き換える。  
そうすることにより、柔軟に置換が行われる。  

具体的には、以下のmakeファイルを作成できる。
```makefile
%.o:%.c	←☆ここに一致するファイル名がパターン置換される。
	cc -c $< -o $@
```


<a id="makefileBuildtool_compile20250505book10"></a>
### サフィックスルール
[過去に勉強](#makefileOreilly10003)していたが、挫折していたようだ。  

上記の
```makefile
%.o:%.c
	cc -c $< -o $@
```
これが、

以下と同じ。
```makefile
.o.c:	←☆ここに一致するファイル名がパターン置換と同様に扱われる。
	cc -c $< -o $@
```

また、**.o.c:**部分は、[標準設定](#makefileBuildtool_compile20250505book8)に記載があるため、問題なく動く。  
記載がないサフィックスを使う場合は、`.SUFFIXES: .x`として、**x**の部分に拡張子を記載することで、未知の拡張子に対応可能になる。  


---
<a id="cplusplusEzoeIntroduction20191222book"></a>
## 参考書籍(1冊目)。
書籍：[江添亮のC++入門](#cplusplusEzoeIntroduction20191222contents)  
ISBN：978-4048930710  
ASIN：B07YXNM1Z3  
著者：江添 亮  
発行：2019/9/20 発売日  
出版社：KADOKAWA  
関連先URL：<https://www.kadokawa.co.jp/product/301908000774/>  
形式：B5変形判(単行本)  


<a id="makefileOreilly20131012book"></a>
## 参考書籍(2冊目)。
書籍：[make 改訂版 (A nutshell handbook)](#makefileOreilly20131012contents)  
ISBN：978-4900900608  
ASIN：なし。  
著者：Andrew Oram  
著者：Steve Talbott  
訳者：矢吹 道郎  
訳者：菊池 彰  
発行：1997/7/1 発売日  
出版社：オライリー・ジャパン; 改訂版  
関連先URL：<https://www.oreilly.co.jp/books/4900900605/>  
形式：大型本  

本書の内容(見にくいため、勝手に改行を加えた)。  
> makeは、UNIXのプログラム開発や各種ソフトウェアのインストールになくてはならないツールのひとつです。  
> 本書は、makeの基本操作、サフィックスルールの解説、マクロ、ライブラリの管理方法までを詳しく解説しており、makeの入門書として初心者に役に立つのはもちろんのこと、makeのマニュアルとして、中、上級者にとっても役に立つ本といえます。  


---
<!-- 目次部分(リンクになるところ) -->
<a id="cplusplusEzoeIntroduction20191222contents"></a>
## [江添亮のC++入門-目次](#cplusplusEzoeIntroduction9784048930710)

<details><summary>目次</summary>

<a id="cplusplusEzoeIntroductionTwocontents"></a>
2. 章 [C++の実行](#cplusplusEzoeIntroductionEbook10002)  
   2.4. [Make: ビルドシステム](#cplusplusEzoeIntroductionEbook12001)  
      2.4.1. [コンパイルと実行のまとめ](#cplusplusEzoeIntroductionEbook12002)  
      2.4.1. [依存関係を解決するビルドシステム](#cplusplusEzoeIntroductionEbook12003)  
      2.4.1. [依存関係を記述するルール](#cplusplusEzoeIntroductionEbook12004)  
      2.4.1. [コメント](#cplusplusEzoeIntroductionEbook12005)  
      2.4.1. [変数](#cplusplusEzoeIntroductionEbook12006)  
      2.4.1. [自動変数](#cplusplusEzoeIntroductionEbook12007)  
      2.4.1. [$@ ターゲット](#cplusplusEzoeIntroductionEbook12008)  
      2.4.1. [$< 最初の事前要件](#cplusplusEzoeIntroductionEbook12009)  
      2.4.1. [$^ すべての事前要件](#cplusplusEzoeIntroductionEbook12010)  
      2.4.1. [自動変数の組み合わせ](#cplusplusEzoeIntroductionEbook12011)  
      2.4.1. [PHONYターゲット](#cplusplusEzoeIntroductionEbook12012)  

※意図した連番にならないが、このままにする(要するに、書籍内容の番号と食い違うが、自動であわせることができないため、許して欲しいということ)。  

<details><summary>不要な目次部分</summary>

1. 章 [C++の概要](#cplusplusEzoeIntroductionEbook10001)  
1. [上記。](#cplusplusEzoeIntroductionTwocontents)  
1. 章 [C++ヒッチハイクガイド](#cplusplusEzoeIntroductionEbook10003)  
1. 章 [デバッグ：コンパイルエラーメッセージの読み方](#cplusplusEzoeIntroductionEbook10004)  
1. 章 [条件分岐の果てのレストラン](#cplusplusEzoeIntroductionEbook10005)  
1. 章 [デバッグ：コンパイル警告メッセージ](#cplusplusEzoeIntroductionEbook10006)  
1. 章 [最近体重が気になるあなたのための標準入力](#cplusplusEzoeIntroductionEbook10007)  
1. 章 [ループ](#cplusplusEzoeIntroductionEbook10008)  
1. 章 [メモリーを無限に確保する](#cplusplusEzoeIntroductionEbook10009)  
1. 章 [デバッグ：printfデバッグ](#cplusplusEzoeIntroductionEbook10010)  
1. 章 [整数](#cplusplusEzoeIntroductionEbook10011)  
1. 章 [浮動小数点数](#cplusplusEzoeIntroductionEbook10012)  
1. 章 [名前](#cplusplusEzoeIntroductionEbook10013)  
1. 章 [イテレーターの基礎](#cplusplusEzoeIntroductionEbook10014)  
1. 章 [lvalueリファレンスとconst](#cplusplusEzoeIntroductionEbook10015)  
1. 章 [アルゴリズム](#cplusplusEzoeIntroductionEbook10016)  
1. 章 [ラムダ式](#cplusplusEzoeIntroductionEbook10017)  
1. 章 [クラスの基本](#cplusplusEzoeIntroductionEbook10018)  
1. 章 [より自然に振る舞うクラス](#cplusplusEzoeIntroductionEbook10019)  
1. 章 [std::array](#cplusplusEzoeIntroductionEbook10020)  
1. 章 [プログラマーの三大美徳](#cplusplusEzoeIntroductionEbook10021)  
1. 章 [配列](#cplusplusEzoeIntroductionEbook10022)  
1. 章 [テンプレート](#cplusplusEzoeIntroductionEbook10023)  
1. 章 [arrayをさらに実装](#cplusplusEzoeIntroductionEbook10024)  
1. 章 [arrayのイテレーター](#cplusplusEzoeIntroductionEbook10025)  
1. 章 [傲慢なエラー処理：例外](#cplusplusEzoeIntroductionEbook10026)  
1. 章 [ポインター](#cplusplusEzoeIntroductionEbook10027)  
1. 章 [イテレーター詳細](#cplusplusEzoeIntroductionEbook10028)  
1. 章 [動的メモリー確保](#cplusplusEzoeIntroductionEbook10029)  
1. 章 [vectorの実装：基礎](#cplusplusEzoeIntroductionEbook10030)  
1. 章 [vectorの実装：メモリー確保](#cplusplusEzoeIntroductionEbook10031)  
1. 章 [コピー](#cplusplusEzoeIntroductionEbook10032)  
1. 章 [ムーブ](#cplusplusEzoeIntroductionEbook10033)  
1. 章 [rvalueリファレンス](#cplusplusEzoeIntroductionEbook10034)  
1. 章 [ムーブの実装](#cplusplusEzoeIntroductionEbook10035)  
1. 章 [スマートポインター](#cplusplusEzoeIntroductionEbook10036)  
1. 章 [自作の数値クラスで演算をムーブに対応する方法](#cplusplusEzoeIntroductionEbook10037)  
1. 章 [文字列](#cplusplusEzoeIntroductionEbook10038)  
1. 章 [乱数](#cplusplusEzoeIntroductionEbook10039)  
1. 章 [Cプリプロセッサー](#cplusplusEzoeIntroductionEbook10040)  
1. 章 [分割コンパイル](#cplusplusEzoeIntroductionEbook10041)  
1. 章 [デバッガー](#cplusplusEzoeIntroductionEbook10042)  

</details>
</details>

* [個人メモ](#memo1999)  


---
<!-- 目次部分(リンクになるところ) -->
<a id="makefileOreilly20131012contents"></a>
### [make 改訂版-目次](#makefileOreilly9784900900608)
* [make 改訂版復刊にむけて](#makefileOreilly19970701)  
* [序文](#makefileOreilly29970701)  

<details><summary>目次</summary>

1. 章　[簡単なメイクファイルを書く](#makefileOreilly10001)  
   1.1　メイクファイル  
   1.2　依存関係のチェック  
   1.3　構築作業の最小化  
   1.4　makeの実行  
   1.5　メイクファイルの文法の基礎  

1. 章　[マクロ](#makefileOreilly10002)  
   2.1　[文法](#makefileOreilly21001)  
   2.2　[あらかじめ定義されているマクロ](#makefileOreilly21002)  
   2.3　[コマンドラインでのマクロ定義](#makefileOreilly21003)  
   2.4　[シェル変数](#makefileOreilly21004)  
   2.5　[マクロ参照の優先順位](#makefileOreilly21005)  
   2.6　[マクロ文字列の置換](#makefileOreilly21006)  
   2.7　[ターゲットやコンポーネントを表わす内部マクロ](#makefileOreilly21007)  

1. 章　[サフィックスルール](#makefileOreilly10003)  
   3.1　[What is サフィックスルール？](#makefileOreilly31001)  
   　3.1.1　[コマンドへのオプション](#makefileOreilly32001)  
   　3.1.2　[サフィックスルール用の内部マクロ](#makefileOreilly32002)  
   3.2　[サフィックスルールでサポートされるコマンド](#makefileOreilly31002)  
   　3.2.1　[FortranとPascal](#makefileOreilly32003)  
   　3.2.2　[SCCSとRCS](#makefileOreilly32004)  
     　3.2.2.1　[チルダ(~)規則](#makefileOreilly33001)  
     　3.2.2.2　[サポートされるソースファイルの種類](#makefileOreilly33002)  
     　3.2.2.3　[RCS用の改良](#makefileOreilly33003)  
   　3.2.3　[ライブラリ　（アーカイブ）](#makefileOreilly32005)  
   　3.2.4　[カッコで囲む](#makefileOreilly32006)  
   　3.2.5　[ライブラリを使った例](#makefileOreilly32007)  
   　3.2.6　[ライブラリの保守](#makefileOreilly32008)  
   　3.2.7　[ダブルコロン](#makefileOreilly32009)  
   　3.2.8　[lexとyacc](#makefileOreilly32010)  
   　3.2.9　[サフィックスのないファイル](#makefileOreilly32011)  
   3.3　[デフォルトルールを調べる](#makefileOreilly31003)  
   　3.3.1　[画面に表示する](#makefileOreilly32012)  
   　3.3.2　[何が出力されるか](#makefileOreilly32013)  
     　3.3.2.1　[マクロ定義](#makefileOreilly33004)  
     　3.3.2.2　[ターゲット](#makefileOreilly33005)  
     　3.3.2.3　[サフィックスルール](#makefileOreilly33006)  
   3.4　[.SUFFIXESと優先順位](#makefileOreilly31004)  
   3.5　[独自のサフィックスルールを作る](#makefileOreilly31005)  
   　3.5.1　[特殊なプロジェクト用のメイクファイル](#makefileOreilly32014)  
     　3.5.1.1　[状況設定](#makefileOreilly33007)  
     　3.5.1.2　[メイクファイル](#makefileOreilly33008)  
     　3.5.1.3　[新しいサフィックス](#makefileOreilly33009)  
     　3.5.1.4　[サフィックスルール](#makefileOreilly33010)  
     　3.5.1.5　[プロジェクト固有の部分](#makefileOreilly33011)  
     　3.5.1.6　[直接プリントするための変更](#makefileOreilly33012)  
   　3.5.2　[ルールを無効にする](#makefileOreilly32015)  
   　3.5.3　[デフォルトルールとの衝突](#makefileOreilly32016)  

1. 章　[コマンド](#makefileOreilly10004)  
   4.1　[ファイル名パターンマッチング](#makefileOreilly41001)  
   4.2　[改行の影響](#makefileOreilly41002)  
   4.3　[エラーと終了コード](#makefileOreilly41003)  
   4.4　[どのシェルを使うか？](#makefileOreilly41004)  
   4.5　[パス名と保護](#makefileOreilly41005)  

1. 章　[プロジェクト管理](#makefileOreilly10005)  
   5.1　[ダミーターゲット](#makefileOreilly51001)  
   5.2　[ディレクトリにまたがったmakeの再帰呼び出し](#makefileOreilly51002)  
   5.3　[再帰makeを使う上絵での秘訣](#makefileOreilly51003)  
   5.4　[複数のディレクトリえを活用するためのテクニック](#makefileOreilly51004)  
   　5.4.1　[内部マクロのディレクトリ部](#makefileOreilly52001)  
   　5.4.2　[ビューパス（VPATHマクロ）](#makefileOreilly52002)  
   5.5　[コンパイラオプションと#ifdef命令](#makefileOreilly51005)  
   　5.5.1　[強制的な再構築](#makefileOreilly52003)  
   　5.5.2　[ファイル名によるバージョン管理](#makefileOreilly52004)  
   　5.5.3　[ディレクトリによるバージョン管理](#makefileOreilly52005)  
   　5.5.4　[サフィックスルールによるバージョン管理](#makefileOreilly52006)  
   5.6　[ヘッダファイル](#makefileOreilly51006)  
   5.7　[共有定義 (include 命令)](#makefileOreilly51007)  
   5.8　[分散ファイルとNFS の問題](#makefileOreilly51008)  

1. 章　[コマンドラインオプションと特殊なターゲット](#makefileOreilly10006)  
   6.1　[メイクファイルの名前](#makefileOreilly61001)  
   6.2　[状況表示とデバック](#makefileOreilly61002)  
   6.3　[エラーの発生とファイルの消去](#makefileOreilly61003)  
   6.4　[MAKEFLAGSマクロ](#makefileOreilly61004)  
   6.5　[デフォルトの設定に影響を与えるその他の機能](#makefileOreilly61005)  

1. 章　[トラブルシューティング](#makefileOreilly10007)  
   7.1　[構築作業のデバック（`-d`オプション）](#makefileOreilly71001)  
   7.2　[Syntax Error（文法エラー）](#makefileOreilly71002)  
   7.3　[Don't Know How to Make（構築方法が規定されていない）](#makefileOreilly71003)  
   7.4　[Target Up to Date（ターゲットは最新である）](#makefileOreilly71004)  
   7.5　[Command Not Found or Cannot Load（コマンドが実行されない）](#makefileOreilly71005)  
   7.6　[複数行コマンドの文法エラー](#makefileOreilly71006)  
   7.7　[矛盾のある依存関係行、重複しているコマンド行](#makefileOreilly71007)  
   7.8　[認識されないマクロ](#makefileOreilly71008)  
   7.9　[デフォルトルールが無視される場合](#makefileOreilly71009)  

* 付録A　[クイックリファレンス](#makefileOreilly9707011)  
  A.1　[コマンドライン](#makefileOreilly19971001)  
  A.2　[メイクファイルの文法](#makefileOreilly19971002)  
  　A.2.1　[依存関係行](#makefileOreilly19971101)  
  　A.2.2　[サフィックスルール](#makefileOreilly19971102)  
  　A.2.3　[コマンド行](#makefileOreilly19971103)  
  　A.2.4　[マクロ定義](#makefileOreilly19971104)  
  　A.2.5　[インクルード命令](#makefileOreilly19971105)  
  A.3　[マクロ](#makefileOreilly19971003)  
  　A.3.1　[内部マクロ](#makefileOreilly19971106)  
  　A.3.2　[マクロ修飾子](#makefileOreilly19971107)  
  　A.3.3　[マクロ文字列置換](#makefileOreilly19971108)  
  　A.3.4　[特別な意味を持つマクロ](#makefileOreilly19971109)  
  A.4　[特殊なターゲット](#makefileOreilly19971004)  

* 付録B　[make 拡張](#makefileOreilly9707012)  
  B.1　[mkとnmake](#makefileOreilly19972001)  
  B.2　[GNU make](#makefileOreilly19972002)  
  B.3　[imake](#makefileOreilly19972003)  
  B.4　[makedepend](#makefileOreilly19972004)  
  B.5　[shape](#makefileOreilly19972005)  
  B.6　[並列分散実行機能](#makefileOreilly19972006)  

* 付録C　[機能の違い](#makefileOreilly9707013)  
  C.1　[背景](#makefileOreilly19973001)  
  C.2　[相違点の一覧](#makefileOreilly19973002)  
  C.3　[機能のテスト](#makefileOreilly19973003)  
  　C.3.1　[マクロ文字列置換](#makefileOreilly19973101)  
  　C.3.2　[ファイル名、ディレクトリ名の切り出し](#makefileOreilly19973102)  
  　C.3.3　[ライブラリのためのカッコを使った指定](#makefileOreilly19973103)  
  　C.3.4　[単一サフィックスルールと`.sh`ルール](#makefileOreilly19973104)  
  　C.3.5　[デフォルトのシェル](#makefileOreilly19973105)  
  　C.3.6　[MAkEマクロとMAKEFLAGSマクロ](#makefileOreilly19973106)  
  　C.3.7　[include命令](#makefileOreilly19973107)  
  　C.3.8　[VPATH](#makefileOreilly19973108)  

</details>

* [個人メモ](#memo2999)  

---
<!-- 目次部分(リンクになるところ) -->
<a id="learninggoOreilly20221010contents"></a>
## [初めてのGo言語-目次](#learninggoOreilly9784814400041)
参考ページは、[P16](#learninggoOreillyP16)のみ。  

* [索引](#makefileOreilly39970701)  
* [個人メモ](#memo3999)  


---
<a id="learninggoOreilly20221010book"></a>
## 参考書籍(3冊目)。
書籍：初めてのGo言語  
ISBN：978-4814400041  
ASIN：なし。  
著者：Jon Bodner  
訳者：武舎 広幸  
発行：2022/9/26 発売日  
出版社：オライリージャパン  
関連先URL：<https://www.oreilly.co.jp/books/9784814400041/>  
形式：単行本  


---
## 4冊目以降
書籍：  
ISBN：  
ASIN：  
著者：  
訳者：  
発行：YYYY/MM/DD 発売日  
出版社：  
関連先URL：<URL>  
形式：単行本  

### 目次
1. [個人メモ](#memo3999)  


---
<!-- リンク先(目次部分のリンクの飛び先) -->

<a id="memo99999"></a>
## 個人メモ(総合的な優先度の高いメモ)


---
<a name="cplusplusEzoeIntroduction9784048930710"></a>
## 書籍：**江添亮のC++入門**  

<a id="cplusplusEzoeIntroductionEbook10002"></a>
### C++の実行

<a id="cplusplusEzoeIntroductionEbook12001"></a>
#### Make: ビルドシステム

<a id="cplusplusEzoeIntroductionEbook12002"></a>
<a id="cplusplusEzoeIntroductionEbook12003"></a>
<a id="cplusplusEzoeIntroductionEbook12004"></a>
##### コンパイルと実行のまとめ
##### 依存関係を解決するビルドシステム
##### 依存関係を記述するルール


<a id="cplusplusEzoeIntroductionEbook12004_1"></a>
###### 依存関係性の確認


<a id="cplusplusEzoeIntroductionEbook12005"></a>
##### コメント


<a id="cplusplusEzoeIntroductionEbook12006"></a>
##### 変数


<a id="cplusplusEzoeIntroductionEbook12007"></a>
##### 自動変数


<a id="cplusplusEzoeIntroductionEbook12012"></a>
##### PHONYターゲット


<a id="memo1999"></a>
### 個人メモ


---
<a name="makefileOreilly9784900900608"></a>
## 書籍：make 改訂版 (A nutshell handbook)  

<a id="makefileOreilly9707011"></a>
### 付録A　クイックリファレンス

<a id="makefileOreilly19971001"></a>
#### コマンドライン
様式：
`make [-f メイクファイル] [オプション] [ターゲット] [マクロ定義]`  

* マクロ定義  
  `マクロ名 = 文字列`  

* オプション  
  * `-b`  
    古いmake用に書かれたメイクファイルを受け付けるようにする。  
  * `-d`
    デバッグモードで実行する。  
    make内部のフラグやファイルの最終更新時刻などの詳細な情報を表示する。  
  * `-e`  
    メイクファイル内で行われたマクロ定義を環境変数で置き換える。  
  * [`-f`](#makefileOreillyOptionf)  
    これに続く引数をメイクファイルとして扱う。  
    ハイフン記号の場合は、標準入力として扱う。  
    連続利用が可能で、複数の`-f`の後にファイル名を続けた場合、それらのファイルは連結して扱う。  
  * `-i`  
    エラーを無視する。  
    メイクファイルに`.IGNORE:`を記述しても同じ効果がある。  
  * `-k`  
    エラー発生により、現在構築中のターゲットに関する作業を中止する。  
    他のターゲットの構築は継続する。  
  * [`-n`](#makefileOreillyOptionn)  
    コマンド実行せずに、表示だけを行う(`@`から始まる行も表示する)。  
  * `-p`  
    マクロ定義・有効なサフィックス・サフィックスルール・メイクファイルエントリを表示する。  
  * `-q`  
    ターゲットが最新であれば`0`・それ以外は`0`以外のリターン値を返す。  
  * `-r`  
    デフォルトルールを使わない。  
  * [`-s`](#makefileOreillyOptions)  
    実行コマンドを表示しない。  
    メイクファイルに`.SILENT:`を記述しても同じ効果がある。  
  * `-t`  
    構築コマンドを実行せずに、ターゲットファイルの更新時刻を最新に変更する。  


<a name="makefileOreillyOptionf"></a>
#### メイクファイル指定実行(オプション`make -f`)

本来の名前とは違う名前で実行する。
```terminal
$ make -f makeTest_echo	←☆オプション付きにより、Makefile以外のファイル名でメイクコマンド実施が可能になった。
echo "Makefileの作成勉強"
Makefileの作成勉強
$
```

<a name="makefileOreillyOptionn"></a>
#### メイク実行コマンド表示オプション`make -n`)
コマンド先頭に`@`を付けた場合、コマンド実行を抑止できる。  
今回のオプションにより、そのコマンド実行を表示するようになる。  

`@`なし実行。
```terminal
$ cat Makefile
output:
	echo "Makefileの作成勉強"
$ make
echo "Makefileの作成勉強"	←☆コマンド行も出力される。
Makefileの作成勉強
$
```

`@`あり実行。
```terminal
$ cat Makefile
output:
	@echo "Makefileの作成勉強"
$ make
Makefileの作成勉強	←☆コマンド実行結果のみが出力される。
$
```

オプションあり実行。
```terminal
$ cat Makefile
output:
	@echo "Makefileの作成勉強"
$ make -n
echo "Makefileの作成勉強"	←☆コマンド行のみが出力される。
$
```
コマンドは実行されていないということなのだろう(アットマーク記号なしコマンドかつ、nオプション付き)。  

<a name="makefileOreillyOptions"></a>
#### メイク実行コマンド抑止オプション`make -s`)

オプションなしとオプションありの実行結果。
```terminal
$ cat makeTest_echo
output:
	echo "Makefileの作成勉強"
$
$ make -f makeTest_echo	←☆echoコマンドが表示されている。
echo "Makefileの作成勉強"
Makefileの作成勉強
$ make -s -f makeTest_echo	←☆オプションを付けることで、echoコマンドが抑止されている。
Makefileの作成勉強
$
```

以下、メイクファイル内に抑止コマンド記述。
```terminal
$ cat makeTest_echo
output:
	echo "Makefileの作成勉強"

.SILENT:	←☆これが抑止コマンド(特殊ターゲット)。
$ make -f makeTest_echo
Makefileの作成勉強
$
```


<a id="makefileOreilly19971002"></a>
#### メイクファイルの文法

<a id="makefileOreilly19971003"></a>
#### マクロ

<a id="makefileOreilly19971004"></a>
#### 特殊なターゲット

<a id="makefileOreilly10007"></a>
### トラブルシューティング


<a id="makefileOreilly10006"></a>
### コマンドラインオプションと特殊なターゲット


<a id="makefileOreilly10005"></a>
### プロジェクト管理


<a id="makefileOreilly10004"></a>
### コマンド


<a id="makefileOreilly10003"></a>
### サフィックスルール

以下、例ではあるが、実際に環境を用意できなかった。
```Makefile
OBJS = test.o
LIB = /usr/prj/lib/crtn.a

program : ${OBJS} ${LIB}
	${CC} -o $@ ${OBJS} ${LIB}

.SILENT:
```

`program`：これは、**test.o**が最新であるかを確認し、最新であれば、実行しない。  
実行する場合、**test.o**を生成できそうなファイルをカレントディレクトリから探し出す。  
探し出すルールとして、サフィックスルールを用いる。  
今回で言えば、**test.o**よりも新しい**test.c**が見つかった場合、サフィックスルールとしてCコンパイラを使おうとする。  

```terminal
$ ll
total 72
-rw-r--r--  1 asakunotomohiro  staff   105  9  7 16:43 Makefile
-rw-r--r--  1 asakunotomohiro  staff   992  9  7 16:43 test.o
-rw-r--r--  1 asakunotomohiro  staff   116  9  7 16:35 test.c
-rw-r--r--  1 asakunotomohiro  staff    86  9  7 16:33 asakuno.c
$ make -f makeTest_cc
$ ll
total 96
-rwxr-xr-x  1 asakunotomohiro  staff  8464  9  7 16:44 program*
-rw-r--r--  1 asakunotomohiro  staff   105  9  7 16:43 Makefile
-rw-r--r--  1 asakunotomohiro  staff   992  9  7 16:43 test.o
-rw-r--r--  1 asakunotomohiro  staff   116  9  7 16:35 test.c
-rw-r--r--  1 asakunotomohiro  staff    86  9  7 16:33 asakuno.c
$ ./program
hello World. asakuno
$
```

以下、別のコンパイル方法？
```terminal
$ ll
total 64
-rw-r--r--@ 1 asakunotomohiro  staff  105  9  7 16:43 Makefile
-rw-r--r--  1 asakunotomohiro  staff  116  9  7 16:35 test.c
-rw-r--r--  1 asakunotomohiro  staff   86  9  7 16:33 asakuno.c
$ make -f makeTest_cc test.o
$ ll
total 72
-rw-r--r--  1 asakunotomohiro  staff  992  9  7 16:47 test.o
-rw-r--r--@ 1 asakunotomohiro  staff  105  9  7 16:43 Makefile
-rw-r--r--  1 asakunotomohiro  staff  116  9  7 16:35 test.c
-rw-r--r--  1 asakunotomohiro  staff   86  9  7 16:33 asakuno.c
$
```
プログラムファイル(`program`)が作られると思ったが、違うようだ。  


<a id="makefileOreilly31001"></a>
#### What is サフィックスルール？
以下、サフィックスルールを正確に記述した内容。
```Makefile
.SUFFIXES : .o .c .s

.c.o :
	$(CC) $(CFLAGS) -c $<

.s.o :
	$(AS) $(ASFLAGS) -o $@ $<
```
上記は、下記の書き方を正確に表現したもの。  

```Makefile
OBJS = test.o
LIB = /usr/prj/lib/crtn.a
	# 私の環境では、ファイルが無いためエラーになる。

program : ${OBJS} ${LIB}
	${CC} -o $@ ${OBJS} ${LIB}

.SILENT:
```
* 解説？  
  1. `${OBJS}`と`${LIB}`を順番にターゲット扱いする。  
     正確に言うならば、`${OBJS}`のコンポーネントである**test.o**をターゲットにする。  
     `${LIB}`も同じで、**/usr/prj/lib/crtn.a**のコンポーネントをターゲットにする(私が構築できずにコメントアウトしているが)。  
     また、依存関係の階層構造を下向きに調べるが、実際の構築作業は上向きに行う。  
  1. このルールは何？  
     なぜ書籍では、**iodat.o**ばかりに話を進める？他のは？  
     **OBJS**に登録したファイル名からでも`make test.o`が有効に使えると言うことだろうか。  
  1. makeは、*.oを作るために、サフィックスルールに従ってコマンド実行する？  
  1. programが古ければ、新たに作り出すためのccコマンドがmakeによって実行される。  

さらっと理解した感じでは、**OBJS**に登録したファイルの拡張子を含むファイルを生成できるファイルを自動で探してくれると言うことだろう。  
それがサフィックスルールのひとつであり、探し出して何をするかと言えば、`*.o`を生成できるファイルのタイムスタンプと比較し、`*.o`が古ければコンパイルし直し、新しければ何もしないと言うことだろう。  


<a id="makefileOreilly10002"></a>
### マクロ

<a id="makefileOreilly21001"></a>
#### 文法
等号を含む行はマクロ定義の行になる。  
`CC=/usr/fred/bin/cc`  

以下のように、文字列を引用符(`'`・`"`)で囲む必要は無い。  
誤：`23 = "This is The (23)rd run"`  
正：`23 = This is The (23)rd run`  
※囲むこともできるが、囲った場合その引用符も文字列の一部と見なされる。  

コメントは、`#`記号以降になる。  
※`#`以前は定義内容になる。  

1行が長い場合、短く区切り、行末に`\`記号を置くことで、次行に続くことを意味することができる。  

空白文字(` `・`	`)は実行時に取り除かれる。  
※等号の前にタブ記号は置けない。  
※しかし、等号の前にタブ記号を置いても無視される(結局どっち？)。  

<a id="makefileOreilly21002"></a>
#### あらかじめ定義されているマクロ
~~予約語のことだろう~~。  

* 定義済みマクロ  
  * `${CC}`  
    Cコンパイラとして定義されている。  
  * `${LD}`  
    リンカとして定義されている。  

```terminal
$ cat Makefile
output:
	echo "Makefileの作成勉強"
	echo ${CC}
	echo ${LD}

.SILENT:
$ make
Makefileの作成勉強
cc
ld
$
```


<a id="makefileOreilly21003"></a>
#### コマンドラインでのマクロ定義
メイクファイル実行時に、マクロ定義を付与しておくことができる。  

```terminal
$ cat Makefile
output:
	echo ${MAKETEST}

.SILENT:
$ make "MAKETEST=本日は晴天なり本日は晴天なり"
本日は晴天なり本日は晴天なり
$
```


<a id="makefileOreilly21004"></a>
#### シェル変数
上記[コマンドライン]でのマクロ定義ではなく、シェル上で事前にマクロ定義しておくこともできる(`Bourne`・`Korn`シェルに限定されている？)。  

```terminal
$ cat Makefile
output:
	echo ${SHELLTESTMAKE}

.SILENT:
$ SHELLTESTMAKE=事前にシェルにてマクロ定義をしておく。
$ make	←☆上記の事前定義を有効化していないため、空表示される。

$ export SHELLTESTMAKE	←☆上記事前定義を有効化する。
$ make -f makeTest_echo
事前にシェルにてマクロ定義をしておく。
$
```

<a id="makefileOreilly21005"></a>
#### マクロ参照の優先順位
優先順位が高い順に並べている。 　

1. make実行用コマンドライン上で、makeコマンド名よりも後で定義されたマクロ。  
1. メイクファイル内で定義されたマクロ。  
1. 環境変数。  
   これにはmakeを実行するコマンドライン上で、makeコマンド名よりも前に定義されたものも含む(`Bourne`・`Korn`シェル限定)。  
1. makeによってあらかじめ内部定義された(デフォルトの)マクロ。  

make実行時のオプション`-e`にて、優先順位を変更することができる。
1. makeによってあらかじめ内部定義された(デフォルトの)マクロ(本来優先順位最下位)。  
1. メイクファイル内で定義されたマクロ(本来優先順位2位)。  
1. 環境変数(本来優先順位3位)。  
1. make実行用コマンドライン上で、makeコマンド名よりも後で定義されたマクロ(本来優先順位1位)。  

違うような気がする・・・検証が必要だな。 　

<a id="makefileOreilly21006"></a>
#### マクロ文字列の置換
※全てのmakeコマンドで実行できるわけではない。  

事前定義：
例）`SRCS = defs.c redraw.c calc.c`  

今回の置換をメイクファイルに記述する。  
例）`ls ${SRCS:.c=.o}`  

事前ファイル状況確認
```terminal
$ ll
total 56
-rw-r--r--  1 asakunotomohiro  staff    7  9  4 17:02 test.o
-rw-r--r--  1 asakunotomohiro  staff    7  9  4 17:02 test.c
-rw-r--r--  1 asakunotomohiro  staff   25  9  4 15:40 Makefile
$
```

置換無し実行

    $ cat Makefile
    SRCS = test.c
    
    output:
    	ls *.c
    #	ls ${SRCS:.c=.o}
    
    .SILENT:
    $ make
    test.c
    $

※SRCSは、ターゲットなどから外で定義させておく必要があるようだ。  

置換あり実行
```terminal
$ cat Makefile
SRCS = test.c

output:
	ls *.c
	ls ${SRCS:.c=.o}

.SILENT:
$ make
test.c
test.o
$
```
※`ls ${SRCS:.c=.o}`を`ls ${*.c:.c=.o}`にした場合、全てのファイル名が拡張子など関係なく表示された。
事前にマクロ定義しておくのは不便だ。  

置換されない状況が発生するため、事前に動作確認などは必須になる(当然のことだが)。  

<a id="makefileOreilly21007"></a>
#### ターゲットやコンポーネントを表わす内部マクロ
[付録A](#makefileOreilly9707011)の[内部マクロ](#makefileOreilly19971106)にてまとめられている。  

<a id="makefileOreilly10001"></a>
### 簡単なメイクファイルを書く
で、結局どのようなファイルにどのような記述をしてどのような配置をしてどのように実行すれば良い？  

<a id="makefileOreilly29970701"></a>
### 序文

<a id="makefileOreilly19970701"></a>
### make 改訂版復刊にむけて


<a id="memo2999"></a>
### 個人メモ


---
<a name="learninggoOreilly9784814400041"></a>
## 書籍：**初めてのGo言語**

<a id="learninggoOreillyP16"></a>
### Go環境のセットアップ
基本は統合開発環境(IDE)を使うと思うが、IDEを常時使えるとも限らない。  
そのため、makefileを使うことも考慮に入れ、ここでやり方を説明する。  

<details><summary>手動コマンド実行</summary>

通常であれば、以下の手作業により、目的の結果は得られる。  
```terminal
$ ll
total 8
-rw-r--r--  1 asakunotomohiro  staff  199  4  3 23:40 test.go
$ cat -n test.go	←☆整形されていないファイル。
     1	package main
     2	
     3	func main(   )    {
     4	        	fmt.Println(    "Hello World."       )
     5		}
$ go fmt test.go	←☆整形の未実施。
test.go
$ cat -n test.go
     1	package main
     2	
     3	func main() {
     4		fmt.Println("Hello World.")
     5	}
$ goimports -l -w test.go	←☆インポートの整理(および整形)実施。
test.go
$ cat -n test.go
     1	package main
     2	
     3	import "fmt"
     4	
     5	func main() {
     6		fmt.Println("Hello World.")
     7	}
$ go build test.go	←☆ビルド実施。
$ ll
total 3856
-rwxr-xr-x  1 asakunotomohiro  staff  1967426  4  3 23:45 test*	←☆生成されたバイナリファイル。
-rw-r--r--  1 asakunotomohiro  staff      180  4  3 23:45 test.go
$ ./test	←☆実行。
Hello World.
$
```
わざわざ`go.fmt`・`goimports`の2種類を実施せず、後者のみでよかったが、一応リンターコマンドが複数有ることを仮定した。  
バイナリファイルの実行まで含めて4種類のコマンドを実行する必要がある。  
非常に煩わしいため、makefileを使う。  

</details>

<details><summary>作業失敗(go.mod不足が原因)</summary>

以下、作業失敗。
```terminal
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff   74  4  3 23:56 Makefile
-rw-r--r--  1 asakunotomohiro  staff  199  4  3 23:40 test.go
$ cat Makefile
.DEFAULT_GOAL := build

fmt:
	go fmt
.PHONY: fmt

lint: fmt
.PHONY: lint

$ cat -n test.go
     1	package main
     2	
     3	func main(   )    {
     4	        	fmt.Println(    "Hello World."       )
     5		}
$ make	←☆ビルド対象ファイルが存在しないと言われて怒られた。
make: *** No rule to make target `build'.  Stop.
$
```
goファイルを管理する`go.mod`を実行していないのが原因だろう。  

</details>

以下、プロジェクト(`go.mod`)作成作業。
```terminal
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff   74  4  4 00:01 Makefile
-rw-r--r--  1 asakunotomohiro  staff  199  4  3 23:40 test.go
$ go mod init maketest-Golang	←☆プロジェクト作成。
go: creating new go.mod: module maketest-Golang
go: to add module requirements and sums:
	go mod tidy
$ ll
total 24
-rw-r--r--  1 asakunotomohiro  staff   32  4  4 00:02 go.mod	←☆これが必須(Gitでは管理対象外)。
-rw-r--r--  1 asakunotomohiro  staff   74  4  4 00:01 Makefile
-rw-r--r--  1 asakunotomohiro  staff  199  4  3 23:40 test.go
$
```

以下、(妥協した)リンターコマンドをMakefileを使って実施。

    $ ll
    total 24
    -rw-r--r--  1 asakunotomohiro  staff  159  4  4 11:18 Makefile
    -rw-r--r--  1 asakunotomohiro  staff   32  4  4 00:02 go.mod
    -rw-r--r--  1 asakunotomohiro  staff  199  4  3 23:40 test.go
    $ cat -n Makefile
         1	.DEFAULT_GOAL := build
         2	
         3	fmt:
         4		go fmt
         5	.PHONY: fmt
         6	
         7	build: fmt
         8		go build
         9	.PHONY: build
    $ cat -n go.mod
         1	module maketest-Golang
         2	
         3	go 1.20
    $ cat -n test.go	←☆整形されておらず、インポート文も不足しているファイル。
         1	package main
         2	
         3	func main(   )    {
         4	        	fmt.Println(    "Hello World."       )
         5		}
    $ make
    go fmt
    test.go
    go build
    # maketest-Golang
    ./test.go:4:2: undefined: fmt	←☆インポートが不足しているため動かない。
    make: *** [build] Error 1
    $ cat -n test.go
         1	package main
         2	
         3	func main() {
         4		fmt.Println("Hello World.")
         5	}
    $ goimports -l -w test.go	←☆一番自動化したいめんどくさい部分を手動で実行。
    test.go
    $ cat -n test.go
         1	package main
         2	
         3	import "fmt"	←☆インポート文が実行された。
         4	
         5	func main() {
         6		fmt.Println("Hello World.")
         7	}
    $ make	←☆makefileが無事に実行された。
    go fmt
    go build
    $ ll
    total 3872
    -rwxr-xr-x  1 asakunotomohiro  staff  1967426  4  4 11:19 maketest-Golang*	←☆バイナリファイルが生成された。
    -rw-r--r--  1 asakunotomohiro  staff      180  4  4 11:19 test.go
    -rw-r--r--  1 asakunotomohiro  staff      159  4  4 11:18 Makefile
    -rw-r--r--  1 asakunotomohiro  staff       32  4  4 00:02 go.mod
    $ ./maketest-Golang	←☆意図した結果が出てきた。
    Hello World.
    $

[オライリーmake本](#makefileOreilly9784900900608)のサフィックス部分から勉強を再開する必要があるのだろう。  


<a id="memo3999"></a>
### 個人メモ


---
ーーー 最終行 ーーー
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
