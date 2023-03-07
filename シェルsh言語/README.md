# シェル
プログラミングの勉強をしているとはいえ、仕事で使う知識も必要になる。  
また、小さい作業は小さいプログラムで自動化したい。  
そのため、シェルにそれをまかせるようになりたい。  
そう思い、シェルの勉強に着手する。  


<a name="myGoalStudyingShell"></a>
## 目的とするシェルの勉強

シェルの種類の確認として、ターミナル上で`cat /etc/shells`を実行する。  
そうすることで、その端末に入っているシェルが一覧として出てくる。  

* シェル種類  
  * Bシェル系  
    * sh  
    * ash  
    * dash  
    * bash  
    * ksh  
    * zsh  
  * Cシェル系  
    * csh  
    * tcsh  

dashって何？  


<a name="myEnthusiasmStudyingShell"></a>
## 意気込み
特に過去にやったアルゴリズムの勉強をするつもりはない。  
しかし、基本文法の勉強は絶対だろう。  

<a name="basicKnowledgeFiveTypesOfStudyRange"></a>
<details><summary>基礎知識5種類の項目</summary>

※プログラミングに使う基礎知識を勉強する(簡単に済ませられる量に絞り込む？)。  
* 基礎知識5種類  
  * [ ] [変数](#variableContents)  
  * [ ] [配列](#arrangementContents)  
  * [ ] [条件分岐](#conditionalContents)  
  * [ ] [繰り返し](#repetitionContents)  
  * [ ] [関数](#functionContents)  

</details>

* Linuxの基礎知識  
  ※もしかしたら別のファイルに移動させるかもしれない。  
  * [ ] [リダイレクト](#redirectContents)  


<a name="checkTheStatusOfTheActualWorkingEnvironment"></a>
### 実際に作業する環境の状況確認

* 勉強環境。  
  * 勉強環境のコンパイルバージョン：  
  * プログラムファイルの拡張子：  
　　※Windowsに併せるならば拡張子は必須かな。  
  * 実行方式：  
    例）`コンパイラ方式`・`インタプリタ方式`  
  * 標準の文字コード(プログラムファイル)：  
　　例）UTF-8(今時はこれに統一されている？)。  
  * 文字コードの扱い：
　　例）UTF-8・Unicode  
  * 文字区切り(行末記号)：  
　　例）セミコロン(基本はこれ)・Pythonは改行  
　　※リターン部分での例外があれば記載する(Rust言語・Perl言語では、付けなければそれが戻り値扱いになる)。  
  * インデント：  
　　例）フリーフォーマット(基本はこれ？C言語など)・Pythonは絶対的に半角スペース4つなのかな。Go言語も重要。  
  * 標準の出力関数：  
　　例）`print`・`printf`・`say`・`Console.WriteLine`など。  
  * 標準のフォーマット関数：  
　　例）`printf`など。
　　※必須記入項目ではなく、勉強途中での記載でも可とする。  
  * 1行コメント方法：  
　　例）`//`・`"`・`REM`・`#`など。  
  * 複数行コメント方法：  
　　例）`/*〜*/`・`''' 〜 '''`など。  
  * デバッガ機能(デバッグ技法)：  
　　例）`gdb`・`perldebug`・`pdb`など。  


<a name="startProgramHelloWorld"></a>
### ハローワールドプログラム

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
  * [変数への代入方法及び変数の利用](#subVariable_assignment)  
    * [ ] 代入演算子(`=`)  
  * [変数値の出力方法](#subVariable_output)  
  * [データ型](#subVariable_dataType)  
    * [ ] 整数(`int`)  
    * [ ] 浮動小数点型(`float`)  
    * [ ] 文字型(`string`)  
    * [ ] 真偽型(`bool`)  
  * [変数値を使った計算方法](#subVariable_calculation)  
    * [ ] 算術演算子  
      * [ ] 足し算(`+`)  
      * [ ] 引き算(`-`)  
      * [ ] 掛け算(`*`)  
      * [ ] 割り算(`/`)  
      * [ ] 累乗(`**`)  
      * [ ] 割り算の商(`//`)  
      * [ ] 割り算の余り(`%`)  
  * [型変換(キャスト)方法](#subVariable_typeConversion)  
    * [ ] 明示変換  

<a name="subVariable_announcement"></a>
##### 変数
様式：

<a name="subVariable_assignment"></a>
##### 変数への代入方法及び変数の利用
様式：

<a name="subVariable_output"></a>
##### 変数値の出力方法

<a name="subVariable_dataType"></a>
##### データ型

|データ型|サイズ|備考|
|--------|------|----|
|int|||
|float|||
|string|||
|bool|||

<a name="subVariable_calculation"></a>
##### 変数値を使った計算方法

|演算子|意味|備考|
|------|----|----|
|`+`|加算||
|`-`|減算||
|`*`|乗算||
|`/`|除算||
|`**`|累乗||
|`//`|除算の商||
|`%`|剰余演算||

<a name="subVariable_typeConversion"></a>
##### 型変換(キャスト)方法
様式：

<a name="subVariable999"></a>
##### 変数での説明しない項目。

[以下、今回の言語に関係の無い項目を削除すること(対象言語に存在するが、見送るもののみ、以下残す)。]  
<details><summary>今回は勉強を見送る一覧</summary>

* [ ] 定数  
* [ ] データ型  
  * [ ] 整数(`long`など)  
  * [ ] 浮動小数点型(`double`など)  
  * [ ] 型推論  
  * [ ] 複素数型  
* [ ] リテラル  
  * [ ] 整数リテラル  
  * [ ] 浮動小数点リテラル  
  * [ ] 文字リテラル  
  * [ ] 文字列リテラル  
* [ ] キャスト  
  * [ ] 暗黙変換  
* [ ] 演算子  
  * [ ] 優先順位  

* ちょっと高度な話題  
  * [ ] ポインタ  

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
  * [ ] [配列の宣言方法](#subArrangement_announcement)  
        [ ] 要素とは。  
        [ ] 要素数とは。  
        [ ] 添え字とは。  
  * [ ] [配列への追加方法](#subArrangement_add)  
  * [ ] [二次元配列の宣言方法](#subArrangement_multidimensional)  


<a name="subArrangement_announcement"></a>
##### 配列
様式：

<a name="subArrangement_add"></a>
##### 配列への追加方法
様式：

<a name="subArrangement_multidimensional"></a>
##### 二次元配列の宣言方法
様式：

<a name="subArrangement999"></a>
##### 配列での説明しない項目。

[以下、今回の言語に関係の無い項目を削除すること(対象言語に存在するが、見送るもののみ、以下残す)。]  
<details><summary>今回は勉強を見送る一覧</summary>

* 配列の応用  
  * [ ] 3次元配列以上の宣言方法。  
  * [ ] 配列を複製する方法。  
  * [ ] 配列からスライスを作成する方法。  

* 構造体  
  * [ ] 構造体の複製  
  * [ ] 構造体からのスライス作成  
  * [ ] 共用体  
  * [ ] 列挙体  

* コレクション  
  * [ ] List?  
  * [ ] Set  
  * [ ] Map  
  * [ ] Queue  

</details>

</details>


<a name="conditionalContents"></a>
<details><summary>実際の条件分岐の勉強</summary>

<a name="practicaluseConditional"></a>
### 条件分岐

* 絶対的に勉強する一覧  
  * [ ] [単純分岐-"もし"1つ。](#subConditional_ifOnly)  
    基本構造例：if  
  * [ ] [多岐分岐-"もし"2つ以上。](#subConditional_ifelse)  
    基本構造例：if〜else if〜  
  * [ ] [論理演算子(ド・モルガンの法則)](#subConditional_deMorgans)  
    * [ ] 論理積(`AND`・`&&`)  
    * [ ] 論理和(`OR`・`||`)  
  * [ ] [比較演算子](#subConditional_comparison)  
    * [ ] 等しい(`==`)  
    * [ ] 等しくない(`!=`)  
    * [ ] より大きい(`>`)  
    * [ ] より小さい(`<`)  
    * [ ] 以上(`>=`)  
    * [ ] 以下(`<=`)  

<a name="subConditional_ifOnly"></a>
##### 条件分岐if
様式：

<a name="subConditional_ifelse"></a>
##### 条件分岐if〜else
様式：


<a name="subConditional_deMorgans"></a>
##### 論理演算子(ド・モルガンの法則)

|演算子|意味|備考|
|------|----|----|
|`&&`|論理積|別表記`AND`|
|`||`|論理和|別表記`OR`|

<a name="subConditional_comparison"></a>
##### 比較演算子

|演算子|意味|備考|
|------|----|----|
|`==`|等号||
|`!=`|不等||
|`>`|より大きい||
|`<`|より小さい||
|`>=`|以上||
|`<=`|以下||

<a name="subConditional999"></a>
##### 条件分岐での説明しない項目。

[以下、今回の言語に関係の無い項目を削除すること(対象言語に存在するが、見送るもののみ、以下残す)。]  
<details><summary>今回は勉強を見送る一覧</summary>

* 多岐分岐-条件にて複数から選ぶ。  
  基本構造例：switch  

* 関係演算子  
  * [ ] 三項演算子(`?:`)  
  * [ ] 論理演算子  
    * [ ] 排他的論理和(`XOR`・`NOT OR`・`^`)  
    * [ ] 否定(`NOT`・`!`・`~`)  
    * [ ] ビット演算子(`&`・`|`)  

* 演算子の優先順位  

* 他の話題例  
  * [ ] 変数の比較  
  * [ ] 配列の比較  

* ジャンプ  
  * [ ] goto文  

</details>

</details>


<a name="repetitionContents"></a>
<details><summary>実際の繰り返しの勉強</summary>

<a name="practicaluseRepetition"></a>
### 繰り返し

* 絶対的に勉強する一覧  
  * [ ] [指定回数条件での繰り返し](#subRepetition_specifiedTimes)  
    [ ] [基本構造例：for( 条件式 )](#subRepetition_forOnly)  
    [ ] [基本構造例：拡張for命令(`in`)](#subRepetition_foreach)  
    [ ] [`for`の入れ子。](#subRepetition_nest)  
  * [ジャンプ処理](#subRepetition_junp)  
    * [ ] break  
    * [ ] continue  
  * [ ] [真偽条件での繰り返し](#subRepetition_authenticity)  
    [ ] [基本構造例：while( 条件式 )](#subRepetition_while)  
    [ ] [無限ループ](#subRepetition_infiniteRepetition)  


<a name="subRepetition_specifiedTimes"></a>
##### 繰り返し
様式：

<a name="subRepetition_forOnly"></a>
###### 指定回数条件での繰り返し：for( 条件式 )
様式：

<a name="subRepetition_foreach"></a>
###### 指定回数条件での繰り返し：拡張for命令
様式：

<a name="subRepetition_nest"></a>
##### `for`の入れ子。

<a name="subRepetition_junp"></a>
##### ジャンプ処理

<a name="subRepetition_authenticity"></a>
<a name="subRepetition_while"></a>
##### 真偽条件での繰り返し：while( 条件式 )
様式：

<a name="subRepetition_infiniteRepetition"></a>
##### 無限ループ
様式：

<a name="subRepetition999"></a>
##### 繰り返しでの説明しない項目。

[以下、今回の言語に関係の無い項目を削除すること(対象言語に存在するが、見送るもののみ、以下残す)。]  
<details><summary>今回は勉強を見送る一覧</summary>

* [ ] 真偽条件での繰り返し  
  基本構造例：do〜while( 条件式 )  

</details>

</details>


<a name="functionContents"></a>
<details><summary>実際の関数の勉強</summary>

<a name="practicaluseFunction"></a>
### 関数

* 絶対的に勉強する一覧  
  * [ ] 使い回せるようにまとめること。  
    * [ ] [引数と戻り値の組み合わせ。](#subFunction_argument)  
      [ ] 引数無し-戻り値無し  
      [ ] 引数あり-戻り値無し  
      [ ] 引数無し-戻り値あり  
      [ ] 引数あり-戻り値あり  
    * [スコープ](#subFunction_scope)  
      [ ] グローバルスコープ変数  
      [ ] ローカルスコープ変数  

<a name="subFunction_argument"></a>
##### 関数
様式：

<a name="subFunction_scope"></a>
##### スコープ

<a name="subFunction999"></a>
##### 関数での説明しない項目。

[以下、今回の言語に関係の無い項目を削除すること(対象言語に存在するが、見送るもののみ、以下残す)。]  
<details><summary>今回は勉強を見送る一覧</summary>

そもそもPythonは、普通に必要？  
しかし、アルゴリズムの勉強には不要なのだろう。  

* 標準的な関数  
  * [ ] 可変長引数(引数を任意に追加できる)  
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
$ cat asakunotomohiro	←☆ファイルの中身。
hoge
9876
zero
1234
tomohiro
asakuno
$ sort -n < asakunotomohiro	←☆一般的な指定方法。
asakuno
hoge
tomohiro
zero
1234
9876
$ < asakunotomohiro sort -n	←☆先頭でリダイレクトを始めるが問題なく動く。
asakuno
hoge
tomohiro
zero
1234
9876
$ sort < asakunotomohiro -n	←☆引数の途中にリダイレクトを割り込ませたが問題なく動く。
asakuno
hoge
tomohiro
zero
1234
9876
$ sort < asakunotomohiro	←☆引数なしで実行(-nはすべてを数値として扱って並び替える)。
1234
9876
asakuno
hoge
tomohiro
zero
$
```

以下、エラーの動作確認。
```terminal
$ echo $SHELL
/bin/zsh
$ ls
asakunotomohiro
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
※正式な使い方：`echo asakuno 1> file`とする(単純リダイレクトの場合は1を省略する)。  

以下、実際の動作確認。
```terminal
$ ls
$ echo 'asakunotomohiro' > /asakuno	←☆権限のない/ディレクトリ直下に作成するが、エラーになる。
zsh: read-only file system: /asakuno	←☆シェルがエラーを出したため、それ以降echoコマンドも実行されずに終了した。
$ ls	←☆当たり前だが、ファイルはない。
$ ls /	←☆当たり前だが、ファイルはない。
Applications    System  Volumes     cores       etc     opt     sbin        usr
Library     Users       bin     dev     home    private     tmp     var
$ echo 'asakunotomohiro' >  asakuno	←☆出力成功。
$ ls	←☆ファイルが存在する。
asakuno
$ cat asakuno	←☆書き込まれている。
asakunotomohiro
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
$ > asakuno echo tomohiro	←☆ファイル名記載後にコマンドと記載内容を組み合わせている(慣れればイケるかも？)。
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff  9  3  6 15:50 asakuno
-rw-r--r--  1 asakunotomohiro  staff  4  3  6 15:50 abc
-rw-r--r--  1 asakunotomohiro  staff  0  3  6 15:49 redirect
$ cat asakuno
tomohiro
$
```

**注意点**：  
既存ファイルへの書き込み制限をつけている場合(`set -C`オプション)、リダイレクト方法を`>|`とすること。  


<a name="subRedirect_standardOutamendput"></a>
#### 標準出力のアペンドモードでのリダイレクト(大なり記号2つ>>)
様式：標準出力元 >> 標準出力先  
具体例）`echo 'hello redirect' >> file`  
今回は、[上記](#subRedirect_standardOutput)の1つと異なり、追記する。  
※正式な使い方：`echo asakuno 1>> file`とする。  

以下、実際の動作確認。
```terminal
$ ls
asakuno
$ cat asakuno
tomohiro
$ echo abcdef >> asakuno	←☆追記。
$ cat asakuno
tomohiro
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
※正式な使い方：`echo asakuno 2> file`とする(2を省略することはできない)。  

以下、実際の動作確認。
```terminal
$ ls
$ rm asakuno 2> tomohiro	←☆存在しないファイルを削除したため、エラーになるが、その結果はファイルに書き込まれる。
$ ls
tomohiro
$ cat tomohiro
rm: asakuno: No such file or directory
$
$ rm asakuno	←☆本来であれば、エラーは即出力される。
rm: asakuno: No such file or directory
$
```

以下、実際の動作確認。
```terminal
$ ls
tomohiro
$ cat tomohiro
hello world
$ cat asakuno tomohiro 1> asakunotomohiro 2> tomohiroasakuno	←☆標準出力と標準エラー出力を分けた。
$ ls
asakunotomohiro tomohiro    tomohiroasakuno
$ cat tomohiro
hello world
$ cat asakunotomohiro	←☆tomohiroファイルの中身が書き込まれている。
hello world
$ cat tomohiroasakuno	←☆asakunoファイルが存在しなかったため、エラー内容が出力されている。
cat: asakuno: No such file or directory
$
```

以下、エラーを握りつぶしたい場合。
```terminal
$ ls
tomohiro
$ cat tomohiro
hello world
$ cat asakuno tomohiro 1> asakunotomohiro 2> /dev/null	←☆エラー出力をブラックホールに投げる。
$ ls
asakunotomohiro tomohiro
$ cat asakunotomohiro
hello world
$ cat tomohiro
hello world
$
```

以下、ファイル記述子を用いずに出力抑止する場合。
```terminal
$ ls
tomohiro
$ cat asakuno 2>&-	←☆標準エラー出力を使わないため、エラーが出力されない。
$ ls
tomohiro
$ cat asakuno	←☆本来存在しないファイルを指定した場合、エラーが出力される。
cat: asakuno: No such file or directory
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
tomohiro
$ echo 'hello' 1>&2 > file	←☆標準出力をエラー扱いしてファイルに書き出したつもり。
hello
$ ls
file        tomohiro
$ cat file	←☆echoコマンド結果が書き出されている。
hello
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
tomohiro
$ cat tomohiro
hello world
$ exec 3< tomohiro	←☆ファイル内容を3番のファイル記述子に待避。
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
tomohiro
$ cat << 'EOF' > file
heredoc> 本日は晴天なり
heredoc> $today $is $harebare.	←☆EOFをシングルクォートで囲っているため、変数展開は行われない。
heredoc> EOF
$
$ ls
file        tomohiro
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
quote> 本当は$strongと'"$supeak"'したいように思う。	←☆変数展開する場合は、シングルクォートで閉じ、ダブルクォーテーションで変数を囲んだ後に、シングルクォートから始める。
quote> ここまで。
quote> ーーーー。' >| fil	←☆末尾でファイル出力を指示している。
$ ls
file        tomohiro
$ cat file
本日は晴天なり。
アイアム ストリング。
本当は$strongとしたいように思う。
ここまで。
ーーーー。
$
```

</details>



<a name="subRedirect_fileDescriptor"></a>
#### ファイル記述子

* メモ  
  ※プログラムの実行中は常に開いた状態  
  * 0:標準入力(stdin)  
  * 1:標準出力(stdout)  
  * 2:標準エラー出力(stderr)  
  * 3以降:決まりはないため、自由に使える。


<a name="appliedknowledge"></a>
## 応用知識
基礎知識5種類だけでは不足する知識を補う。  

* 応用部分  
  * 何を勉強したか記載する。  


<a name="gitflow"></a>
## ※Gitのマージルール
study2programmingに取り込むときのマージは、3方向マージ(`--no-ff`)を使う。  

* [ ] ~~"study2programming"にマージする時のルール~~。  
  * [ ] ~~誤字脱字程度のコミットはスカッシュしたい~~。  
  * [ ] ~~マージ後"study2programming"をPushする~~。  
    ※~~masterにマージすることはない~~。  
  * [ ] ~~マージごとにタグ付けをする(そしてPush実施)~~。  

* ~~例外としてmasterに取り込む場合は、チェリーピッキングでピンポイントに必要最小限のコミットのみを取り込む(しつこいが、masterに取り込むことはしたくない)~~。  
  ~~言いたいことは、履歴を複数にしたくないと言うこと~~。  


以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
