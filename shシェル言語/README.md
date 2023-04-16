# シェル
プログラミングの勉強をしているとはいえ、仕事で使う知識も必要になる。  
また、小さい作業は小さいプログラムで自動化したい。  
そのため、シェルにそれをまかせるようになりたい。  
そう思い、シェルの勉強に着手する。  

<a name="myGoalStudyingShell"></a>
## 目的とするシェルの勉強
基本はbashを勉強する(できることならば、shで動くようになっているのが汎用に望ましい)。  
特異な場合は、zshも調べる。  

あの天下の[Microsoft](https://www.msn.com)が[YouTube](https://www.youtube.com/watch?v=nrfwcbYJZfc&list=PLlrxD0HtieHh9ZhrnEbZKhzk0cetzuX7l)に[Bash勉強動画](https://learn.microsoft.com/en-us/shows/bash-for-beginners/)を投稿している。  
[Bash for Beginners](https://www.youtube.com/playlist?list=PLlrxD0HtieHh9ZhrnEbZKhzk0cetzuX7l)  

また、[Github](https://github.com/microsoft)にも[bash-for-beginners](https://github.com/microsoft/bash-for-beginners)というシェル勉強リポジトリを作成している。  


シェルの種類の確認として、ターミナル上で`cat /etc/shells`を実行する。  
そうすることで、その端末に入っているシェルが一覧として出てくる。  

* シェル種類  
  * Bシェル系  
    * sh  
    * ash  
    * dash  
    * bash  
    * ksh  
    * [zsh](https://www.zsh.org)  
  * Cシェル系  
    * csh  
    * tcsh  

dashって何？  
[github](https://github.com)に、[zsh](https://github.com/zsh-users)があるのは、公式か？  
その[リポジトリ](https://github.com/zsh-users/zsh)がzshに特化しているが、これからシェル環境を構築できる？  


<a name="myEnthusiasmStudyingShell"></a>
## 意気込み
特に過去にやったアルゴリズムの勉強をするつもりはない。  
しかし、基本文法の勉強は絶対だろう。  

<a name="basicKnowledgeFiveTypesOfStudyRange"></a>
<details><summary>基礎知識5種類の項目</summary>

※プログラミングに使う基礎知識を勉強する(簡単に済ませられる量に絞り込む？)。  
* 基礎知識5種類  
  * [x] [変数](#variableContents)  
  * [x] [配列](#arrangementContents)  
  * [x] [条件分岐](#conditionalContents)  
  * [x] [繰り返し](#repetitionContents)  
  * [x] [関数](#functionContents)  

</details>

* Linuxの基礎知識  
  ※もしかしたら別のファイルに移動させるかもしれない。  
  * [x] [リダイレクト](#redirectContents)  

<a name="checkTheStatusOfTheActualWorkingEnvironment"></a>
### 実際に作業する環境の状況確認

<details><summary>環境確認。</summary>

* 勉強環境。  
  * 勉強環境のBASHバージョン：  
    `echo $BASH_VERSION`：5.1.0(1)-release  
    `bash --version`：GNU bash, version 3.2.57(1)-release (arm64-apple-darwin21)  
    ※結局どちらが優先されるのか分からない。  
  * プログラムファイルの拡張子：sh  
  * 実行方式：インタプリタ方式  
  * 標準の文字コード(プログラムファイル)：UTF-8  
  * 文字コードの扱い：UTF-8  
  * 文字区切り(行末記号)：改行  
  * インデント：フリーフォーマット  
  * 標準の出力関数：echo  
  * 標準のフォーマット関数：printf  
    C言語よりも拡張性がある(`%d 10進数値`・`%x 16進数値`・`%f 実数`・`%e 指数表現での実数`・`%s 文字列`・`%c 1文字`・`%8d 8文字文のスペースを確保し、10進数値を右詰め`・`%-8d 8文字分のスペースを確保し、10進数値を左詰`・`%+d 正数の場合+符号をつけて10進数`・`%04x 4桁未満は先頭に0詰めの16進数値`・`\0nmn 3桁の8進数で文字指定`・`\xmn 2桁の16進数で文字指定`)。  
  * 1行コメント方法：`#`  
    行頭・スペースもしくはタブ記号直後に使う必要がある。  
    そのため、文字列の中身埋め込む場合、それ以降もコメントとは見なされない(例`echo hello#world`記号やworldも出力される)。  
    それは、`$#`なども直前に記号があるため、コメントとは見なされない。  
  * 複数行コメント方法：なし  
  * デバッガ機能(デバッグ技法)：オプション指定。  
    * `-v`  
      ステップごとの評価詳細について表示する。  
    * `-x`  
      コマンド実行時に、そのコマンドを表示する。  
    * その他  
      テスト用ツールとして、ShellSpecなるものがあるようだ。  
      もしくは、[VSCode](https://code.visualstudio.com)の"[Bash Debug](https://marketplace.visualstudio.com/items?itemName=rogalmic.bash-debug)"拡張機能を使う。  

</details>

シェルの場所確認。  
`which bash`：**/bin/bash**(bashシェルからの実行結果)  
もしくは、**/usr/local/bin/bash**にある(zshシェルからの実行結果)。  

<a name="startProgramHelloWorld"></a>
### ハローワールドプログラム
シェルは、ワンライナープログラミング言語で有名だが、一応プログラムらしく作成した。  

以下、作業記録。
```terminal
$ ll
total 64
-rwxr-xr-x  1 asakunotomohiro  staff    134  3  7 18:44 helloWorld.sh*	←☆権限の与え方に不安がある。
-rw-r--r--  1 asakunotomohiro  staff  28395  3  7 18:17 README.md
drwxr-xr-x  7 asakunotomohiro  staff    224  3  7 14:47 基礎知識用の勉強/
$ ./helloWorld.sh
Hello World.
$ echo $?	←☆実行結果の確認(大事)。
0
$
```

以下、プログラム内容。

    #!/usr/bin/env bash
    
    echo "Hello World."
    
    exit 0	←☆終了ステータス(0が真で、それ以外が偽)。

ファイルの1行目に、`#!/usr/bin/env bash`を記載しているのは、[シェバング](https://www.wdic.org/w/TECH/shebang)といわれる実行場所を明記している。  
そして、本来であれば、`#!/bin/bash`などのように絶対Path記載が望ましいとされている。  
しかし、汎用性を高めるために、インストール固有をなくしている。  
また、OSの種類により、シェバングの引数は1つが絶対である(複数つけた場合1つに詰められる。Solarisは最初の1つのみ認識するそうだ)。


<a name="practicaluseVariable"></a>
### 変数
<a name="variableContents"></a>
<details><summary>実際の変数の勉強</summary>

<a name="practicaluseVariable"></a>
### 変数
値の格納方法について。  
※複雑な説明はしない。  

* 絶対的に勉強する一覧  
  * [変数の宣言方法](#subVariable_announcement)  
    * [x] 環境変数  
  * [変数への代入方法及び変数の利用](#subVariable_assignment)  
    * [x] 代入演算子(`=`)  
  * [変数値の出力方法](#subVariable_output)  
  * [データ型](#subVariable_dataType)  
    * [x] 整数(`int`)  
    * 以下、なし。  
      浮動小数点型(`float`)  
      文字型(`string`)  
      真偽型(`bool`)  
  * [変数値を使った計算方法](#subVariable_calculation)  
    * [x] 算術演算子  
      * [x] 足し算(`+`)  
      * [x] 引き算(`-`)  
      * [x] 掛け算(`*`)  
      * [x] 割り算(`/`)  
      * [x] 累乗(`**`)  
      * [x] 割り算の商(`//`)  
      * [x] 割り算の余り(`%`)  
  * [型変換(キャスト)方法](#subVariable_typeConversion)  
    以下、なし。  
    * 明示変換  


<a name="subVariable_announcement"></a>
##### 変数
変数名には英数字とアンダースコアが使える(ただし、1文字目は英字であること)。  
イコール記号前後にスペースなどを入れてはいけない。  

値はシングルクォートで囲むのが吉(記号などをシェルに解釈させないため)。  


<a name="subVariable_assignment"></a>
##### 変数への代入方法及び変数の利用
BASH用様式：変数名=$(コマンド)  
BASH用様式：変数名='値'  


<a name="subVariable_assignment_readonly"></a>
###### 読み取り専用(定数)。  
様式：readonly 変数名

以下、実際の動作確認。
```terminal
$ echo $variable20230308

$ variable20230308='today：'$(date)	←☆変数宣言。
$ readonly variable20230308	←☆読み取り専用宣言。
$ variable20230308='change'	←☆中身を書き換えようとするがエラーになる。
bash: variable20230308: 読み取り専用の変数です
$ unset variable20230308	←☆変数を削除しようとするがエラーになる。
bash: unset: variable20230308: 消去できません: variable は読み取り専用です
$ echo $variable20230308	←☆負の遺産。
today：2023年 3月 8日 水曜日 13時49分58秒 JST
$
```
消せないため、一度設定した以上、見なかったことにするしかない。  
シェルスクリプト内で宣言した場合、シェルを抜け出れば無関係になる。  
サブシェル内で宣言した場合もサブシェルを抜け出たときには無関係になっている。  

以下、汎用性のない同時宣言。
```terminal
$ echo $variable20230308

$ readonly variable20230308='today：'$(date)	←☆変数宣言と同時に読み取り専用宣言実施。
$ variable20230308='change'
bash: variable20230308: 読み取り専用の変数です
$ unset variable20230308
bash: unset: variable20230308: 消去できません: variable は読み取り専用です
$ echo $variable20230308
today：2023年 3月 8日 水曜日 13時54分32秒 JST
$
```
また、読み取り専用にできるのはユーザ定義のシェル変数のみになる。  
位置パラメータや特殊パラメータは読み取り専用にできない。  


<a name="subVariable_output"></a>
##### 変数値の出力方法
シェルで変数を使う場合、出力に限定する必要はないだろう。  

以下、通常の変数設定。
```terminal
$ echo $variable20230308	←☆宣言していない変数内容は空になる。

$ printenv variable20230308	←☆同上。
$ variable20230308='today：'$(date)	←☆変数宣言(文字列に当日年月日コマンドの組み合わせ)。
$ echo $variable20230308	←☆変数内容出力。
today：2023年 3月 8日 水曜日 13時28分31秒 JST
$ printenv variable20230308	←☆環境変数内容を出力するが、設定していないため、空になる。
$
$ export variable20230308	←☆環境変数の設定。
$ echo $variable20230308
today：2023年 3月 8日 水曜日 13時28分31秒 JST
$ printenv variable20230308	←☆環境変数として表示された。
today：2023年 3月 8日 水曜日 13時28分31秒 JST
$ unset variable20230308	←☆変数破棄。
$ echo $variable20230308	←☆何も表示されない。

$ printenv variable20230308	←☆何も表示されない。
$
```
変数などはシェルスクリプト内で利用すること。  

※通常の環境変数は、大文字で設定する(ユーザ設定変数と区別するため)。  
```terminal
$ printenv HOME	←☆あらかじめ設定されている環境変数。
/Users/asakunotomohiro
$
```

以下、環境変数のみ無効化する場合、
```terminal
$ echo $variable20230308

$ printenv variable20230308
$ variable20230308='today：'$(date)
$ export variable20230308	←☆環境変数設定。
$ echo $variable20230308
today：2023年 3月 8日 水曜日 13時37分34秒 JST
$ printenv variable20230308	←☆表示される。
today：2023年 3月 8日 水曜日 13時37分34秒 JST
$ export -n variable20230308	←☆環境変数のみ破棄。
$ echo $variable20230308	←☆変数としては活きている。
today：2023年 3月 8日 水曜日 13時37分34秒 JST
$ printenv variable20230308	←☆環境変数として何も表示されない。
$
```

以下、変数宣言と同時に環境変数を設定する。
```terminal
$ echo $variable20230308

$ printenv variable20230308
$ export variable20230308='today：'$(date)
$ echo $variable20230308
today：2023年 3月 8日 水曜日 13時40分04秒 JST
$ printenv variable20230308
today：2023年 3月 8日 水曜日 13時40分04秒 JST
$
```
※ただし、汎用性がなくなるため、分けて記述した方が吉。  


<a name="subVariable_dataType"></a>
##### データ型
ない。


<a name="subVariable_calculation"></a>
##### 変数値を使った計算方法
様式：`((算術式))`  
この場合に限り、イコール記号前後にスペースが挟まった場合も問題なく動く。  

|演算子|意味|備考|
|------|----|----|
|`+`|加算||
|`-`|減算||
|`*`|乗算||
|`/`|除算|使わないのが吉？|
|`**`|累乗||
|`//`|除算の商|ないようだ。|
|`%`|剰余演算||

以下、算術式。
```terminal
$ echo $ans

$ ((ans = 1+2)) # 加算	←☆正しい。
$ echo $ans
3
$
$ ((ans = 5-1)) # 減算	←☆正しい。
$ echo $ans
4
$
$ ((ans = 9*8)) # 乗算	←☆正しい。
$ echo $ans
72
$
$ ((ans = 7/3)) # 除算	←☆間違っている。
$ echo $ans
2
$
$ ((ans = 2**3)) # 累乗	←☆正しい。
$ echo $ans
8
$
$ ((ans = 70//30)) # 除算の商
bash: ((: ans = 70//30: 構文エラー: オペランドが予期されます (エラーのあるトークンは "/30")
$
$ ((ans = 7%3)) # 剰余
$ echo $ans
1
$
```
これらの計算方式は今回たまたまできた可能性がある。  
汎用性を持たせる場合は、`expr`コマンドを使うのが吉。  

以下、上記とは別の算術式展開。
```terminal
$ left=1
$ right=2
$ ans=$((left+right))
$ echo $ans
3
$
$ left=5
$ right=1
$ ans=$((left-right))
$ echo $ans
4
$
$ ans=$((9 * 8))
$ echo $ans
72
$
$ ans=$(( 7 / 3 ))	←☆どのようにしようが、正しく得られない。
$ echo $ans
2
$
$ left=2
$ ans=$(( left ** 3 ))
$ echo $ans
8
$
$ right=3
$ ans=$(( 7 % right ))
$ echo $ans
1
$
```
結果は、上記と同じ。  
また、このやり方も汎用性が高いとは言いがたい。  

どのような理由があろうとも割り算は使わない方がいい。
```terminal
$ echo '7/3' | bc	←☆bcコマンドすら正しい結果を返してくれない。
2
$ perl -el "print 7/3"	←☆一行野郎の癖して順番大事かよ。
$ perl -le "print 7/3"
2.33333333333333
$
$ perl -E "say 7/3"	←☆Perlのワンライナーで計算させた。
2.33333333333333
$
```
もしくは素直に電卓で答えを得よう。  


<a name="subVariable_typeConversion"></a>
##### 型変換(キャスト)方法
なし。


<a name="subVariable999"></a>
##### 変数での説明しない項目。

TODO: いずれ変数展開を説明する。  

<details><summary>今回は勉強を見送る一覧</summary>

* [x] 定数  
* [ ] データ型  
  以下、なし。  
  * 整数(`long`など)  
  * 浮動小数点型(`double`など)  
  * 型推論  
  * 複素数型  
* [ ] リテラル  
  以下、なし。  
  * 整数リテラル  
  * 浮動小数点リテラル  
  * 文字リテラル  
  * 文字列リテラル  
* [ ] キャスト  
  以下、なし。  
  * 暗黙変換  
* [ ] 演算子  
  * [ ] 優先順位  

* 関数を変数に代入  
* 関数を引数に使う  

</details>

</details>


<a name="arrangementContents"></a>
<details><summary>実際の配列の勉強</summary>

<a name="practicaluseArrangement"></a>
### 配列
変数を連ならせる格納方法。  
今回のPythonではリストを配列と呼ぶ。  
※配列とリストを分けている場合はリストの勉強を後回しにし、配列がない状態でリストがある場合はリストを勉強する。  

* 絶対的に勉強する一覧  
  * [x] [配列の宣言方法](#subArrangement\_announcement)  
        [x] 要素とは。  
        [x] 要素数とは。  
        [x] 添え字とは。  
  * [x] [配列への追加方法](#subArrangement\_add)  
  * [x] [二次元配列の宣言方法](#subArrangement\_multidimensional)  


<a name="subArrangement_announcement"></a>
##### 配列
様式：通常変数の末尾に数字を付与し、それを操作することで配列と見なす。  
※bash以外の利用を考慮した場合の汎用性の高い煩雑な書き方。  

以下、宣言(利用)方法。
```bash
array4=one1
array6=two2
fuffix=6
eval echo \"\$array$fuffix\"	# two2	←☆evalコマンドの解釈について以下で説明する。
fuffix=4
echo "$array4"	# one1
eval array$fuffix=\''coffee'\'	# 配列への代入。
echo "${array4}"	# coffee
```
※汎用性を高くしたため、記述は面倒になっている。  

`eval`コマンドを経由するため、それ用のエスケープ作業も用意する必要がある。  
ここでは、`eval echo \"\$array$fuffix\"`を使って説明する。  
**eval**用に外側のエスケープを取り除く必要がある。  
**echo**に渡るときには、`echo "$array6"`という状態になっている。  
その変数内容を出力した結果**two2**が出力された。  


<a name="subArrangement_add"></a>
##### 配列への追加方法
eval利用での追加方法は上記通り。  

以下、bash固有の配列利用。
```bash
fuffix=1
array[fuffix]='配列'	# 代入。
echo "出力：${array[fuffix]}"	# 配列	←☆添え字に$記号は不要。
array=('一括 代入' '***' '|||' hello world)
echo "0番目：${array[0]}"	# 一括 代入
echo "一括出力：${array[@]}"	# 一括 代入 *** ||| hello world	←☆記号も扱える(クォーテーションで囲む必要あるが)。
echo "3番目：${array[3]}"	# hello
fuffix=3
array[fuffix]='配 列-内\容?書|き0換9え<。>'
echo "3番目：${array[3]}"	# 配 列-内\容?書|き0換9え<。>	←☆記号も問題なく代入できる。
```


<a name="subArrangement_multidimensional"></a>
##### 二次元配列の宣言方法
ない。  


<a name="subArrangement999"></a>
##### 配列での説明しない項目。

特にないが・・・。  

TODO: [一括取り扱い](#subFunction_specialArgument_dollar_atmark)は特殊パラメータのようだ。  
そのときにもう一度ここに戻って見直す。  

</details>


<a name="conditionalContents"></a>
<details><summary>実際の条件分岐の勉強</summary>

<a name="practicaluseConditional"></a>
### 条件分岐

* 絶対的に勉強する一覧  
  * [x] [単純分岐-"もし"1つ。](#subConditional\_ifOnly)  
    基本構造例：if  
  * [x] 多岐分岐  
    基本構造例：[if〜else if〜](#subConditional\_ifelse)  
    代替構造例：[case(他言語switch)](#subConditional\_switchOnly)  
    代替構造例：[bash固有select](#subConditional\_selectOnly)  
  * [x] [論理演算子(ド・モルガンの法則)](#subConditional\_deMorgans)  
    * [x] 論理積(`AND`・`&&`)  
    * [x] 論理和(`OR`・`||`)  
  * [x] [比較演算子](#subConditional\_comparison)  
    * [x] 等しい(`==`)  
    * [x] 等しくない(`!=`)  
    * [x] より大きい(`>`)  
    * [x] より小さい(`<`)  
    * [x] 以上(`>=`)  
    * [x] 以下(`<=`)  

<a name="subConditional_ifOnly"></a>
##### 条件分岐if
様式：`if [ リスト ]; then 〜〜〜 fi`  
各引数(リスト)は、半角スペースで区切る必要がある。  

以下、プログラム。
```bash
hoge='本日は晴天なり。'
if [ "$hoge" == '本日は晴天なり。' ]
then
	echo "$hoge"	# 本日は晴天なり。
fi
```
ここで使っている`[]`は、**test**コマンドのシンタックスシュガーでしかなく、条件判断は他のコマンドも存在する。  


<a name="subConditional_ifelse"></a>
##### 条件分岐if〜else
様式：`if [ リスト ]; then リスト; elif リスト; then リスト; else リスト; fi`  
混乱するだけだが・・・。  
もっと他に書き方があったよね・・・。  

以下、プログラム。
```bash
hoge='その他'
if test "$boo" = 'boo'; then
	echo "$boo"
elif test "$hoge" = 'その他'; then
	echo "$hoge"	# その他
else
	echo '論外'
fi
```
**then**をifなどの後ろに続ける場合は、その直前に **;** 記号が必須になる。  
また、[if](#subConditional_ifOnly)のときはイコール記号を2つ使っているが、それはbash特有であり、他シェルでは動かない場合がある。  
汎用性を考えるならばイコール記号1つだけにしたほうがいい(C言語の文法に似せるために2つ表記を許容したようだ)。  
そして、イコール記号は文字列比較に使う。  
数値比較の場合は **-eq** を使う(Perlとは[逆](../Perl言語/README.md#subConditional3))。  

以下、条件式の評価[[]]
```bash
bar='バー'
if [[ "$bar" == 'バー' ]]
then
	echo "$bar"	# バー
fi
```
bash特有の比較方法のひとつ。  
testコマンドでは、2種類の条件が両方とも真の場合、`-a`を使った。  
片方だけ真の場合に真になる表記は、`-o`を使った。  
`[[]]`の場合は、使えず、`-a`は`&&`を使い、`-o`は`||`を使う必要がある。  


<a name="subConditional_switchOnly"></a>
##### 多岐分岐case
switch文のはずだが、名前は**case**という。  
様式：`case 文字列 in パターン) リスト;; esac`  

以下、プログラム。
```bash
hoge='one day i will study shell.'
case "$hoge" in
	hoge|*w?l[a-z]*)
		echo "$hoge"
		;;	# one day i will study shell.
	*)
		echo 'その他'
		;;
esac
```
パターン部分をクォーテーションでくくるのは問題ないが、ワイルドカードは無効化される。  
例）`"hoge"|"*w?l[a-z]*")`は、記号そのものを比較対象にするため、今回の文字列では検索にかからない。  

以下、カレントディレクトリ配下のファイルを表示し、選んだファイル属性を表示する(q入力でプログラム終了)。
```bash
select file in *
do
	if [ "$REPLY" = 'q' ]; then
		echo '終了。'
		exit 0
	fi
	stat "$file"
done
```
`$REPLY`は、大文字なので、予約語(?)なのだろう。  


<a name="subConditional_selectOnly"></a>
##### 一意選択メニューselect
様式：`select 変数名 in 文字列; do リスト; done`  
GUIで言うプルダウンメニューやラジオボタンのCUI版なのだろう。  
※bash特有機能のようだ。  

以下、プログラム。
```bash
select cmd in hoge boo bar
do
	case $cmd in
		hoge)
			echo 'hogeを選択。'
			;;
		boo)
			echo 'hogeを選択。'
			;;
		bar)
			echo 'barを選択。'
			;;
		*)
			echo 'その他'
			;;
		esac
done
```

以下、実行結果。
```terminal
$ bash simple_select.sh
1) hoge
2) boo
3) bar
#? 2
hogeを選択。
#? 3
barを選択。
#? 1
hogeを選択。
#? 4
その他
#? ^D	←☆Ctrl+Dで終了。
$
```


<a name="subConditional_deMorgans"></a>
##### 論理演算子(ド・モルガンの法則)

|演算子|意味|備考|
|------|----|----|
|`&&`|論理積|(bash固有の)`[[]]`の場合に限り有効。testコマンドでは`-a`を使う。|
|`||`|論理和|(bash固有の)`[[]]`の場合に限り有効。testコマンドでは`-o`を使う。|


<a name="subConditional_comparison"></a>
##### 比較演算子

|演算子|意味|備考|
|------|----|----|
|`=`|等号|文字列比較に使う。|
|`==`|等号|文字列比較に使うが、汎用性を考えるならば、イコール記号1つのみ使う。|
|`!=`|不等|文字列が異なれば、真。|
|`>`|より大きい|左辺値の文字列が辞書順で右辺値の文字列よりも後ろにあれば真。|
|`<`|より小さい|左辺値の文字列が辞書順で右辺値の文字列よりも前にあれば真。|
||||
|`-eq`|数値が左右等しい場合、真。||
|`-ne`|数値が左右違う場合、真。||
|`-lt`|左辺値の数値が右辺値の数値より小さい場合、真。|**<**ってこと？|
|`-le`|左辺値の数値が右辺値の数値より小さいもしくは等しい場合、真。|**<=**ってこと？|
|`-gt`|左辺値の数値が右辺値の数値より大きい場合、真。|**>**ってこと？|
|`-ge`|左辺値の数値が右辺値の数値より大きいもしくは等しい場合、真。|**>=**ってこと？|

※正確にはtestコマンドでの比較演算子を表している。  
そのため、ファイルに対する存在有無・容量有無・権限有無なども比較できる。  
また、`>`や`<`もしくは`()`を使う場合、エスケープが必要になる(例：`if [ "$hoge" \> 'string' ];`)。  


<a name="subConditional999"></a>
##### 条件分岐での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 関係演算子  
  * [ ] 論理演算子  
    * [ ] 排他的論理和(`XOR`・`NOT OR`・`^`)  
    * [ ] 否定(`NOT`・`!`・`~`)  
    * [ ] ビット演算子(`&`・`|`)  

* 演算子の優先順位  

* 他の話題例  
  selectの代替。  

</details>

</details>


<a name="repetitionContents"></a>
<details><summary>実際の繰り返しの勉強</summary>

<a name="practicaluseRepetition"></a>
### 繰り返し

* 絶対的に勉強する一覧  
  * [x] [指定回数条件での繰り返し](#subRepetition\_specifiedTimes)  
    [x] [基本構造例：for( 条件式 )](#subRepetition\_forOnly)  
    [x] [基本構造例：拡張for命令(`in`)](#subRepetition\_foreach)  
    [x] [`for`の入れ子。](#subRepetition\_nest)  
  * [ジャンプ処理](#subRepetition_junp)  
    * [x] continue  
    * [x] break  
  * [x] [真偽条件での繰り返し](#subRepetition\_authenticity)  
    [x] [基本構造例：while( 条件式 )](#subRepetition\_while)  
    [x] [無限ループ](#subRepetition\_infiniteRepetition)  


<a name="subRepetition_specifiedTimes"></a>
##### 繰り返し
様式：`for 変数名 in 値1 値2 ~~~; do リスト; done`  

以下、プログラム(他のプログラム言語ではあり得ない使い方だろう)。
```bash
ans=1
for file in *	←☆カレントディレクトリ内のファイルを取り出す。
do
	echo "${ans}つ目：${file}"	←☆取り出したファイル名を出力。
	ans=`expr "$ans" + 1`
	# 以下、出力結果。
	#	1つ目：README.md
	#	2つ目：helloWorld.sh
	#	3つ目：基礎知識用の勉強
done
```


以下、任意の値を渡す。
```bash
for value in 0 1 2 3 4 5
do
	echo "$value"
	# 以下、出力結果。
	#	0
	#	1
	#	2
	#	3
	#	4
	#	5
done
```


<a name="subRepetition_forOnly"></a>
###### 指定回数条件での繰り返し：for( 条件式 )
様式：`for (( 算術式1; 算術式2; 算術式3 )) do リスト; done`  
様式：`for (( 算術式1; 算術式2; 算術式3 )) { リスト; }`  
二重括弧は、BASH特有になるため、今回のfor文はBash専用だと思うべし(他の環境で動く場合もあるだろうが、汎用性はないと考えるべき)。  

以下、プログラム。
```bash
sum=0
for (( ii = 1; ii <= 100; ii++ )) {
	(( sum += ii ))
}
echo "合計値：${sum}"	# 5050
```

汎用性のある指定回数繰り返しプログラムにする場合は、[while](#subRepetition\_while)を使うべし。  


<a name="subRepetition_foreach"></a>
###### 指定回数条件での繰り返し：拡張for命令
ないようだ。  
配列内容を1つづつ取り出してくれると思っていたが、1つ目のみ取り出すだけで、2個目以降は取り出さずにfor文が終了してしまった。  

以下、プログラム。
```bash
ans=1
hoge=(hoge bar '\\\' シェルの勉強 study '???')
for value in "$hoge"
do
	echo "${ans}つ目：${value}"
	ans=`expr $ans + 1`	# "$ans"記述が吉？
	# 以下、出力結果。
	#	1つ目：hoge
	#	2つ目：	取り出されずにプログラム終了。
done
```


<a name="subRepetition_nest"></a>
##### `for`の入れ子。

以下、プログラム。
```bash
for ii in 1 2 3 4 5 6 7 8 9
do
	for jj in 1 2 3 4 5 6 7 8 9
	do
		ans=`expr "${ii}" \* "${jj}"`
		printf '%3d' "${ans}"
	done
	echo	# 改行
done
	# 以下、出力結果。
	#	  1  2  3  4  5  6  7  8  9
	#	  2  4  6  8 10 12 14 16 18
	#	  3  6  9 12 15 18 21 24 27
	#	  4  8 12 16 20 24 28 32 36
	#	  5 10 15 20 25 30 35 40 45
	#	  6 12 18 24 30 36 42 48 54
	#	  7 14 21 28 35 42 49 56 63
	#	  8 16 24 32 40 48 56 64 72
	#	  9 18 27 36 45 54 63 72 81
```
今や懐かしい九九表だ。  


<a name="subRepetition_junp"></a>
##### ジャンプ処理
繰り返しの制御として、以下を使う。  

* [continue](#subRepetition_junp_continue)[ [数値]](#)  
  繰り返し処理の先頭に戻り、条件式を評価する。  
  使える繰り返し：`for`・`while`  
* [break](#subRepetition_junp_break)[ [数値]](#subRepetition_junp_numbreak)  
  繰り返し処理を抜け出る(引数に数字を与えることにより、指定入れ子から抜け出ることができる)。  
  使える繰り返し：`for`・`while`  

<a name="subRepetition_junp_continue"></a>
以下、**continue**プログラム。
```bash
for ii in 1 2 3 4 5 6 7 8 9
do
	for jj in 1 2 3 4 5 6 7 8 9	←☆ここに戻る。
	do
		if [ "${jj}" -eq 5 ]
		then
			continue	# 5だった場合、先頭に戻る。
		fi
		printf '%3d' `expr "$ii" \* "$jj"`
	done
	echo	# 改行
done
	# 以下、出力結果。
	#	  1  2  3  4  6  7  8  9	←☆5の列がない。
	#	  2  4  6  8 12 14 16 18
	#	  3  6  9 12 18 21 24 27
	#	  4  8 12 16 24 28 32 36
	#	  5 10 15 20 30 35 40 45
	#	  6 12 18 24 36 42 48 54
	#	  7 14 21 28 42 49 56 63
	#	  8 16 24 32 48 56 64 72
	#	  9 18 27 36 54 63 72 81
```

<a name="subRepetition_junp_numcontinue"></a>
以下、引数に数字指定の**continue**プログラム。
```bash
for ii in 1 2 3 4 5 6 7 8 9	←☆ここに戻る。
do
	for jj in 1 2 3 4 5 6 7 8 9
	do
		if [ "${jj}" -eq 5 ]
		then
			continue 2	# 5だった場合、先頭に戻るため、無茶苦茶(改行すら実行されない)。
		fi
		printf '%3d' `expr "$ii" \* "$jj"`

	done
	echo	# 改行
done
	# 以下、出力結果。
	#	  1  2  3  4  2  4  6  8  3  6  9 12  4  8 12 16  5 10 15 20  6 12 18 24  7 14 21 28  8 16 24 32  9 18 27 36
```

<a name="subRepetition_junp_break"></a>
以下、**break**プログラム。
```bash
for ii in 1 2 3 4 5 6 7 8 9
do
	for jj in 1 2 3 4 5 6 7 8 9	←☆ここを抜ける。
	do
		printf '%3d' `expr "$ii" \* "$jj"`
		if [ ${jj} -eq 5 ]
		then
			break	←☆5で終了する。
		fi
	done
	echo	# 改行
done
	## 以下、出力結果。
	#	  1  2  3  4  5	←☆5で終わっている。
	#	  2  4  6  8 10
	#	  3  6  9 12 15
	#	  4  8 12 16 20
	#	  5 10 15 20 25
	#	  6 12 18 24 30
	#	  7 14 21 28 35
	#	  8 16 24 32 40
	#	  9 18 27 36 45
```

<a name="subRepetition_junp_numbreak"></a>
以下、引数に数字指定の**break**プログラム。
```bash
for ii in 1 2 3 4 5 6 7 8 9	←☆ここを抜ける。
do
	for jj in 1 2 3 4 5 6 7 8 9
	do
		printf '%3d' `expr "$ii" \* "$jj"`
		if [ ${ii} -eq 5 ]
		then
			break 2	←☆二重入れ子になっているため、2を引数に渡している(そして、一気に抜け出る)。
		fi
	done
	echo	# 改行
done
	## 以下、出力結果。
	#	  1  2  3  4  5  6  7  8  9
	#	  2  4  6  8 10 12 14 16 18
	#	  3  6  9 12 15 18 21 24 27
	#	  4  8 12 16 20 24 28 32 36
	#	  5
```


<a name="subRepetition_authenticity"></a>
<a name="subRepetition_while"></a>
##### 真偽条件での繰り返し：while( 条件式 )
様式：`while リスト; do リスト; done`  
様式：`until リスト; do リスト; done`  

以下、条件付きの繰り返し処理。
```bash
sum=0
ii=0
while [ "$ii" -le 10 ]
do
	sum=`expr "$sum" + "$ii"`
	ii=`expr "$ii" + 1`
done
echo "$sum"	# 55
```

以下、第2弾。
```bash
sum=0
ii=0
until [ "$ii" -gt 10 ]	←☆untilにしたことで、条件式が上記と逆になる。
do
	sum=`expr "$sum" + "$ii"`
	ii=`expr "$ii" + 1`
done
echo "$sum"	# 55
```


<a name="subRepetition_infiniteRepetition"></a>
##### 無限ループ
様式：`for (( ;; ))`※汎用性がない(BASH専用)。  
※for文で汎用性のある無限ループは存在しないようだ。  

以下、for文での無限ループ。
```bash
index=0
array=(シェルの勉強)
for (( ;; ))
do
	echo "${array[0]}"	# シェルの勉強	←☆この文言が無限に続く。
done
```

以下、while文での無限ループ。
```bash
index=1
hoge1="本日は晴天なり。"
while :
do
	eval echo \"\$hoge$index\"	# 本日は晴天なり。	←☆この文言が無限に続く。
done
```


<a name="subRepetition999"></a>
##### 繰り返しでの説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 真偽条件での繰り返し  
  ~~基本構造例：do〜while( 条件式 )~~(存在しないようだ。)  

</details>

</details>


<a name="functionContents"></a>
<details><summary>実際の関数の勉強</summary>

<a name="practicaluseFunction"></a>
### 関数

* 絶対的に勉強する一覧  
  * [x] 使い回せるようにまとめること。  
    * [x] [引数と戻り値の組み合わせ。](#subFunction\_argument)  
      [x] 引数無し-戻り値無し  
          戻り値は、通常実行では**0**が返る。  
      [x] [引数あり-戻り値無し](#subFunction\_argument\_noarg\_noret)  
      [x] [引数無し-戻り値あり](#subFunction\_argument\_nonarg\_retdo)  
      [x] 引数あり-戻り値あり  
    * [特殊引数](#subFunction_specialArgument)  
    * [スコープ](#subFunction_scope)  
      [x] グローバルスコープ変数  
      [x] ローカルスコープ変数  

<a name="subFunction_argument"></a>
##### 関数
様式：変数などは関数から抜け出た場合も引き継ぐ。  
```bash
関数名() {
	処理;
}
関数名	←☆関数呼び出し。
```

様式：変数などは関数から抜け出た場合は破棄される。  
```bash
関数名() (
	処理;
)
関数名	←☆関数呼び出し。
```

* 4種類の関数。  
  * [グループコマンド(グローバル変数)](#subFunction_argument_groupfunc)  
  * [関数(グローバル変数)](#subFunction_argument_globalfunc)  
  * [サブシェルプログラム(ローカル変数)](#subFunction_argument_subshell)  
  * [関数(ローカル変数)](#subFunction_argument_localfunc)  

* 関数の挙動確認。  
  * [引数あり-戻り値なしの関数](#subFunction_argument_noarg_noret)  
  * [引数無し-戻り値ありの関数](#subFunction_argument_nonarg_retdo)  

<a name="subFunction_argument_groupfunc"></a>
以下、グループコマンドプログラム。
```bash
{
	groupfunc='グループコマンド'
	echo "グループシェル($groupfunc)。"	# グループシェル(グループコマンド)。
}

echo "グループシェルを抜けた($groupfunc)。"	# グループシェルを抜けた(グループコマンド)。
```
グループコマンドの場合は、サブシェルと異なり、内部で宣言や操作した影響が外部に及ぶ。  
エイリアスのような扱いをしたい場合に以下のグローバル変数扱いの関数プログラムを用いる(変数の影響が欲しい場合)。  

<a name="subFunction_argument_globalfunc"></a>
以下、関数プログラム(グローバル変数)。
```bash
hoge()
{
	bar='シェル関数'
	echo "${bar}内からの出力。"	# シェル関数内からの出力。	←☆変数を括弧で囲まなければ文字化けする。
}	←☆この場合の戻り値は、0になる。
hoge	←☆大小文字区別あり。
echo "main関数からの出力($bar)。"	# main関数からの出力(シェル関数)。	←☆関数内の変数が有効になったまま。
```
関数内の宣言などは引き継ぐようだ(ただし、位置パラメータなどの`set`・`shift`コマンドは影響しない)。  
独自コマンドの作成として関数化するようだ(外部から呼び出す予定がなければグループコマンドを使う)。  

<a name="subFunction_argument_subshell"></a>
以下、サブシェルプログラム(上記とは括弧の種類が異なる)。
```bash
(
	subfunc='サブシェル'
	echo "サブシェル内出力($subfunc)。"	# サブシェル内出力(サブシェル)。
)

echo "サブシェルを抜けた($subfunc)。"	# サブシェルを抜けた()。
```
サブシェルの場合は、抜け出た場合、内部での処理がすべて破棄される(引き継がれない)。  
無影響操作：`export`・`read`・`readonly`・`set`・`shift`・`unset`  
無影響コマンド：`cd`・`umask`  
挙動変化コマンド：`exec`・`exit`  
エイリアスのような扱いをしたい場合に以下のローカル変数扱いの関数プログラムを用いる(変数の影響が欲しくない場合)。  

<a name="subFunction_argument_localfunc"></a>
以下、関数プログラム(ローカル変数)。
```bash
hoge()
(
	bar='シェル関数'
	echo "${bar}内からの出力。"	# シェル関数内からの出力。	←☆変数を括弧で囲まなければ文字化けする。
)	←☆この場合の戻り値は、0になる。
hoge	←☆大小文字区別あり。
echo "main関数からの出力($bar)。"	# main関数からの出力()。	←☆関数内の変数は存在していない扱い。
```
独自コマンドの作成として関数化するようだ(外部から呼び出す予定がなければサブシェルを使う)。  


<a name="subFunction_argument_noarg_noret"></a>
以下、引数ありの戻り値なし関数プログラム。
```bash
hoge()
(
	sub='引数ありの戻り値なし関数プログラム'
	ten=`(shift 9; echo "$1")`	←☆サブシェルで引数をずらす必要がある($9までのみ参照できる)。
	echo "${sub}：($1)($9)($ten)。"	# (a)(i)(j)。
)
hoge a b c d e f g h i j k l m n o p q r s t u v w x y z
```

<a name="subFunction_argument_nonarg_retdo"></a>
以下、引数なしの戻り値あり関数プログラム。
```bash
hoge()
(
	sub='サブシェル'
	echo "hoge関数の${sub}変数"
	return 8	# 戻り値として扱う値。
)
hoge	# hoge関数のサブシェル変数
echo "$?"	# 8
```


<a name="subFunction_scope"></a>
##### スコープ
上記通り。  


<a name="subFunction_specialArgument"></a>
##### 特殊引数

* 目次。  
  * [引数すべてをそのまま引き継ぐ(`"$@"`)](#subFunction_specialArgument_dollar_atmark)  
  * [複数引数を1つに連結(`"$*"`)](#subFunction_specialArgument_dollar_asterisk)  
  * [引数の個数を得る(`$#`)](#subFunction_specialArgument_dollar_wellsign)  
  * 終了ステータスの確認(`$?`)。  
  * バックグラウンド実行のプロセスID取得(`$!`)。  
  * シェル自身のプロセスID取得(`$$`)。  
  * 現在のオプションフラグ取得(`$-`)。  
  * 直前コマンドの引数取得(`$_`)。  

<a name="subFunction_specialArgument_dollar_atmark"></a>
以下、引数すべてを右から左に引き継ぐ(読み取り専用)。
```bash
hoge()
(
	echo "$@"	# a b c d e f g h i j k l m n o p q r s t u v w x y z	←☆それぞれ独立した引数として表示されている。
)
hoge a b c d e f g h i j k l m n o p q r s t u v w x y z
```
※ダブルクォーテーションは必須。  
※シェルの種類により、引数が存在しない場合にこの特殊変数を使った場合エラーになる。  
それを回避するには、**`${1+"$@"}`** もしくは、 **`${@+"$@"}`** とすること。  

TODO: 配列で使うため、時間を見つけて調査再開すること。  

<a name="subFunction_specialArgument_dollar_asterisk"></a>
以下、引数すべてを1つに連結する。
```bash
hoge()
(
	echo "$*"	# a b c d e f g h i j k l m n o p q r s t u v w x y z	←☆1つの文字列に連結された状態で表示されている。
)
hoge a b c d e f g h i j k l m n o p q r s t u v w x y z
```
※ダブルクォーテーションは必須。  
※引数の受け渡しには[`"$@"`](#subFunction_specialArgument_dollar_atmark)を使う(要は、`"$*"`の使い道はない)。  

<a name="subFunction_specialArgument_dollar_wellsign"></a>
以下、引数の個数を得る。
```bash
hoge()
(
	echo $#	# 26
	shift	←☆引数をずらす。
	echo $#	# 25	←☆当たり前だが、1つ減る。
)
hoge a b c d e f g h i j k l m n o p q r s t u v w x y z
```
引数を渡さない場合、個数は0になる。  


<a name="subFunction999"></a>
##### 関数での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 標準的な関数  
  * 可変長引数(引数を任意に追加できる)  
    シェルの場合は、可変長が前提。  
  * [ ] 再帰関数(自分自身を呼び出す)  
  * [ ] 高階関数(関数を変数に代入・関数を戻り値とする)  
    別名：無名関数・ラムダ式・(匿名関数は誤訳)  
* オブジェクト指向  
  * [ ] クラス  
  * [ ] フィールド  
  * [ ] メソッド  
  * [ ] コンストラクタ  
* オブジェクト指向  
  * [ ] カプセル化  
  * [ ] 継承  
  * [ ] ポリモーフィズム  
* オブジェクト指向  
  * [ ] 例外処理  
  * [ ] 列挙型  
  * [ ] 入れ子クラス  
  * [ ] ジェネリクス  

</details>

</details>


<a name="redirectContents"></a>
### リダイレクト
通常は、キーボードからの入力であり、ディスプレイへの出力が標準入出力になる。  
その入力方法をファイルからに変更することもできれば、コマンド結果を入力値にすることもできる。  
逆に、出力先をファイルに変更することもできれば、標準エラーのみをディスプレイ出力に抑える(振り分ける)こともできる([ファイル記述子](#subRedirect_fileDescriptor))。  


<a name="practicaluseRedirect"></a>
<details><summary>実際のリダイレクトの勉強</summary>

* 小さい目次  
  * [標準入力のリダイレクト(小なり記号<)](#subRedirect_standardInput)
  * [標準出力のリダイレクト(大なり記号>)](#subRedirect_standardOutput)
  * [標準出力のアペンドモードでのリダイレクト(大なり記号2つ>>)](#subRedirect_standardOutamendput)
  * [標準エラー出力のリダイレクト(2と大なり記号>)](#subRedirect_standardOuterrput)
  * [ファイル記述子の扱いとして右側にアンパサンドを配置(>&・<&)](#subRedirect_standardfileDescriptor)
  * [ファイル記述子の扱いとして左側にアンパサンドを配置(&>)](#subRedirect_standardLeftDescriptor)
  * [読み書き両用オープン(小なり記号大なり記号<>)](#subRedirect_standardInOutput)
  * [ヒアドキュメント(小なり記号2つ<<)](#subRedirect_heredocument)
  * [ヒアストリング(小なり記号3つ<<<)](#subRedirect_hearstring)


<a name="subRedirect_standardInput"></a>
#### 標準入力のリダイレクト(小なり記号<)
様式：標準入力先 < 標準入力元  
具体例）`cat < file`  
この例では、fileをシェル自身が開き、中身をcatコマンドに渡す。  
※そのため、catコマンド側では、ファイルを開かないためファイル名を知るすべはなく、ファイルが存在しない場合もエラーはシェルが担当するため、エラーの時はcatコマンドが一切実行されないことになる。  
※正式な使い方：`cat 0< file`とする(通常は0を省略して書く)。  

別例）`cat file`  
この場合は、catがファイルを開き、中身を出力することになるため、ファイル名を知ることができ、ファイルが存在しない場合もcatコマンドがエラーを出すことになる。  

以下、実際の動作確認。
```terminal
$ cat testFile	←☆ファイルの中身。
hoge
9876
zero
abcde
1234
ABCDE
$ sort -n < testFile	←☆一般的な指定方法。
ABCDE
abcde
hoge
zero
1234
9876
$ < testFile sort -n	←☆先頭でリダイレクトを始めるが問題なく動く。
ABCDE
abcde
hoge
zero
1234
9876
$ sort < testFile -n	←☆引数の途中にリダイレクトを割り込ませたが問題なく動く。
ABCDE
abcde
hoge
zero
1234
9876
$ sort < testFile	←☆引数なしで実行(-nはすべてを数値として扱って並び替える)。
1234
9876
ABCDE
abcde
hoge
zero
$
```

以下、エラーの動作確認。
```terminal
$ echo $SHELL
/bin/zsh
$ ls
bar
$ cat < hoge	←☆存在しないファイルをリダイレクトで渡す。
zsh: no such file or directory: hoge	←☆シェルがエラーを出しているのが分かる。
$ cat hoge	←☆存在しないファイルをコマンドに渡す。
cat: hoge: No such file or directory	←☆コマンドがエラーを出しているのが分かる。
$
```


<a name="subRedirect_standardOutput"></a>
#### 標準出力のリダイレクト(大なり記号>)
様式：標準出力元 > 標準出力先  
具体例）`echo 'hello redirect' > file`  
この例では、echoコマンドで出力した結果をシェルがファイルを開いた後で書き込む。  
ファイルが存在しない場合は新規に作成され、存在する場合はゼロの状態から書き込まれる(新規ファイルで上書きされると思っておくこと)。  
リダイレクトは、コマンドに対して実施するため、構文・サブシェルなどの複合コマンドに対しても有効に働く。  
※そのため、echoコマンド側ではファイルを開かないためファイル名を知るすべはなく、ファイルが存在しない場合もエラーはシェルが担当するため、エラーの時はechoコマンドが一切実行されないことになる。  
※正式な使い方：`echo hoge 1> file`とする(単純リダイレクトの場合は1を省略する)。  

以下、実際の動作確認。
```terminal
$ ls
$ echo 'bar' > /hoge	←☆権限のない/ディレクトリ直下に作成するが、エラーになる。
zsh: read-only file system: /hoge	←☆シェルがエラーを出したため、それ以降echoコマンドも実行されずに終了した。
$ ls	←☆当たり前だが、ファイルはない。
$ ls /	←☆当たり前だが、ファイルはない。
Applications    System  Volumes     cores       etc     opt     sbin        usr
Library     Users       bin     dev     home    private     tmp     var
$ echo 'bar' >  hoge	←☆出力成功。
$ ls	←☆ファイルが存在する。
hoge
$ cat hoge	←☆書き込まれている。
bar
$
```

以下、別書式の実行方法(こんな記載は混乱するだけ)。
```terminal
$ ls
$ > redirect	←☆標準入力から出力する。
^C	←☆Ctrl+Cで終了。
$ ls
redirect
$ cat redirect	←☆上記ですぐに終了したため、何も書き込まれていない。
$
$ echo > abc DEF	←☆リダイレクト後にファイル名を記載し、その後で書き込み内容を記載している。
$ ls
abc     redirect
$ cat abc
DEF
$
$ > hoge echo boo	←☆ファイル名記載後にコマンドと記載内容を組み合わせている(慣れればイケるかも？)。
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff  9  3  6 15:50 hoge
-rw-r--r--  1 asakunotomohiro  staff  4  3  6 15:50 abc
-rw-r--r--  1 asakunotomohiro  staff  0  3  6 15:49 redirect
$ cat hoge
boo
$
```

**注意点**：  
既存ファイルへの書き込み制限をつけている場合(`set -C`オプション)、リダイレクト方法を`>|`とすること。  


<a name="subRedirect_standardOutamendput"></a>
#### 標準出力のアペンドモードでのリダイレクト(大なり記号2つ>>)
様式：標準出力元 >> 標準出力先  
具体例）`echo 'hello redirect' >> file`  
今回は、[上記](#subRedirect_standardOutput)の1つと異なり、追記する。  
※正式な使い方：`echo hoge 1>> file`とする。  

以下、実際の動作確認。
```terminal
$ ls
hoge
$ cat hoge
boo
$ echo abcdef >> hoge	←☆追記。
$ cat hoge
boo
abcdef	←☆末尾に追加されている。
$
```


<a name="subRedirect_standardOuterrput"></a>
#### 標準エラー出力のリダイレクト(2と大なり記号>)
様式：標準出力元 2> 標準エラー出力先  
具体例）`echo 'hello redirect' 2> file`  
この例では、echoコマンドで出力した結果がエラーの場合に、標準エラー出力先に書き込みを行う。  
ファイルが存在しない場合は新規に作成され、存在する場合はゼロの状態から書き込まれる(新規ファイルで上書きされると思っておくこと)。  
また、`2>>`とした場合は、追記する。  
※そのため、echoコマンド側ではファイルを開かないためファイル名を知るすべはなく、ファイルが存在しない場合もエラーはシェルが担当するため、エラーの時はechoコマンドが一切実行されないことになる。  
※正式な使い方：`echo hoge 2> file`とする(2を省略することはできない)。  

以下、実際の動作確認。
```terminal
$ ls
$ rm hoge 2> boo	←☆存在しないファイルを削除したため、エラーになるが、その結果はファイルに書き込まれる。
$ ls
boo
$ cat boo
rm: hoge: No such file or directory
$
$ rm hoge	←☆本来であれば、エラーは即出力される。
rm: hoge: No such file or directory
$
```

以下、実際の動作確認。
```terminal
$ ls
hoge
$ cat hoge
hello world
$ cat hoge today 1> oneday 2> nofile	←☆標準出力と標準エラー出力を分けた。
$ ls
hoge    nofile  oneday
$ cat hoge
hello world
$ cat oneday	←☆hogeファイルの中身が書き込まれている。
hello world
$ cat nofile
cat: today: No such file or directory	←☆todayファイルが存在しなかったため、エラー内容が出力されている。
$
```

以下、エラーを握りつぶしたい場合。
```terminal
$ ls
hoge
$ cat hoge
hello world
$ cat hoge today 1> oneday 2> /dev/null	←☆エラー出力をブラックホールに投げる。
$ ls
hoge    oneday
$ cat oneday
hello world
$ cat hoge
hello world
$
```

以下、ファイル記述子を用いずに出力抑止する場合。
```terminal
$ ls
hoge
$ cat bar 2>&-	←☆標準エラー出力を使わないため、エラーが出力されない。
$ ls
hoge
$ cat bar	←☆本来存在しないファイルを指定した場合、エラーが出力される。
cat: bar: No such file or directory
$
```
入力もファイル記述子をクローズできる(`<&-`)。  

**注意点**：  
既存ファイルへの書き込み制限をつけている場合(`set -C`オプション)、リダイレクト方法を`2>|`とすること。  


<a name="subRedirect_standardfileDescriptor"></a>
#### ファイル記述子の扱いとして右側にアンパサンドを配置(>&・<&)
様式：左辺のファイル記述子 >& 右辺のファイル記述子  
具体例）`echo 'hello' 1>&2 file`  
この例では、echoコマンドで出力した結果がエラーの場合に、標準エラー出力先に書き込みを行う。  
ファイルが存在しない場合は新規に作成され、存在する場合はゼロの状態から書き込まれる(新規ファイルで上書きされると思っておくこと)。  

以下、実際の動作確認。
```terminal
$ ls
hoge
$ cat hoge
hello world
$ echo 'today' 1>&2 > file	←☆標準出力をエラー扱いしてファイルに書き出したつもり。
today
$ ls
file    hoge
$ cat file	←☆echoコマンド結果が書き出されている。
today
$
```
しかし、本当に標準エラー扱いとして出力されているのかどうかの判断ができない。  
ただ、`echo hello 1>&2`は、標準出力を標準エラー出力扱いしていることが確定している。  


<a name="subRedirect_standardfileInDescriptor"></a>
##### 様式：左辺のファイル記述子 <& 右辺のファイル記述子  
これは、出力を待避させた内容を取り出すときに使う・・・ようだ？  
あらかじめ待避させるために使うとか？  

以下、実際の動作確認。
```terminal
$ ls
hoge
$ cat hoge
hello world
$ exec 3< hoge	←☆ファイル内容を3番のファイル記述子に待避。
$ cat 0<&3	←☆それを取り出す。
hello world
$
```
例として示しただけで、実際にはどのように使うのか全く想像ができない。  


<a name="subRedirect_standardLeftDescriptor"></a>
#### ファイル記述子の扱いとして左側にアンパサンドを配置(&>)
※標準で使えない可能性があるため、[右側](#subRedirect_standardfileDescriptor)にアンパサンドを配置する形式を使うのがいい(bashのみ使える？)。  

様式：左辺のファイル記述子 &> 右辺のファイル記述子  
この挙動は、標準出力と標準エラー出力を同時にリダイレクトする。  
右辺のファイル名が数字だけの場合、ファイル記述子と勘違いされる可能性があることを考えれば、今回の使い方の方がいいかも？  
NG例）`>& 123`  
123というファイル名がファイル記述子と勘違いされる。  

入力の扱いはないようだ。  


<a name="subRedirect_standardInOutput"></a>
#### 読み書き両用オープン(小なり記号大なり記号<>)
様式：コマンド <> ファイル名  
読み込みだけでなく、書き込みだけでなく、両方を同時に実行できる方式。  


<a name="subRedirect_heredocument"></a>
#### ヒアドキュメント(小なり記号2つ<<)
様式：コマンド << ヒアドキュメント終了文字  
＿＿＿ヒアドキュメント本文。  
＿＿＿終了文字。  

具体例）これらはほかのプログラミング言語を参照した方がいい。  
Perlで行っていると思ったが、[Ruby](../Ruby言語/README.md)のみ説明している(本当か？)。  

※正式な使い方：`コマンド 0<< ヒアドキュメント終了文字〜〜〜`とする(通常は0を省略して書く)。  
また、`<<-`とした場合、ヒアドキュメント本文の行頭にタブ文字をつけても無視されるようになる。  

以下、実際の動作確認。
```terminal
$ ls
hoge
$ cat << 'EOF' > file
heredoc> 本日は晴天なり
heredoc> $today $is $harebare.	←☆EOFをシングルクォートで囲っているため、変数展開は行われない。
heredoc> EOF
$
$ ls
file        hoge
$ cat file
本日は晴天なり
$today $is $harebare.
$
```


<a name="subRedirect_hearstring"></a>
#### ヒアストリング(小なり記号3つ<<<)
様式：コマンド << ヒアドキュメント終了文字  
＿＿＿ヒアドキュメント本文。  
＿＿＿終了文字。  

具体例）`cat <<< 'hello'`

※正式な使い方：`コマンド 0<<< ヒアストリング終了文字〜〜〜`とする(通常は0を省略して書く)。  

以下、実際の動作確認。
```terminal
$ cat <<< '本日は晴天なり。
quote> アイアム ストリング。
quote> 本当は$strongと'"$speak"'したいように思う。	←☆変数展開する場合は、シングルクォートで閉じ、ダブルクォーテーションで変数を囲んだ後に、シングルクォートから始める。
quote> ここまで。
quote> ーーーー。' >| fil	←☆末尾でファイル出力を指示している。
$ ls
file        hoge
$ cat file
本日は晴天なり。
アイアム ストリング。
本当は$strongとしたいように思う。
ここまで。
ーーーー。
$
```

<a name="subRedirect_fileDescriptor"></a>
#### ファイル記述子

* メモ  
  ※プログラムの実行中は常に開いた状態  
  * 0:標準入力(stdin)  
  * 1:標準出力(stdout)  
  * 2:標準エラー出力(stderr)  
  * 3以降:決まりはないため、自由に使える。

</details>


<a name="appliedknowledge"></a>
## 応用知識
基礎知識5種類だけでは不足する知識を補う。  

* 応用部分  
  * 何を勉強したか記載する。  


<a name="gitflow"></a>
## ※Gitのマージルール
study2programmingに取り込むときのマージは、3方向マージ(`--no-ff`)を使う。  


以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
