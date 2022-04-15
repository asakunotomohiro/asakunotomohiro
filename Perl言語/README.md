# Perl言語
ここは、プログラミング言語のPerl言語を勉強するブランチになる。  


<a name="algorithmHowToUseTheBranch"></a>
## ブランチの利用方法
ここのブランチは、Python書籍からアルゴリズムをPerlに置き換えて勉強するのに使う。  
また、具体的なアルゴリズムの種類は、下記書籍の目次チャプターに限定する。  
書籍名：Pythonで学ぶアルゴリズムの教科書  
※チャプターごとにブランチを分けていく。  


<a name="algorithmHowToStudy"></a>
## 勉強方法
勉強するプログラミング言語の一つとしている。  
「[初めてのPerl](https://www.oreilly.co.jp/books/)」は、[第5版](https://www.oreilly.co.jp/books/9784873114279/)を紙の本で持ち、[第6版](https://www.oreilly.co.jp/books/9784873115672/)をPDF版で持っている。  
そして、今回の勉強のためだけに[第7版](https://www.oreilly.co.jp/books/9784873118246/)を(紙媒体で)購入した。  
以下のサイトも利用する。  
[perldoc.jp：公式ドキュメント・モジュールドキュメントサイト](https://perldoc.jp)  

ちなみに、  
第6版のP5に記載している脚注5で、
> 「怠惰」(lazy)と言う言葉で、Larryを侮辱しているわけではありません。（以降略  

という説明が完全にLarry(Perlの開発者)を侮辱しているというのがアメリカンで面白い。  
そして、第7版では、驚くべきことに、侮辱していないことへの説明をしながら本当は侮辱していた第6版の注釈から今回本文に昇格されているという・・・。  
さすがアメリカン書籍だ。  


<a name="algorithmDevelopmentEnvironment"></a>
## 開発環境
開発には、`MacVim`を使う。  
大きな規模にしてまで勉強を継続する予定はないかな。  
Perlを極めるには、毎日最低でも20分間はPerlの勉強を続けなければいけないとのことだが、それは無理。  
Perlerになるつもりはない。  

<a name="algorithmCheckTheStatusOfTheActualWorkingEnvironment"></a>
<details><summary>実際に作業する環境の状況確認</summary>

* 勉強環境。  
  * 勉強環境のコンパイルバージョン：perl 5, version 34, subversion 0 (v5.34.0)  
```terminal
$ perl --version

This is perl 5, version 34, subversion 0 (v5.34.0) built for darwin-2level

Copyright 1987-2021, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at http://www.perl.org/, the Perl Home Page.

$
```

  * プログラムファイルの拡張子：`*.pl`  
　　※Prologのプログラムファイル拡張子と同じ。  
　　※本来であれば、Perlプログラムの拡張子は付けない。しかし、Windows向けに開発環境を用意する場合は拡張子を付けることになるため、関数ライブラリ(`*.pl`)と同じ拡張子が使われ出した(区別するために、プログラム用拡張子を`*.plx`にする案もあるようだが・・・定着せず)。  
　　※他にも`*.cgi`を使えるそうだ。  
　　※[`*.pm`](#practicaluseFunctionLibuse)は、Perlプログラムとは異なる(モジュール用プログラム**Perl Module**の略)。  
  * 実行方式：インタプリタ方式  
    実行手順：**コンパイル**⇒**中間コード生成**⇒**インタプリタ実行**  
  * 標準の文字コード(プログラムファイル)：UTF-8  
　　※プラグマ(`use utf8;`)宣言が必要。  
  * 文字コードの扱い：
　　例）UTF-8・Unicode  
  * 文字区切り(行末記号)：セミコロン`;`  
    文を区切るために必要なだけであって、文を終わらせるために付けるのではない。  
    そのため、次に続く文がない場合は、セミコロン不要で実行できる(それでも付けろよ)。  
  * インデント：フリーフォーマット  
  * 標準の出力関数：`print`・`printf`・`say`  
    整形関数：[`sprintf`](https://perldoc.jp/func/sprintf)  
  * 標準のフォーマット関数：  
　　例）[`printf`](#practicaluseFileoperation)など。  
  * 単数行コメント方法：`#`  
  * 複数行コメント方法：
    [大きなブロックで囲む方法](https://perldoc.jp/docs/perl/5.10.0/perlfaq7.pod#How32can32I32comment32out32a32large32block32of32perl32code63)⇒
    PODマーカーで囲むこと。  
  * デバッガ機能(デバッグ技法)：  

</details>


<a name="algorithmTextbookLearnedinPythonBook"></a>
## 「[Pythonで学ぶアルゴリズムの教科書](https://book.impress.co.jp/books/1120101024)」
本の概要。  
> エンジニアの基礎体力を身につける  

<a name="basicKnowledgeFiveTypesOfStudyRange"></a>
<details><summary>基礎知識5種類の項目</summary>

※プログラミングに使う基礎知識を統一する(簡単に済ませられる量に絞り込む)。  
* 基礎知識5種類  
  * [x] [変数](#variable変数)  
  * [x] [配列](#arrangement配列)  
    ここでのPythoでは、`リスト(list)`を配列と呼んでいる。  
    ここでのPerlでは、リストはリストであり、配列は配列である。  
  * [x] [条件分岐](#Conditional条件分岐)  
  * [x] [繰り返し](#repetition繰り返し)  
  * [x] [関数](#function関数)  

</details>

<a name="algorithmTextbookLearnedinPythonContents"></a>
* [アルゴリズム勉強目次](#algorithmTextbookLearnedinPython)  
  * [x] [Chapter 1 プログラミングの基礎知識](#basicKnowledgeFiveTypesOfStudyRange)  
    現時点で完了している(上記の基礎知識5種類として)。  
  * [x] [Chapter 2 プログラミングの力を養う](#algorithmTextbookLearnedinPythonChapter2)  
  * [x] [Chapter 3 データ構造を学ぶ](#algorithmTextbookLearnedinPythonChapter3)  
  * [ ] [Chapter 4 サーチ](#algorithmTextbookLearnedinPythonChapter4)  
  * [ ] [Chapter 5 ソート](#algorithmTextbookLearnedinPythonChapter5)  
  * [ ] [Chapter 6 ハッシュ](#algorithmTextbookLearnedinPythonChapter6)  
  * [ ] [Chapter 7 さまざまなアルゴリズムを学ぶ](#algorithmTextbookLearnedinPythonChapter7)  
  * [ ] [Chapter 8 アルゴリズムを見える化する](#algorithmTextbookLearnedinPythonChapter8)  
  * Appendix 1 Pythonのインストール方法
  * Appendix 2 テキストエディタと統合開発環境
  * Appendix 3 Pythonの記述ルール


<a name="breakingAwayFromBasicKnowledge"></a>
<details><summary>応用知識の項目</summary>

<a name="expandTheScopeOfBasicKnowledge"></a>
### 基礎知識5種類の勉強範囲を広げる
基礎知識5種類の勉強は、アルゴリズムの勉強用に特化していたが、この部分は、通常開発ができる範囲に手を広げる。  

* 基礎知識5種類の範囲を広げる  
  * [ ] [変数](#practicaluseVariable変数)  
  * [ ] [配列](#practicaluseArrangement配列)  
    [x] 配列の任意の場所へ追加・削除。  
    [x] 配列のコピー  
    [x] 要素数確認  
    [x] 添え字での最大数確認  
    [x] 空確認  
    [ ] リスト演算子([`grep`](#practicalusegrep)・[`map`](#practicalusemap))  
    [x] [構造体](#practicaluseArrangementArrayStructure)  
  * [ ] [条件分岐](#practicaluseConditional条件分岐)  
    * [x] [三項演算子](#practicaluseConditionalternary)(`?:`)  
      Perlでは、[条件演算子](https://perldoc.jp/docs/perl/perlop.pod#Conditional32Operator)のこと。  
    * [x] [if修飾子](#practicaluseConditionalifmodifier)  
  * [ ] [繰り返し](#practicaluseRepetition繰り返し)  
  * [ ] [関数](#practicaluseFunction関数)  
    [x] [ライブラリ作成(`require`)](#practicaluseFunctionLibrequire)  
    [x] [モジュール作成(`use`)](#practicaluseFunctionLibuse)  
    **todo**あり。  
  * [x] [モジュール利用](#practicalusecpan)  
    インストールなど。  


<a name="rangeOtherThanBasicKnowledge"></a>
### 基礎知識5種類の勉強以外の項目
基礎知識5種類に納められない範囲の勉強に手を広げる。  

* [応用知識](#appliedknowledge)  
  * [ ] [ポインタ・リファレンス](#practicalusePointer)  
    * [x] リファレンス  
      [x] 変数  
      [x] 配列  
      [x] ハッシュ  
      [x] 関数(サブルーチン)  
      [ ] OSの環境変数  
      [ ] ファイルハンドルへのリファレンス  
    * [x] [デリファレンス](#practicalusePointerdereference)  
    * [x] 入れ子  
      本当は途中。  
    * [ ] 応用利用  
  * [ ] [NULL・nil](#practicaluseNull)  
  * [ ] [ハッシュ(連想配列)](#practicaluseHash)  
    [x] 特徴  
    [x] 作成方法  
    [x] 取得方法  
    [x] 変更方法(並べ替え含む)  
    [x] キーの重複  
    [x] 繰り返し処理。  
    [x] 既存キーの確認方法。  
    [x] 値の削除方法。  
    [x] OSの環境変数  
    [x] OSのシグナル  
  * [ ] [grep](#practicalusegrep)  
  * [ ] [map](#practicalusemap)  
  * [x] [ファイルテスト演算子](#practicaluseFiletest)  
    todo: 途中。  
    [x] stat関数  
    [x] lstat関数  
    [x] [ローカルタイム関数変換(エポック経過秒数)](#practicaluseFiletestlocaltime)。  
    [ ] ビット演算子  
    todo: 途中。  
  * [ ] [ファイル操作](#practicaluseFileoperation)  
    [x] 標準入力。  
    [x] 標準出力。  
    [x] ファイル読み込み。  
    [x] ファイル書き込み。  
    [x] ファイル削除。  
    [x] ファイル名変更(ファイル移動)。  
    [x] リンクファイル  
    [x] 特殊変数(`$.`・`$/`・`$\`・`$,`・`$"`・`$0`・`$^W`・`$ARGV`・`@ARGV`・`@F`・`DATAファイルハンドル`・本来はまだある)  
    [x] [プロパティ変更(パーミッション・オーナー・タイムスタンプ)](#practicalusePropertymanipulation)  
  * [ ] [ディレクトリ操作](#practicaluseDirectorymanipulation)  
    [x] カレントディレクトリ取得。  
    [x] ディレクトリ移動。  
    [x] グロブ  
    [x] ディレクトリハンドル。  
    [x] [プロパティ変更(パーミッション・オーナー・タイムスタンプ)](#practicalusePropertymanipulation)  
  * [x] [JSONデータ](#practicalusejsonfile)  
  * [ ] [オブジェクト指向](#practicaluseObjectorientation)  
    [x] オブジェクト指向入門(読み切っていない)  
        * [オブジェクト指向入門(1章)](#objectorientedPerl4894713004one)を読み直す。  
    [x] Perl入門(todoあり)  
        * [モジュール](#practicaluseFunctionLibuse)部分読み直し。  
    [ ] オブジェクト指向Perl入門  
    [ ] 配列とスカラのbless  
    [ ] その他のデータ型のbless  
    [ ] 継承  
    [ ] ポリモーフィズム  
    [ ] クラス生成の自動化  
    [ ] 統合  
    [ ] 演算子のオーバーロード  
    [ ] カプセル化  
    [ ] 総称  
    [ ] 多重ディスパッチ  
    [ ] 永続オブジェクト  
  * [ ] [テスト方法](#practicaluseTester)  
  * [x] [標準関数(モジュール)](#practicaluseFunctionLibuse)  
    [インストール](#practicalusecpan)利用などは別にある。  
  * [x] [プロセス管理](#practicaluseSystemfunc)  
    ※基本は外部コマンドを叩く。  
    * プロセスをファイルハンドル化  
    * system関数  
    * exec関数  
    * fork  
    * バッククォート  
    * シグナルの送受信  
  * [x] [正規表現](#practicaluseRegularexpression)  
    別ファイルでの記載が詳細なため、ここでは簡易ながらも説明完了とする。  
  * [x] [置換演算子](#practicaluseSubstitutedisplacement)  
    todo: あり。  
  * [ ] [スマートマッチ演算子`~~`](#practicaluseSmartmatch)  
    * [x] [switch(given-when)](#practicaluseGivenwhen)  
  * [x] [パッケージ](#practicalusePackages)  
  * [ ] [SQL/DBI](#practicalusesqlDBI)  
  * [ ] [GUI/Tk](#practicaluseGUIPerlTk)  
  * [ ] [Microsoft Excel](#practicalusemsExcel)  
  * [x] [eval(例外処理)](#practicaluseevalexceptionhandling)  

</details>


<a name="algorithmSpecificBasicKnowledge"></a>
<details><summary>基礎知識5種類の作業手順</summary>

### Perl5
オライリー社のPerl第7版の書籍に書いている「はじめに」に、「**Perl6**という別言語が存在するが、Perlを勉強したい人はPerl5を求めているはずだ。」と説明している。  
本来であれば、Perlから名前を変えたかったようだが、Perl6という名前を付けてしまい、そのまま開発を進ませたような説明をしている。  
そのため、Perl6は世の中にあるが、Perl5.24で話を進めるようだ。  
当然私もPerl6ではなく、Perl5で勉強を進める。  
そして[最新版](https://www.perl.org/get.html)を使う。  


#### シジル(sigil)
以下、Perlで利用する基本的な記号の[意味](https://perldoc.jp/docs/perl/5.10.0/perlfaq7.pod#What32are32all32these32-36-64-37-42-32punctuation32signs44-32and32how32do32I32know32when32to32use32them63)。  

> $ スカラ値(数値、文字列、リファレンス)に対するもの  
> @ 配列に対するもの  
> % ハッシュ(連想配列)に対するもの  
> & サブルーチン(またの名を関数、手続き、メソッド)に対するもの  
> \* シンボル名に対する全ての型。バージョン4ではポインタのように使われていましたが、新しいperlではリファレンスが使えます。  
> <> あるファイルハンドルからレコードを入力するのに使われます。  
> \  なにかのリファレンスを取ります。  

上記記号は、別名ファニー文字(funny characters・おかしな文字)と言う。  
このシジルを採用しているがために、予約語というものが存在しないようだ(他のプログラミング言語では考えられない)。  


## 具体的な基礎知識
何はともあれ、まずは、"Hello World"を表示するプログラムを作る。  
その後で、基礎中の基礎となる制御構造(構造化プログラミング)を簡略化しながら勉強する。  
そのため、以下の手順で勉強を進めることにする。  

* 以下、手順。  
  * [x] 手順1. 勉強用のブランチに移動する。  
  * [x] 手順2. ルートディレクトリのひな形ディレクトリをコピーしてくる。  
    ※ディレクトリ名をプログラミング言語に変更する。  
    ※配下の**Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける**ディレクトリは削除。  
  * [x] 手順2-1. 当ファイル(`README.md`)の書き換えを行う。  
        ※ 開発環境を記録する。  
        ※ アルゴリズムの勉強用項目は隠しておく(`details`・`summary`)代わりに、基礎知識5種類の勉強用の項目は出しておく。  
  * [x] 手順2-2. `helloWorld.[言語用の拡張子]`のファイルを作り、おなじみ"Hello World."プログラムを作る。  
  * [x] 手順2-3. main関数不要であれば、"**実行済み**"ディレクトリを削除すること。  
  * [x] 手順2-4. コミットする。  
  * [x] 手順3. 各ディレクトリで、5種類の"絶対的に勉強する一覧"を箇条書きごとに勉強する。  
    * 以下、5種類の内訳。  
      ※そのとき、(できる限り)プログラムファイルに[モードライン](../エディタ活用メモ/Vimエディタ_作業メモなど何でも詰め込む.md)を記載する。  
      ※チェックリストは上記にある。  
      変数  
      配列  
      条件分岐  
      繰り返し  
      関数  
  * [x] 手順3-1. 箇条書きごとにコミット実施する。  
  * [x] 手順4. 1つのプログラミング言語で、手順3の勉強1種類を終えた時に、次のプログラミング言語に移る。  
         (細かく分けることでやる気が維持される・・・はず)  
  * [x] 手順4-1. 今回のプログラミング言語に戻ってきたことにより、次の箇条書きに移り、勉強を継続(再開)する。  
  * [x] 手順5. 上記、5種類の基礎知識を終わるまで繰り返す。  
  * [x] 手順6. 5種類の基礎知識終了にて、"study2programming"ブランチにマージする。  

</details>


<a name="algorithmSpecificAlgorithmPreSolvingProcedure"></a>
<details><summary>アルゴリズム問題解決の作業手順</summary>

## 具体的なアルゴリズム問題解決前手順
アルゴリズムの勉強に、以下の手順を行う。  

* 以下、手順。  
  * [x] 手順1. 勉強用のブランチに移動する(上記[目次](#algorithmTextbookLearnedinPythonContents)の1チャプター分専用ブランチとする)。  
  * [x] 手順2. ルートディレクトリのひな形ディレクトリ配下の必要なディレクトリをコピーする。  
    **Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける** ディレクトリ配下の必要なチャプター用ディレクトリ。  
  * [x] 手順3. 当ファイル(`README.md`)の書き換えを行う。  
    [x] アルゴリズムの勉強用に変更する。  
    [x] アルゴリズムの勉強用項目を出すが、基礎知識5種類の勉強項目は隠す(`details`・`summary`)。  
  * [x] 編集後、コミットする。  
  * [ ] 手順4. 各ディレクトリで、チャプタごとに勉強を進める。  
    ※そのとき、(できる限り)プログラムファイルに[モードライン](https://vim-jp.org/vim-users-jp/2009/06/02/Hack-20.html)を記載する。  
    ※チェックリストは上記にある。  
    Chapter 2 プログラミングの力を養う  
    Chapter 3 データ構造を学ぶ  
    Chapter 4 サーチ  
    Chapter 5 ソート  
    Chapter 6 ハッシュ  
    Chapter 7 さまざまなアルゴリズムを学ぶ  
    Chapter 8 アルゴリズムを見える化する  
  * [ ] 手順5. 1つのプログラミング言語で、手順4の勉強1種類(要は、1チャプタ分の子部分)を終えた時に、次のプログラミング言語に移る。  
  * [ ] 手順6. 1チャプタ分終了にて、"study2programming"ブランチにマージする。  

</details>


<a name="algorithmHelloWorld"></a>
### ハローワールドプログラム
Perlは、ワンライナープログラミング言語で有名だが、一応プログラムらしく作成した。  

以下、作業記録。

    $ cat helloWorld.pl
    #!/usr/bin/perl -w
    
    print "Hello World.\n";
    print $^V . "\n";
    $ ./helloWorld.pl
    Hello World.
    v5.18.4
    $

※[シェバング](#https://www.wdic.org/w/TECH/shebang)[追加](https://perldoc.jp/docs/perl/5.34.0/perlsec.pod)で、単発実行可能になった(P14・P176)。  
※前は、恥ずかしながら`perl ./helloWorld.pl`で実行していた。  
そして、今回は、恥ずかしながら古いバージョンのPerlで実行している。  
Unixシステムでは`#!/usr/bin/env perl`で、Perlのインストール場所を探してくれるそうだ(Macで動いた)。  
Unix以外のシステムでは、`#!perl`と記述するそうだ(記述したところで動いてはくれない)。  
※当たり前だが、このシェバングの場合、古い[バージョン](#algorithmCheckTheStatusOfTheActualWorkingEnvironment)のため、勉強用には適しておらず、今後も`perl プログラムファイル名.pl`とする。  


<a name="practicaluseTkHelloWorld"></a>
#### ハローワールドプログラム
定番だが、今回は[GUI画面](#practicaluseGUIPerlTk)だ。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub gui() {
	my $mw = MainWindow->new;
	$mw->title("Hello World.");	←☆タイトルバーへの表示文字。
	$mw->Button(
				-text => "Done",	←☆表示文字。
				-command => sub { exit }
			)->pack;	# ボタン
	MainLoop;
}
&gui();
```
小さいウィンドウが開き、その中にボタンがある。  
今回は、そのボタンをクリックすることでウィンドウが終了するようにしてある。  
ウィンドウの大きさはボタンに合わせているのだろう。  

当たり前だが、プログラムを動かす場合、XQuartzが起動する(そのため、実際にプログラムが動くまでに時間が掛かる)。  


<a name="algorithmNotes"></a>
### ※注意事項
「アルゴリズムを勉強することが目的」であるということを理解すること。  
しかし、やる気を維持するためにも1冊分を読了させることも目的としており、深掘りせずに進めることも考慮すること。  
要は、深く踏み込むか、流し読み程度に抑えるかどうかはそのときに決める。  


<a name="variable変数"></a>
<details><summary>実際の変数の勉強</summary>

### 変数(スカラ)
値の格納方法について。  
※複雑な説明はしない。  

**変数**と**スカラー**は**異なる**ようだ。  
文字列をスカラーと良い、それを格納する入れ物を変数というのだろう。  

* 絶対的に勉強する一覧  
  * [変数の宣言方法](#subVariable1)  
  * [変数への代入方法及び変数の利用](#subVariable2)  
    * [x] 代入演算子(`=`)  
  * [変数値の出力方法](#subVariable3)  
  * [データ型](#subVariable4)  
    なし。  
    * [x] 整数(`int`)  
    * [x] 浮動小数点型(`float`)  
    * [x] 文字型(`string`)  
    * [x] 真偽型(`bool`)  
      数値0が偽。それ以外真。  
  * [変数値を使った計算方法](#subVariable5)  
    * [x] 算術演算子  
      * [x] 足し算(`+`)  
      * [x] 引き算(`-`)  
      * [x] 掛け算(`*`)  
      * [x] 割り算(`/`)  
      * [x] 累乗(`**`)  
      * 割り算の商(`//`)  
        ない。  
        Perlでは、`defined-or演算子`として使う。  
      * [x] 割り算の余り(`%`)  
  * [型変換(キャスト)方法](#subVariable6)  
    * [x] 明示変換  


<a name="subVariable1"></a>
#### 変数
様式：
`my $変数名;`  
※`use vars`ステートメントで**my**が必須にできるが、そもそも最新バージョンであれば自動で必須になっている。  

変数名は、大小文字区別する(変数名に多バイト文字は使わないのが吉)。  
また、変数名の最長は251バイト以内と決められている。  
他のプログラミング言語と違い、データ型はない。  


##### デフォルト変数(`$_`)
変数を指定する場所で変数が指定されていない場合、`$_`が自動的に使われる(ユーザからの目には見えないが、あえてそれを指定することもできる)。  

```Perl
$_ = "hoge";	# myを付けてはならない(暗黙宣言)。
say;	# hoge

my @hoge = ("hoge", "bar");
foreach ( @hoge ) {
	say;	# hoge
			# bar
}
```
上記の`foreach`では、`@hoge`配列から要素を取り出した値は、`$_`に代入され、`say`にて`$_`変数値が出力される。


<a name="subVariable2"></a>
#### 変数への代入方法及び変数の利用
様式：
`my $変数名 = 値;`  

現在のバージョンは、最新版を使っている。  
そのため、最新版を使う場合、変数宣言を明確にしなければエラーになる。  
宣言明記とは`my`のこと。  
これは、[レキシカル変数](#subVariable2lexical)(my変数)と言い、基本的にはブロック内で変数宣言するときに付けるのだが、今回のように最新版(v5.12以降)であれば、自動的にレキシカル変数が必要になる。  
また、古いバージョン利用時に宣言を明確にする場合は、`use strict;`を付ける。  


<a name="subVariable2global"></a>
##### グローバル変数
**our**キーワードを変数宣言時に付ける。  
様式：
`our $変数名 = 値;`  

異なる[パッケージ](#practicalusePackages)からの変数利用呼び出しにも宣言で対応できるようになる。  


<a name="subVariable2lexical"></a>
##### レキシカル(lexical)変数
**my**キーワードを変数宣言時に付ける。  

* 特徴  
  * どのパッケージにも属さない。  
  * 宣言ブロック内でのみ利用可能。  
    ブロック外での利用はできない。  
  * ブロックから外れた場合に破棄される。  
    また、forループ時の繰り返し先頭時に再作成される。  

レキシカル変数は、基本的に上記のルールに則って運用されている。  
しかし、例外があり、それがリファレンスとして扱われるとき。  
以下、そのプログラム。
```perl
use v5.24;

sub referencefunc()
{
	my @bar = @_;
	push @bar, "hoge";
	return \@bar;
}

sub main()
{
	my $test = &referencefunc("boo", "bar");

	say $$test[0];	# boo
	say $$test[1];	# bar
	say $$test[2];	# hoge
}

main();
```
関数内でのレキシカル変数barを宣言しており、関数を抜けたときにその関数が破棄されるはずだが、リファレンスとして値を戻しているため、メイン関数内でbarに追加された変数を利用できる。  
利用し終えたことをPerlプログラムが検知したときに、その変数が破棄される。  
また、メイン関数内か直接bar変数を利用することは出来ない(ゆえに、配列を変数にリファレンスとして代入しているのは、[無名配列](#practicalusePointerAnonymousarrayreference)と同義`$test = ["boo", "bar", "hoge",];`)。  

以下、main側で宣言した変数を呼び出す。
```perl
use v5.24;

my $hoge = "ほげぇ";	←☆レキシカル変数(my)は違うパッケージ(今回はSubStaticScope)から利用できない。
our $boo = "boo";

package SubStaticScope;
say $main::hoge;	# 空文字列(undef)
say $main::boo;		# boo	←☆myを付けなければ、違うパッケージから利用できる。
```

※[リファレンス](#practicalusePointer)は、別途説明している。  
※[パッケージ変数](#practicalusePackages)は応用知識として説明している。  


<a name="subVariable3"></a>
#### 変数値の出力方法
今後、`use v5.24;`を前提とする。  

```Perl
my $hoge = "boo";
print $hoge;	# boo
print $hoge , $hoge;	# booboo	←☆カンマ接続の場合は1つ目のhoge変数出力及び2つ目のhoge変数出力をしている。
print $hoge . $hoge;	# booboo	←☆ピリオド接続の場合は、1つ目と2つ目のhoge変数を連結後に出力している(文字列結合)。
print "$hoge";	# boo
print '$hoge';	# $hoge
print "${hoge}'s";	# boo's	←☆下記のやり方では出力できないため、括弧で変数を明確にしている。
print "$hoge's" . $hoge;	# boo	←☆なぜこの表記になるのか分からない(解釈不可能や表示できないならエラーにして欲しいよ)。
```

また、変数展開はダブルクォーテーションに囲まれてもできるため、ダブルクォート展開とも言われている。  
可能な限りダブルクォーテーションを使わずに、変数だけで出力させるのが良い？  

 * 補足：クォーテーションの代替  
   * シングルクォーテーション`'`  
     `'〜'`を`q/ /`に置き換えられる。  
   * ダブルクォーテーション`"`  
     `"〜"`を`qq/ /`に置き換えられる。  
   * グレブアクセント``` ` ```  
     ``` `〜` ```を`qx/ /`に置き換えられる。  
   * 丸括弧`()`  
     `(〜)`を`qw/ /`に置き換えられる。  

<a name="subVariable3quarts"></a>
|標準形|一般形|意味|変数展開|
|------|------|----|--------|
|`''`|`q//`|リテラル文字列|しない|
|`""`|`qq//`|リテラル文字列|する|
|``` `` ```|[`qx//`](#practicalusebackquote)|コマンド実行|する|
|`()`|`qw//`|ワードリスト|しない|
|`s///`|`s///`|パターン置換|する|
|`y///`|`tr///`|文字変換|しない|
|`//`|`m//`|[正規表現](#practicaluseRegularexpression)|する|
|`""`|`qr//`|[正規表現](#practicaluseRegularexpression)|する|


<a name="subVariable4"></a>
#### データ型
なし。  
全ての数値を使った計算は、例外なく倍精度浮動小数点数で行う(要は、整数値は存在しない)。  
そのため、Bool型もない。  

|データ型|サイズ|備考|
|--------|------|----|
|int||なし。|
|float||なし。|
|string||なし。|
|bool||なし。|


##### bool値
以下が、Bool値の代替方法。  

* ブール値と判断できる条件  
  * 値が数字であれば0は偽を表す。それ以外は真を表す。  
  * 値が文字列であれば、空文字(`''`)と文字列(`'0'`)は偽を表す。それ以外は真を表す。  
  * 変数に値がない場合は偽を表す(undefの場合偽ということ)。

※配列宣言しただけでは空文字が設定されるため、偽になる。  
※ブール値を反転させる場合は否定演算子(`!`)を使う。  

以下、実施。
```perl
use v5.24;

my $hoge = 0;
if ($hoge) {
	say "真の場合実行。", $hoge;
}
else {
	# こちらが実行される。
	#	実行結果：偽の場合実行。0
	say "偽の場合実行。", $hoge;
}

$hoge = 1;
if ($hoge) {
	# こちらが実行される。
	#	実行結果：真の場合実行。1
	say "真の場合実行。", $hoge;
}
else {
	say "偽の場合実行。", $hoge;
}
```


<a name="subVariable5"></a>
#### 変数値を使った計算方法
全ての数値を使った計算は、例外なく倍精度浮動小数点数で行う(要は、整数値は存在しない)。  

|演算子|意味|備考|
|------|----|----|
|`+`|加算||
|`-`|減算||
|`*`|乗算||
|`/`|除算||
|`**`|累乗||
|`//`|除算の商|Perlにない。|
|`%`|剰余演算||


<a name="subVariable6"></a>
#### 型変換(キャスト)方法
様式：
`int(計算式)`

```Perl
my $hoge;

$hoge = 2021 / 829;
say $hoge;	# 2.437876960193

$hoge = int(2021 / 829);
say $hoge;	# 2

$hoge = int(82.9 + 0.5);
say $hoge;	# 83
```
わざわざ切り捨てる必要あるか？  
最後の式は、四捨五入なので、使い道はある。  


<a name="subVariable999"></a>
#### 変数での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* [ ] 定数  
  [ ] [constantプラグマ](https://perldoc.jp/docs/modules/constant-1.17/constant.pod)  
  これは、関数定義で書き込みできないようにしている(他のプログラミング言語のような定数とは概念からして異なる)。  
  他にも定数のやり方はあるようだが、Perlに元から付けられているものではないのだろう。  
* [ ] データ型  
  ない(キャストするときに必要？)。  
  * [ ] 整数(`long`など)  
  * [ ] 浮動小数点型(`double`など)  
  * [x] 型推論  
    ほぼこれ。  
  * [ ] 複素数型  
* [ ] リテラル  
  * [ ] 整数リテラル  
    10進数以外の説明(一応プログラムはある)。  
  * [ ] 浮動小数点リテラル  
  * [ ] 文字リテラル  
  * [ ] 文字列リテラル  
    > プログラムでUnicodeをリテラルとして使いたい場合には、utf8プラグマを指定する必要があります。  
    > 指定したくない理由が理解できるまでは、常にこのプラグマを指定するのが良い習慣でしょう。  
    > `use utf8;`  
  * [ ] ダブルクォート文字列リテラル  
    * バックスラッシュエスケープ  
* [ ] キャスト  
  * [ ] 暗黙変換  
    暗黙をわざわざ説明しない。  
* [ ] 演算子  
  * [ ] reverse演算子(配列用)  
  * [ ] sort演算子(配列用)  
  * [ ] each演算子(配列用)  
  * [ ] ダイヤモンド演算子(標準入力？)  
  * [ ] ダブルダイヤモンド演算子(標準入力？)  
  * [x] [ビット演算子](#practicaluseFiletest)  
    ビットAND演算子。  
    ビットOR演算子。  
    ビットXOR演算子。  
    左シフト演算子。  
    右シフト演算子。  
    ビット否定演算子。  
  * [x] [マッチ演算子(正規表現)](#practicaluseRegularexpression)  
    [x] 結合演算子`=~`  
  * [ ] 優先順位  
    [C言語での優先順位と代わらない](https://perldoc.jp/docs/perl/5.10.0/perlfaq7.pod#Why32do32Perl32operators32have32different32precedence32than32C32operators63)  

* ちょっと高度な話題  
  * [x] [ポインタ](#practicalusePointer)  
    Perlでは、リファレンスのこと(そして、調査継続)。  

* 関数を変数に代入  
* 関数を引数に使う  

</details>

</details>


<a name="arrangement配列"></a>
<details><summary>実際の配列の勉強</summary>

### 配列
Perlでの配列とは、データ(リストのこと)を入れる入れ物でしかない。データは全く関係ない。  
Perlでのリストとは、配列に入れるためのデータであって、入れ物は全く無関係になる。  
そして、リストを入れる入れ物の配列のことを変数ともいう(P43)。  
今回のPerlでは今までのルールから外れ、配列を優先して勉強し、その後でリストに触れる(後日談：結局一緒に勉強していることになっている)。  
※本来であれば、配列があるのだからリストは触らないのだが、配列だけでは勉強できないため、仕方ない。  

* 絶対的に勉強する一覧  
  * [x] [配列の宣言方法](#subArrangement1)  
        [x] 要素とは。  
        [x] 要素数とは。  
        [x] 添え字とは。  
  * [x] [配列への追加方法](#subArrangement2)  
  * [x] [二次元配列の宣言方法](#subArrangement3)  


<a name="subArrangement1"></a>
#### 配列
様式：
`my @配列名;`  
各要素への接続：
`$配列名[0]`  
※配列の先頭は0であり、1は2番目になる。  

一般的なPerlでの配列とは、リストをコンテナ化したもの。  


##### リスト(配列とは異なる)
様式：
`my ($変数1, $変数2, $変数3, ・・・) = (値1, 値2, 値3, ・・・);`  
`my ($変数1, $変数2, $変数3, ・・・) = qw(値1 値2 値3 ・・・);`  

コンマ区切りしたものをリストと呼ぶ。  
また、カンマなしでのリスト化をする場合は、`qw`を使う。  


<a name="subArrangement1Arrayflattening"></a>
###### リストの平坦化
リストでの入れ子はできない。  
例）
```perl
my @hoge = (18, 19, (20, 17));
say "@hoge";	# 18 19 20 17
say "$hoge[2]";	# 20
```
[リファレンス](#practicalusePointer)にて、[可能](#practicaluseReferencearray)。  


##### デフォルト配列(`@_`)
これは[関数](#function関数)の引数として使うのが一般的。  


<a name="subArrangement2"></a>
#### 配列への追加方法
様式：
[配列](#subArrangement2wrongarray)は0から始まるが、意識する必要は無いだろう。  

様式：
`my @配列名 = (値1, 値2, 値3, ・・・)`  

* 追加方法  
  * 配列末尾への対応。  
    スタック[`stack`](#stackChapter3)(後入れ先出し法：Last In First Out, LIFO)  
    * 取り出し[pop](#subArrangement2pop)  
      配列の**最後**から要素を**取り出す**。  
    * 追加[push](#subArrangement2push)  
      配列の**最後**に要素を**追加**する。  
      `unshift`の追加処理より**早い**。  
  * 配列先頭への対応。  
    キュー[`queue`](#queueChapter3)(先入れ先出し法：First In First Out, FIFO)  
    * 取り出し[shift](#subArrangement2shift)  
      配列の**先頭**から要素を**取り出す**。  
      `pop`の取り出しより**早い**。  
    * 追加[unshift](#subArrangement2unshift)  
      配列の**先頭**に要素を**追加**する。  

以下、配列の要素外に値を入れた場合、指定場所に入る。
```perl
my @hoge = ( 20211117, 20211118, );
say $hoge[0];   # 20211117
say $hoge[1];   # 20211118

$hoge[3] = 20211120;
say $hoge[3];   # 空(undef)
```
また、それまで存在していなかった要素位置は空になっている。  


<a name="subArrangement2pop"></a>
* 末尾要素の取り出し：
`$変数名 = pop @配列名;`  
※括弧を付けても利用可能(`pop(@配列名);`)。  
以下、サンプル。  

```Perl
my @hoge = ( 1..4 );
$four = pop(@hoge);
say "@hoge";	# 1 2 3
say "$four";	# 4
```
※取り出すため、元の配列からは削除される。  

<a name="subArrangement2push"></a>
* 末尾に要素を追加：
`push @配列名, 値;`  
`push @配列名, 値1, 値2, 値3, ・・・;`  
`push @配列名, リスト;`  
※括弧を付けても利用可能(`push(@配列名, [値|リスト]);`)。  
以下、サンプル。  

```Perl
my @hoge = ( 1..4 );
push(@hoge, 20210902);
say "@hoge";	# 1 2 3 4 20210902
```

<a name="subArrangement2shift"></a>
* 先頭要素を取り出し：
`$変数名 = shift @配列名;`  
※括弧を付けても利用可能(`shift(@配列名);`)。  
以下、サンプル。  

```Perl
my @hoge = ( 1..4 );
say "@hoge";	# 1 2 3 4

$four = shift @hoge;
say "@hoge";	# 2 3 4
say "$four";		# 1
```

<a name="subArrangement2unshift"></a>
* 先頭に要素を追加：
`unshift @配列名, 値`  
`unshift @配列名, リスト`  
※括弧を付けても利用可能(`unshift(@配列名, [値|リスト]);`)。  
以下、サンプル。  

```Perl
my @hoge = ( 1..4 );
say "@hoge";	# 1 2 3 4
unshift @hoge, 20210903;
say "@hoge";	# 20210903 1 2 3 4
```


配列は0から数えるが、意識する必要はあるか？
```Perl
my @hoge = (20210831, 20210901);
say @hoge;	# 2021083120210901
say $hoge[0];	# 20210831
say $hoge[1];	# 20210901
```


最後の要素値確認方法(要素位置を1マイナスにする)。
```Perl
my @hoge = (20210831, 20210901);
say $hoge[-1];	# 20210901
```


最後の要素位置の取得方法(`$#`を前置する)。
```Perl
my @hoge = (20210831, 20210901);
say $#hoge;	# 1
my $count = @hoge;
say $count;	# 2
say $hoge[$#hoge]	# 20210901	←☆最後の要素値を取得。
say $hoge[-1]	# 20210901	←☆最後の要素値を取得。
say $hoge[-2]	# 20210831	←☆最後から2番目の要素値を取得。
```


数列が格納されている配列に文字列を格納することもできる。
```Perl
my @hoge = (20210831, 20210901);
$hoge[99] = 'boo';	# boo
$hoge[88] = "bar";	# bar
$hoge[77] = 77777;	# 77777
```

リスト関数(`qw()`)での代入も可能。
```Perl
my @hoge = qw(h o h e);
say @hoge;	# hoge
```
※`$hoge[0]`には、**h**が格納されている。  
※クォーテーションでくくっていないため、要素が繋がって出力されている。  
リスト関数の括弧(`()`)は、どの組み合わせでも可能(`#`・`{}`・`[]`・`<>`・`!`・`/`)。  
利点：`qw{ /usr/hoge /home/bar/ }`  
エスケープシーケンスなしで値を設定できる。  

以下、ダブルクォーテーションでくくって出力する。
```Perl
my @hoge = qw(h o h e ,);
say "@hoge";	# h o g e ,
```

以下、シングルクォーテーションでくくって出力する。
```Perl
my @hoge = qw(h o h e ,);
say '@hoge';	# @hoge
```
※配列要素が展開されず、そのまま出力された。  

以下、文字列として`@`記号を出力する場合は、エスケープシーケンスを付ける。
```Perl
say "hoge@Boge";	# エラー
say "hoge\@Boge";	# hoge@Boge
```

※[繰り返し](#repetition繰り返し)処理にて、配列内の要素を取り出す。  
1つづつ取り出す作業をせずに、勝手に取り出してくれる。  
`foreach my $変数名 ( @配列名 ) { ・・・ }`  
配列名には、`(1..5)`などのリストを指定する。  


<a name="subArrangement3"></a>
#### 二次元配列の宣言方法
配列の中で配列を宣言する場合、中にある配列をリファレンスとして外側の配列に渡すことで、2次元配列になる。  

```perl
my @hoge = qw(20210927 20210928 );
my @boo = qw(20210929 20210930 );

my $twoarray = [\@hoge, \@boo];

say $twoarray->[0];	# ARRAY(0x7ff4b5004328)
say $twoarray->[1];	# ARRAY(0x7ff4b50047f0)

say $twoarray->[0][0];	# 20210927
say $twoarray->[0][1];	# 20210928
say $twoarray->[1][0];	# 20210929
say $twoarray->[1][1];	# 20210930
```

以下、直接の書き方。
```perl
my $twoarray = [[20210830, 20210831], [20210901, 20210902]];

say $twoarray->[0];	# ARRAY(0x7f95808061a0)
say $twoarray->[1];	# ARRAY(0x7f9580806338)

say $twoarray->[0][0];	# 20210830
say $twoarray->[0][1];	# 20210831
say $twoarray->[1][0];	# 20210901
say $twoarray->[1][1];	# 20210902
```

以下、通常の配列を連結しただけでは連結されてしまい、1次元配列になってしまう。  
```Perl
my @hoge = qw(20210830 20210831 );
my @bar = qw(20210901 20210902 );
my @boo = (@hoge, @bar);
say "@boo";	# 20210830 20210831 20210901 20210902
```
※配列内容が展開されてから新しい配列に格納される。  


<a name="subArrangement999"></a>
#### 配列での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 本来の配列操作。  
  * [x] pop演算子  
  * [x] push演算子  
  * [x] shift演算子  
  * [x] unshift演算子  
  * [x] splice演算子  

* Perlの組み込み関数。  
  配列に関係あるのか？  
  * [x] [Join関数](#practicaluseSubstitutedisplacement)。  
    連結。  
  * [x] [split関数](#practicaluseSubstitutedisplacement)。  
    分割。  
  * [ ] 置換。  

* 配列の応用  
  * [ ] 多次元配列(リファレンスで作成可能)。  
    [ ] 3次元配列以上の宣言方法。  
    [x] リファレンス(少しだけ調べた)。  
  * [x] 配列を複製する方法。  
  * [x] [配列からスライスを作成する方法。](#practicaluseArrangement配列)  

* [構造体](#practicaluseArrangementArrayStructure)  
  Perlにはない(無理矢理説明しているが)。  
  * 共用体  
    ない。  
  * 列挙体  
    ない。  

* コレクション  
  * [x] [ハッシュ(`%ハッシュ名`)](#practicaluseHash)  
    [x] [ハッシュスライス作成](#practicaluseHashdslice)  
  * [x] List(配列)  
  * [ ] Set  
  * [ ] Map  
  * [ ] Queue  

</details>

</details>


<a name="Conditional条件分岐"></a>
<details><summary>実際の条件分岐の勉強</summary>

### 条件分岐

* 絶対的に勉強する一覧  
  * [x] [単純分岐-"もし"1つ。](#subConditional1)  
    基本構造例：if  
  * [x] [多岐分岐-"もし"2つ以上。](#subConditional1)  
    基本構造例：if〜else if〜  
  * [x] [論理演算子(ド・モルガンの法則)](#subConditional2)  
    `opendir`・`chdir`・`next`・`unlink`などと組み合わせる場合、`||`は使えず、`or`のみが動いた。  
    * [x] 論理積(`AND`・`&&`)  
    * [x] 論理和(`OR`・`||`)  
  * [x] [比較演算子](#subConditional3)  
    * [x] 等しい(`==`)  
    * [x] 等しくない(`!=`)  
    * [x] より大きい(`>`)  
    * [x] より小さい(`<`)  
    * [x] 以上(`>=`)  
    * [x] 以下(`<=`)  


<a name="subConditional1"></a>
#### 条件分岐
条件式が真(`0`以外)を返した場合のみに処理を実行する。  
数値`0`が偽。それ以外真。  

様式：
`if ( 条件式 ) {・・・}`  

多岐分岐：
```Perl
if ( 条件式A ) {
	処理A;
} elsif ( 条件式B) {
	処理B;
} else {
	処理C;
}
```

以下、使用例。
```perl
use v5.24;

my @hoge = (20210901, 20210902, );
my $bar = 20210901;

if ( $hoge[0] == $bar ) {
	say "等しい。";
}
```
出力結果：等しい。

また、`!`を使う場合、条件式の結果を否定して判定する。
`if ( ! 条件式 ) {・・・}`  
※条件式の結果が反転される。  
否定演算子には、`!`以外に、`not`も使えるが、優先順位は低い。  


<a name="subConditional2"></a>
#### 論理演算子(ド・モルガンの法則)
以下の演算子を用いる。
|演算子|意味|備考|
|------|----|----|
|`and`・`&&`|論理積|Perlでは、論理AND演算子と言う。|
|`or`・`||`|論理和|Perlでは、論理OR演算子と言う。|

※`&&`と`||`は、`and`と`or`に比べて優先順位が低い。  


様式：
```Perl
if ( 条件式1 and 条件式2 ) {
	処理A;
	# 条件式1が偽であれば、条件式2を評価せずにelsifに移行する。
	# 条件式1が真であれば、条件式2を評価し、真であれば処理Aを実行する。
	# 　　　　　　　　　　　　　　　　　　　偽であればelsifに移行する。
} elsif ( 条件式3 or 条件式4 ) {
	処理B;
	# 条件式3が真であれば、条件式4を評価せずに処理Bが実行される。
	# 条件式3が偽であれば、条件式4を評価し、真であれば処理Bが実行される。
	# 　　　　　　　　　　　　　　　　　　　偽であればelse文を実行する。
} else {
	処理C;
}
```


<a name="subConditional3"></a>
#### 比較演算子
Perlの[演算子](https://perldoc.jp/docs/perl/perlop.pod)。  
※未定義値`undef`は、比較するときに都合良く変化してくれる。  
例えば、数値と比較する場合0になり、文字列として比較する場合空文字になる。  
そのため、変数を使う前に、宣言と同時に0クリアせずに使える(普通は0クリアなどすべき)。  

比較演算子
|比較方法|**数値**の比較|**文字列**の比較|補足|
|--------|----------|------------|----|
|等号|`==`|`eq`|イコール(equal)|
|不等|`!=`|`ne`|ノットイコール(not equal)|
|より大きい|`>`|`gt`|グレタザン(より大きい：greater than)|
|より小さい|`<`|`lt`|レスザン(決して…でない：less than)|
|以上(等しいもしくは大きい)|`>=`|`ge`|(greater than or equal to)|
|以下(等しいもしくは小さい)|`<=`|`le`|(less than or equal to)|

<details><summary>undefとの比較</summary>

以下、**undef**の取扱い。
```perl
use v5.24;

my @boo = (20211205, 20211206, );

if ( 0 == undef ) {
	say 'undefと0の比較, $boo[1]';
}
	# 出力結果：undefと0の比較, $boo[1]	←☆出力されたら失敗。

if ( $boo[1] == undef ) {
	say 'undefとの比較成功, $boo[1]';
}
	# 出力結果：	←☆出力されない(undefではないため、当然のこと)。

if ( $boo[2] == undef ) {
	say 'undefとの比較成功, $boo[2]';
}
	# 出力結果：undefとの比較成功, $boo[2]	←☆文字列ではないが、気にせずundef

if ( "$boo[2]" == undef ) {
	say 'undefとの比較成功, $boo[2]';
}
	# 出力結果：undefとの比較成功, $boo[2]	←☆文字列だが、気にせずundef

if ( defined "$boo[2]" ) {	←☆変数に値は入っていない。
	say "ここが出力されたら失敗";
}
	# 出力結果：ここが出力されたら失敗	←☆文字列として定義されている認識をされた。
	# 	いわば、この比較方法は失敗。

if ( defined $boo[2] ) {	←☆変数に値は入っていない。
	say "出力されないため、成功。";
}
	# 出力結果：	←☆出力されない。

unless ( defined $boo[2] ) {	←☆変数に値は入っていない。
	say "出力されるため、成功。";
}
	# 出力結果：	←☆出力されない。
```
**undef**との比較は、`==`だろうが、`eq`だろうが、気にしなくて良いようだな。  

</details>


<a name="subConditional999"></a>
#### 条件分岐での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 多岐分岐  
  * [x] [三項演算子(`?:`)](#practicaluseConditionalternary)  
  * [x] [if修飾子](#practicaluseConditionalifmodifier)：処理に対してif文が末尾に付く。  
    例）`say "hello world." if($hoge == "hoge");`  
    if文の条件式が真だった場合に、say処理が走る。  
  * 基本構造例：switch  
    [スイッチ構文](https://perldoc.jp/docs/perl/5.10.0/perlfaq7.pod#How32do32I32create32a32switch32or32case32statement63)はない？  
    [v5.10以降](#practicaluseGivenwhen)であれば使える。  
  * if文の否定：unless  
  * unless修飾子：if修飾子と同じように使える。  

* 関係演算子  
  * [ ] 論理演算子  
    * [ ] 排他的論理和(`XOR`・`NOT OR`・`^`)  
    * [ ] 否定(`NOT`・`!`・`~`)  
      ※`=~`は正規表現になるため、気をつけること。  
    * [x] [ビット演算子](#practicaluseFiletest)(`&`・`|`)  
    * [ ] defined-or演算子(以下説明)  

|論理演算子|意味|備考|
|----------|----|----|
|`defined-or`|`||(論理和)`演算子の改良版|定義された値の評価方法の改良|
※[eval](#practicaluseevalexceptionhandling)で利用する？  

|比較方法|数値の比較|文字列の比較|補足|
|--------|----------|------------|----|
|比較|`<=>`|`cmp`|左右対象・左辺が右辺より小さい・左辺が右辺より大きい|

* 特殊演算子  
  * `chomp演算子`  
    改行を削除するだけの演算子。  

* 演算子の優先順位  

* 他の話題例  
  * [ ] 変数の比較  
    やっているよね。  
  * [ ] 配列の比較  

* ジャンプ  
  * [ ] goto文  
    [ラベルジャンプ](#subRepetition5)は説明したけど。  

</details>

</details>


<a name="repetition繰り返し"></a>
<details><summary>実際の繰り返しの勉強</summary>

### 繰り返し

* 絶対的に勉強する一覧  
  * [x] [指定回数条件での繰り返し](#subRepetition1)  
    [x] [基本構造例：for( 条件式 )](#subRepetition2)  
    [x] [基本構造例：拡張for命令(`in`)](#subRepetition3)  
    [x] [`for`の入れ子。](#subRepetition4)  
  * [ジャンプ処理](#subRepetition5)  
    * [x] break  
      Perlでは[`last`](#subRepetition5last)  
    * [x] continue  
      Perlでは[`next`](#subRepetition5next)  
  * [x] [真偽条件での繰り返し](#subRepetition6)  
    [x] [基本構造例：while( 条件式 )](#subRepetition6)  
    [x] [無限ループ](#subRepetition7)  


<a name="subRepetition1"></a>
#### 繰り返し
様式：
基本的には、[拡張for命令](#subRepetition3)と同等。  
`for( [リスト] ) { ・・・ }`  

リスト例）
`1..10`  
使用例）
`for( 1..10 )`  
配列も可）
`for( @配列名 )`  

これで1から10までのリストが作られ、その間繰り返しが発生する。  


<a name="subRepetition2"></a>
##### 指定回数条件での繰り返し：for( 条件式 )
様式：
`for ( 初期化; 条件式; 増減分) { ・・・ }`  
※増減分は、初期化する変数をどうするか決める場所として使うのが一般的。  


<a name="subRepetition3"></a>
##### 指定回数条件での繰り返し：拡張for命令
様式：
`foreach my $変数名 ( リスト ) { ・・・ }`  
`foreach ( リスト ) { ・・・ }`  

※リスト部分には、(上記配列で勉強外だが)sort演算子やreverse演算子なども使える。  
例）`foreach my $変数名 ( sort(リスト) ) { ・・・ }`  
当たり前だが、foreach前にsort演算子が実行され、実行後にforeachが実行されるため、sort演算子の実行は最初の1回だけと言うことになる。  

※[スマートマッチ演算子](#practicaluseSmartmatch)の[foreachとwhenの組み合わせ](#practicaluseSmartmatchforeach)も存在する。  


<a name="subRepetition4"></a>
#### `for`の入れ子。
アルゴリズム以外にも使うのは当然の技術。
```
foreach my $変数名1 ( リスト ) {
	foreach my $変数名2 ( リスト ) {
		・・・
	}
}
```


<a name="subRepetition5"></a>
#### ジャンプ処理
繰り返しの制御として、以下を使う。  

* [last](#subRepetition5last)  
  while処理を抜け出る。  
  ※他のプログラミング言語でいえば、`break`文。  
  使える繰り返し：`for`・`foreach`・`while`・`until`・裸のブロック。  
* next  
  while処理の先頭に戻り、条件式を評価する。  
  ※他のプログラミング言語でいえば、`continue`文。  
  使える繰り返し：`for`・`foreach`・`while`・`until`・裸のブロック。  


<a name="subRepetition5last"></a>
以下、break(last)での繰り返し処理強制中断。  
```perl
my @hoge = (20210901, 20210902, );

LASTJUMP: foreach my $boo ( @hoge ) {
	# 繰り返しの入れ子。
	foreach my $number ( 1..10 ) {
		if ( $number == 3 ) {
			say "$number：$boo";
						# 3：20210901
					# 以下のラベルがない場合、
						#	3：20210902
					# も出力している。
					# lastのため、1つ目の繰り返しを抜け出ている。
		}
		# 以下、lastラベルで抜け出る。
		last LASTJUMP if ( $number == 3);
	}
}
```
出力結果：3：20210901


<a name="subRepetition5next"></a>
以下、continue(next)での繰り返し処理強制中断。  
```perl
use v5.24;

my @boo = (20210901, 20210902, );

LASTJUMP: foreach my $hoge ( @boo ) {
	# nextで抜け出る。

	foreach my $number ( 1..10 ) {
		if ( $number == 3 ) {
			say "$number：$hoge";	# 出力なし。
		}
		next LASTJUMP if ( $number == 2);
			# 1つ目のforeach処理に戻るため、3以降にインクリメントされず、処理が終了する。
			# このnext処理がない場合、当然のように2行が出力される。
			#		3：20210901
			#		3：20210902
	}
}
```
出力結果：  
なし。  


<a name="subRepetition6"></a>
#### 真偽条件での繰り返し：while( 条件式 )
様式：
`while ( 条件式 ) { ・・・ }`  


##### 要素番号と要素の取り出し：`each`演算子
様式：
`while( ( $添え字番号用変数名, $添え字要素用変数名 ) = each @配列名) { ・・・ }`  

```Perl
my @hoge = (20210903, 20210904, );

while( ( my $index, my $value ) = each @hoge ) {
	say "$index, $value";	# 0, 20210903
							# 1, 20210904
}
```
過去のバージョンでは出来なかった。  


<a name="subRepetition7"></a>
#### 無限ループ
様式：
`while ( ) { ・・・ }`  
`for (;;) { ・・・ }`  
条件式の部分を空にすれば無限ループになる。  

余談：
`for (i=0;;i++) `の場合、無限ループだが、繰返し回数は得られる。  


<a name="subRepetition999"></a>
#### 繰り返しでの説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* [ ] 真偽条件での繰り返し  
  基本構造例：do〜while( 条件式 )  
  条件否定：do〜until ( 条件式 )  
  * [ ] until修飾子  
    上記のdoと同じ？  
  * [ ] while修飾子  
    上記のdoと同じ？  

* その他の繰り返し。  
  * [ ] 文字列の繰り返し。  
    例）`say "-" x 30;`
    使ってはいるが、説明していないからな。  
  * [x] [grep](#practicalusegrep)による繰り返し。  
    リストからgrepによる取り出し。  
  * [x] [map](#practicalusemap)による繰り返し。  
    リスト要素の変換。  

* ジャンプ処理  
  * [ ] redo  
    nextのようなものだが、条件式を評価せずにwhile文の頭に戻る(要は、現在の条件で再実行)。  
    使える繰り返し：`for`・`foreach`・`while`・`until`・裸のブロック。  


</details>

</details>


<a name="function関数"></a>
<details><summary>実際の関数の勉強</summary>

### 関数
Perlでは、サブルーチンというようだ。  

* 絶対的に勉強する一覧  
  * [x] 使い回せるようにまとめること。  
    * [x] [引数と戻り値の組み合わせ。](#subFunction1)  
      Perlでは、引数チェックが出来なかった。  
      そして、戻り値有無も変更できない。  
      [x] 引数無し-戻り値無し  
      [x] 引数あり-戻り値無し  
      [x] 引数無し-戻り値あり  
      [x] 引数あり-戻り値あり  
    * [スコープ](#subFunction2)  
      [x] グローバルスコープ変数  
      [x] ローカルスコープ変数  
      利用バージョンにより、エラーになる。  


<a name="subFunction1"></a>
#### 関数
様式：
```Perl
sub 関数名 {
	処理;
}
```
処理が正常終了した場合、戻り値として1を返す。  

引数の受け取り方は、可変長引数として[デフォルト配列(`@_`)](#subArrangement1)を使う。  

[呼び出し方法](https://perldoc.jp/docs/perl/5.10.0/perlfaq7.pod#Whats32the32difference32between32calling32a32function32as32foo32and32foo40-41-63)：
`&関数名();`  
※関数呼び出し時にはアンパサンド(`&`)を関数名前に付けるが、不要な場合もある。  

呼び出し時に`&`を付けずに呼び出せる場合で、コードの意味が変わらないならば括弧を付けずに関数を呼び出せる。
`my 戻り値受け取り変数名 = 関数名 引数1, 引数2;`  
`&`が必要な場合は、Perlの組み込み関数と同名の場合。  

引数の有無(チェック)。  
関数呼び出し時に、引数として値を渡した場合、関数では必ず受け取ることになる(使うかどうかは別だが)。  
関数内では、`@_`の配列で受け取る。  

戻り値の有無。
```Perl
sub 関数名 {
	処理;
}
```
この関数は、最後の処理が戻り値になる。  
逆に言えば、戻り値をなくすことはできない。  

また、return演算子を使うことで、戻り値を明記させることもできる。
```Perl
sub 関数名 {
	処理A;
	return 戻り値;
	処理B;
}
```
この演算子を付けた場合、処理のどこだろうが、必ず戻り値として意図した戻し方ができる。  
明記しなければ、最後の処理に限定されてしまい、バグを埋め込むことになる。  
ちなみに、この例の場合は、処理Bは絶対に実行されないバグになる(明記したことでバグを埋め込むことになってしまった)。  

* 戻り値の種類  
  * voidコンテクスト  
    意味：戻り値がない。  
  * 変数コンテクスト  
    正式名は、スカラコンテクスト。  
  * 配列コンテクスト  
    正式名は、リストコンテクスト。  

```perl
hoge($test);		# 戻り値なし。

$boo = hoge($test);	# 戻り値がスカラコンテクスト。

@bar = hoge($test);	# 戻り値がリストコンテクスト。
($r1, $r2) = hoge($test);	# 戻り値がリストコンテクスト。
print( hoge($test) );		# 戻り値がリストコンテクスト。
```
これらの情報は、`wantarray`関数にて識別できる。  
（判別よりも識別の言葉が適切だよね？）  

* `wantarray`関数の戻り値  
  現在の関数から値を戻す場合の種類のこと。  
  ※これを有効活用するために、[**if修飾子**](#practicaluseConditionalifmodifier)を使う。  
  * `undef`  
    偽の未定義であるため、戻り値を返さない。  
    ※関数の呼び出し元が何も受け取らないことを意味する。  
  * `""`  
    偽だが定義済みであるため、スカラを返す。  
  * `1`  
    真であり定義済みである、リストを返す。  

<a name="functionReturnScalarList"></a>
<details><summary>関数からの戻り値の挙動確認(wantarray関数)</summary>

呼び出し側による戻り値の期待に沿った型で戻せる。  

以下、プログラム。
```perl
use v5.24;

sub func
{
	# ここは、サブルーチン
	my $boo = "本日は晴天なり。";
	my @bar = ("boo", "bar",);

	say "関数内部処理。";

	return @bar if wantarray();				# 呼び出し側が配列を期待する場合は配列で戻す。
	return $boo if defined(wantarray());	# 呼び出し側が変数を期待する場合は変数で戻す。
}

func();	# 戻り値を受け取らないため、何も返されない。
		#		関数内部処理。
		# は、出力された。

my $scalar = func();	# 戻り値の種類がスカラコンテクスト。
say $scalar;	# 本日は晴天なり。

my @list = func();	# 戻り値の種類がリストコンテクスト。
say "@list";	# boo bar
say $list[0];	# boo
say $list[1];	# bar
```

また、戻り値を常に受け取ってもらう前提のサブルーチンの場合、以下のように警告を出せる。
```perl
use v5.24;
use Carp;	# ←☆警告表示にはこれが必要。

sub function
{
	# ここは、サブルーチン。
	say "戻り値受け取り警告。";
	carp "戻り値は使うため、受け取るようにしましょう。";
}

function();
	# 以下、出力結果。
	#	戻り値は使うため、受け取るようにしましょう。 at 関数戻り値の種類.pl line 8.
	#	main::function() called at 関数戻り値の種類.pl line 11
	#	戻り値受け取り警告。	←☆警告後に処理が走る(上から順番に処理が動くわけではないって事)。
```

※警告を出すための関数呼び込み(要は、インクルード)が必須。  
付け忘れた場合、エラーが出る。  
```terminal
String found where operator expected at 関数戻り値の種類.pl line 7, near "carp "戻り値は使うため、受け取るようにしましょう。""
	(Do you need to predeclare carp?)
syntax error at 関数戻り値の種類.pl line 7, near "carp "戻り値は使うため、受け取るようにしましょう。""
Execution of 関数戻り値の種類.pl aborted due to compilation errors.
```

以下、関数の呼び出し元の特定関数利用プログラム。
```perl
use v5.24;

sub hoge {
	say "関数内";

	my ($package, $file, $line) = caller();

	return ($package, $file, $line);
}

my ($retpack, $retFile, $retLine) = hoge();
say $retpack;	# main	←☆呼び出し元のパッケージ。
say $retFile;	# 関数の呼び出し元.pl	←☆呼び出し元のコードを含んでいるファイルの名前。
say $retLine;	# 11	←☆呼び出し元のファイル内の行。
```

</details>

* スカラーコンテキスト(長音記号不要？)。  
  これは、普通に変数1つを戻り値扱いするため、気にすることはないだろう。  

* リストコンテキスト  
  これは、配列を戻すため、呼び出し側は注意する必要がある。  
  * 例1）`my $ret = &funcHoge();`  
  これは、配列の要素数を戻すことになっている。  
  そうなの？  
  そうなんだろうけど・・・。  
  * 例2）`my ($ret) = &funcHoge();`  
  これは、配列の1つ目の値を変数に代入している。  

※関数原型(関数プロトタイプ)宣言不要。  


<a name="subFunction2"></a>
#### [スコープ](https://perldoc.jp/docs/perl/5.10.0/perlfaq7.pod#Whats32the32difference32between32dynamic32and32lexical32-40static41-32scoping63-32Between32local40-41-32and32my40-41-63)
関数内だけで永続的な変数を使う場合は、`state`での変数宣言をする(v5.10以降)。  
`state 変数名;`  

ただし、リストコンテキスト(右辺のこと)で初期化することは出来ない。  
`state @配列名 = qw(値1, 値2);`  
しかし、実際はできるんだが・・・書籍の説明が古い？  
v5.24ではできないが、最新版では出来るのか。  
※[クロージャ](#practicaluseClosure)を使う場合は、変数生存期間を考慮すること。  

* ローカル変数。  
[local](https://perldoc.jp/func/local)宣言がずっとエラーになる。  
様式：
`local 変数名;`  
この形式で[宣言](https://perldoc.jp/docs/perl/5.16.1/perlsub.pod#Temporary32Values32via32local40-41)できるのは確かだ。  

その理由は、利用バージョンにある。  
[レキシカル変数](#subVariable1)(**my**)付きを強制するバージョンを利用する場合は、ローカル宣言ができないようだ。  

以下、ローカル変数の利用例）
```perl
$hoge = "本日は晴天なり。";
$count = 0;
$number = 0;

sub hoge {
	local $hoge = "本日はお日柄も良く";
	local $number  = 100;
	print $hoge . ' <$count：' . $count . '> <$number：' . "$number>\n";
}

$count++; $nubmer++;
print $hoge . '   <$count：' . "$count>\n";
		# 本日は晴天なり。   <$count：1>
$count++; $nubmer++;
&hoge();
		# 本日はお日柄も良く <$count：2> <$number：100>
$count++; $nubmer++;
print $hoge . '   <$count：' . "$count>\n";
		# 本日は晴天なり。   <$count：3>
```
無理して使う必要は無い・・・かな。  
しかし、上記リンク先での説明には、ローカル変数は3カ所で使わなければならない状況があるとのこと。  

※これらとは別に[パッケージ](#practicalusePackages)変数も存在する。  


<a name="subFunction999"></a>
#### 関数での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 標準的な関数  
  * [x] 可変長引数  
    Perlでは常に可変長になる。  
  * [x] [再帰関数](#findTheFactorialOfNChapter2Recursivefunction)  
    アルゴリズムの勉強で使っている。  
  * [ ] 高階関数  
    変数の応用部分で説明する？  
* オブジェクト指向  
  * [ ] クラスの定義  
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
  * [ ] ラムダ式(無名関数？)  

Perlでこれらがあるのか全く分からず。  
Perlでオブジェクト指向開発ができるだけでなく、そのやり方の本も出版されているぐらいだからあるのだろう。  
それを言えば、[C言語](https://www.shoeisha.co.jp/book/detail/9784798121130)でもオブジェクト指向プログラミングの書籍はあるからな。  

</details>

</details>


<a name="algorithmTextbookLearnedinPython"></a>
#### ☆アルゴリズムの勉強チャプタ概要☆
  <a name="algorithmTextbookLearnedinPythonChapter2"></a>
* [Chapter2 プログラミングの力を養う](#developProgrammingSkillsOverviewChapter2)  
  基礎的なプログラミングの力を養っていく。  
  例えば、配列利用の関数定義・繰り返し・再帰関数・条件分岐など。  
  以下、各項目(目次)。  
  [x] [平均値を求める。](#findTheAverageValueChapter2)  
  [x] [1からnまで足し合わせる。](#addFrom1tonChapter2)  
  [x] [九九の式を出力する。](#outputTheMultiplicationTableChapter2)  
  [x] [素数を求める。](#findAPrimeNumberChapter2)  
  [x] [nの階乗を求める。](#findTheFactorialOfNChapter2)  
  [x] [エラトステネスの篩](#eratosthenesSieveChapter2)  
  [x] [n進法を理解する。](#understandnAryNotationChapter2)  
  <a name="algorithmTextbookLearnedinPythonChapter3"></a>
* [Chapter3 データ構造を学ぶ](#learnDataStructuresOverviewChapter3)  
  今までに勉強した配列(リスト)を用いた発展を遂げる。  
  ※今回利用するリストはアルゴリズム(概念)用語であり、Pythonで用いているリスト(配列)という用語とは別物。  
  ※例外処理(`try〜except〜finally`)の説明をしている(いずれ基礎知識として勉強に組み込む必要がある？)。  
  以下、各項目(目次)。  
  [x] [スタック](#stackChapter3)  
  [x] [キュー](#queueChapter3)  
  [x] [リスト](#listChapter3)  
  [x] [木](#woodChapter3)  
  [x] [グラフ](#graphChapter3)  
  [x] [スタックとキューを扱う。](#stacksAndQueuesChapter3)  
  [x] [データを保存する。](#saveTheDataChapter3)  
  <a name="algorithmTextbookLearnedinPythonChapter4"></a>
* [Chapter4 サーチ](#searchOverviewChapter4)  
  複数データから目的地を探し出すこと。  
  ※有名な探索アルゴリズムのみに限定している。  
  以下、各項目(目次)。  
  [線形探索](#linearSearchChapter4)  
  [二分探索](#binarySearchChapter4)  
  [木探索](#treeExplorationChapter4)  
  [計算量について知る](#knowAboutComputationalComplexityChapter4)  
  [ランダウの記号](#landauSignChapter4)  
  [数当てゲーム](#numberGuessingGameChapter4)  
  [ビット演算を学ぶ](#learnBitwiseOperationsChapter4)  
  <a name="algorithmTextbookLearnedinPythonChapter5"></a>
* [Chapter5 ソート](#sortOverviewChapter5)  
  一定の規則に従い、並び替えること。  
  ※有名な並べ替えアルゴリズムのみ。  
  以下、各項目(目次)。  
  [選択ソート](#selectionSortChapter5)  
  [バブルソート](#bubbleSortChapter5)  
  [挿入ソート](#insertionSortChapter5)  
  [クイックソート](#quickSortChapter5)  
  [マージソート](#mergeSortChapter5)  
  [ヒープソート](#heapsortChapter5)  
  [クイックソートの再起の過程を出力する。](#outputTheProcessOfQuicksortRecurrenceChapter5)  
  [再帰関数を用いたマージソート。](#mergeSortUsingARecursiveFunctionChapter5)  
  [プログラミング言語用のソート・ヒープ・キュー関数の使い方。](#howToUsePythonSortInstructionsAndHeapqModuleChapter5)  
  [ソートの計算量と計算時間。](#sortCalculationComplexityAndCalculationTimeChapter5)  
  <a name="algorithmTextbookLearnedinPythonChapter6"></a>
* [Chapter6 ハッシュ](#hashOverviewChapter6)  
  ハッシュとは、データから算出した小さな値のこと。  
  今回は、そのハッシュとしての値を算出する方法を勉強する。  
  以下、各項目(目次)。  
  [ハッシュとは。](#whatIsAHashChapter6)  
  [ハッシュ関数](#hashFunctionChapter6)  
  [ハッシュテーブル](#hashTableChapter6)  
  [衝突を回避する。](#avoidCollisionsChapter6)  
  [暗号学的ハッシュ関数](#cryptographicHashFunctionChapter6)  
  <a name="algorithmTextbookLearnedinPythonChapter7"></a>
* [Chapter7 さまざまなアルゴリズムを学ぶ](#learnVariousAlgorithmsOverviewChapter7)  
  アルゴリズムを勉強する上で必ず関わるアルゴリズムになる。  
  むしろ、ここまで勉強できてアルゴリズムを勉強したと言えるのではないだろうか。  
  以下、各項目(目次)。  
  [ユークリッドの互除法](#euclideanAlgorithmChapter7)  
  [文字列探索](#stringSearchChapter7)  
  [アルゴリズムを理解するヒント(処理の過程の出力)。](#tipsForUnderstandingTheAlgorithmChapter7)  
  <a name="algorithmTextbookLearnedinPythonChapter8"></a>
* [Chapter8 アルゴリズムを見える化する](#visualizeTheAlgorithmOverviewChapter8)  
  今回のアルゴリズムを勉強することで、アルゴリズム(もしくはデータ)を可視化する方法を勉強できる。  
  以下、各項目(目次)。  
  [n次関数の曲線を描く。](#drawACurveOfTheNthOrderFunctionChapter8)  
  [フラクタル図形を描く。](#drawAFractalFigureChapter8)  
  [迷路を解く過程を描く。](#drawTheProcessOfSolvingTheMazeChapter8)  
  [アルゴリズムを使い分ける。](#useDifferentAlgorithmsChapter8)  
  [マンデルブロー集合を描こう。](#letsDrawTheMandelbrotSetChapter8)  


<a name="developProgrammingSkillsOverviewChapter2"></a>
### プログラミングの力を養う
基礎的なプログラミングの力を養っていく。  

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="findTheAverageValueChapter2"></a>
#### 平均値を求める。
勉強内容はPythonと基本同じ。  
それをPerl用に移植する。  

<details><summary>展開</summary>

* ルールもPythonと同じ。  
  * 点数を配列で定義する。  
    `my @score = (70, 98, 92, 88, 64);`  
  * `for`を用いる。  

```Perl
use v5.24;

my @score = (70, 98, 92, 88, 64);	# 配列に入っている数字を使い、合計点及び平均点を求める。

my $total;	# この変数に合計点を入れる。
for ( @score ) { # 別解：for my $value ( @score ) {	←☆取り出した値を用意した変数に代入してもいい(むしろそうしたほうが処理速度は上がる)。
	$total += $_;	# 合算。
}
my $average = $total / @score;	# 平均点を求める(合計÷個数)。
	#	`my $count = @score;`	←☆配列の個数を取り出して使ってもいい。
	#	別解：my $average = $total / $count;

say "合計点：$total";	# 合計点：412
say "平均点：$average";	# 平均点：82.4
```
Pythonより作りやすい言語ではある。  
しかし、暗黙的な`$_`を多用した場合、保守できないのがPerlなんだよな・・・。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="addFrom1tonChapter2"></a>
#### 1からnまで足し合わせる。
勉強内容はPythonと基本は同じ。  
それをPerl用に移植するだけのこと。  

<details><summary>基本内容</summary>

* ルールもPythonと同じだが、関数は定義する。  
  * `for`を用いる。  
  * ~~関数は定義しない~~。  

```Perl
sub addup1() {
	my $total;	# この変数に合計点を入れる。
	for ( 1..10 ) {
		# 以下、合算。
		$total += $_;
	}

	return $total;
}
say &addup1();	# 55
```

* ルール2  
  * nまでの値を関数の引数で受け取る。  
  * 関数内で合算した結果をreturnで返す。  
    あぁルール1でやったことだよ・・・。  

```Perl
sub addup2() {
	my ($argnum) = @_;
	my $start = 1;
	my $total;
	if ( $argnum =~ /^[0-9]+$/ ) {
		;
	}
	else {
		$start = $argnum = 0;
	}
	for ( $start..$argnum ) {
		$total += $_;
	}

	return $total;
}

say &addup2();	# 0
say &addup2(10);	# 55
say &addup2('a');	# 0
```

* ルール3  
  * 工夫して計算する。  
  * (初めの数+終わりの数)*(足し合わせる個数/2)  

```Perl
sub addup3() {
	my ($argnum) = @_;
	my $start = 1;
	if ( $argnum =~ /^[0-9]+$/ ) {
		;
	}
	else {
		$start = $argnum = 0;
	}
	my $total = ($start+$argnum)*$argnum/2;

	return $total;
}

say &addup3();	# 0
say &addup3(10);	# 55
say &addup3('a');	# 0
say &addup3(10, 20);	# 55
```

</details>

* 作業ルール。  
  * 「カール・フリードリヒ・ガウス」に倣え。  
  * 開始の数字 ＜ 終了の数字。  
    要は、nからmまで足し合わせる。  
    * 開始の数字を任意にする。  
    * 終了の数字を任意にする。  

<details><summary>展開</summary>

以下、実際のプログラム。
```Perl
sub AddupGauss() {
	my ($start, $end) = @_;
	if ( scalar(@_) == 2 ) {
		# 引数が2つある場合の代入方法。
		($start, $end) = @_;
	}
	elsif ( scalar(@_) == 1 ) {
		($end) = @_;
		$start = 1;
	}
	if ( $start =~ /^[0-9]+$/ && $end =~ /^[0-9]+$/ ) {
		;
	}
	else {
		$start = $end = 0;
	}
	my $total = ($start+$end)*$end/2;

	return $total;
}

say &AddupGauss();	# 0
say &AddupGauss(10);	# 55
say &AddupGauss('a');	# 0
say &AddupGauss(1, 10);	# 55
say &AddupGauss(1, 100);	# 5050
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="outputTheMultiplicationTableChapter2"></a>
#### 九九の式を出力する。
Pythonでやったように、九九の式を出すのではなく、九九表を出すことにする。  
ルールはPythonと同じ。  

<details><summary>展開</summary>

* 作業ルール。  
  * 二重ループを使う。  

以下、いつも通りの九九表出力。
```Perl
sub kukuTable() {
	for my $ii ( 1..9 ) {
		for my $jj ( 1..9 ) {
			printf("%3d", $ii * $jj);
		}
		say;
	}

	return 0;
}

&kukuTable();
```

```text
  1  2  3  4  5  6  7  8  9
  2  4  6  8 10 12 14 16 18
  3  6  9 12 15 18 21 24 27
  4  8 12 16 20 24 28 32 36
  5 10 15 20 25 30 35 40 45
  6 12 18 24 30 36 42 48 54
  7 14 21 28 35 42 49 56 63
  8 16 24 32 40 48 56 64 72
  9 18 27 36 45 54 63 72 81
```
九九表完成。

</details>

`sprintf`は、今回初めて使った。  

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="findAPrimeNumberChapter2"></a>
#### 素数を求める。
素数とは、1とその数以外に約数を持たない2以上の自然数のこと。  

Pythonに倣い、試す数は**2〜2分のn**までの数で割ることを調べる方法をとる。  
例えば、10を調べる場合、その半分より大きい数(**6**・**7**・**8**・**9**)では、10を割ることが出来ない。  
そのことを利用した方法で素数を求める。  
後日、[エラトステネスの篩](#eratosthenesSieveChapter2)を使った効率のいいアルゴリズムを勉強する。  

<details><summary>展開</summary>

* 素数を求めるルール  
  * 二重ループを使う。  
  * 2から2分のnまでの数で割る。  
    ※それらの数で割り切れなければ素数。  

```perl
sub prime() {
	for my $ii ( 2..100 ) {
		# 商を求める演算子の代わりに、小数点部分を切り落とす処理としてintにキャストする。
		my $hh = int($ii / 2);
		# 真偽値はないため、普通に文字列を使う。
		my $ff = 'True';
		for my $jj ( 2..$hh ) {
			if ( ($ii % $jj) == 0 ) {
				# 真偽値がないため、0をFalseとして扱う。
				$ff = 0;
				last;
			}
		}
		if ($ff eq 'True') {
			print($ii . ",");
		}
	}

	return 0;
}

&prime();
say;
```

以下、実行結果。
```terminal
2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,
```
[比較演算子](#subConditional3)の扱いにてんやわんやする。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="findTheFactorialOfNChapter2"></a>
#### nの階乗を求める。
**階乗とは**
1からnまでの全ての整数の積をnの階乗という。  

<a name="findTheFactorialOfNChapter2Recursivefunction"></a>
<details><summary>再帰関数</summary>

**再帰関数**
関数内から自身の関数を呼び出すことを再帰処理という。
また、その呼び出す仕組みの関数を再帰関数という。  

以下、再帰関数例）
```perl
sub factorial() {
	my $word = shift @_;
	my $num = length($word);
	if ( $num > 0 ) {
		factorial(substr($word, 0, $num-1));
	}
	printf("再帰関数%d回目の実行及び出力内容：%s\n", $num, $word);
	return 0
}
&factorial("hoge");
```

以下、出力結果。
```terminal
再帰関数0回目の実行及び出力内容：
再帰関数1回目の実行及び出力内容：h
再帰関数2回目の実行及び出力内容：ho
再帰関数3回目の実行及び出力内容：hog
再帰関数4回目の実行及び出力内容：hoge
```

</details>

<details><summary>展開</summary>

* ルール1  
  再帰関数を使わない。  
  * 関数定義は行わない(行う)。  
  * `for`を使う。  

以下、ルール1のプログラム。
```perl
sub factorial2() {
	my $arg = shift @_;
	my $sum = 1;
	if ( $arg == 0 ) {
		$arg = 0;
	}
	for ( my $ii = $arg; $ii > 0; $ii-- ) {
		$sum = $sum * $ii;
	}
	say "${arg}! =" . $sum;
}

&factorial2(10);
```

以下、実行結果。
```terminal
10! =3628800
```

* ルール2  
  再帰関数を使う。  
  * 再帰関数の定義ルール  
    * `n = 0`
      **n! = 1**  
    * `n > 0`
      **n! = n * (n-1) * (n-2) * ・・・ * 2 * 1**
      nから1引いた数を掛け、さらに1づつ引き続けながらnが1にまるまで続ける。  

以下、20の階乗の結果のみを求めている。
```perl
sub factorial() {
	my $arg = shift @_;
	my $ret;
	if ( $arg == 0 ) {
		$ret = 1;
	}
	else {
		$ret = $arg * &factorial($arg-1);
	}

	return $ret
}

say &factorial(20);
```

以下、実行結果。
```terminal
2432902008176640000
```
他のプログラミング言語とちゃんぽんで進めるのは間違っていることを実感している・・・が、やめられない。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="eratosthenesSieveChapter2"></a>
#### エラトステネスの篩
効率よく素数を求めることができるアルゴリズムのこと。  


<details><summary>Perlプログラム</summary>

```perl
sub eratosthenes_sieve() {
	my ($eratosthenes, @argprime) = @_;

	for ( my $ii = ($eratosthenes + $eratosthenes); $ii <= $#argprime; $ii += $eratosthenes ) {
		$argprime[$ii] = "false";
	}
	say "$eratosthenesの倍数をふるい落とした。";
	&eratosthenes_table( @argprime );
	while ( $eratosthenes < $#argprime ) {
		$eratosthenes++;
		if ( $argprime[$eratosthenes] eq "true" ) {
			last;
		}
	}
	return ($eratosthenes, @argprime);
}

sub eratosthenes_table() {
	my @argprime = @_;
	my $outputTable = "";

	my $forvaluemax = @argprime;
	for my $ii ( 0..$#argprime ) {
		if ( $argprime[$ii] eq "true" ) {
			$outputTable .= sprintf("%2s, ", $ii);
		}
		else {
			$outputTable .= sprintf("／, ");
		}
		if ( ($ii % 10) == 9 ) {
			$outputTable .= sprintf("\n");
		}
	}
	say $outputTable =~ s/\s*$//mgr;
	say;
}

sub prime_eratosthenes() {
	my @prime;	# 配列宣言
	$prime[99] = 0;
	foreach my $ii ( 2..$#prime ) {
		$prime[$ii] = "true";	# 要素を真にする(0以外もしくは空文字以外を代入)。
	}

	# ふるい落とし始める最初の値を用意する。
	my $eratosthenes = 2;
	&eratosthenes_table( @prime );
	while ( $eratosthenes < 10 ) {	# √99 まで行う。
		($eratosthenes, @prime) = &eratosthenes_sieve( $eratosthenes, @prime );
	}
}
&prime_eratosthenes();
```

</details>

<details><summary>Perlプログラムの出力結果</summary>

以下、出力結果。
```text
エラトステネスの篩
／, ／,  2,  3,  4,  5,  6,  7,  8,  9,
10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
20, 21, 22, 23, 24, 25, 26, 27, 28, 29,
30, 31, 32, 33, 34, 35, 36, 37, 38, 39,
40, 41, 42, 43, 44, 45, 46, 47, 48, 49,
50, 51, 52, 53, 54, 55, 56, 57, 58, 59,
60, 61, 62, 63, 64, 65, 66, 67, 68, 69,
70, 71, 72, 73, 74, 75, 76, 77, 78, 79,
80, 81, 82, 83, 84, 85, 86, 87, 88, 89,
90, 91, 92, 93, 94, 95, 96, 97, 98, 99,

2の倍数をふるい落とした。
／, ／,  2,  3, ／,  5, ／,  7, ／,  9,
／, 11, ／, 13, ／, 15, ／, 17, ／, 19,
／, 21, ／, 23, ／, 25, ／, 27, ／, 29,
／, 31, ／, 33, ／, 35, ／, 37, ／, 39,
／, 41, ／, 43, ／, 45, ／, 47, ／, 49,
／, 51, ／, 53, ／, 55, ／, 57, ／, 59,
／, 61, ／, 63, ／, 65, ／, 67, ／, 69,
／, 71, ／, 73, ／, 75, ／, 77, ／, 79,
／, 81, ／, 83, ／, 85, ／, 87, ／, 89,
／, 91, ／, 93, ／, 95, ／, 97, ／, 99,

3の倍数をふるい落とした。
／, ／,  2,  3, ／,  5, ／,  7, ／, ／,
／, 11, ／, 13, ／, ／, ／, 17, ／, 19,
／, ／, ／, 23, ／, 25, ／, ／, ／, 29,
／, 31, ／, ／, ／, 35, ／, 37, ／, ／,
／, 41, ／, 43, ／, ／, ／, 47, ／, 49,
／, ／, ／, 53, ／, 55, ／, ／, ／, 59,
／, 61, ／, ／, ／, 65, ／, 67, ／, ／,
／, 71, ／, 73, ／, ／, ／, 77, ／, 79,
／, ／, ／, 83, ／, 85, ／, ／, ／, 89,
／, 91, ／, ／, ／, 95, ／, 97, ／, ／,

5の倍数をふるい落とした。
／, ／,  2,  3, ／,  5, ／,  7, ／, ／,
／, 11, ／, 13, ／, ／, ／, 17, ／, 19,
／, ／, ／, 23, ／, ／, ／, ／, ／, 29,
／, 31, ／, ／, ／, ／, ／, 37, ／, ／,
／, 41, ／, 43, ／, ／, ／, 47, ／, 49,
／, ／, ／, 53, ／, ／, ／, ／, ／, 59,
／, 61, ／, ／, ／, ／, ／, 67, ／, ／,
／, 71, ／, 73, ／, ／, ／, 77, ／, 79,
／, ／, ／, 83, ／, ／, ／, ／, ／, 89,
／, 91, ／, ／, ／, ／, ／, 97, ／, ／,

7の倍数をふるい落とした。
／, ／,  2,  3, ／,  5, ／,  7, ／, ／,
／, 11, ／, 13, ／, ／, ／, 17, ／, 19,
／, ／, ／, 23, ／, ／, ／, ／, ／, 29,
／, 31, ／, ／, ／, ／, ／, 37, ／, ／,
／, 41, ／, 43, ／, ／, ／, 47, ／, ／,
／, ／, ／, 53, ／, ／, ／, ／, ／, 59,
／, 61, ／, ／, ／, ／, ／, 67, ／, ／,
／, 71, ／, 73, ／, ／, ／, ／, ／, 79,
／, ／, ／, 83, ／, ／, ／, ／, ／, 89,
／, ／, ／, ／, ／, ／, ／, 97, ／, ／,

以上。
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="understandnAryNotationChapter2"></a>
#### n進法を理解する。
アルゴリズムの1つとして勉強することではない。  
普通の一般説明。  

<details><summary>展開</summary>

```perl
use v5.24;

sub main() {
	my $comma = $,;	←☆特殊変数を一時保存。
	$, = ', ';	←☆今のままではカンマ区切りが詰められてしまうため、コードが見やすいように変更した。
	say "2進数リテラル";
	say 0b11111111, 0b0, 0b10101010, -0b1, 0b1, 0b1001101000110010011101110;
	# 出力結果：255, 0, 170, -1, 1, 20210926

	say "8進数リテラル";
	say 0377, 00, 0252, -01, 01, 0115062356;
	# 出力結果：255, 0, 170, -1, 1, 20210926

	say "10進数リテラル";
	say 255, 0, 170, -1, 1, 20210926;
	# 出力結果：255, 0, 170, -1, 1, 20210926

	say "16進数リテラル";
	say 0xff, 0x00, 0xAA, -0x1, 0x1, 0x13464EE;
	# 出力結果：255, 0, 170, -1, 1, 20210926
	$, = $comma;	←☆特殊変数を戻す。
}
&main();
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)


<a name="learnDataStructuresOverviewChapter3"></a>
### データ構造を学ぶ
基本的には、配列を用いて、データ構造を構築する。  

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="stackChapter3"></a>
#### スタック
後入れ先出し法。  
後から入れたデータを先に取り出す。  
入れることを"Push"と言い、取り出すことを"Pop"と言う。  

<details><summary>展開</summary>

以下、スタックアルゴリズム用プログラム。
```perl
use v5.24;

sub push() {
	# 第2引数をリファレンスとして受け取る。
	my ( $ii, $stack) = @_;

	push @$stack, $ii;
}

sub pop() {
	# 第1引数をリファレンスとして受け取る。
	my ( $stack) = @_;

	if (@$stack <= 0) {
		return "取り出すデータが存在しません。";
	}
	else {
		return pop @$stack;
	}
}

sub main() {
	my @stack;

	say "1. 0から3までを追加";
	for my $ii ( 0..3 ) {
		&push($ii, \@stack);
	}
	say "2. 99を追加";
	&push(99, \@stack);
	say "3. 5から9までを追加";
	for my $ii ( 5..9 ) {
		&push($ii, \@stack);
	}
	say "-- 取り出し開始 --";
	for my $ii ( 0..10 ) {
		my $data = &pop(\@stack);
		say "取り出したデータ：", $data;
	}
	say "-- 取り出し終了 --";
}
&main();
```
Perlで関数にまとめるのが馬鹿らしいほど間抜けなプログラムになっている。  

以下、出力結果。
```terminal
1. 0から3までを追加
2. 99を追加
3. 5から9までを追加
-- 取り出し開始 --
取り出したデータ：9
取り出したデータ：8
取り出したデータ：7
取り出したデータ：6
取り出したデータ：5
取り出したデータ：99
取り出したデータ：3
取り出したデータ：2
取り出したデータ：1
取り出したデータ：0
取り出したデータ：取り出すデータが存在しません。
-- 取り出し終了 --
```
※通常のアルゴリズムの勉強用に作成したプログラムはある([**algorithmStack.pl**](./Pythonで学ぶアルゴリズムの教科書\ 一生モノの知識と技術を身につける/chapter3_データ構造を学ぶ/1.スタック/algorithmStack.pl))。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="queueChapter3"></a>
#### キュー
**キュー(queue)**とは、最初に入れたデータを最初に取り出すこと。  
それを先入れ先出し(First In First Out)と言い、**FIFO**と略す。  

<details><summary>展開</summary>

以下、キュープログラム。
```perl
use v5.24;

sub enqueue() {
	# データ投入。
	my ( $ii, $enqueue) = @_;

	# 以下、末尾に追加する。
	push @$enqueue, $ii;
}

sub dequeue() {
	# データ取り出し。
	my ( $dequeue) = @_;

	if (@$dequeue <= 0) {
		return "取り出すデータが存在しません。";
	}
	else {
		# 以下、先頭から取り出す。
		return shift @$dequeue;
	}
}

sub main() {
	my @queue;

	for my $ii ( 0..3 ) {
		&enqueue($ii, \@queue);
	}
	&enqueue("途中に追加。", \@queue);
	for my $ii ( 4..5 ) {
		&enqueue($ii, \@queue);
	}
	&enqueue("最後に追加。", \@queue);
	for my $ii ( 0..8 ) {
		my $data = &dequeue(\@queue);
		say "取り出したデータ：", $data;
	}
}
&main();
```

以下、出力結果。
```terminal
取り出したデータ：0
取り出したデータ：1
取り出したデータ：2
取り出したデータ：3
取り出したデータ：途中に追加。
取り出したデータ：4
取り出したデータ：5
取り出したデータ：最後に追加。
取り出したデータ：取り出すデータが存在しません。
```
アルゴリズムの勉強としておかしなプログラムだと思うが、あるものは使わなければならない(車輪の再開発はしません)。  
※上記のプログラムは、末尾から入れて、先頭を取り出している。  
逆に、先頭から入れて、末尾から取り出すこともできるが、処理速度が[低下](#subArrangement2)するため、止めた方が良いだろう。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="listChapter3"></a>
#### リスト
データ格納変数とそのデータと繋ぐ変数を1つにしたのがノードであり、そのノードがいくつも繋がっている状態のこと。  
繋ぎ方には種類があり、今回は**片方向リスト**を採用する。  
例）**データ1--->データ2--->データ3--->End**  
しかし、それでは普通のアルゴリズムになってしまうため、そんなものを用いずに、普通にPerl言語特有の機能を活用することにした。  

<details><summary>展開</summary>

以下、プログラム。
```perl
use v5.24;

sub add_list() {
	# データ投入。
	my ( $listdata, $ii ) = @_;

	# 以下、末尾に追加する。
	push @$listdata, $ii;
}

sub del_list() {
	# データ削除。
	my ( $listdata, $data) = @_;
	my @datalist = @$listdata;	# シャローコピー(浅い複製)。

	if (@$listdata <= 0) {
		return say "リストデータ存在せず。";
	}
	else {
		my $listdataIndex = -1;
		# while( my ($index, $value) = each @$listdata ){
		while( my ($index, $value) = each @datalist ){
			if ( "$value" eq "$data" ) {
				$listdataIndex = $index;
				last;	←☆シャローコピーではあるが、リファレンスカウントから解放された(★根本の解決方法を知りたい)。
			}
		}
		if ( $listdataIndex == -1 ) {
			say "指定データ(" . $data . ")存在せず。";
			return -1;
		}
		else {
			splice @$listdata, $listdataIndex, 1;
		}

		return @datalist;
	}
}

sub put_list() {
	my ($datalist) = @_;

	foreach my $value (@$datalist) {
		print "$value--->";
	}
	say "EOF";
}

sub main() {
	my @datalist;

	print "空表示：\n　　";
	&put_list(\@datalist);
	print "空削除：\n　　";
	&del_list(\@datalist, 0);

	for my $ii ( 0..3 ) {
		&add_list(\@datalist, $ii);	←☆最初のデータを追加。
	}
	&add_list(\@datalist, "bar");	←☆途中に文字列データを1件追加。
	for my $ii ( 4..5 ) {
		&add_list(\@datalist, $ii);	←☆2件のデータを追加。
	}
	&add_list(\@datalist, "boo");	←☆最後に文字列を追加。

	print "完全：\n　　";
	&put_list(\@datalist);
	print "3削除：\n　　";
	&del_list(\@datalist, 3);
	&put_list(\@datalist);
	print "bar削除：\n　　";
	&del_list(\@datalist, "bar");
	&put_list(\@datalist);
	print "先頭削除：\n　　";
	&del_list(\@datalist, 0);
	&put_list(\@datalist);
}
&main();
```

以下、出力結果。
```terminal
空表示：
　　EOF
空削除：
　　リストデータ存在せず。
完全：
　　0--->1--->2--->3--->bar--->4--->5--->boo--->EOF
3削除：
　　0--->1--->2--->bar--->4--->5--->boo--->EOF
bar削除：
　　0--->1--->2--->4--->5--->boo--->EOF
先頭削除：
　　1--->2--->4--->5--->boo--->EOF
```
ループ処理を途中で抜け出すことで処理速度の向上を図りたかったが、そうした場合リファレンスカウントが生きたままになり、リファレンス利用が仇になり、バグも生む。  
これの解決方法はないのだろうか。  
数件だから全件走査も問題ないが、膨大な数になった場合、極端に処理速度が落ちるだろう(かろうじて解決策は施しているが・・・)。  

個人的にはシャローコピーに見えない。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="woodChapter3"></a>
#### 木
[リスト](#listChapter3)のようにノードがあり、そのノードにデータとそれを繋ぐ情報を持つ。  
繋ぎ方は木を逆さまにしような形として、頂点を根とし、下に向けて2種類の枝を伸ばし、それぞれ葉が付く。
そして、その葉から枝が2種類下に伸び、それぞれ葉が付く。
それを繰り返す。  

<details><summary>展開</summary>

以下、プログラム。
```perl
use v5.24;

my $LEFT = 0;	# 左ノード番号用定数
my $RIGHT = 1;	# 右ノード番号用定数
my $DATA = 2;	# データ値用定数

sub tree() {
	my $node = shift;
	say "指定番号のノード調査(入力なしのEnter押下にてプログラム終了)。";
	my $MAX = @$node;	# 2次元配列の個数が取得できる？

	while(){	# 無限ループ
		my $inputNumber = <STDIN>;	# ユーザからの入力用ファイルハンドル
		chomp $inputNumber;
		if( $inputNumber eq undef ) {
			# 空文字列(undef)の場合、プログラム終了。
			last;
		}
		elsif( $inputNumber =~ /[\D]+/ ) {
			# 数字以外の文字が1個以上来た場合、処理を先頭に戻すことにした(正規表現での切り分け)。
			say "入力値($inputNumber)は数字のみ。";
			next;
		}
		if( 0 <= $inputNumber and $inputNumber < $MAX){
			say "node$inputNumberの値は$node->[$inputNumber][$DATA]";
			my $leftNumber = $node->[$inputNumber][$LEFT];
			# undefの場合、偽になるため、以下の状態(変数のみ)でも問題ない(混乱するか、見にくくなるけど)。
			#	ただし、0が変数に入っていた場合も偽になるため、バグとして問題になる。
			if( $leftNumber ){
				say "左の葉は$node->[$leftNumber][$DATA]";
			}
			else{
				say "左の葉は存在しない。";
			}
			my $rightNumber = $node->[$inputNumber][$RIGHT];
			if( defined $rightNumber ){
				# 変数に値が入っている場合、真になる(そのため、以下が出力される)。
				say "右の葉は$node->[$rightNumber][$DATA]";
			}
			else{
				say "右の葉は存在しない。";
			}
		}
		else{
			say "0から" . ($MAX - 1) . "の範囲に納めること。";
		}
	}
}

sub main() {
	# 以下、2次元配列。
	my $nodeData = [
			[1,	2,	10],
			[3,	4,	20],
			[5,	undef,	30],
			[undef,	undef,	40],
			[6,	7,	50],
			[undef,	undef,	60],
			[undef,	undef,	70],
			[undef,	undef,	80],
		];

	&tree($nodeData);
}
&main();
```

以下、実行結果。
```terminal
$ perl algorithmTree.pl
指定番号のノード調査(入力なしのEnter押下にてプログラム終了)。
0
node0の値は10
左の葉は20
右の葉は30
1
node1の値は20
左の葉は40
右の葉は50
2
node2の値は30
左の葉は60
右の葉は存在しない。
3
node3の値は40
左の葉は存在しない。
右の葉は存在しない。
4
node4の値は50
左の葉は70
右の葉は80
5
node5の値は60
左の葉は存在しない。
右の葉は存在しない。
6
node6の値は70
左の葉は存在しない。
右の葉は存在しない。
7
node7の値は80
左の葉は存在しない。
右の葉は存在しない。
8
0から7の範囲に納めること。
1a	←☆数字以外を含む。
入力値(1a)は数字のみ。
a1
入力値(a1)は数字のみ。	←☆数字以外を含む。
1a2
入力値(1a2)は数字のみ。	←☆数字以外を含む。
 	←☆半角スペース1つ入力。
入力値( )は数字のみ。
	←☆何も入力せずにエンターキー押下にて、終了した。
$
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="graphChapter3"></a>
#### グラフ
図のことではあるが、点とそれらを結ぶ線から成る図形の構造のこと。  
この、線で結ぶための基点になるのが既出のノードになる。  

* グラフの種類  
  * [無向グラフ](#graphChapter3Undirectedgraph)  
    双方向に繋がっているグラフのこと。  
  * [有向グラフ](#graphChapter3Directedgraph)  
    一方通行に繋がっているグラフのこと。  

<a name="graphChapter3Undirectedgraph"></a>
<details><summary>展開：無向グラフプログラム。</summary>

以下、無向グラフプログラム例）
```perl
use v5.24;

sub undirectedGraph() {
	my ($data, $node) = @_;

	foreach my $yy (0..4) {
		foreach my $xx ($yy..4) {
			if ( $data->[$yy][$xx] == 1 and $data->[$xx][$yy] == 1) {
				say($node->[$yy] . "<--->" . $node->[$xx]);
			}
		}
	}
}

sub main() {
	my $data = [	# 無名配列リファレンス(二次元配列)
			[0, 1, 1, 0, 0],
			[1, 0, 1, 1, 0],
			[1, 1, 0, 0, 1],
			[0, 1, 0, 0, 1],
			[0, 0, 1, 1, 0],
		];
	my $node = [
			"(0)",
			"(1)",
			"(2)",
			"(3)",
			"(4)",
		];
	&undirectedGraph($data, $node);
}
&main();
```
以下、出力結果。
```terminal
(0)<--->(1)
(0)<--->(2)
(1)<--->(2)
(1)<--->(3)
(2)<--->(4)
(3)<--->(4)
```

</details>

<a name="graphChapter3Directedgraph"></a>
<details><summary>展開：有向グラフプログラム。</summary>

以下、有向グラフプログラム例）
```perl
sub directedGraph() {
	my ( $data, $node, $arrow ) = @_;

	foreach my $yy (0..4) {
		foreach my $xx ($yy..4) {
			my $e1 = $data->[$yy][$xx];
			my $e2 = $data->[$xx][$yy];
			my $aa = $e1 + $e2*2;
			if ( $aa > 0 ) {
				say $node->[$yy] . $arrow->[$aa] . $node->[$xx];
			}
		}
	}
}

sub main() {
	my $data = [	# 無名配列リファレンス(2次元配列)
			[0, 1, 1, 0, 0],
			[0, 0, 1, 1, 0],
			[0, 0, 0, 0, 0],
			[0, 1, 0, 0, 1],
			[0, 0, 1, 1, 0],
		];
	my $node = [
			"(0)",
			"(1)",
			"(2)",
			"(3)",
			"(4)",
		];
	my $arrow = [
			"",
			"-->",
			"<--",
			"<->",
		];
	say "以下、有向グラフプログラム実行。";
	&directedGraph($data, $node, $arrow);
}
```
以下、出力結果。
```terminal
(0)-->(1)
(0)-->(2)
(1)-->(2)
(1)<->(3)
(2)<--(4)
(3)<->(4)
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="stacksAndQueuesChapter3"></a>
#### スタックとキューを扱う。
ここは、Python限定と言えるぐらいPythonモジュールを利用した箇所になる。  
PythonモジュールがあるぐらいだからPerlモジュールにもキューの名前がついたのはある。  

[Thread::Queue - スレッドセーフなキュー（待ち行列）](https://perldoc.jp/docs/modules/Thread-2.00/Thread/Queue.pod)
や、
[キュー: データの受け渡し](https://perldoc.jp/docs/perl/5.16.1/perlthrtut.pod#Queues:32Passing32Data32Around)
の2カ所で説明している(2つ目のは1つ目のを詳細にしたのかな？)。  

名前から判断するならば、スレッドに関係していることが予想できるため、ここでは取り扱わないことにした。  
全く別の勉強範囲に手を出す必要があるため、アルゴリズムの勉強から遠ざかってしまう。  

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="saveTheDataChapter3"></a>
#### データを保存する。
プログラム実行後もプログラムが生成したデータを保存するために、今回はファイルを用いて、書き出し・読み出しを行う。  
今まで散々してきたことだが、書籍がようやく私の行動に追いついてきたことになる。  

読み書き込み先は複数あれど今までのファイル向けに準ずる。  

<details><summary>展開：ファイル書き込みプログラム。</summary>

以下、ファイル書き込みプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub writefunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	# ファイル名のみ定義。
	my $filename = "$currentDir/file.txt";

	unless( -f $filename ) {
		say "ファイル作成前。";
	}

	say "ファイルを新規作成(既存上書き)する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	foreach( qw( 本日は 晴天なり。 ) ) {
		say $file_fh $_;	# ファイルへの書き込み。
	}
	close $file_fh;	# ファイルハンドル閉じる。

	if( -f $filename ) {
		say "ファイル作成成功。";
	}

	#say "ファイル削除。";
	#unlink $filename or warn "ファイル削除失敗($!)。";
	#unless( -f $filename ) {
	#	say "ファイルなし(削除済み)。";
	#}
}
&writefunc();
```

以下、作成作業。
```terminal
$ ll write.pl file.txt
ls: file.txt: No such file or directory	←☆ファイルなし。
-rwxr-xr-x  1 asakunotomohiro  staff  1003  1 25 16:49 write.pl*
$ perl write.pl	←☆プログラム実行。
ファイル作成前。
ファイルを新規作成(既存上書き)する。
ファイル作成成功。
$ cat file.txt	←☆作成後の内容を表示する。
本日は
晴天なり。
$
```
ファイル作成成功。  
作成と言うより、ファイルへの出力成功とも言える・・・だから作成か。  

</details>

<details><summary>展開：ファイル読み込みプログラム。</summary>

以下、ファイル読み込みプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub readfunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	# ファイル名のみ定義。
	my $filename = "$currentDir/file.txt";

	if( -f $filename ) {
		say "ファイルあり。";
	}

	say "ファイルを読み込む。";
	open my $file_fh, '<', $filename or die "$filenameのファイルオープン失敗($!)";
	while( defined(my $line = <$file_fh>) ) {
		chomp $line;	# 改行削除。
		say $. . "行目" . "内容：" . $line;	# ファイル内容を標準出力先に出力。
	}
	close $file_fh;

	#say "ファイル削除。";
	#unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -f $filename ) {
		say "ファイルなし(削除済み)。";
	}
}
&readfunc();
```
上記、`$.`は行数を表す。  
**defined**を噛ませることにより、最終行が0だけの場合も取りこぼしを防ぐことができる。  
また、今回**while**を使ったのは、通常利用としてであり、基本はこうすべき。  
**foreach**を使った場合は、ファイル内容を一度にメモリに読み込むため、処理が遅くなるだけでなく、メモリ不足の懸念が発生する(利点は並び替え・該当行かつ前後の行も対象・などのファイル全体が必要な場合に合致する)。  

以下、読み込み作業。
```terminal
$ ll read.pl file.txt
-rwxr-xr-x  1 asakunotomohiro  staff  973  1 25 17:09 read.pl*
-rw-r--r--  1 asakunotomohiro  staff   26  1 25 16:50 file.txt	←☆このファイルを読み込む。
$ cat file.txt	←☆ファイル内容確認。
本日は
晴天なり。
$ perl read.pl	←☆プログラム実行。
ファイルあり。
ファイルを読み込む。
1行目内容：本日は
2行目内容：晴天なり。
$
```
読み込み成功。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter3)


<a name="searchOverviewChapter4"></a>
### サーチ

* 各項目。  
  * [線形探索](#linearSearchChapter4)  
  * [二分探索](#binarySearchChapter4)  
  * [木探索](#treeExplorationChapter4)  
  * [計算量について知る](#knowAboutComputationalComplexityChapter4)  
  * [ランダウの記号](#landauSignChapter4)  
  * [数当てゲーム](#numberGuessingGameChapter4)  
  * [ビット演算を学ぶ](#learnBitwiseOperationsChapter4)  

<a name="linearSearchChapter4"></a>
#### 線形探索

<a name="binarySearchChapter4"></a>
#### 二分探索

<a name="treeExplorationChapter4"></a>
#### 木探索

<a name="knowAboutComputationalComplexityChapter4"></a>
#### 計算量について知る

<a name="landauSignChapter4"></a>
#### ランダウの記号

<a name="numberGuessingGameChapter4"></a>
#### 数当てゲーム

<a name="learnBitwiseOperationsChapter4"></a>
#### ビット演算を学ぶ

<a name="sortOverviewChapter5"></a>
### ソート

* 各項目。  
  * [選択ソート](#selectionSortChapter5)  
  * [バブルソート](#bubbleSortChapter5)  
  * [挿入ソート](#insertionSortChapter5)  
  * [クイックソート](#quickSortChapter5)  
  * [マージソート](#mergeSortChapter5)  
  * [ヒープソート](#heapsortChapter5)  
  * [クイックソートの再起の過程を出力する。](#outputTheProcessOfQuicksortRecurrenceChapter5)  
  * [再帰関数を用いたマージソート。](#mergeSortUsingARecursiveFunctionChapter5)  
  * [プログラミング言語用のソート・ヒープ・キュー関数の使い方。](#howToUsePythonSortInstructionsAndHeapqModuleChapter5)  
  * [ソートの計算量と計算時間。](#sortCalculationComplexityAndCalculationTimeChapter5)  

<a name="selectionSortChapter5"></a>
#### 選択ソート

<a name="bubbleSortChapter5"></a>
#### バブルソート

<a name="insertionSortChapter5"></a>
#### 挿入ソート

<a name="quickSortChapter5"></a>
#### クイックソート

<a name="mergeSortChapter5"></a>
#### マージソート

<a name="heapsortChapter5"></a>
#### ヒープソート

<a name="outputTheProcessOfQuicksortRecurrenceChapter5"></a>
#### クイックソートの再起の過程を出力する。

<a name="mergeSortUsingARecursiveFunctionChapter5"></a>
#### 再帰関数を用いたマージソート。

<a name="howToUsePythonSortInstructionsAndHeapqModuleChapter5"></a>
#### プログラミング言語用のソート・ヒープ・キュー関数の使い方。
Python限定にしたくなかったが、他のプログラミング言語にはない可能性がある。  

<a name="sortCalculationComplexityAndCalculationTimeChapter5"></a>
#### ソートの計算量と計算時間。

<a name="hashOverviewChapter6"></a>
### ハッシュ

* 各項目。  
  * [ハッシュとは。](#whatIsAHashChapter6)  
  * [ハッシュ関数](#hashFunctionChapter6)  
  * [ハッシュテーブル](#hashTableChapter6)  
  * [衝突を回避する。](#avoidCollisionsChapter6)  
  * [暗号学的ハッシュ関数](#cryptographicHashFunctionChapter6)  

<a name="whatIsAHashChapter6"></a>
#### ハッシュとは。

<a name="hashFunctionChapter6"></a>
#### ハッシュ関数

<a name="hashTableChapter6"></a>
#### ハッシュテーブル

<a name="avoidCollisionsChapter6"></a>
#### 衝突を回避する。

<a name="cryptographicHashFunctionChapter6"></a>
#### 暗号学的ハッシュ関数

<a name="learnVariousAlgorithmsOverviewChapter7"></a>
### さまざまなアルゴリズムを学ぶ

* 各項目。  
  * [ユークリッドの互除法](#euclideanAlgorithmChapter7)  
  * [文字列探索](#stringSearchChapter7)  
  * [アルゴリズムを理解するヒント(処理の過程の出力)。](#tipsForUnderstandingTheAlgorithmChapter7)  

<a name="euclideanAlgorithmChapter7"></a>
#### ユークリッドの互除法

<a name="stringSearchChapter7"></a>
#### 文字列探索

<a name="tipsForUnderstandingTheAlgorithmChapter7"></a>
#### アルゴリズムを理解するヒント(処理の過程の出力)。

<a name="visualizeTheAlgorithmOverviewChapter8"></a>
### アルゴリズムを見える化する

* 各項目。  
  * [n次関数の曲線を描く。](#drawACurveOfTheNthOrderFunctionChapter8)  
  * [フラクタル図形を描く。](#drawAFractalFigureChapter8)  
  * [迷路を解く過程を描く。](#drawTheProcessOfSolvingTheMazeChapter8)  
  * [アルゴリズムを使い分ける。](#useDifferentAlgorithmsChapter8)  
  * [マンデルブロー集合を描こう。](#letsDrawTheMandelbrotSetChapter8)  

<a name="drawACurveOfTheNthOrderFunctionChapter8"></a>
#### n次関数の曲線を描く。

<a name="drawAFractalFigureChapter8"></a>
#### フラクタル図形を描く。

<a name="drawTheProcessOfSolvingTheMazeChapter8"></a>
#### 迷路を解く過程を描く。

<a name="useDifferentAlgorithmsChapter8"></a>
#### アルゴリズムを使い分ける。

<a name="letsDrawTheMandelbrotSetChapter8"></a>
#### マンデルブロー集合を描こう。


<a name="appliedknowledge"></a>
## 応用知識
基礎知識5種類だけではアルゴリズムの勉強に足りない部分が発生したため、ちょっとだけ手を広げて勉強した。  

<a name="appliedknowledgeContents"></a>
* 応用部分  
  * [リファレンス](#practicalusePointer)  
  * [ハッシュ(連想配列)](#practicaluseHash)  
  * [クロージャ](#practicaluseClosure)  
  <a name="practicaluseSystemfunc"></a>
  * プロセス管理。  
    ※現在大まかな説明に留まり、何よりまだ調査が残っている。  
    ※[ハッシュ](#practicaluseHash)の[環境変数](#practicaluseHashenv)も関係ある。  
    * [プロセスをファイルハンドル化](#practicaluseFileoperation)
    * [system関数(外部コマンド実行)](#practicalusesystem)  
      子プロセスがコマンドを実行する(Perlプログラムから制御が離れ、勝手に動く)。  
      出力結果を標準出力などに送る。  
    * [exec関数(外部コマンド実行)](#practicaluseexec)  
      Perlプログラムが外部コマンドの手綱を握る(むしろ、存在が入れ替わる)。  
      出力結果を標準出力などに送る。  
    * [fork(外部コマンド実行)](#practicalusefork)  
    * [バッククォート(外部コマンド実行)](#practicalusebackquote)  
      結果を受け取る。  
    * [シグナルの送受信](#practicalusesignal)  
  * [オブジェクト指向](#practicaluseObjectorientation)  
    2021/11/11〜  
  * [switchステートメント](#practicaluseGivenwhen)  
  * [ファイルテスト演算子](#practicaluseFiletest)  
  * [ファイル操作(入出力・File-I/O)](#practicaluseFileoperation)  
  * [ディレクトリ操作(入出力・File-I/O)](#practicaluseDirectorymanipulation)  
  * [正規表現(Regular expression)](#practicaluseRegularexpression)  
  * [置換演算子(Substitution operator)](#practicaluseSubstitutedisplacement)  
  * [grep](#practicalusegrep)  
  * [map](#practicalusemap)  
  * [eval(例外処理)](#practicaluseevalexceptionhandling)  
  * [SQL/DBI](#practicalusesqlDBI)  
  * [Perl/Tk(GUI)](#practicaluseGUIPerlTk)  
  * [Microsoft-Excel](#practicalusemsExcel)  
  * 今後も機会があれば増やしていく。  


<a name="practicaluseArrangement配列"></a>
<details><summary>応用知識-配列</summary>

### スプライス(任意の場所への追加・削除)
配列への操作方法の応用として、配列途中への追加・削除を行う。  

```perl
my @hoge = (1..10);

say "@hoge";	# 1 2 3 4 5 6 7 8 9 10
say "配列のスライスとして置き換え。";
@hoge[2, 6, 4] = (88, 20211118, 99);
say "@hoge";	# 1 2 88 4 99 6 20211118 8 9 10

say "配列のスライス。";
my $two = 2;
say "@hoge[$two, 6, $#hoge, -2]";	# 88 20211118 10 9
```
配列をリストとして扱うため、配列の接頭辞に`@`を使う。  

* 配列を任意の場所で継ぎ接ぎ：
  * [`$変数名 = splice @配列名, 添え字;`](#practicaluseArrangementArraysplicescalar)  
    添え字以降の要素が取り除かれ、配列最後の要素が変数に代入される。  
  * [`@配列名 = splice @配列名, 添え字;`](#practicaluseArrangementArraysplicetwoArg)  
    添え字の要素以降が配列に代入される。  
    要は、第2引数までの利用。  
  * [`@配列名 = splice @配列名, 添え字, 要素数;`](#practicaluseArrangementArraysplicethreeArg)  
    添え字の要素以降から要素数までが配列に代入される。  
    要は、第3引数までの利用。  
  * [`@配列名 = splice @配列名, 添え字, 要素数, リスト;`](#practicaluseArrangementArraysplicefourArg)  
    添え字の要素以降から要素数までが配列に代入され、その分をリストで置き換える。  
    要は、第4引数までの利用。  
    要素数の部分を0指定した場合、その場所に挿入する(置き換えではなくなる)。  

<a name="practicaluseArrangementArraysplicescalar"></a>
以下、`splice`演算子による添え字番号指定の取り出し(第2引数までの利用結果を変数に代入)。
```Perl
use v5.24;

my @hoge = ( 1..10 );
say "@hoge";	# 1 2 3 4 5 6 7 8 9 10
my $boo = splice @hoge, 2;
say "@hoge";	# 1 2
say "$boo";		# 10
```
意図したとおり、配列最後の要素が変数に代入されている。  
そして、第2引数に指定した添え字以降が配列から削除されている。  

<a name="practicaluseArrangementArraysplicetwoArg"></a>
以下、`splice`演算子による添え字番号指定の取り出し(第2引数までの利用)。
```Perl
my @hoge = ( 1..10 );
say "@hoge";	# 1 2 3 4 5 6 7 8 9 10
@boo = splice @hoge, 2;
say "@hoge";	# 1 2
say "@boo";		# 3 4 5 6 7 8 9 10
```

<a name="practicaluseArrangementArraysplicethreeArg"></a>
以下、`splice`演算子による添え字番号指定の取り出し(第3引数までの利用)。
```Perl
my @hoge = ( 1..10 );
say "@hoge";	# 1 2 3 4 5 6 7 8 9 10
@boo = splice @hoge, 2, 3;
say "@hoge";	# 1 2 6 7 8 9 10
say "@boo";		# 3 4 5
```

<a name="practicaluseArrangementArraysplicefourArg"></a>
以下、`splice`演算子による添え字番号指定の置換(第4引数までの利用)。
```Perl
my @hoge = ( 1..10 );
say "@hoge";	# 1 2 3 4 5 6 7 8 9 10
@boo = splice @hoge, 2, 3, ("hoge", "boo");
say "@hoge";	# 1 2 hoge boo 6 7 8 9 10
say "@boo";		# 3 4 5
```

以下、`splice`演算子による添え字番号指定の挿入(第4引数までの利用)。
```Perl
my @hoge = ( 1..5 );
say "@hoge";	# 1 2 3 4 5
@boo = splice @hoge, 2, 0, ("hoge", "boo");
say "@ahoge";	# 1 2 hoge boo 3 4 5
say "@boo";		# [空文字のようだ]
```


### 配列のコピー。
配列は、そのままイコール記号での代入でコピーできる。
```Perl
my @hoge = qw(20210831, 20210901, );
my @boo;
@boo = @hoge;
$hoge[0] = "bar";
say "@boo";	# 20210831, 20210901,
```
hoge配列への変更では、@booに影響ない。  


### 要素数確認。
配列への代入個数を調べる。
```Perl
my @hoge = qw(20210831, 20210901, );
my $len = @hoge;	# 配列を変数に代入する(配列の添え字無し)。
say $len;	# 2
```

以下、別の方法(関数利用)
```Perl
say scalar(@hoge);
```


### 添え字での最大数確認。
上記要素数の確認ではなく、最大添え字数の調べ方。
```Perl
my @hoge = qw(20210831, 20210901, );
say $#hoge;	# 1
```
配列は0から数える。  
2つの要素があるため、最大配列添え字は1になる。  
その1が結果として得られている。  


### 空確認
空確認は、要素数0で判断できる。
```Perl
my @hoge = qw(20210831, 20210901, );
if (@hoge > 0) {
	# 配列要素の空確認。
	say "空でない。"
}

if (@hoge) {
	# 別の方法。
	say "空でない。"
}
```


<a name="subArrangement2wrongarray"></a>
### 間違った配列操作
`my @配列名 = (値1, 値2, 値3, ・・・)`  

最初の要素への取得方法。  
`$配列名[0]`  
これで**値1**が取り出せる。  
もしくは、値1を書き換える。  

上記で言えば、2つ分の要素が配列に格納されている。  
そのため、配列の3番目要素(添え字2)以降はない。  
しかし、それ以降にも追加が可能。
```Perl
$hoge[9] = 20210901 + 9;	# 20210901
```
※この場合、[2]から[8]は、`undef`が自動的に格納されている。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseArrangementArrayStructure"></a>
<details><summary>応用知識-配列(構造体)</summary>

配列としているのは、基礎知識5種類のひとつとして、[配列](#arrangement配列)で勉強するつもりだったから。  


<a name="practicaluseArrangementArrayStructuretypedef"></a>
### 構造体
基本的に、Perlに構造体は[ない](https://perldoc.jp/docs/perl/5.10.0/perlfaq7.pod#How32do32I32declare47create32a32structure63)。  
データ型の種類には、[スカラー](#variable変数)・[配列](#arrangement配列)・[ハッシュ](#practicaluseHash)・[サブルーチン](#function関数)・ファイルハンドルぐらいがあるだけだ。  
大雑把に使えるというのも善し悪しだというのが実感できるほど不便だ。  

以下、プログラム例）
```perl
use v5.24;

sub typedefresemble() {
	my %hoge;	# ハッシュ宣言

	say "構造体から1を取得：" . $hoge{1};	# 当たり前だが、何も値を設定していないのだから空文字列が出力される。
	$hoge{1} = 1;	# 1のキーに1の値を代入する。
	say "構造体から1を取得：" . $hoge{1};	# 1が出力される。

	$hoge{value} = "本日は晴天なり。";	# 値の設定
	say "構造体からvalueを取得：" . $hoge{value};	# 本日は晴天なり。が出力される。
		# valueを取得するからvalueが出てくるわけではない。
		# "構造体もどき"と言われる所以である。
}
&typedefresemble();
```

<a name="practicaluseArrangementArrayStructurehashreference"></a>
#### 無名ハッシュリファレンス
当然ハッシュ形式であれば、どのような形態でも扱うことができる。  
以下、例）
```perl
use v5.24;

sub typedef() {
	my $hoge = {
				1=>1,
				key=>'key',
				value=>'今日',
			};
	say $$hoge{1};		# 1
	say $$hoge{value};	# 今日
	say $hoge->{key};	# key
	say $hoge->{value};	# 今日

	# 以下、追加で値を設定できる(当たり前)。
	$hoge->{today} = 20211229;	# 数字代入
	say $hoge->{today};			# 20211229

	# 以下、変数宣言と同時に値の設定が可能(当たり前)。
	my $boo->{bar} = 'hoge';
	say $boo->{bar};	# hoge
	say $boo;			# HASH(0x7fb35c8025b8)
	say $$boo{bar};		# hoge
}
&typedef();
```
後半のプログラムは、構造体関係ないよね。


#### 無名ハッシュリファレンスを関数に渡す。
[ハッシュ](#practicaluseHash)の時に、ハッシュそのものをコピーするのは高負荷が掛かることを説明した(したうちに入らない)。  
それは、如何なる時にも通じるため、構造体もどきを関数に渡すときもリファレンスとして渡すべし。  

以下、悪手。
```perl
sub hoge{
    my %bar = @_;	←☆引数のハッシュがコピーとして受け取る。
}
&hoge(%boo);	←☆ハッシュを引数に指定する。
```
大変無駄な処理になっている。  

以下、通常の関数への渡し方。
```perl
use v5.24;

sub resembleTypedef() {
	my ($boo, $bar) = @_;	# 引数を変数に代入する。

	say $boo->{20211229};	# boo
	say $boo->{boo};		# 空文字列(undef)

	say $bar->{20211230};	# 空文字列(undef)
	say $bar->{bar};		# 晴天なり	←☆このハッシュのこのキーに紐付いた値が出力された。
}

my %boo  = (20211229=>'boo', 20211230=>'bar',);	# 普通のハッシュ。
my $bar = {boo=>'本日は', bar=>'晴天なり',};	# 無名ハッシュ
&resembleTypedef(\%boo, $bar);
```

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseConditional条件分岐"></a>
<a name="practicaluseConditionalternary"></a>
<details><summary>応用知識-条件分岐(三項演算子)</summary>

### 三項演算子(条件演算子)`?:`
様式：
`条件式 ? 真の時の値 : 偽の時の値;`  

[公式ページの条件演算子](https://perldoc.jp/docs/perl/perlop.pod#Conditional32Operator)  
> "?" の前の引数が真であれば ":" の前の引数が返されますが、 真でなければ、":" の後の引数が返されます。  

以下、例）
```perl
use v5.24;

my @bar = (20211123, 20211124, );
my $boo = 20211123;

	# 以下は、左の数字と変数内容を比較し、真であれば"数字代入"が$hogeに代入される。
my $hoge = 20211123 == $boo ? "数字代入" : "文字列代入";
say $hoge;	# 数字代入

	# 以下は、左の数字と変数内容を比較し、偽であれば"文字列代入"が$hogeに代入される。
my $hoge = 20211123 == $bar[1] ? "数字代入" : "文字列代入";
say $hoge;	# 文字列代入
```
ちなみに、`undef`・`""`・`0`・`"0"`は、全て偽になる。  

<details><summary>三項演算子の入れ子</summary>

見にくいため、常識として使わないこと。  
プログラミングしているときですら大変だろうが、保守はそれ以上に大変になることが予想される。  

```perl
my @boo = (20211123, 20211124, );

my $hoge = 20211120 == $boo[0] ? "11/20"
		:  20211121 == $boo[0] ? "11/21"
		:  20211122 == $boo[0] ? "11/22"
		:  20211123 == $boo[0] ? "11/23"	# ←☆これが代入される。
		:  20211124 == $boo[0] ? "11/24"
		:  "日付なし";
say $hoge;	# 11/23

my $hoge = 20211120 == $boo[0] ? "11/20"
		:  20211121 == $boo[0] ? "11/21"
		:  20211122 == $boo[0] ? "11/22"
		:  20211124 == $boo[0] ? "11/24"
		:  "日付なし";	# ←☆これが代入される。
say $hoge;	# 日付なし
```
すでに見にくい。  
**if**文の入れ子も見にくいように思うが、これよりマシだろう。  

</details>

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseConditionalifmodifier"></a>
<details><summary>応用知識-条件分岐(if修飾子)</summary>

コードを短くするために、文の後ろに修飾子を置くことができる。  
今回は、**if**を置くことにする。  

### [if修飾子](https://perldoc.jp/docs/perl/5.12.1/perlsyn.pod)
様式：
`文 if 条件式;`  

以下、例）
```perl
my $hoge = 20211124;

say $hoge if $hoge == 20211124;	# 20211124

if ( $hoge == 20211124 ) {
	say $hoge;	# 20211124
}
```
※入れ子はできない。  

以下、0判定結果
```perl
my $hoge;
say $hoge	if $hoge;	# 出力なし(undef)。

$hoge = 0;
say $hoge	if $hoge;	# 出力なし。
```
`defined-or`演算子の出番はないと思って良いだろう。  

当然ながら**if**だけでなく、**unless**・**until**・**while**・**foreach**がある。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseFunction関数"></a>
<a name="practicaluseFunctionLibrequire"></a>
<details><summary>応用知識-関数(ライブラリ作成require)</summary>

* Perlのプログラム実行順序  
  ※以下、requireでのライブラリ読み込み前提説明。  
  1. コンパイル  
  1. 中間コード生成  
  1. インタプリタ実行  
  1. インタプリタ(Perlプログラム)実行時にrequireがあれば指定のファイルを読み込む。  
     そのため、実行直前まで文法エラーに気づかない。  
     しかし、未宣言変数の検出はできる。  


### 余談(@INC)
[**Perl 5.26**](https://metacpan.org/release/XSAWYERX/perl-5.26.0/view/pod/perldelta.pod)から **@INC** に標準で備わっていたカレントディレクトリが消えた(2017/05/30？)。  
その経緯は、Unix界隈では有名らしく、カレントディレクトリに実行ファイルがある場合、意図せずに実行することがあり、セキュリティ的に問題があるとのことだった。  
そのため、標準でカレントディレクトリのファイルを読み込むことを取りやめたようだ。  
今まで、**@INC**に追加されていたカレントディレクトリは、末尾だったようだ。  
今後もプログラム作成をする場合にカレントディレクトリを追加する場合は、末尾が良いようだ(`BEGIN { push @INC, "."; }`)。  
そもそもセキュリティの観点からカレントディレクトリにあるプログラム実行を廃止したことを考えれば、わざわざセキュリティを甘くする必要は無い。  
そのため、追加するのであれば、ディレクトリを指定した方が良い。  


### [ライブラリ](https://perldoc.jp/docs/perl/5.8.8/perlmodlib.pod)
ライブラリにしておけば、後から使い回すときも使い勝手がよくなるという配慮により、本来の処理から切り出す。  
他のプログラムからも呼び出せるようにしている。  

以下、呼び出し側のプログラム例）
```perl
use v5.24;
say join "\n", @INC;	←☆カレントディレクトリが存在しない。

BEGIN { push @INC, "."; };	←☆カレントディレクトリ末尾追加。
    # unshift @INC, ".";	←☆カレントディレクトリ追加失敗。
say join "\n", @INC;
    # .	←☆カレントディレクトリ追加完了するが、認識せず。

    # 以下、"@INCに記載されているディレクトリ"に配置した。
require "関数ライブラリ(呼ばれる側)require.pl";
    # 出力結果：関数ライブラリ読み込み終了
my @hoge = ("本日は", "晴天なり。");

&hoge(@hoge);			# 関数ライブラリ：本日は 晴天なり。
&hoge("関数呼び出し");	# 関数：関数呼び出し
```

以下、呼ばれる側のプログラム例）
```perl
use v5.24;

sub hoge {
	say "関数ライブラリ：@_";
}

1;	←☆真を返すための決まり事。
```
この決まり事があるが故に、関数呼び出し後に1が返ってきていた過去がある。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseFunctionLibuse"></a>
<details><summary>応用知識-関数(モジュール作成use)</summary>

車輪の再開発をせずに、既存の車輪を使い回すことを優先し、なければ作成することになるが、使い回せるような作りにすること。  
汎用性を高める場合、限度を超える場合は使い勝手が低下してしまうため、設計をしっかり行い、役割と目的をしっかり認識して作成に取り組むこと。  
**use**ステートメントにより、標準ディレクトリから探し出し、一致ファイルの内部コードを使えるようにする。  

* モジュール  
  利用のためのヘルプ利用例）`perldoc File::Basename`  

* Perlのプログラム実行順序  
  ※以下、useでのファイル読み込み前提説明。  
  1. コンパイル  
     コンパイル実行時にuseがあれば指定のファイルを読み込む。  
  1. 中間コード生成  
  1. インタプリタ実行  

  * 以下、上記の実行順序をさらに正確に表現(できていない)。  
    モジュール内のエクスポート制御について。  
    1. コンパイル  
       コンパイル実行時にuseがあれば指定のファイル(サブルーチン)を読み込む。  
    1. そのサブルーチンのimportサブルーチンが自動呼び出しされる。  
    1. 中間コード生成  
    1. インタプリタ実行  

    **import**サブルーチンを呼び出すが、標準では何もしない。  
    そして、独自に作ることで、その動作を変更できる。  
    * 個別呼び出しに応じたモジュールも存在する。  
      呼び出し例）
      `use File::Basename qw(fileparse basename)`  
      ※この場合は、サブルーチンとして**dirname**ルーチンを呼び出さないことになる。  
      そして、dirnameを個別に呼び出したい場合、`File::Basename::dirname($hoge);`とすればいい。  
    * サブルーチン呼び出し不可。  
      例）
      `use File::Basename ();`  
      これにより、サブルーチンを呼び出さないことになる。  
      また、`use File::Basename;`の場合は、デフォルトのサブルーチン呼び出しが発生する(モジュール開発者が決めている)。  

    ※あ・・・ありのまま、今起こった事を話すぜ！  
    私がモジュール説明書の前でモジュールの理解に努めていたと思ったらいつのまにか混乱していた。
    な・・・何を言っているのかわからねーと思うが、私も何をされたのかわからなかった・・・
    頭がどうにかなりそうだった。
    催眠術だとか超スピードだとか、そんなチャチなもんじゃあ断じてねえ。
    もっと恐ろしいものの片鱗を味わったぜ・・・。

* OSごとに、**::** を適切なPathに置き換える。  
  利用している最中の出来事に関係するため、開発に影響ない？  
  利用例）`use Database::Access::Control;`  
  以下のように書き換わる。  
  * Unix・Linux・OS/2  
    `Database/Access/Control.pm`  
  * Windows  
    `Database\Access\Control.pm`  
  * MacOS  
    `Database:Access:Control.pm`  
  * VMS  
    `[Database:Access]Control.pm`  

* モジュールの作成手順  
  1. モジュールの配置場所の決定。  
     `~/Hoge/`など？  
     ※これは、最初だけの作業だと思われるが、開発に関係あるのか？  
  1. このディレクトリの存在をPerlに指示する。  
     `use lib "/Users/asakunotomohiro/lib/perl5/";	# ←☆変数は使えないため気をつけること(ハードコーディングになる)。`  
     もしくは、以下で追加する(上記のほうが優れたやり方だそうだ)。  
     `BEGIN { use File::Basename; my $pwd = dirname($0); push @INC, $pwd; }	←☆このブロック内であれば変数は使える(プログラムファイルのPathを末尾に追加)。`  
     ~~`BEGIN { unshift @INC, "/Users/asakunotomohiro/lib/perl5/"; }`~~	←☆先頭への追加は止めた方が良いようだ。  
     ※`use lib`とは、ライブラリを使うのではなく、ライブラリを探すPathの設定をするだけ。  
  1. モジュール名の各コンポーネント(最後のコンポーネントを除く)に対応するサブディレクトリを標準ライブラリの下にネストして作成する。  
     モジュール名例）`AAAA::SSS::KKK::NNN`  
     ディレクトリ例）`AAAA/SSS/KKK`  
     補足：**NNN**はファイル名になる。
  1. 最下位の(適切な)サブディレクトリにテキストファイルを作成する。  
     ファイル名例）`NNN.pm`  
     ※ちなみに、ファイル名とパッケージ名は一致させておいた方が吉。  
  1. このテキストファイル(Perlプログラムファイル)にコーディングする。  
  1. テキストファイルの末尾に、真に評価される付加的なステートメントを追加する。  
     `1;`  
     ※真になれば何でも構わないが、慣例的に**1**を使う(固定文字列と思うべし)。  

* グローバル配列変数  
  * **@INC**  
    以下を変更もしくは、追加できる。  
    標準ライブラリ  
    ユーザ定義ライブラリのディレクトリ  
  * import文  
    **import**と言うサブルーチンから探し出し、使う。  

* モジュール内のバージョン制御  
  * 使うモジュールのバージョン指定。  
    `use Database::Access::Control 1.20;`  
  * [パッケージ](#practicalusePackages)内でのバージョン指定。  
    `$VERSION = 1.00;`  
    ※パッケージ変数にするため、変数名先頭に**my**を置いてはならない(**package**直後に配置するのが望ましい)。  


<a name="practicaluseFunctionLibuseProgram"></a>
### [useモジュール](https://perldoc.jp/func/use)開発方法
[モジュール](https://perldoc.jp/docs/perl/5.20.1/perlmod.pod)の説明は別途あり。  
※開発と作成のどちらの言葉が適切なのだろう。  

以下、呼び出し側のプログラム例）  
ファイル名：[**関数モジュール(呼ぶ側)use.pl**](./基礎知識用の勉強/5関数勉強/関数モジュール(呼ぶ側)use.pl)
```perl
use v5.24;
BEGIN { use File::Basename; my $pwd = dirname($0); push @INC, $pwd; }	# 末尾に追加(追加しない場合、以下のuse呼び出しがエラーになる)。

use hogebarboo;	# 出力結果：呼ぶ側のプログラムになる。
				# 出力結果：ライブラリ読み込み完了
my @hoge = ("boo", "bar", );

sub hoge {
	say "$VERSION";	# 0.99
	# 以下、パッケージ名をつけて呼ぶこともできるが、利便性が下がる(*.pmのファイル名とパッケージ名が不一致の場合にパッケージ名を付ける必要が出てくる)。
	#&hogebarboo::xxxyyyzzz();
	#	Undefined subroutine &main::xxxyyyzzz called at 関数モジュール(呼ぶ側)use.pl line 9.	←☆上記のBEGINがない場合のエラー。
	&xxxyyyzzz(@hoge);			# 関数ライブラリ：boo bar
	&xxxyyyzzz("関数呼び出し");	# 関数ライブラリ：関数呼び出し
}
&hoge();
```

以下、呼ばれる側のプログラム例）
ファイル名：[**hogebarboo.pm**](./基礎知識用の勉強/5関数勉強/関数モジュール(呼ばれる側)use.pm)
```perl
package hogebarboo;
$VERSION = 0.99;

use v5.24;

use Exporter;
our @ISA = qw(Exporter);
our @EXPORT = qw(hogebarboo);	←☆バージョン番号を外部から呼び出したい場合もここに追加するが、個々のモジュールバージョンを知りたい人がいないため、追加不要。

sub xxxyyyzzz {
	say "関数ライブラリ：@_";
}
```
ファイル名とパッケージ名は一致させる前提がある。  
異なる名前を付ける場合は、`*.pm`にパッケージを付けてはならない(私の技術力が甘く、適切に関数を呼び出せないため)。  
呼び出し側のプログラムからパッケージを呼び出すことで使えるようになる？(`import パッケージ名;`)  
しかし、それではパッケージ名を知っておく必要が出てくるため、オブジェクト指向の考え方から遠ざかる。  
どうやって回避する？  


#### useモジュールの実体
`use モジュール名;`の実体は、内部で、以下の動きをしている。
```perl
BEGIN{
    require モジュール名;
    import  モジュール名;
}
```
`BEGIN`は、コンパイル時に読み込まれる部分(何度useしようが、1回のみ読み込まれる)。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

todo: ファイル名とパッケージ名の相違がある場合のuse方法について調べる。  
また、他にも調べることがあるため、後日本来の作業が落ち着いてから調べ直す。  


<a name="practicalusePointer"></a>
<details><summary>応用知識-リファレンス</summary>

### [リファレンス](https://perldoc.jp/docs/perl/5.8.8/perlref.pod)
データの複雑な相互関係を表現するのに適している。  

公式サイトの説明を一部引用
> Perlはシンボリックリファレンスを変数として使うことを簡単にしただけでなく、任意のデータについて「ハード」リファレンスを持つことを可能としたのです。  
> 任意のスカラはハードリファレンスを保持することができます。  
> 配列とハッシュはスカラから構成されているので、あなたはいまや配列の配列、ハッシュの配列、配列のハッシュ、関数のハッシュの配列等々を簡単に組み立てることができるのです。  
・・・中略・・・  
> Perlでリファレンスを使うのは非常に簡単です。  
> 原則のオーバーライドが一つあるだけです。  
> Perlはリファレンス(referencing)やデリファレンス(defreferencing)を暗黙に行うことはありません。  
> スカラがリファレンスを保持しているとき、それは常に単純なスカラとして振る舞います。  
> 勝手に配列や、ハッシュ、サブルーチンとして振る舞うようなことはありません。  
> デリファレンスをすることによって、自分で明示的にPerlに教える必要があります。  

※句点で勝手に改行を入れた(余分なスペース削除)。  
**defreferencing**のスペルあっていますか？  
誤字と思うが？  


<a name="practicalusePointerreference"></a>
#### リファレンス
利用方法は、リファレンスを取得したい対象の先頭に`\`を付けることで取得できる。  
元の変数のことを**リファレント**と言う(下記で言う **$foo**や **@ARGV**など)。  
※リファレンスカウントは、[変数](#variable変数)にて説明している。  

以下、リファレンス作成。
```Perl
$scalarref = \$foo;     # 変数
$arrayref  = \@ARGV;    # 配列
$hashref   = \%ENV;     # ハッシュ
$coderef   = \&handler; # 関数
$globref   = \*foo;     # 型グロブ
```
ただ、  
> バックスラッシュ演算子を使って IO ハンドル(ファイルハンドルまたは ディレクトリハンドル)へのリファレンスを生成することはできません。  

以下、[戻す](#practicalusePointerdereference)。
```Perl
say ${$scalarref};	# \$foo     変数
say @{$arrayref} ;	# \@ARGV    配列
    say $arrayref->[0];	# \@ARGV    配列の1つ目の要素。
    say $arrayref->[1];	# \@ARGV    配列の2つ目の要素。
say %{$hashref}  ;	# \%HASH     ハッシュ
    say $hashref->{key1};	# \%HASH     ハッシュのキー1(値を取り出す)。
    say $hashref->{key2};	# \%HASH     ハッシュのキー2(値を取り出す)。
say $coderef->();	# \&handler 関数(呼び出し後、変な数字が含まれてしまうのは、リターン結果を実行結果にしているため)。
say *{$globref}  ;	# \*foo     	←☆個人的には、同名の変数・配列・ハッシュ・関数を1つにまとめることができると思っている。
```
上記の出力で得られる参照先データを[リファレント](#practicalusePointerreferentidentification)(referent・参照先)と言う(上記で言う`$foo`変数のデータのこと)。  
上記の出力で得られるデータを[デリファレンス](#practicalusePointerdereference)(dereference・参照解決)と言う(上記で言う`${$scalarref}`変数にあるデータのこと)。  
当たり前だが、配列のリファレンスに対して、ハッシュのリファレント扱いした場合、エラーになる([解決っぽい何か](#practicalusePointerreferentidentification))。  
※上記は、配列やハッシュの個々の取得にアロー演算子を活用した。  

配列リファレンス例）
```perl
use v5.24;

my $hoge = "Perlプログラム";
my @hoge = ("配列-配列", "リファレンス");	# この末尾に文字列を追加する。

sub arrayReferenceEdit() {
	my $one = shift @_;
	my $two = shift;	# 配列のアドレスを取得している(\@hoge)。

	say $one;
	# 以下、リファレンスとして配列のアドレスが代入されている。
	say $two;
	# 以下、デリファレンスしながら値の書き換え。
	for my $value ( @$two ) {
		say "$valueを書き換える。";
		# 出力結果：
		#		配列-配列を書き換える。
		#		リファレンスを書き換える。
		# 以下、書き換え実施。
		$value = "書き換え：" . $value . "を書き換える";
	}
}
&arrayReferenceEdit($hoge, \@hoge);

say $hoge[0];	# 書き換え：配列-配列を書き換える
say $hoge[1];	# 書き換え：リファレンスを書き換える
```
難しいが、C言語のポインタと思えば良いだろう。  
しかし、記号を使い分けるのは慣れないと思う。  

ハッシュリファレンス例）
```perl
use v5.24;

my %hoge = (20211216=>"Perlのハッシュリファレンス", 20211217=>"本日は晴天なり。");

sub hashReference() {
	my $refHash   = shift;	# ハッシュのアドレスを取得している。

	say "以下、ハッシュリファレンス ";
	say "%$refHash";	# %HASH(0x7f9fc5805328)
	say %$refHash;		# 20211216Perlのハッシュリファレンス20211217本日は晴天なり。
	say "-" x 10;
	say "$$refHash{20211216}";	# Perlのハッシュリファレンス
	say "$$refHash{20211217}";	# 本日は晴天なり。
	say "-" x 10;
	my @boo = sort keys %$refHash;
	say "@boo";	# 20211216 20211217
	foreach my $value (@boo) {
		say "$$refHash{$value}";
		# Perlのハッシュリファレンス
		# 本日は晴天なり。
	}
	# 以下、上記と同じ事。
	foreach my $value (@boo) {
		say "$refHash->{$value}";
		# Perlのハッシュリファレンス
		# 本日は晴天なり。
	}
}
&hashReference(\%hoge);
```


<a name="practicalusePointerreferentidentification"></a>
##### リファレントの識別。
配列のリファレンスを変数のリファレントとして扱う場合、エラーになる。  
そのエラーを事前に回避するには、`ref`関数を用いることで、識別し、適切なリファレントとして扱える。  
※間違った使い方が可能なのは、**シンボルリファレンス(ソフトリファレンス)**のために存在しているため(私に理解できない部分)。  

```perl
use v5.24;

sub refFunc(){
	return "ハンドラー関数";
}

sub trace(){
	my ($val) = @_;
	if (ref($val) eq 'SCALAR'){
		return "変数$$val";
	}
	elsif (ref($val) eq 'ARRAY'){
		return "配列@$val";
	}
	elsif (ref($val) eq 'HASH'){
		my @sumstring;
		my $hoge;
		# 以下、ハッシュの中身を取り出している。
		foreach my $tmp (keys %$val) {
			$hoge = $tmp . "=>" . $$val{$tmp};
			push (@sumstring, $hoge . ",");
		}
		return "ハッシュ" . "(@sumstring)"
	}
	elsif (ref($val) eq 'CODE'){
		return "関数" . &{$val}();
	}
	elsif (ref($val) eq 'REF'){
		return "リファレンスのリファレンス";
	}
	else{
		return "不明($val)";
	}
}

sub referent() {
	my $foo  = 20211128;
	my @ARGV = (20211128, 20211129);
	my %HASH  = (20211128=>"hoge", 20211129=>"本日は晴天なり。");

	my $scalarref = \$foo;     # 変数
	my $arrayref  = \@ARGV;    # 配列
	my $hashref   = \%HASH;    # ハッシュ
	my $coderef   = \&refFunc; # 関数
	my $doublescalar = \$scalarref;	# 変数のリファレンスをリファレンス化。

	say ref($scalarref);	# 変数
	# 出力結果：SCALAR
	say ref($arrayref);		# 配列
	# 出力結果：ARRAY
	say ref($hashref);		# ハッシュ
	# 出力結果：HASH
	say ref($coderef);		# 関数
	# 出力結果：CODE
	say ref($doublescalar);	# 変数のリファレンスをリファレンス化。
	# 出力結果：REF

	say "識別：" . &trace($scalarref);	# 識別：変数20211128
	say "識別：" . &trace($arrayref);	# 識別：配列20211128 20211129
	say "識別：" . &trace($hashref);	# 識別：ハッシュ(20211129=>本日は晴天なり。, 20211128=>hoge,)
	say "識別：" . &trace($coderef);	# 識別：関数ハンドラー関数
	say "識別：" . &trace($doublescalar);	# 識別：リファレンスのリファレンス
}
&referent();
```
ちょっとばかり意図していない結果になった。  
個人的には、識別後に適切な処理をさせると思ったのだが、エラー用関数として動かすぐらいしかできないようだ。  
意図した動きは、今後の勉強次第で出来るようになるのだろう。  
そのためのオブジェクト指向プログラミングだと思っているが・・・。  

refの戻り値
|データ型|ref関数の戻り値|
|--------|---------------|
|スカラ値|undef|
|スカラへのリファレンス|"SCALAR"|
|配列へのリファレンス|"ARRAY"|
|ハッシュへのリファレンス|"HASH"|
|関数へのリファレンス|"CODE"|
|ファイルハンドルへのリファレンス|"IO"または"IO::Handle"|
|型グロブへのリファレンス|"GLOB"|
|事前コンパイルパターンへのリファレンス|"Regexp"|
|別のリファレンスへのリファレンス|"REF"|


<a name="practicalusePointerAnonymousscalarreference"></a>
##### 名前無し変数へのリファレンス(無名変数)
※"名前なし"とは、変数からリファレンスを作らずに、いきなり変数リファレンスを作ることを指す。  

```perl
use v5.10;

sub scalarReference() {
	my $hogeRef = \"本日は晴天なり。";
	say $hogeRef;	# SCALAR(0x7fb80781c7e8)
	say $$hogeRef;	# 本日は晴天なり。
}
&scalarReference();
```
変数を無名リファレンスにする利点は全くない。  


<a name="practicalusePointerAnonymousarrayreference"></a>
##### 名前無し配列へのリファレンス(無名配列)
※"名前なし"とは、配列からリファレンスを作らずに、いきなり配列リファレンスを作ることを指す。  
> 名前の無い配列へのリファレンスは、大かっこを使って作ることができます:  

以下、無名配列リファレンスを活用した配列の入れ子(二次元配列)。
```perl
use v5.24;

my $arrayref = [
				100,
				200,
				[
					'a',
					'ABCDEF',
					'c',
				],
			];

say $arrayref;			# ARRAY(0x7fc7e4014bb8)	←☆デバッグ文字列。
say $arrayref->[0];		# 100
say $arrayref->[1];		# 200
say $arrayref->[2];		# ARRAY(0x7fc7e4003448)	←☆デバッグ文字列。
say $arrayref->[2][0];	# a
say $arrayref->[2][1];	# ABCDEF
say $arrayref->[2][2];	# c
say $arrayref->[2][3];	# 空文字列(undef)
say $arrayref->[3];		# 空文字列(undef)
say "@$arrayref";		# 100 200 ARRAY(0x7faf78803448)
say "@{$arrayref->[2]}";	# a ABCDEF c
    #say "@$arrayref->[2]";		# Can't use an array as a reference at sample.pl line 24.
    #say "$$arrayref->[2]";		# Not a SCALAR reference at sample.pl line 25.
say "@{$arrayref->[2]}[0]";	# a
say "@{$arrayref->[2]}[1]";	# ABCDEF
say "@{$arrayref->[2]}[2]";	# c
    #say "@{$arrayref->[2][0]}";	# Can't use string ("a") as an ARRAY ref while "strict refs" in use at sample.pl line 30.
```

以下、上記と違い、無名配列を変数に入れるのではなく、無名配列を配列に入れる。
```perl
use v5.24;

my @arrayref = (
				[
				100,
				200,
				[
					'a',
					'ABCDEF',
					'c',
				],
			]
			);

say "@arrayref";				# ARRAY(0x7fb00e801bb8)
say "$arrayref[0]";				# ARRAY(0x7fb00e801bb8)
say "@{$arrayref[0]}";			# 100 200 ARRAY(0x7fb00e003448)
say "@{$arrayref[0]}[0]";		# 100	←☆1次元配列目の1番目の要素(見にくい)。
say "@{$arrayref[0]}[1]";		# 200
say "@{$arrayref[0]}[2]";		# ARRAY(0x7fb00e003448)
say "@{$arrayref[0]}[2]->[0]";	# a	←☆1次元配列目の1番目の要素(見にくい)。
say "@{$arrayref[0]}[2]->[1]";	# ABCDEF
say "@{$arrayref[0]}[2]->[2]";	# c
say "$arrayref[2]";				# 空文字列(undef)
say "$arrayref[0]->[0]";		# 100	←☆1次元配列目の1番目の要素(これが通常の利用方法だと思う)。
say "$arrayref[0]->[1]";		# 200
say "$arrayref[0]->[2]";		# ARRAY(0x7fb00e003448)
say "$arrayref[0]->[2][0]";		# a	←☆1次元配列目の1番目の要素(これが通常の利用方法だと思う)。
say "$arrayref[0]->[2][1]";		# ABCDEF
say "$arrayref[0]->[2][2]";		# c
```

以下、失敗(配列リファレンス利用で配列の入れ子を想定していた)
```perl
my @two = ('a', 'b', 'c');
my @one = (1, 2, @two);	←☆入れ子をするが、平坦化が行われる。
my $arrayref = [@one];

say $arrayref->[0];		# 1
say $arrayref->[1];		# 2
say $arrayref->[2];		# a
say $arrayref->[3];		# b
say $arrayref->[4];		# c
```
入れ子失敗理由：配列の[平坦化](#subArrangement1Arrayflattening)が行われるため。  

以下、宣言後の代入により、利用方法が異なる。
```perl
use v5.24;

my @two = ('a', 'b', 'c');	# 1次元配列。
my $array = \@two;			# それをリファレンスとして変数に代入する。

say $$array[0];	# a	←☆これらは変数に配列リファレンスを参照している。
say $$array[1];	# b
say $$array[2];	# c

my $one = "一代入";	# 変数利用。
my $two = "二代入";	# 変数利用。
my @array = (\$one, \$two, );	# 変数リファレンスとして配列に代入する。

say "以下のarrayは配列扱い。";
say "@array";		# SCALAR(0x7fb408805868) SCALAR(0x7fb408805898)
say $array[0];		# SCALAR(0x7fb408805868)
say \$one;			# SCALAR(0x7fb408805868)
say ${$array[0]};	# 一代入	←☆これらは配列に変数リファレンスを参照している。
say ${$array[1]};	# 二代入

say "以下のarrayは変数扱い。";
say @{$array}[0];	# a
say @$array[0];		# a
say "@$array";		# a b c
say $$array[0];		# a
say $$array[1];		# b
```


<a name="practicalusePointerAnonymoushashreference"></a>
##### 名前無しハッシュへのリファレンス(無名ハッシュ)
※"名前なし"とは、ハッシュからリファレンスを作らずに、いきなりハッシュリファレンスを作ることを指す。  
> 名前の無いハッシュへのリファレンスは、中かっこを使って作ることができます:  

以下、無名のハッシュ例）
```perl
use v5.24;

sub hashReference() {
	# 以下、無名ハッシュリファレンス。
	our $hogeRef = {20211217=>"本日は", 20211218=>"晴天なり。"};

	say "以下、ハッシュリファレンス";
	say "%$hogeRef";	# %HASH(0x7fa6a0002448)
	say %$hogeRef;		# 20211218晴天なり。20211217本日は
	say "以下、ちょっと見にくいハッシュリファレンス利用。";
	say "$$hogeRef{20211217}";	# 本日は
	say "$$hogeRef{20211218}";	# 晴天なり。
	say "以下、ちょっとましになったハッシュリファレンス利用。";
	say "$hogeRef->{20211217}";	# 本日は
	say "$hogeRef->{20211218}";	# 晴天なり。
	say "以下、キーを並び替えて取り出す。";
	my @boo = sort keys %$hogeRef;
	say "@boo";	# 20211217 20211218
	foreach my $value (@boo) {
		say "$$hogeRef{$value}";
		# 本日は
		# 晴天なり。
	}
	foreach my $value (@boo) {
		say "$hogeRef->{$value}";
		# 本日は
		# 晴天なり。
	}
}
&hashReference();
```

以下、無名ハッシュをネスト化(要は、入れ子)
```perl
my $hashref = {
	spiderman  => {
		nickname1 => 'Spidey',
		nickname2 => 'Friendly Neighborhood',
		nickname3 => 'Web head',
		nickname4 => 'Web slinger',
	},
	character => {
		SpiderMan => 'Peter Benjamin Parker',
		MJ => 'Mary Jane Watson',
		firstnight => 'Gwendolyn "Gwen" Stacy',
	},
};

say $hashref->{spiderman}{nickname1};	# Spidey
say $hashref->{character}{SpiderMan};	# Peter Benjamin Parker
say $hashref;				# HASH(0x7f834f00d7d0)
say $hashref->{spiderman};	# HASH(0x7f834e8037a8)
say $hashref->{character};	# HASH(0x7f8350000c90)
say $hashref->{SpiderMan}{nickname1};	# 空文字列(undef)
```


<a name="practicalusePointerAnonymousfuncreference"></a>
##### 名前無し関数へのリファレンス(無名サブルーチン)
※"名前なし"とは、サブルーチンからリファレンスを作らずに、いきなりサブルーチンリファレンスを作ることを指す。  
> 無名サブルーチンのへのリファレンスは、サブルーチン名の無い sub を使って 作ることができます:  

以下、無名の関数例）
```perl
use v5.24;

my $boo = "本日は晴天なり。";
my @boo = ("本日は", "晴天なり。");

my $subfunc = sub {
			say $boo;	# 本日は晴天なり。
			$boo = "boo";
			say "引数：" . $_[0];	# 引数：関数内から関数外の無名関数を呼ぶ。

			return $boo;
	};

sub funcReference() {
	my $bar = say $subfunc->("関数内から関数外の無名関数を呼ぶ。");
	say $bar;	# boo
				# 1
	$bar = sub {
			say $boo . "関数内の無名サブルーチンからの表記" . $boo[0];
		};
	say $bar->();	# boo関数内の無名サブルーチンからの表記本日は
					# 1
}
my $hoge = \&funcReference;
$hoge->($boo, \@boo);
```
関数呼び出し後に表示される**1**は、抑止できない？  
正常終了したかどうかを暗黙的に教えてもらいたいとは思っていない。  

※**クロージャ**によるオブジェクト指向の概念で説明が行われる。  
また、第5章と11章にも今回の無名サブルーチンを使う。  


#### シンボリックリファレンス
リファレンスとして使われた値が既に定義されていたときには、それはシンボリックリファレンスとして扱われるようだが、何を言っている？  

```perl
$name = "foo";

	# 以下、全てエラーになる。
$$name = 1;         # Sets $foo
${$name} = 2;       # Sets $foo
${$name x 2} = 3;   # Sets $foofoo
$name->[0] = 4;     # Sets $foo[0]
@$name = ();        # Clears @foo
&$name();           # Calls &foo() (as in Perl 4)

$pack = "THAT";     # 5の代入が出来ずにエラーになる。
${"${pack}::$name"} = 5;    # Sets $THAT::foo without eval
```
この書き方が出来ないように`use strict 'refs';`を宣言すれば良い。  
宣言する場合は、ブロックで囲み、`no strict 'refs';`を宣言すれば良い。  


<a name="practicalusePointerdereference"></a>
#### デリファレンス
リファレンスの実体化？  

> 変数名やサブルーチン名の一部として識別子を置くところでは、適切な型のリファレンスを持った単純スカラ変数でその識別子を置き換えることができます:  

以下、変数用のデリファレンス。
```perl
use v5.24;

sub dereferenceScalar() {
	my $hoge = "bar";
	my $refhoge = \$hoge;

	say "以下、変数用のデリファレンス";
	say '通常の変数$hoge          ：' . "$hoge";
					# 出力結果：通常の変数$hoge          ：bar
	say 'リファレンス値$refhoge   ：' . "$refhoge";
					# 出力結果：リファレンス値$refhoge   ：SCALAR(0x7ff9b801c608)
	say 'デリファレンス値$$refhoge：' . "$$refhoge";
					# 出力結果：デリファレンス値$$refhoge：bar

}
&dereferenceScalar();
```

以下、配列用のデリファレンス。
```perl
sub dereferenceArray() {
	my @hoge = ("本日は晴天なり。", "bar", );
	my $refhoge = \@hoge;

	say "以下、配列用のデリファレンス";
	say '通常の配列@hoge          ：' . "@hoge";
					# 出力結果：通常の配列@hoge          ：本日は晴天なり。 bar
	say 'リファレンス値@refhoge   ：' . "$refhoge";
					# 出力結果：リファレンス値@refhoge   ：ARRAY(0x7ff9b801c770)
	say 'デリファレンス値@$refhoge：' . "@$refhoge";
					# 出力結果：デリファレンス値@$refhoge：本日は晴天なり。 bar
}
&dereferenceArray();
```

以下、ハッシュ用のデリファレンス。
```perl
sub dereferenceHash() {
	my %hoge = ("本日は晴天なり。", "bar", );
	my $refhoge = \%hoge;

	say "以下、ハッシュ用のデリファレンス";
	say '通常のハッシュ%hoge                    ：' . "%hoge";
					# 出力結果：通常のハッシュ%hoge                    ：%hoge
	while( my ($key, $value) = each %$refhoge ) {
		say '通常のハッシュ%hoge(%key, $value)      ：' . "$key -> $value";
					# 出力結果：通常のハッシュ%hoge(%key, $value)      ：本日は晴天なり。 -> bar
	}
	say 'リファレンス値%refhoge                 ：' . "%$refhoge";
					# 出力結果：リファレンス値%refhoge                 ：%HASH(0x7ff9b801c920)
	while( my ($key, $value) = each %$refhoge ) {
		say 'デリファレンス値%$refhoge(%key, $value)：' . "$key -> $value";
					# 出力結果：デリファレンス値%$refhoge(%key, $value)：本日は晴天なり。 -> bar
	}
}
&dereferenceHash();
```
※そもそもの[ハッシュとは](#practicaluseHash)  

当然関数用など他にもデリファレンスが必要なリファレンスもある。  


#### 入れ子
入れ子にできる種類は、複数ある。  

* 現在の確認項目  
  * [変数](#practicaluseReferencescalar)  
  * [配列](#practicaluseReferencearray)  
  * [ハッシュ](#practicaluseReferencehash)  
  * [関数](#practicaluseReferencefunc)  

<a name="practicaluseReferencescalar"></a>
以下、変数の入れ子・・・変数を入れ子するというのは可笑しいと言うか、不可能だよね。
```perl
sub scalarReference() {
	# 目的：配列をリファレンスとして配列の中に格納し、さらにそれをリファレンスとして配列に入れるという入れ子をすること。
	my $hoge1 = $hoge;	# 変数にスカラー値を代入する。
	my $bar = \$hoge1;	# それをリファレンスとして別の変数に代入する。
	say \$hoge1;				# SCALAR(0x7f87e1809b88)
	say $bar;					# SCALAR(0x7f87e1809b88)
	say $hoge;					# 本日は晴天なり。
	$hoge = \$bar;		# さらに、リファレンス変数が代入されている変数を別の変数にリファレンスとして代入する(混乱する)。
	say \$bar;					# REF(0x7f87e1809ba0)
	say $hoge;					# REF(0x7f87e1809ba0)
	say;
	say '$hogeをデリファレンス($$hoge)：' . "$$hoge";	# $hoge1 のアドレスが入っていると思っている。
				# 出力結果：$hogeをデリファレンス($$hoge)：SCALAR(0x7f87e1809b88)
	say '$$hogeをデリファレンス($$$hoge)：' . "$$$hoge";	# スカラー値 が入っていると思っている。
				# 出力結果：$$hogeをデリファレンス($$$hoge)：本日は晴天なり。
}
&scalarReference();
```

<a name="practicaluseReferencearray"></a>
以下、配列をリファレンスとして、配列に代入し、さらにその配列をリファレンスとして配列に代入するという入れ子をしている。
```perl
use v5.24;

my @two = ('a', 'b', 'c');	# 2次元配列部分として使う1次元配列。
my @one = (1, 2, \@two);	# 2次元配列作成。
my @array = ("配列1番目の要素", \@one, );		# 3次元配列作成。
my @twoArray = (\@array, "配列最後の要素", );	# 4次元配列作成。
my $arrayref = [@twoArray];  # ☆同じ意味。→	my $arrayref = (\@twoArray);

say $arrayref;					# twoArrayの番地表示。					ARRAY(0x7f9e57802120)
say \@twoArray;					#										ARRAY(0x7f9e57805cb0)
say $arrayref->[0];				# arrayの番地表示。						ARRAY(0x7f9e57805c68)
say \@array;					#										ARRAY(0x7f9e57805c68)
say $arrayref->[1];				# twoArray[1]の値表示。					配列最後の要素
say $arrayref->[0][0];			# array[0]の値表示。					配列1番目の要素
say $arrayref->[0][1];			# array[1]の値表示(要はoneの番地表示)。	ARRAY(0x7f9e57805c08)
say \@one;						#										ARRAY(0x7f9e57805c08)
say $arrayref->[0][1][0];		# oneの値表示。							1
say $arrayref->[0][1][1];		# oneの値表示。							2
say $arrayref->[0][1][2];		# oneの番地表示(要はtwoの番地表示)。	ARRAY(0x7f9e57805728)
say \@two;						#										ARRAY(0x7f9e57805728)
say $arrayref->[0][1][2][0];	# two[0]の値表示。						a
say $arrayref->[0][1][2][1];	# two[1]の値表示。						b
say $arrayref->[0][1][2][2];	# two[2]の値表示。						c
say "-" x 30;
say "@$arrayref";				# ARRAY(0x7f8e9d805e68) 配列最後の要素
say "@$arrayref[0]->[0]";		# 配列1番目の要素
say "@$arrayref[0]->[1]";		# ARRAY(0x7f8e9d805e08)
say "@$arrayref[0]->[1][0]";	# 1
say "@$arrayref[0]->[1][1]";	# 2
say "@$arrayref[0]->[1][2]";	# ARRAY(0x7f8e9d805928)
say "@$arrayref[0]->[1][2][0]";	# a
say "@$arrayref[0]->[1][2][1]";	# b
```
要は、これこそが多次元配列と言うことか？  
これをするだけの利益はあるのだろうか。  

ちなみに、配列リファレンスの見にくい表記が以下になる。
```perl
say "以下、2種類を別表記。";
say $arrayref->[0][1][2][2];	# c
say  @$arrayref[0]->[1][2][2];	# c
say "以下、別表記後";
say $$arrayref[0][1][2][2];		# c
say $$arrayref[0]->[1][2][2];	# c
```
矢印記法(アロー演算子)を用いた方がいいだろう。  
* `$$arrayref[0][1][2][2]`の解釈方法。  
  1. 英数字など(**arrayref**)を探し出す。  
  1. 英数字列の前に記号が付いている場合、変数などのPerlとして意味のある解釈が必要と判断する。  
  1. 名前の左側部分を確認する。  
  1. 左側部分に付いている記号が複数の場合、内側(最も後ろ・名前寄り)から解釈する。  
     例）`$$arrayref[0][1][2][2]`  
     1つ前のドル記号`$`(左から2番目)から解釈する。  
  1. 次に、外側に向かって解決していく。  
     要は、上記例で言う、左端のドル記号`$`(左から1番目)  
  1. それが終わり次第、英数列の右側(**arrayref[** の **[記号** 以降)を確認していく。  
     例）`$$arrayref[0][1][2][2]`  
     1つ目の括弧`[0]`を解釈する。  
  1. 右側の確認は、右に向かって進んでいく。  
     1. 2つ目の括弧`[1]`を解釈する。  
     1. 3つ目の括弧`[2]`を解釈する。  
     1. 4つ目の括弧`[2]`を解釈する。  

以下、通常の2次元配列(無名配列リファレンスを配列に代入)。
```perl
use v5.24;

my @arrayref = (
				[ 100, 200, ],
				[ 'a', "b", ],
				[ "本日は", "晴天なり。", ],
			);

say "@arrayref";			# ARRAY(0x7fe474003448) ARRAY(0x7fe4740189a0) ARRAY(0x7fe474018a78)
say "$arrayref[0]";			# ARRAY(0x7fe474003448)
say "$arrayref[1]";			# ARRAY(0x7fe4740189a0)
say "$arrayref[2]";			# ARRAY(0x7fe474018a78)
say "$arrayref[0]->[0]";	# 100			←☆2次元配列の1番目の要素の1番目の要素。
say "$arrayref[0]->[1]";	# 200			←☆2次元配列の1番目の要素の2番目の要素。
say "$arrayref[1]->[0]";	# a				←☆2次元配列の2番目の要素の1番目の要素。
say "$arrayref[1]->[1]";	# b				←☆2次元配列の2番目の要素の2番目の要素。
say "$arrayref[2]->[0]";	# 本日は		←☆2次元配列の3番目の要素の1番目の要素。
say "$arrayref[2]->[1]";	# 晴天なり。	←☆2次元配列の3番目の要素の2番目の要素。
```

以下、3次元配列の自動生成。
```perl
use v5.24;

my @arrayref;
$arrayref[2021][12][15] = "コミット実施。";

say "$arrayref[2021][12][15]";		# コミット実施。
say "@arrayref";					#                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      ARRAY(0x7ffab4003460)
say "$arrayref[2021]->[12][15]";	# コミット実施。
say @arrayref;						# ARRAY(0x7ffab4003460)
say "$arrayref->[2021][12][15]";	# Global symbol "$arrayref" requires explicit package name (did you forget to declare "my $arrayref"?) at sample.pl line 9.	←☆arrayrefは変数ではなく配列なので、この書き方は出来ない。
```
上記は、文字列を代入していない部分は空文字列(undef)が代入されている。  
そのため、出力時に、空白文字が無茶苦茶多く表示されている。  
よって、ダブルクォーテーションで括らなければ、無駄な出力せずに必要な部分のみが出る。  


<a name="practicaluseReferencehash"></a>
以下、ハッシュの無名リファレンスを入れ子にして変数に代入している。
```perl
use v5.24;

sub hashReference() {
	my $hogeRef = {
				20211217=>{
					20211218=>"本日は",
					4774135046=>"[Perl]",
					20080620=>"[gihyo]",
				},
				20211219=>{
					20211220=>"晴天なり。",
					9784774135045=>"[オブジェクト指向]",
					196903=>"[設立]",
				},
			};
	say $hogeRef;								# HASH(0x7fb8bd806d20)
	say $hogeRef->{20211217};					# HASH(0x7fb8bd003448)
	say @{$hogeRef}{20211217};					# HASH(0x7fb8bd003448)
	say $hogeRef->{20211217}{20211218};			# 本日は
	say $hogeRef->{20211217}{4774135046};		# [Perl]
	say $hogeRef->{20211219}{20211220};			# 晴天なり。
	say $hogeRef->{20211219}{9784774135045};	# [オブジェクト指向]
}
&hashReference();
```
また、以下は、無名ハッシュリファレンスを配列に代入している。
```perl
use v5.24;

sub hashReference() {
	my $arrayRef = [
				{
					20211218=>"本日は",
					4774135046=>"[Perl]",
					20080620=>"[gihyo]",
				},
				{
					20211220=>"晴天なり。",
					9784774135045=>"[オブジェクト指向]",
					196903=>"[設立]",
				},
			];
	say $arrayRef;						# ARRAY(0x7f94aa818b20)
	say $arrayRef->[0];					# HASH(0x7f94aa803448)
	say @{$arrayRef}[0];				# HASH(0x7f94aa803448)
	say $arrayRef->[1];					# HASH(0x7f94aa8189b8)
	say $arrayRef->[0]{20211218};		# 本日は
	say $arrayRef->[0]{4774135046};		# [Perl]
	say $arrayRef->[1]{20211220};		# 晴天なり。
	say $arrayRef->[1]{9784774135045};	# [オブジェクト指向]
}
&hashReference();
```
どちらが見やすいかは人それぞれだろうか。  


<a name="practicaluseReferencefunc"></a>
#### サブルーチンへのリファレンス(別名コードレフと言う)。
コードレフ(coderef)  
関数呼び出し時には、関数名を記載するだけで呼び出せた。  
通常の関数呼び出し例）
```per
use v5.24;
sub function
{
	say "関数";
}
function();	←☆関数呼び出し。
```
その関数を無名関数リファレンスにする場合、必ずアンパサンド`&`記号を関数名の先頭に付ける必要が出てくる(上記で言う`\&function`となる)。  

以下、関数リファレンスの作成及び利用例）
```perl
use v5.24;

sub function
{
	say "関数";
}

my $funcRef = \&function;
$funcRef->();
	# 出力結果：関数

say $funcRef;	# CODE(0x7fc6db002850)
```
また、`&$funcRef();`の呼び出し方法も可能(見にくいように思うが、人それぞれ)。  

以下、無名関数リファレンスの作成及び利用例）
```perl
use v5.24;

our $function = sub
{
	say "無名関数リファレンス";
};	←☆最後の;記号を付け忘れないこと。
$function->();
	# 出力結果：無名関数リファレンス

say $function;	# CODE(0x7f90fc01c608)
```


#### 応用利用

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseHash"></a>
<details><summary>応用知識-ハッシュ(連想配列)</summary>

### [ハッシュ(連想配列)](https://perldoc.jp/func/values)
> リストコンテキストでは、指定したハッシュのすべての値を返します。  

[キー/値のハッシュスライス](https://perldoc.jp/docs/perl/5.34.0/perldata.pod#Key47Value32Hash32Slices)  
※[リファレンス](#practicalusePointer)のハッシュもある。

* 3つの特徴  
  * キーは重複不可(一意であること)。  
  * 値は重複可能。  
  * 順番は存在しない。  

* Perlでの哲学  
  * ハッシュの大きさに制限はない。  

[構造体もどき](#practicaluseArrangementArrayStructuretypedef)が扱えるようになる。  


<a name="practicaluseHashmake"></a>
#### 作成方法
様式1：`%ハッシュ名 = ('キー1', 値1, 'キー2', 値2, ・・・ );`  
様式2：`%ハッシュ名 = (キー1 => 値1, キー2 => 値2, ・・・ );`  
例）
```perl
my %hoge = (
	hoge => 20210922,
	bar  => 9784873118246,
	boo  => "本日は晴天なり。",
);
```
※キー(左辺)が文字列の場合は、シングルクォーテーションで囲む、もしくは、`=>`を使う場合は省略可能。  
当然右辺が文字列の場合は、クォーテーション記号が必要になる。  
※丸括弧`()`の意味は、リスト。  


コピーもできるが、負担が大きいため、止めた方が良い。
`my %new_has = %old_hash;`  


<a name="practicaluseHashhowget"></a>
#### 取得方法
愚痴：作成方法が丸括弧で、取得方法が波括弧なのは混乱する(リストとの区別が付かないのが原因)。  
`$ハッシュ名{キー};`  


```perl
sub associativearray() {
	my %hoge = (
		'hoge' => 100006601775326,
		'boo'  => 100011324721840,
		'bar'  => "300505",
	);

	# 以下、キーから値を取り出している。
	say "$hoge{hoge}";			# 100006601775326
	# 以下、値を基準に探すことは出来ない(この形式ではキーから探すのみ可能)。
	say "$hoge{100006601775326}";	# 空文字列

	# 以下、keys関数からキー値を取り出し、そのキー値からハッシュ値を取り出して表示している。
	for my $key (keys(%hoge)) {
		my $value = $hoge{$key};
		say "$key -> $value";
		# 出力結果：
		#		hoge -> 100006601775326
		#		boo -> 100011324721840
		#		bar -> 300505
	}
	say "%hoge";	# %hoge
	say %hoge;		# hoge100006601775326boo100011324721840bar300505	←☆当然実行ごとに表示順番が変わる。
}
&associativearray();
```


<a name="practicaluseHashmod"></a>
#### 変更方法
様式：
`$ハッシュ名{キー} = 値;`  
※**キー**にスペースを含まない場合、クォーテーション記号は不要。  


<a name="practicaluseHashchange"></a>
##### キーと値を入れ替える。
**reverse**により、入れ替えが可能。  

```perl
sub associativearray() {
	my %hoge = (
		hoge => 100006601775326,
		boo  => 100011324721840,
		bar  => "300505",
	);

	for my $key (keys(%hoge)) {
		my $value = $hoge{$key};
		say "$key -> $value";
		# 出力結果：
		#		hoge -> 100006601775326
		#		boo -> 100011324721840
		#		bar -> 300505
	}
	say "-" x 30;
	my %revershoge = reverse %hoge;
	for my $key (keys(%revershoge)) {
		my $value = $revershoge{$key};
		say "$key -> $value";
		# 出力結果：
		#		100006601775326 -> hoge
		#		100011324721840 -> boo
		#		300505 -> bar
	}
}
&associativearray();
```


<a name="practicaluseHashkeysvaluesfunc"></a>
##### keys関数・values関数
順不同ではあるが、かならず対になる取得ができる。  
先頭から末尾までを1つづつ取り出すには、**keys**・**values**・[**each**](#practicaluseHasheach)の3種類が使える。  

```perl
sub associativearray() {
	my %hoge = (
		hoge => 100006601775326,
		boo  => 100011324721840,
		bar  => "300505",
	);

	my @key = keys %hoge;
	my @value = values %hoge;
	say "キー：@key";	# キー：hoge bar boo
	say "値：@value";	# 値：100006601775326 300505 100011324721840

	say "以下、組数";
	my $count = keys %hoge;
	say "個数：$count";	# 個数：3
	my $count = values %hoge;
	say "個数：$count";	# 個数：3

	if (%hoge) {
		say "ハッシュ内容がある。";	# ハッシュ内容がある。
	}
}
&associativearray();
```


<a name="practicaluseHashdslice"></a>
##### スライス
ハッシュへの操作方法の応用として、ハッシュ値をスライス方法にて変更する。  

以下、そのプログラム。
```perl
use v5.24;

sub associativearray() {
	my %boo = (
		boo => 20211119,
		bar => 9784873118246,
		hoge => "BK4873118247",
	);

	say "以下、通常の値出力方法。";
	say "$boo{boo}, $boo{bar}";	# 20211119, 9784873118246

	say "以下、スライスでの出力方法。";
	say @boo{"boo", "bar"};		# 202111199784873118246
	say @boo{qw(boo bar)};		# 202111199784873118246
	say "@boo{'boo', 'bar'}";	# 20211119 9784873118246
	say "@boo{qw(boo bar)}";	# 20211119 9784873118246

	say "以下、スライスでの値変更。";
	@boo{qw(boo bar)} = (123, 456);
	say @boo{qw(boo bar)};	# 123456
	say "$boo{boo}";		# 123
	say "$boo{bar}";		# 456
	say "$boo{hoge}";		# BK4873118247
    #   {}括弧を[]括弧にした場合、意味が変わってくるため、今回の場合はエラーになる。
}
&associativearray();
```
[削除方法](#practicaluseHashdelete)は別途ある。  


<a name="practicaluseHashkeysort"></a>
##### キーの並べ替え
以下のプログラムで良いようだ。

```perl
my %hoge = (
	hoge => 20210922,
	boo => 4873118247,
	bar => "sort",
);

foreach ( sort keys %hoge ) {
	say "$_ -> $hoge{$_}";
}
```


<a name="practicaluseHashvaluesort"></a>
##### 値での並べ替え
以下のプログラムで良いようだ。

```perl
my %hoge = (
	hoge => 20210922,
	boo => 4873118247,
	bar => "sort",
);

foreach ( sort { $hoge{$a} <=> $hoge{$b} } keys %hoge ) {
	say "$_ -> $hoge{$_}";
}
```


<a name="practicaluseHashkeyduplicate"></a>
#### キーの重複
上書きされる。  

追加代入様式：
`$既存のハッシュ名{追加したいキー名} = 追加したい値;`  


<a name="practicaluseHashforeach"></a>
#### 繰り返し処理(通常取り出し)。
取り出すものによって、取得方法が異なる(当たり前のこと)。  

以下、値のみを得る方法。
```perl
sub associativearray() {
	my %hoge = (
		hoge => 20211118,
		booo => 9784873118246,
		barr => "本日は晴天なり。",
	);
	# 左辺がキー・右辺が値。

	foreach my $key ( keys %hoge ){
		say "$hoge{$key}";
		#		9784873118246
		#		20211118
		#		本日は晴天なり。
	}
}
&associativearray();
```

以下、値のみを得る方法(第2弾)。
```perl
sub associativearray() {
	my %hoge = (
		hoge => 20211118,
		booo => 9784873118246,
		barr => "本日は晴天なり。",
	);
	# 左辺がキー・右辺が値。

	foreach my $value ( values %hoge ) {
		say $value;
		#		20211118
		#		9784873118246
		#		本日は晴天なり。
		say $hoge{$value};	# ←☆想定通りに空文字だった(当然3行分空文字として出力されている)。
	}
}
&associativearray();
```


<a name="practicaluseHasheach"></a>
#### 繰り返し処理(`each`関数)。

```perl
sub associativearray() {
	my %hoge = (
		hoge => 20210922,
		boo => 20180120,
		bar => "続・初めてのPerl 改訂第2版",
	);

	while( my ($key, $value) = each %hoge ) {
		say "$key -> $value";
		# 出力結果：
		#			bar -> 続・初めてのPerl 改訂第2版
		#			boo -> 20180120
		#			hoge -> 20210922
	}
}
&associativearray();
```
ループ内であれば、eachが実行されるたびに、次のキーと値の対が取得される。  
これは、反復子(イテレータ：iterator)技術により、現在値を保持しているため。  


<a name="practicaluseHashexists"></a>
##### 既存キーの確認方法(`exists`関数)。
キーが存在すれば、どのようなキーだろうが、存在するとして扱われる。  

```perl
sub associativearray() {
	my %hoge = (
		hoge => 20210923,
		boo  => 20210922,
	);

	if ( exists $hoge{"hoge"} ) {
		say '$hoge{"hoge"}が存在する。';
				# 出力結果：$hoge{"hoge"}が存在する。
	}
	if ( exists $hoge{"bar"} ) {
		say '$hoge{"bar"}が存在する。';
				# 出力結果：
				# 出力しない。
	}
}
&associativearray();
```


<a name="practicaluseHashdelete"></a>
#### 値の削除方法(`delete`関数)。
削除すると言うことは、ハッシュ定義内から消すと言うことであり、`undef`を代入することではない。  

```perl
sub associativearray() {
	my %hoge = (
		hoge => 4873118247,
		boo => 20210922,
		bar => "本日は晴天なり。",
	);

	while( my ($key, $value) = each %hoge ) {
		say "$key -> $value";
		# 出力結果：
		#		hoge -> 4873118247
		#		boo -> 20210922
		#		bar -> 本日は晴天なり。
	}

	say "以下、削除実施。";
	delete $hoge{hoge};	←☆削除実施(複数の場合は配列扱いするため`@hoge{'boo', 'bar'}`などになる)。
	while( my ($key, $value) = each %hoge ) {
		say "$key -> $value";
		# 出力結果：
		#		boo -> 20210922
		#		bar -> 本日は晴天なり。
	}
}
&associativearray();
```
記号の使い分けが慣れない。  


<a name="practicaluseHashenv"></a>
#### OSの環境変数(`%ENV`)
※[システム管理](#practicalusesystem)にも影響する項目。  

以下、環境変数をPerlで取得する。
```terminal
$ set | grep HISTCONTROL
HISTCONTROL=ignoreboth
$
```

以下、取得できている(取得結果は一例)。
```perl
say "$ENV{HISTCONTROL}";	# ignoreboth
```

以下、ワンライナー実行結果。
```terminal
$ perl -E 'say "$ENV{HISTCONTROL}"';
ignoreboth
$ perl -E 'say "$ENV{SHELL}"';
/bin/bash
$
```

何に使うのか分からないが、GoでのGUI開発は日本語文字を取得するのに環境変数を利用しているな・・・。  
また、OSによっては、環境変数への区切り記号が異なる。  

そのため、良い塩梅の記号を用いてもらうためのモジュールが用意されており、それが**Config**になる。  
以下、例）
```perl
use v5.24;
use Config;

sub config() {
	# 以下、OSに合わせた設定値の区切り記号で値を追加できる。
	$ENV{HOGE} = join $Config{path_sep},
					'/home/hoge/bin', $ENV{HOGE};
	say "HOGE：$ENV{HOGE}";	←☆Mac環境では、末尾にコロン:記号が付与されていた。
}
&config();
```


<a name="practicaluseHashsigint"></a>
#### OSのシグナル(`%SIG`)
OSの[シグナル](#practicalusesignal)をPerl側で制御できるようになる。  
以下、利用例）
```perl
use v5.24;

$SIG{'INT'} = sub {say "割り込み信号(2)受け取り"};	←☆この関数をシグナルハンドラと言う。

for (1..1000000) {
	say $_ . "回目の実行";
}
```
以下、実行結果
```terminal
　　　省略）
760490回目の実行
760491回目の実行
760492回目の実行
760493回目^C760494回目の実行
760495回目の実行
760496回目の実行
760497回目の実行
760498回目の実行
760499回目の実行
760500回目の実行
割り込み信号(2)受け取り	←☆`Ctrl+c`押下による反応。
760501回目の実行
760502回目の実行
760503回目の実行
760504回目の実行
　　　省略）
```
**760493回目**直後にキー入力を行い、**760500回目**直後に反応した。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusesystem"></a>
<details><summary>応用知識-system関数(外部コマンド実行)</summary>

外部(システム側の)コマンドをPerlで叩く。  
Perlプログラムは、どのようなシステムでも同じ処理を行い、同じ結果を残す。  
そして、system関数で起動されたコマンドは、子プロセスとして動くため、Perlプログラムの動きを邪魔しない。  
しかし、外部コマンドは、外部にあるか分からないのもあるが、同じ結果を返すかどうかも分からない。  
動作確認は入念に行う必要があるだろう。  
また、出力結果は標準出力に送られるため、結果が欲しい場合は、[バッククォート](#practicalusebackquote)を使う必要がある。  

[CPAN](#practicalusecpan)から入手することを厭わないのならば、[IPC::System::Simple](https://metacpan.org/pod/IPC::System::Simple)というモジュールを使うことにより、堅牢なsystem実行が可能になる。  
※今回使わないが、可能ならばこのモジュールを用いたsystem関数を利用すべきとのこと(書籍のP272に誤字あり)。  

正確に表現するならば、Perlプログラムが親プロセスを生成し、そこから子プロセスの複製を作成して処理を任せる。  
そして、その子プロセスが、親Perlプログラムプロセスの標準入力・標準出力・標準エラー出力を共有する。  
孫プロセスを生成する場合(バックグラウンド実行)は、完全にPerlプログラムから手が離れるそうだ。  


<a name="practicalusesystemfunc"></a>
### system関数
子プロセスを起動し、外部プログラムを実行する方法として、**system関数**を使う。  
※完全にPerlプログラムから切り離されて動く([exec関数](#practicaluseexec)の場合は、Perlプログラムに連動(?)して動く)。  

Perlプログラムからdateコマンドを使う例）
`system 'date';`  
当然ながらPerlプログラム外(OS側)に、 **date** コマンドが存在する前提になる。  
そして、存在する場合も、オプションの違いや取得結果の違いが出てくるため、汎用性は低くなるだろう。  
何より、オプションに指定する場合の環境変数名は、**$HOME** のようにPerlの変数と同じ形式になっている。  
今回の **$HOME** は、ホームディレクトリを指すため、変数展開されては困る。  
そのため、Perl側では、`system 'ls $HOME';`のようにシングルクォートで囲むか、`system "ls \$HOME";`のようにエスケープするかのどちらかが必要になる。  
また、結果が返ってくるまでPerlは待機する。  
それを避けるには、バックグラウンドで実行させる必要がある。  
例）
`system 'date &';`  


<a name="practicalusesystemfuncargv"></a>
#### system関数-引数
引数1個の場合は、Perlから普通に動かす。  
単純な場合でもPathからコマンドを探すこともあり、このPathは、**$ENV{'PATH'}** にて、変更可能な[環境変数(Perlではハッシュで扱う)](#practicaluseHash)になっている。  
そして、特殊記号が含まれている場合は、Bourne(/bin/sh)シェルもしくは、**cmd /x/d/c**(Windows・PERL5SHELL[環境変数](#practicaluseHashenv))を呼び出し、動かす。  

以下、実行例）
```perl
my $date = system 'date';	# 2022年 3月 6日 日曜日 14時46分02秒 JST
say "<$date>";				# <0>
```
実行に成功した場合は0が返ってくる。  
失敗の場合は0以外が返ってくる。  
0が真であり、0以外が偽になるのは、Perlプログラムの価値観と真逆になるため、気をつけること。  

第2引数以降が存在する場合、シェルなどを呼び出すことなく実行することになる。  
これは、セキュリティ上の問題になるため、第1引数のコマンドにオプションが必要な場合は、そのオプションを第2引数に振り分けた方がセキュリティ向上に寄与できる。  
ただ、何でもかんでも第2引数に放り込めば良いとは限らないようだ。  

これらとは別に、[ハッシュ](#practicaluseHash)の[**OSの環境変数**](#practicaluseHashenv)が今回のプロセス管理に関わってくるため、参照しておくこと。  


[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseexec"></a>
<details><summary>応用知識-exec関数(外部コマンド実行)</summary>

外部(システム側の)コマンドをPerlで叩く。  
Perlプログラムは、どのようなシステムでも同じ処理を行い、同じ結果を残す。  
そして、exec関数で起動されたコマンドは、Perlプログラムが制御しているため、goto文のように紐付いた挙動を取る。  
しかし、外部コマンドは、外部にあるか分からないため、動作確認は入念に行う必要があるだろう。  
また、出力結果は標準出力に送られるため、結果が欲しい場合は、[バッククォート](#practicalusebackquote)を使う必要がある。  

正確に表現するならば、exec関数により、外部コマンドを呼んだ時点で既存のPerlプログラムが置き換わるため、Perlプログラムに戻る術がなくなる。  
そのため、余り使われない関数だそうだ。  
素直に、[system関数](#practicalusesystem)を使おう。  
もしくは、[fork](#practicalusefork)と組み合わせて使おう。  


<a name="practicaluseexecfunc"></a>
### exec関数
ほぼ[system関数](#practicalusesystem)と同じ。  
唯一違うのは、Perlプログラムに置き換わって外部コマンドが動くこと。  
そのため、外部コマンドが動く時点で、すでに起動していたPerlプログラムは存在せず、その代わりに外部コマンドが動いている。  

Perlプログラムからdateコマンドを使う例）
`exec 'date';`  
この処理以降の処理は一切走らない。  
そのため、基本的には、exec関数を使う場合、forkと組み合わせる。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusebackquote"></a>
<details><summary>応用知識-バッククォート(外部コマンド実行)</summary>

既出の[system関数](#practicalusesystem)・[exec関数](#practicaluseexec)では、出力結果を標準出力に送る。  
今回のバッククォートでは、出力結果を戻り値として受け取ることができる。  
しかし、Unixのシェル結果と異なり、Perlで取得する場合は改行まで含めるため、改行削除作業が必要になるだろう。  
そして、実行エラーになった場合、標準エラー出力側に出力される。  
さらに説明を付け加えるならば、今回のバッククォート実行では、実行が完全に終わるまで待機する必要がある。  
その時間が長い場合、結果が返るまで処理が固まったように見えるため、そのような場合には不適切な使い方になるだろう。  
その場合は、[プロセスをファイルハンドル化](#practicaluseFileoperationfilehandleprocesspipe)を使った方が良い。  

以下、実行例）
```perl
use v5.24;
my $date = `date`;	# 結果は、変数に代入される(そのため、標準出力なし)。

say "$date";
		# 2022年 3月11日 金曜日 18時17分28秒 JST
		# 	←☆改行が含まれている。
```

* 小さい目次。  
  * [通常の変数展開](#practicalusebackquotebackquarts)
  * [qxでの変数展開](#practicalusebackquotebackquartqx)
  * [標準エラー出力](#practicalusebackquoteerr)
  * [標準入力への対処](#practicalusebackquoteinput)
  * [変数への代入](#practicalusebackquotescalar)
  * [配列への代入](#practicalusebackquotearray)

<a name="practicalusebackquotebackquarts"></a>
[バッククォート内](#variable変数)では、[変数展開](#subVariable3quarts)が行われる。
```perl
use v5.24;

my $pwd = 'pwd';	# 現在地取得。
my $ret = `$pwd`;	←☆変数展開。
chomp $ret;	←☆改行削除。
say "<$ret>";	# </Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語>
```
<a name="practicalusebackquotebackquartqx"></a>
以下、qxでも対応可能。
```perl
my $pid = qx(echo $$);	←☆qxは、``で囲むことを表している。
chomp $pid;	←☆改行削除。
say $pid;	# 54515	←☆PIDなので、実行毎に数字が変わる。
```

<a name="practicalusebackquoteerr"></a>
以下、実行エラー。
```perl
`date -a`;
	# date: illegal option -- a
	# usage: date [-jnRu] [-d dst] [-r seconds] [-t west] [-v[+|-]val[ymwdHMS]] ... 
	#             [-f fmt date | [[[mm]dd]HH]MM[[cc]yy][.ss]] [+format]
```
そもそも、セキュリティ上問題が発生する。  
引数を渡す場合を考慮するならば、[system関数](#practicalusesystem)を使うこと(引数に変数を渡す処理の場合、予期せぬコマンドが仕込まれる可能性があり、それが必ず実行されることになるため、虚弱性になってしまう)。  
実行結果が標準エラー出力に行くため、変数に代入する処理になっている場合も標準エラー出力に吐き出す。  

<a name="practicalusebackquoteinput"></a>
標準入力に対して、何かしらの事前メッセージ出力での促しが必要。  
もしくは、標準入力を無視する仕組みを作る。  
以下、そのプログラム。
```perl
	my $date = `date < /dev/null`;	←☆標準入力から入力を待機させないようにする。
	chomp $date;
	say $date;
```
今回の場合は、Unixでの対処をしたが、OSによって異なるため、その都度調べる必要が出てくる。  
Windowsの場合は、`date < NUL`になる。  

<a name="practicalusebackquotescalar"></a>
複数行出力の代入に、スカラー変数を選んだ場合、1個の文字列にまとめられて代入される。  
以下、その例）
```perl
my $who = `who`;
say $who;
	# 以下、出力結果。
	# asakunotomohiro console  Mar  5 10:47	←☆末尾に半角スペースが付いている。
	# asakunotomohiro ttys001  Mar 14 19:55	←☆末尾に半角スペースが付いている。
```

<a name="practicalusebackquotearray"></a>
配列に代入させる場合は、1つの要素に1行が代入される。  
以下、その例）
```perl
	my @who = `who`;
	foreach my $value ( @who ) {
		chomp $value;
		say $value;
	}
	# 以下、出力結果。
	# asakunotomohiro console  Mar  5 10:47	←☆末尾に半角スペースが付いている。
	# asakunotomohiro ttys001  Mar 14 19:55	←☆末尾に半角スペースが付いている。
```
とりあえず、変数よりは、盲滅法に配列代入で問題ないかもね。  

</details>

<a name="practicalusefork"></a>
<details><summary>応用知識-フォーク(外部コマンド実行)</summary>

この仕組みは難しいそうだ。  
そのため、今まで使ったことがない場合は、今まで通り[system関数](#practicalusesystem)を使うことで問題なく処理をこなせるとのこと。  

プログラムのみ記載する。
```perl
use v5.24;

sub main() {
	system 'date';

	defined(my $pid = fork) or die "フォーク失敗：$?";
	say $pid;	# 0	←☆ここ以降の処理を動かさない(コメントアウトした)場合も0以外が出力される(いつ呼び出されているのか不明)。
	unless( $pid ) {	←☆親プロセスは0になるため、ここでは0以外の場合に子プロセスと判断し、子プロセスとして実行する(認識あっている？)。
		# 子プロセス
		exec 'date';	# dateと言うのがコマンドのようで、後ろに文字列を付けた場合、dateコマンドの引数扱いされるようだ。
						# 当然ながら実行時間が表示される。
		die "失敗(exec date)";	←☆上記のexecを実行しない場合、失敗する。
	}

	# 親プロセス
	waitpid($pid, 0);	←☆この引数の扱いが全く分からない。
}
&main();
```
私には理解できない。  

</details>

todo:
後日forkについて勉強し直す。  

<a name="practicalusesignal"></a>
<details><summary>応用知識-シグナルの送受信</summary>

プロセスの生殺与奪権を行使できるのが今回のシグナル送信や受信にあたる。  
Perlプログラムのシグナル送信は、Perlプログラムで生成した子プロセスへ送る。  
しかし、プロセスIDを使う必要があるため、それを取得するのが非常に手間暇掛かりそうに思う。  

* 小さい目次。
  * [PerlのシグナルはUnixと酷似](#practicalusesignalunixsig)  
  * [プロセスIDの表示例](#practicalusesignalprocessidprint)  
  * [存在しないプロセスIDの扱い](#practicalusesignalnoprocess)  
  * [シグナル受信](#practicalusesignalreceive)  
    [ハッシュ](#practicaluseHash)を使う。  

Perlプログラムでの大まかな実行方法例）
`kill シグナル番号もしくはシグナル名, プロセスID or die '行使失敗$!';`  
具体例）
`kill 9, 12345;`  
プロセスID**12345**に対して、シグナル番号9を送る。  
シグナル番号よりは、シグナル名を使う方が分かりやすいだろう。  
上記と同じ意味）
`kill 'KILL', 12345;`  
また、太い矢印 **=>** を使う場合は、シグナル名をクォートで囲む必要が無い。  
`kill KILL => 12345;`  
これも上記と同じ意味。  


<a name="practicalusesignalunixsig"></a>
### PerlのシグナルはUnixのシグナルと酷似
Perl独自のシグナルではあるが、Unixのシグナルに酷似しており、そしてUnixのシグナルのように扱える。  

以下、Macのシグナル一覧。
```terminal
$ kill -l
 1) SIGHUP	 2) SIGINT	 3) SIGQUIT	 4) SIGILL
 5) SIGTRAP	 6) SIGABRT	 7) SIGEMT	 8) SIGFPE
 9) SIGKILL	10) SIGBUS	11) SIGSEGV	12) SIGSYS
13) SIGPIPE	14) SIGALRM	15) SIGTERM	16) SIGURG
17) SIGSTOP	18) SIGTSTP	19) SIGCONT	20) SIGCHLD
21) SIGTTIN	22) SIGTTOU	23) SIGIO	24) SIGXCPU
25) SIGXFSZ	26) SIGVTALRM	27) SIGPROF	28) SIGWINCH
29) SIGINFO	30) SIGUSR1	31) SIGUSR2	
$
```
31種類ある。  
そして、Windowsでは、Unixのシグナルの意味とは大幅に異なるそうだ。  

シグナルを使う場合は、接頭辞である**SIG**を付けずに指定する。  
以下、使用例）
```terminal
$ kill -l INT	←☆第2引数。
2
$ kill -l 2
INT
$
```


<a name="practicalusesignalprocessidprint"></a>
### プロセスIDの表示例
※今回は、Perl無関係(Macでのターミナル操作)。  

以下、プロセスIDを表示した。
```terminal
$ echo $$; ps -A | grep $$ | grep -v grep
15680
15680 ttys013    0:05.25 -bash
$
```
~~結局この番号はどこから発生した？~~  

ターミナル本体のプロセスなのだろう。
```terminal
$ echo $$; ps -A | grep $$ | grep -v grep
62118
62118 ttys000    0:00.03 -bash
$
[プロセスが完了しました]	←☆別のターミナルから「kill -9 62118」を実行。
```
このターミナルは使えない(終了しているため)。  
以下、そのターミナルに対する操作。
```terminal
$ kill -9 62118
$ echo $?	←☆無事に措置完了。
0
$
```


<a name="practicalusesignalnoprocess"></a>
### 存在しないプロセスIDの扱い
※Perlプログラムから確認あり。  

以下、存在しないプロセスを首切りする。
```terminal
$ ps -A | grep 20220317 | grep -v grep
$ kill -9 20220317	←☆存在しないため、当たり前のように失敗する。
-bash: kill: (20220317) - No such process
$ echo $?	←☆失敗した場合、0以外が返る？
1
$
```
Perlプログラムで存在しないプロセスを断頭する(失敗する)場合は、[偽(要は0)](#variable変数)が返るため、気をつけること。  

以下、プログラム。
```perl
use v5.24;

sub main() {
	defined(my $pid = fork) or die "フォーク失敗：$?";
	unless( $pid ) {
		# 子プロセス
		exec 'date';	←☆実行される。
		die "失敗(exec date)";
	}

	if( kill 0, $pid ) {
		say "プロセスが存在する。";	←☆表示する。
	}

	# 親プロセス
	waitpid($pid, 0);
}
&main();
```

以下、dateコマンドが実行されないプログラム。
```perl
use v5.24;

sub main() {
	defined(my $pid = fork) or die "フォーク失敗：$?";
	unless( $pid ) {
		# 子プロセス
		exec 'date';	←☆実行されない。
		die "失敗(exec date)";
	}
	kill 9, $pid;	←☆上記のdateコマンドより後に実行したはずだが、上記のdateコマンドは実行されない。

	if( kill 0, $pid ) {
	#if( kill 0, 20220317 ) {
		say "プロセスが存在する。";	←☆表示する。
	}

	# 親プロセス
	waitpid($pid, 0);
}
&main();
```
実行時期が全く把握できないため、調べる必要がある。  

以下、存在しないプロセスの確認プログラム。
```perl
use v5.24;

sub main() {
	if( kill 0, 20220317 ) {	←☆存在しないプロセスを確認する。
		say "プロセスが存在する。";
	}
	else{
		say '存在しないプロセス。';	←☆こちらが出力する。
	}
}
&main();
```


<a name="practicalusesignalreceive"></a>
### シグナル受信
今回のシグナル受信設定は、ハッシュで管理されているため、シグナルの種類をハッシュのキーを指定し、そこに関数名を代入することで、シグナル受信時に、その関数を呼ぶことができる。  
しかし、私の環境では、関数をパッケージ内に作った場合、呼び出すことが出来なかった。  

以下、プログラム。
```perl
use v5.24;

my $count = 0;
sub signalReceive {
	$count++;
	say "シグナル受信($count回目)";
}

$SIG{'INT'} = 'signalReceive';	←☆Ctrl+Cの押下にて呼ばれる。
$SIG{'KILL'} = 'signalReceive';	←☆Killシグナル受信で呼ばれると思ったが、失敗した。

sub main() {
	while() {
		# 無限ループ。
	}
}
&main();
```

以下、呼ばれる状況記録。
```terminal
$ perl シグナル受信.pl	←☆プログラム実行。
^Cシグナル受信(1回目)	←☆Ctrl+C押下後の出力(1回目)。
^Cシグナル受信(2回目)	←☆Ctrl+C押下後の出力(2回目)。
Killed: 9	←☆Killシグナル受信するが、関数は呼ばれなかった。
$
```

以下、作業。
```terminal
$ ps -A | grep シグナル受信 | grep -v grep
65934 ttys015    0:05.45 perl シグナル受信.pl	←☆無限ループで動いている。
$ kill -9 65934	←☆シグナル送信により、上記の状況にて、9が表示されている部分が今回の作業に該当する。
```

パッケージ内に宣言できない場合、使い勝手が悪いかもしれない。  
もう少し調べる必要がある。  

todo:
シグナルを受信する条件を調べる。  

</details>

<a name="practicaluseFileoperation"></a>
<details><summary>応用知識-ファイル操作(入出力・File-I/O)</summary>

* 小さい目次。  
  * [標準入力](#practicaluseFileoperationinputoutput)  
    Perlへの引数をファイルとして、それを読み込む。  
  * [整形出力(printf)](#practicaluseFileoperationprintf)  
    * [配列とprintfの組み合わせ](#practicaluseFileoperationarrayprintf)  
      **x演算子**による、繰り返し処理。  
  * [ファイルハンドル](#practicaluseFileoperationfilehandle)  
  * [プロセスをファイルハンドル化](#practicaluseFileoperationfilehandleprocesspipe)  
  * [IO::Handle](#practicaluseFileoperationfilehandleiomodule)  
  * [ファイル削除](#practicaluseFileoperationFiledelete)  
  * [ファイル名変更](#practicaluseFileoperationFilenamechange)  
  * [リンクとファイル](#practicaluseFileoperationlinkandfile)  
  * [特殊変数](#practicaluseFileoperationSpecialvariables)  

<a name="practicaluseFileoperationinputoutput"></a>
### [入力と出力](https://perldoc.jp/docs/perl/5.34.0/perlclib.pod)
標準入力からの入力では、`<STDIN>`を使う。  

以下、1行づつの読み込み例）
```perl
while( <STDIN> ) {
	say "入力行値：$_";
}
```
また、以下でも同じ結果を返す。
```perl
foreach( <STDIN> ) {
	say "入力行値：$_";
}
```
ただし、前半は1行づつの読み込みに対し、後半は全てを読み込み終えてから1行づつ出力する。  
そのため、メモリを節約するためにも`while`を使うのが吉。  
何より、さらにショートカットが利用できる。  
以下は、上記を短くしたプログラム。
```perl
while( <<>> ) {
	chomp;
	say "入力行値：$_";
}
```
ダブルダイヤモンド演算子を使うことで、標準入力を行う。  



標準出力からの出力では、`print`を使う。  

以下、出力例）
```perl
my @hoge = ("本日は\n", "晴天なり。\n", "マイクの\nテスト中。\n", );
say "以下、クォートなし。";
print @hoge;
		# 本日は
		# 晴天なり。
		# マイクの
		# テスト中。
say "以下、クォートあり。";
print "@hoge";
		# 本日は
		#  晴天なり。	←☆行頭に意図していないスペースがある。
		#  マイクの	←☆行頭に意図していないスペースがある。
		# テスト中。
```
後半の出力結果が意図していない理由は、改行が含まれているために起こった現象。  
ダブルクォーテーションで括る場合、半角スペースを挟むことになる。  
そのため、2つ目以降の要素を出力するときに、半角スペースを挟んだ後に改行が出力され、文字が出る。  
そのため、改行前に半角スペースが付いてしまう。  
解決策は、1つづつの要素出力時に`chomp`で改行を消す必要があること。  


以下、Perlの仕様である「関数呼び出しのように見えるものは、関数呼び出しである」が適用されている。  
そのため、意図していない計算結果になったのがある。
```perl
say '(2+3) ==' . (2+3);		# (2+3) ==5
say '(2+3)*4 ==' . (2+3)*4;	# (2+3)*4 ==20
say (2+3)*4;				# 5	←☆意図していない結果が出てきた。
```
最後のは、`(say (2+3))*4;`と言う意味。  


<a name="practicaluseFileoperationprintf"></a>
### [フォーマット付き出力(printf)](https://perldoc.jp/func/printf)

以下、プログラム例）
```perl
use v5.24;

say "以下、%gによる都合良く整形してくれる。";
printf "%g %g %g\n", 5/2, 51/17, 51 ** 17;	# 2.5 3 1.0683e+29

say "以下、%dによる10進数出力(小数点以下切り捨て)";
printf "%d %d %d %d\n", 10, 20220102, 2022.0102, -20220102;	# 10 20220102 2022 -20220102

say "以下、%xによる16進数出力";
printf "%x %x %x %x\n", 10, 20220102, 2022.0102, -20220102;	# a 13488c6 7e6 fffffffffecb773a

say "以下、%oによる8進数出力";
printf "%o %o %o %o\n", 10, 20220102, 2022.0102, -20220102;	# 12 115104306 3746 1777777777777662673472

say "以下、%fによる小数点出力";
printf "%f %f %f %f\n", 10, 20220102, 2022.0102, -20220102;	# 10.000000 20220102.000000 2022.010200 -20220102.000000
printf "%.3f %.3f %.3f %.3f\n", 10, 20220102, 2022.0102, -20220102;	# 10.000 20220102.000 2022.010 -20220102.000

say "以下、%記号の出力";
printf "%%\n";	# %	←☆%記号を2つ付けるのが正しい%記号表記になる。

say "以下、カラム幅を揃える。";
printf "%8d\n%8d\n%8d\n%8d\n", 10, 20220102, 2022.0102, -20220102;
			#      10
			#20220102
			#    2022
			#-20220102

say "以下、文字列出力。";
printf "[%s]\n[%-10s]\n[%10s]\n", 'hoge', 'hoge', 'hoge';
			#[hoge]
			#[hoge   ]
			#[   hoge]
printf "[%*s]\n[%*s]\n[%*s]\n", 0, 'hoge', -10, 'hoge', 10, 'hoge';
			#[hoge]
			#[hoge   ]
			#[   hoge]
```


<a name="practicaluseFileoperationarrayprintf"></a>
#### 配列とprintfの組み合わせ。
配列に格納されている個数が不明な場合、フォーマット形式を配列個数に合わせて用意することができる。  

以下、例）
```perl
use v5.24;

my @hoge = qw( 本日は 晴天なり。 マイクの テスト中。);

my $format = ("%s\n" x @hoge);
my $count = @hoge;
print $format;
			# %s
			# %s
			# %s
			# %s
say $count;	# 4
printf $format, @hoge;
			# 本日は
			# 晴天なり。
			# マイクの
			# テスト中。

printf ">" . $format . "<", @hoge;
			# >本日は
			# 晴天なり。
			# マイクの
			# テスト中。
			# <
say;

my $format = (">%s<\n" x @hoge);
printf $format, @hoge;
			# >本日は<
			# >晴天なり。<
			# >マイクの<
			# >テスト中。<

printf ">" . ("%s," x @hoge) . "<\n", @hoge;
			# >本日は,晴天なり。,マイクの,テスト中。,<

printf (">%s<\n" x @hoge), @hoge;
			# ><
			# ><
			# ><
			# ><

printf ">%s<\n" x @hoge, @hoge;
			# >本日は<
			# >晴天なり。<
			# >マイクの<
			# >テスト中。<
```


<a name="practicaluseFileoperationfilehandle"></a>
### ファイルハンドル
Perlと外部との結びつき(コネクション)を言う。  

* ファイルハンドル(filehandle)の種類  
  コネクションであり、ファイルのことではない。  
  * [裸のワード(bareword)](#practicaluseFileoperationfilehandleopen)  
    Perl5.6より古い場合に使われるが、それ以降でも使う。  
    命名規則：英数字とアンダースコアを付ける(先頭は数字以外)。  
    ※すべて大文字にすることで、将来でてくる予約語とかぶることなく使える。  
    [ファイルハンドルオープン失敗die](#practicaluseFileoperationfilehandleopenFailuredie)  
    [ファイルハンドルオープン失敗warn](#practicaluseFileoperationfilehandleopenFailurewarn)  
    [ファイルハンドルからのファイル書き込み](#practicaluseFileoperationfileopenwrite)  
    [標準エラーをファイルに書き込む](#practicaluseFileoperationfileopenerrwrite)  
  * [スカラー変数](#practicaluseFileoperationScalarfilehandle)  
    Perl5.6以降に出来た。  
  * [リファレンス](#practicaluseFileoperationfilehandlereference)  
    上記の裸のワードやスカラー変数とは別扱いとする。  
  * Perl自身が保有する特別なファイルハンドル  
    以下は、Unix起源が主。  
    ※ユーザが以下の名前を任意に使えるが、止めた方が良い。  
    * STDIN  
      標準入力ストリーム(standart input stream)  
    * STDOUT  
      標準出力ストリーム(standard output stream)  
    * STDERR  
      標準エラーストリーム(standard error stream)  
    * [DATA](#practicaluseFileoperationSpecialvariablesdata)  
      DATAファイルハンドルのことだよね？  
    * ARGV  
    * ARGVOUT  


<a name="practicaluseFileoperationfilehandleopen"></a>
#### ファイルハンドルを開く(裸のワード)。
Perlが必要と判断したときに、自動でファイルハンドルを開くが、手動で開く場合は、`open`演算子を使う必要がある。  

* `open HOGE, 'boo';`の挙動  
  **boo**という名前のファイルを**HOGE**というファイルハンドルに紐付ける。  
  実行時の説明：**HOGE**を通じて**booファイル**が変更される。  

* `open HOGE, '<', 'boo';`の挙動  
  上記と紐付けは同じだが、入力用に使うところが今回の挙動になる。  
  ※ただし、これは、上記と同じ挙動とも言える(デフォルト動作が入力用になっているため)。  
  また、以下の場合は、ファイル名が変数名の場合、変数を展開することになるのだが、変数に特殊記号を埋め込まれていた場合、脆弱を含むことになる。  
  古い記述方法：`open HOGE, '<boo';`  

* `open HOGE, '>', 'boo';`の挙動  
  上記と紐付けは同じだが、出力用に使うところが今回の挙動になる。  
  ※既存のファイルの場合は、上書きする。  
  古い記述方法：`open HOGE, '>boo';`  

* `open HOGE, '>>', 'boo';`の挙動  
  上記と紐付けは同じだが、追記出力用に使うところが今回の挙動になる。  
  `$bar='outBar.txt'; open HOGE, "> $bar";`  
  の場合、`>`の直後に半角スペースがある。これは、追加書き込みになる(スペースがない場合新規作成)。  
  古い記述方法：`open HOGE, '>>Boo';`  

* エンコーディング(encoding)  
  文字コードを指定することができる。  
  * Perlが扱える文字コードの一覧出力プログラム。  
    `perl -MEncode -le "print for Encode->encodings(':all')"`  
    Perlで扱えるが、実行環境が用意できなければ使えないことに注意すること。  
    ※私の環境では、**utf8**と出てきたのだが、以下の指定であっているのか？  
  * 入力時の指定  
    `open HOGE, '<:encoding(UTF-8)', 'boo';`
  * 出力時の指定  
    `open HOGE, '>:encoding(UTF-8)', 'boo';`
  * 追記出力時の指定  
    `open HOGE, '>>:encoding(UTF-8)', 'boo';`

  * ディシプリン(discipline)  
    古いPerlの場合で、行末変換をしたくない場合に限り、以下の宣言で変換を抑止できる。  
    `binmode STDOUT;`これは、行末を変換しない(**STDERR**も同じ)。  
    また、これに文字コードを指定することも可能になった(**v5.6**以降)。  
    `binmode STDOUT, ':encoding(UTF-8)';`(文字コード指定が必須になった？)  
    当たり前だが、入力にも使える。  
    `binmode STDIN, ':encoding(UTF-8)';`
    ※当時はディシプリンの言葉だったが、レイヤーと改名された。  

* 改行指定  
  復帰文字：**CR**(`\r`)  
  改行文字：**LF**(`\n`)  
  * 出力時の指定  
    ※入力も同様。  
    `open HOGE, '>:crlf', $bar;`  
    ※この場合、改行文字をCRLFに変換するが、既にCRLFの場合は、CRが2個連続してしまうことに注意すること。  


<a name="practicaluseFileoperationfilehandleopenFailuredie"></a>
##### ファイルハンドルオープン失敗die
ファイルを開けない場合、失敗すると言うより、ファイルハンドルに紐付けられなければ失敗すると解釈したがあっているか？  

以下、プログラム例）
```perl
my $success = open LOG, '<', 'logfile';
if ( ! $success ) {
    say "open失敗。";
}
close LOG;
```

以下、実行。
```terminal
$ perl 無効なファイルハンドル.pl
open失敗。
以上。
$
```

Perlerとしては、以下のやり方を採用した方がいいようだ。
```perl
if( ! open LOG, '<', 'logfile' ) {
	die "オープン失敗：$!";	←☆dieが実行された場合、ここでプログラムが終了する。
}
```
処理結果が0の場合は正常と判断し、0以外の場合は以上と判断する特性を活かし、if文に直接書き込むことで、記述量を減らす。  

以下、実行。
```terminal
オープン失敗：No such file or directory at 無効なファイルハンドル.pl line 16.
```
失敗理由は`$!`によって呼び出せるが、これが有効なのはシステムへの要求失敗に限る。  
また、`$!`がない場合も**die関数**結果には、ファイル名やエラー行数を示してくれる。  
```perl
if( ! open LOG, '<', 'logfile' ) {
	die "オープン失敗：";
}
close LOG;
```
以下、メッセージ出力結果。
```terminal
オープン失敗： at 無効なファイルハンドル.pl line 19.
```
この情報を付けたくない場合、メッセージ末尾に改行文字を入れること。  
以下、そのプログラム。
```perl
if( ! open LOG, '<', 'logfile' ) {
	die "オープン失敗\n";
}
close LOG;
```
以下、メッセージ出力結果。
```terminal
オープン失敗
```

上記のプログラム作成(条件分岐)がめんどくさい場合、プラグマを使うことで回避できる。  
以下、プログラム例
```perl
use autodie;	←☆プラグマ
open LOG, '<', 'logfile';	←☆このオープン処理失敗時、dieしてくれる。
close LOG;
```
以下、実行結果。
```terminal
Can't open 'logfile' for reading: 'No such file or directory' at 無効なファイルハンドルdie.pl line 12
```
もし、このプラグマが無ければ、メッセージは何も出ず、処理が継続されるだろう。  
そして、意図していない結果になるだろうことが目に浮かぶ。  

以下、併用した場合のプログラム例
```perl
use autodie;

my $success = open LOG, '<', 'logfile';
if ( ! $success ) {
	say "open失敗。";
}
close LOG;
```
以下、実行結果。
```terminal
Can't open 'logfile' for reading: 'No such file or directory' at 無効なファイルハンドルdie.pl line 12
```
任意のメッセージを出すことが出来ないようだ。  


<a name="practicaluseFileoperationfilehandleopenFailurewarn"></a>
##### ファイルハンドルオープン失敗warn
上記の**die関数**の場合は、そこでプログラムが終了した。  
しかし、継続したい場合は、warn関数を使うことで、プログラム終了せずに継続処理が行える。  

以下、プログラム例）
```perl
if( ! open LOG, '<', 'logfile' ) {
	warn "オープン失敗：$!";
}
say "プログラム継続";
close LOG;
```
以下、出力結果(警告メッセージ)。
```terminal
オープン失敗：No such file or directory at 無効なファイルハンドルwarn.pl line 12.
プログラム継続
```


<a name="practicaluseFileoperationfileopenread"></a>
#### ファイルハンドルからのファイル読み込み。
上記のファイルハンドルを用いて、ファイル内容を読み込む。  
以下、プログラム。
```perl
use v5.24;

sub inputOutput() {
	if( ! open FILE, '<', shift) {
		die "存在するファイルを引数に渡すこと($!)。"
	}
	while( <FILE> ) {
		chomp;
		say $_;
	}

	close FILE;
}
&inputOutput(@ARGV);
```

以下、実行。
```terminal
$ perl ファイル読み込み.pl 名称未設定.txt
テストファイル。
$ perl ファイル読み込み.pl	←☆引数を渡さなければ、die関数が働くと思ったよ。
$ perl ファイル読み込み.pl abc	←☆存在しないファイルもしくは開けないファイルを渡したときにdie関数が動く。
存在するファイルを引数に渡すこと(No such file or directory)。 at ファイル読み込み.pl line 5.
$
```


<a name="practicaluseFileoperationfileopenwrite"></a>
#### ファイルハンドルからのファイル書き込み。
上記のファイルハンドルを用いて、ファイルに書き込む。  

<details><summary>完成前の勉強プログラム</summary>

以下、プログラム。
```perl
use v5.24;

my @hoge = qw( 本日は 晴天なり。 明日も晴天だ。 );

say "ファイル書き込み開始。";
sub inputOutput() {
	if( ! open FILE, '>>', shift) {
		die "書き込めるファイルを引数に渡すこと($!)。"
	}
	foreach( @hoge ) {
		say FILE $_;
	}

	close FILE;
}
&inputOutput(@ARGV);
say "ファイル書き込み終了。";
```
以下、実行結果。
```terminal
$ ls abc
ls: abc: No such file or directory
$ perl ファイル書き込み.pl abc
ファイル書き込み開始。
ファイル書き込み終了。
$ ls abc
abc
$ cat abc
本日は
晴天なり。
明日も晴天だ。
$
```

当たり前だが、引数を渡さない場合何も起こらない。
```terminal
$ ls -1 -t | head -2
ファイル書き込み.pl
名称未設定84.txt
$ perl ファイル書き込み.pl	←☆コマンドライン引数なし。
ファイル書き込み開始。
ファイル書き込み終了。
$ ls -1 -t | head -2
ファイル書き込み.pl
名称未設定84.txt
$
```

上記の書き込み方法では、ファイルハンドルを指定する必要がある。  
そのため、**select演算子**を使い、ファイルハンドルを変更する。  
以下、プログラム例）
```perl
use v5.24;

my @hoge = qw( 本日は 晴天なり。 明日も晴天だ。 );

say "ファイル書き込み開始。";
sub inputOutput() {
	if( ! open FILE, '>>', shift) {
		die "書き込めるファイルを引数に渡すこと($!)。"
	}
	select FILE;	←☆標準の出力先を任意のファイルハンドルに変更する。
	foreach( @hoge ) {
		say $_;	←☆この内容が任意のファイルハンドルに出力される。
	}

	close FILE;
}
&inputOutput(@ARGV);
say "ファイル書き込み終了。";	←☆上記で書き込み先を変更しているため、これもファイルに書き込まれる。
```
以下、実行。
```terminal
$ perl ファイル書き込み.pl abc
ファイル書き込み開始。
$ cat abc
本日は
晴天なり。
明日も晴天だ。
ファイル書き込み終了。	←☆これは、ファイルに書き込む内容ではない。
$
```
書き込んで欲しくない内容がファイルに書き込まれている。  
そのため、ファイル書き込み先を戻す必要がある。  
以下、その修正プログラム。
```perl
use v5.24;

my @hoge = qw( 本日は 晴天なり。 明日も晴天だ。 );

say "ファイル書き込み開始。";
sub inputOutput() {
	if( ! open FILE, '>>', shift) {
		die "書き込めるファイルを引数に渡すこと($!)。"
	}
	select FILE;
	foreach( @hoge ) {
		say $_;
	}
	select STDOUT;	←☆標準出力先を標準の出力先に戻した(変な日本語)。

	close FILE;
}
&inputOutput(@ARGV);
say "ファイル書き込み終了。";
```
以下、実行結果。
```terminal
$ ls abc
ls: abc: No such file or directory
$ perl ファイル書き込み.pl abc
ファイル書き込み開始。
ファイル書き込み終了。
$ ls abc
abc
$ cat abc	←☆適切な内容でファイルに書き込まれている。
本日は
晴天なり。
明日も晴天だ。
$
```

</details>

書き込み先の標準先を指定のファイルハンドルに変更し、書き込み時はバッファせずに都度フラッシュを行い、書き込み終了時に標準の出力先を標準の出力先に戻す。  
そのプログラムが以下になる。
```perl
use v5.24;

my @hoge = qw( 本日は 晴天なり。 明日も晴天だ。 );

say "ファイル書き込み開始。";
sub inputOutput() {
	if( ! open FILE, '>>', shift) {
		die "書き込めるファイルを引数に渡すこと($!)。"
	}
	select FILE;	# 標準の出力先を指定のファイルハンドルに変更する。
	$| = 1;	# 出力のたびにファイル書き込みをする(ため込まない)。
	foreach( @hoge ) {
		say $_;	# 配列内容を1行づつ書き込む。
	}
	select STDOUT;	# 標準の出力先を標準の出力先に戻す。

	close FILE;	# ファイルハンドル終了。
}
&inputOutput(@ARGV);
say "ファイル書き込み終了。";
```
以下、実行結果。
```terminal
$ perl ファイル書き込み.pl abc
ファイル書き込み開始。
ファイル書き込み終了。
$ cat abc	←☆書き込み完了。
本日は
晴天なり。
明日も晴天だ。
$
```
別のプログラムでの話だが、ファイルオープン直後に`$| = 1;`処理をさせたが、書き込みが即座に行われなかった。  
仕方ないため、close演算子を持ち込み、即座に出力させた(効率が悪いと言うより、悪手だと思う)。  
その原因が、ファイルハンドルを切り替えずに使ったため。  
有効にするには、**select**でわざわざ切り替える必要があった・・・めんどくさい。  


<a name="practicaluseFileoperationfileopenerrwrite"></a>
#### 標準エラーをファイルに書き込む。
標準エラーの出力先をファイルに変更する。  
```perl
if( ! open STDERR, '>>', '/home/hoge/.eeor_log') {
	die "エラーログファイルオープン失敗($!)。";
}
```
これでいいそうだが、どうなる？  
（検証なし。）  


<a name="practicaluseFileoperationScalarfilehandle"></a>
#### ファイルハンドルを開く(スカラー変数)。
[裸のワード](#practicaluseFileoperationfilehandleopen)の場合は、ファイルハンドルをそのまま使うことを言う。  
そして、そうでない使い方は、スカラー変数に入れてから使うことになる。  
リファレンスを操作すると言うより、ファイルハンドルというリファレンスをスカラー変数に入れて使うという表現が正確なようだ。  

以下、読み込み用プログラム例
```perl
use v5.24;

sub inputOutput() {
	my $file_fh;
	open $file_fh, '<', $_[0] or die "$_[0]のファイルオープン失敗($!)";
	say $file_fh;	# GLOB(0x7fea16814188)	←☆リファレンスであることが証明された。
	# open my $file_fh, '<', $_[0] or die "$_[0]のファイルオープン失敗($!)";	←☆変数宣言を同時に行える。
	while( <$file_fh> ) {
		chomp;
		say $_;
	}
	close $file_fh;
}
&inputOutput(@ARGV);
```
以下、実行結果。
```terminal
$ perl ファイル読み込み_スカラー変数利用.pl test.txt
テストファイル。
$ cat test.txt
テストファイル。
$
```


以下、書き込み用プログラム例
```perl
use v5.24;

my @hoge = qw( 本日は 晴天なり。 明日も晴天だ。 );

say "ファイル書き込み開始。";
sub inputOutput() {
	open my $file_fh, '>', $_[0]
		or die "$_[0]のファイルオープン失敗($!)";	←☆ファイル書き込み用にファイルハンドルを変数に代入する。
	select $file_fh;	←☆書き込み先の設定。
	foreach( @hoge ) {
		say;	←☆実際の書き込み。
	}
	select STDOUT;	←☆書き込み先を戻す。
	close $file_fh;
}
&inputOutput(@ARGV);
say "ファイル書き込み終了。";
```
以下、実行結果。
```terminal
$ ls abc
ls: abc: No such file or directory
$ perl ファイル書き込み.pl abc	←☆書き込み実施。
ファイル書き込み開始。
ファイル書き込み終了。
$ cat abc	←☆意図した通りに書き込まれている。
本日は
晴天なり。
明日も晴天だ。
$
```


<a name="practicaluseFileoperationfilehandlereference"></a>
#### ファイルハンドルへのリファレンス
古いPerlプログラムで目にする形式として、リファレンスを使った方法がある。  
大きなプログラムでは[スカラー変数](#practicaluseFileoperationScalarfilehandle)を使い、簡易的な短いプログラムでは[裸のワード(bareword)](#practicaluseFileoperationfilehandleopen)を使い、リファレンスを使うプログラムは既存の保守で目にするぐらいに留めた方が良いだろう。  

<details><summary>使い方が分からず閉鎖</summary>

以下、使用例にならないプログラム）
```perl
use v5.24;

sub inputOutput() {
	#local *FILE = $_[0];	←☆なくて動くって・・・結局リファレンス利用はどこいった？
	open (FILE, $_[0]) or die "ファイルオープン失敗($!)";
	while( <FILE> ) {
		chomp;
		say $_;
	}
}
&inputOutput(@ARGV);
```
[全く使い方が分からない](https://perldoc.jp/docs/perl/5.8.8/perldata.pod)。  

以下の使い方が正しい？
```perl
use v5.24;

sub inputOutput() {
	open (*FILE, $_[0]) or die "ファイルオープン失敗($!)";	←☆FILE先頭に*記号を付けた。
	while( <FILE> ) {
		chomp;
		say $_;
	}
	close *FILE; # アスタリスク記号のないFILEでも問題ないため、正解が分からない。
}
&inputOutput(@ARGV);
```
しかし、**open**自体がない時代に使われた技法が型グロブ何だよね？  
open使ったら意味ないというか、、、今回のプログラムにふさわしくない(と言うより、間違っている)。  
以下のプログラムが動かない理由が分からない。
```perl
use v5.24;	←☆削除しても動かないため、バージョンの問題ではないようだ。

sub inputOutput() {
	local *FILE = $_[0];
	while( <FILE> ) {
		chomp;
		say;
	}
	close *FILE;
}
&inputOutput(@ARGV);
```

</details>

<a name="practicaluseFileoperationfilehandleprocesspipe"></a>
### プロセスをファイルハンドル化(外部コマンド実行)
Perlから子プロセスを生成し、やりとりをしつつ子プロセス独自で動く方法として、プロセスをファイルハンドル化させる。  
パイプ記号`|`を外部コマンドの前もしくは後ろに付けることで、それが実現する。  
open関数に、ファイル扱いとして引数を渡すため、パイプオープン(piped open)と呼ぶことがあるそうだ。  
通常の[ファイルハンドル](#practicaluseFileoperationfilehandleopen)と同じように、第3引数まで指定が可能になっている。  

* パイプ配置場所  
  * 前(`|date`)  
    Perlプログラムからの標準出力先をコマンド(**date**)への引数として渡す。  
    プロンプト表記例）`$ perlProgram | date`  
    例）`open DATE, '|date' or die "失敗$!";`  
    第3引数利用例）`open DATE, '|-', 'date' or die "失敗$!";`  
  * 後(`date|`)  
    コマンド(**date**)の出力結果をPerlプログラムの入力用として受け取る。  
    プロンプト表記例）`$ date | perlProgram`  
    例）`open DATE, 'date|' or die "失敗$!";`  
    第3引数利用例）`open DATE, '-|', 'date' or die "失敗$!";`  

今回のファイルハンドル専用として、第4引数への指定も可能になっている。  
内容は、コマンドへの引数を指定する。  
しかし、Windowsの場合は、リスト形式では動かないため、別途モジュールを導入する必要があるそうだ。  

以下、入力用の使用例）
```perl
use v5.24;

sub process() {
	my $find_fh;
	open $find_fh, '-|', 'find', qw(. -type f -name *pl) or die "findコマンド実行失敗($!)";	←☆windowsでは、第4引数が使えない？
	while( <$find_fh> ) {
		chomp;
		say;
	}
	close $find_fh;
	die "閉鎖失敗 $?" if $?;	←☆終了結果を確認している(成功は0)。
}
&process();
```
第4引数に、シングルクォートで囲んだ文字列を渡したときにはエラーになった。  
そのため、Windowsではそもそも第4引数を使った構文が利用できないのかもしれない。  

今回利用したfindコマンドは、検索結果が多い場合も見つかり次第処理を行う。  
そして、[バッククォート](#practicalusebackquote)で同じコマンドと引数の組み合わせを実行した場合は、実行が終わるまで待機する。  
結果が多い場合、処理が固まってしまったように見えるため、その場合は、今回のようにパイプオープンを用いた方が良い。  


<a name="practicaluseFileoperationfilehandleiomodule"></a>
### IO::Handle
**IO::Handle**を基底とした派生クラスのモジュールを使うことで使い勝手が向上するそうだ。  

* 派生クラスのモジュール  
  * IO::File  
    ファイル操作用モジュール。  
  * IO::Scalar  
    文字列内に出力を組み立てる外部モジュール。  
    ※インストールが必要。  
  * IO::Tee  
    複数の場所に同時出力(入力も可)を行う外部モジュール。  
    ※インストールが必要。  


<a name="practicaluseFileoperationFiledelete"></a>
### ファイル削除
ファイルを削除するには、**unlink演算子**を使うことで、ファイルの削除が完了する。  
様式：
`unlink ファイル名;`  

以下、削除プログラム例）
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub inputOutput() {
	my $currentDir = getcwd();
	say "以下、削除前のディレクトリ配下状況確認(及び、ファイル削除実施)。";
	opendir my $dh, $currentDir or die "ディレクトリオープン失敗($!)。";
	while (my $filename = readdir $dh) {
		next unless $filename =~ /\.txt\z/;
		say $filename;
		say "$filenameファイルの削除結果：" . unlink $filename;	←☆実際の削除(削除件数が結果で返る)。
			# hoge.txt	←☆削除対象のファイル名。
			# hoge.txtファイルの削除結果：1	←☆実際の削除結果(1になっているのは、1ファイル削除したことを示す)。
			# boo.txt	←☆削除対象のファイル名。
			# boo.txtファイルの削除結果：1	←☆実際の削除結果。
			# bar.txt	←☆削除対象のファイル名。
			# bar.txtファイルの削除結果：1	←☆実際の削除結果。
	}
	say "以下、削除後のディレクトリ配下状況確認。";
	opendir my $dh, $currentDir or die "ディレクトリオープン失敗($!)。";
	while (my $filename = readdir $dh) {
		next unless $filename =~ /\.txt\z/;
		say $filename;
			# 何も出てこない(故に削除成功)。
	}

	closedir $dh;
```
通常利用のファイル削除実施したが、特に問題ない。  
唯一問題がある箇所は、ファイル削除失敗に対する処理が無いこと。  


#### ファイル削除失敗
通常のファイルは、Perlプログラムならば消すことができる。  
削除不可のファイルは、権限のないディレクトリにある場合に限る・・・きっと。  

以下、通常のターミナル作業。
```terminal
$ touch abc
$ chmod 000 abc
$ ll abc
----------  1 asakunotomohiro  wheel  0  1  8 21:45 abc
$ rm abc
override ---------  asakunotomohiro/wheel for abc?	←☆Yesを選択することで消せる(恐ろしい)。
$ echo $?
0
$ ll abc
----------  1 asakunotomohiro  wheel  0  1  8 21:45 abc
$
```
通常の削除は、ファイルへの権限に掛かっている。  
しかし、Perlプログラムの場合は、ディレクトリ権限による。  

以下、Perlプログラムでの削除成功(ファイルには権限がないため、失敗を想定していた)。
```terminal
$ cat test.pl	←☆プログラム内容表示(バグあり？)。
use v5.24;

say "以下、削除前のディレクトリ配下状況確認。";
foreach (<./test20220108/*>) {
	say;
}
say "abcファイル削除結果：" . unlink './test20220108/abc' or warn "ファイル削除失敗($!)\n";
say "以下、削除後のディレクトリ配下状況確認。";
foreach (<./test20220108/*>) {
	say;
}
$
$ ll test20220108
total 0
----------  1 asakunotomohiro  staff  0  1  8 22:00 abc
$ perl test.pl
以下、削除前のディレクトリ配下状況確認。
./test20220108/abc	←☆このファイルを削除予定。
abcファイル削除結果：1	←☆削除実施及び、成功。
以下、削除後のディレクトリ配下状況確認。	←☆削除されたため、何もない。
$ ll test20220108	←☆ターミナルでの確認もファイルがないことを確認した。
$
```

以下、ディレクトリの権限変更にて、Perlプログラムではファイル削除できないことを確認した。

<details><summary>プログラムミス。</summary>

以下、バグ含む。
```terminal
$ ll -d test20220108
drwxr-xr-x  3 asakunotomohiro  staff  96  1  8 22:22 test20220108/	←☆通常のディレクトリ権限。
$ ll test20220108/
total 0
-rw-r--r--  1 asakunotomohiro  staff  0  1  8 22:22 abc	←☆ファイルがあることを確認した。
$ chmod 555 test20220108/	←☆ディレクトリの権限変更。
$ ls test20220108/	←☆権限変更後もファイル確認は出来た。
abc
$ ll -d test20220108
dr-xr-xr-x  3 asakunotomohiro  staff  96  1  8 22:22 test20220108/	←☆書き込み権限が無くなっている。
$ perl test.pl	←☆Perlプログラム実行(ファイル削除実行)。
以下、削除前のディレクトリ配下状況確認。
./test20220108/abc	←☆ある。
abcファイル削除結果：0	←☆消せないようだ。
以下、削除後のディレクトリ配下状況確認。
./test20220108/abc	←☆ある。
$ ll test20220108/
total 0
-rw-r--r--  1 asakunotomohiro  staff  0  1  8 22:22 abc	←☆ディレクトリ配下に消したはずのファイルがある。
$ ll -d test20220108
dr-xr-xr-x  3 asakunotomohiro  staff  96  1  8 22:22 test20220108/	←☆権限が変わったことで、ファイルを消せなくなっている。
$
$ chmod 755 test20220108/	←☆ディレクトリ権限を戻す。
$ perl test.pl	←☆再度プログラム実行。
以下、削除前のディレクトリ配下状況確認。
./test20220108/abc
abcファイル削除結果：1	←☆消せたようだ。
以下、削除後のディレクトリ配下状況確認。
$ ll test20220108/	←☆消えている。
$
```
不思議なのは、**warn**が出力されなかったこと。  
~~どういうこと!?~~  
プログラムに原因があるのだろう。  

以下、ディレクトリ権限を全て取っ払った。
```terminal
$ ll -d test20220108
d---------  3 asakunotomohiro  staff  96  1  8 22:40 test20220108/	←☆何の権限も無い状態。
$ ll test20220108/	←☆ゆえに、中を見ること出来ず。
ls: : Permission denied
$ perl test.pl
以下、削除前のディレクトリ配下状況確認。
0	←☆しかし、警告が出てこない。
以下、削除後のディレクトリ配下状況確認。
$
```
どんな権限だろうが、warnが機能していない。  
0かどうかで判断した方が良い？  

</details>

以下、警告箇所を判断文に変更した。
```terminal
$ ll test20220108/abc	←☆削除ファイルの存在確認。
-rw-r--r--  1 asakunotomohiro  staff  0  1  8 23:18 test20220108/abc
$ perl test.pl
以下、削除前のディレクトリ配下状況確認。
./test20220108/abc
abcファイル削除結果：1	←☆通常削除。
以下、削除後のディレクトリ配下状況確認。
$ ll test20220108/abc	←☆削除成功。
ls: test20220108/abc: No such file or directory
$
$   # 以下、削除に失敗する(意図した結果なので成功)。
$ ll test20220108/abc
-rw-r--r--  1 asakunotomohiro  staff  0  1  8 23:20 test20220108/abc
$ ll -d test20220108
dr-xr-xr-x  3 asakunotomohiro  staff  96  1  8 23:20 test20220108/	←☆ディレクトリに書き込み権限がない。
$ perl test.pl
以下、削除前のディレクトリ配下状況確認。
./test20220108/abc	←☆このファイルを削除したい。
ファイル削除失敗(Permission denied)	←☆警告メッセージ出力。
以下、削除後のディレクトリ配下状況確認。
./test20220108/abc	←☆削除に失敗し、ファイルが残っている。
$ ll test20220108/abc
-rw-r--r--  1 asakunotomohiro  staff  0  1  8 23:20 test20220108/abc	←☆消したいファイルが残っている・・・要は、成功。
$
```
削除失敗時に警告を出すように[if修飾子](#practicaluseConditionalifmodifier)を使っていたが、どうやら機能の誤解をしていたようで、バグになって出力されない条件式にしていた。  
仕方ないため、通常の条件分岐式に変更した。  
以下、今回実行したプログラム。
```perl
use v5.24;

say "以下、削除前のディレクトリ配下状況確認。";
foreach (<./test20220108/*>) {
	say;
}
my $ret = unlink './test20220108/abc';	←☆削除結果を変数に代入している。
if( $ret ) {	←☆0であれば偽になることを利用した。
	say "abcファイル削除結果：$ret"
}
else{
	warn "ファイル削除失敗($!)\n"
}
say "以下、削除後のディレクトリ配下状況確認。";
foreach (<./test20220108/*>) {
	say;
}
```
今回固有のプログラムになっているが、問題ありますまい。  


<a name="practicaluseFileoperationFilenamechange"></a>
### ファイル名変更
ファイル名を変更するには、**rename関数**を使うことで、ファイル名の変更が完了する。  
様式：
`rename [変更前], [変更後];`  

Pathを変えることで、ファイルの移動も可能になる。  
様式：
`rename [Path1/ファイル名], [Path2/ファイル名];`  
ただし、
`rename [ファイル名], [Path2];`
と言う感じでファイル移動は出来ない。  
また、ファイル移動をする場合は、移動後のディレクトリ権限を持っている前提が必須になる。  
そして、ディスクを跨いだ移動はできない。  

Pathを変えることで、ファイルの移動も可能になるだけでなく、ファイル名の変更も同時にできる。  
様式：
`rename [Path1/変更前ファイル名], [Path2/変更後ファイル名];`  

上記のカンマ区切り`,`は、`=>`に置き換えることもできる。  
`rename [変更前] => [変更後];`  

以下、単純ファイル名変更プログラム(カレントディレクトリのファイルなのでグロブ使用)。
```perl
use v5.24;

sub filemove() {
	my $changefile = shift;
	say "以下、ディレクトリ内容確認。";
	foreach my $filename (<*.txt *.md>) {	←☆グロブでの利用(便利だが、サブディレクトリには使えない)。
		if( $filename eq $changefile ) {
			say "\t$filename";
		}
	}
	say "ここまでがディレクトリ確認処理。"
}

sub filenameFunc() {
	my $hoge = "テストファイル.txt";	# 変更前のファイル名。
	say "ファイル作成実施。";
	if( ! open FILE, '>>', $hoge) {	←☆ファイル名変更失敗させるときは、コメントアウトする。
		die "書き込み失敗($!)。"
	}

	&filemove($hoge);	←☆ディレクトリ状況確認。
	my $filename = 'hoge.md';	# 変更後のファイル名。
	if( -e $filename ) {
		warn "既に同名ファイルが存在する。\n";	←☆既存ファイルを上書きしないために必要な対応。
	}
	elsif( rename $hoge => $filename ){
		say "変更成功($hoge => $filename)。";
		$hoge = $filename;
	}
	else{
		warn "ファイル名変更失敗($!)。\n";
	}
	&filemove($hoge);	←☆ディレクトリ状況確認。

	say "$filenameファイルの削除結果：" . unlink "$filename" or warn "ファイル削除失敗($!)。";
}
&filenameFunc(@ARGV);
```
以下、実行記録。
```terminal
$ perl ファイル名変更.pl
ファイル作成実施。
以下、ディレクトリ内容確認。
	テストファイル.txt	←☆このファイルを変更する。
ここまでがディレクトリ確認処理。
変更成功(テストファイル.txt => hoge.md)。
以下、ディレクトリ内容確認。
	hoge.md	←☆変更後のファイル名。
ここまでがディレクトリ確認処理。
hoge.mdファイルの削除結果：1	←☆後始末。
$
```

以下、ディレクトリ権限がなく、ファイル名変更に失敗する。
```terminal
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff     0  1  9 16:22 テストファイル.txt	←☆この名前を変えるつもり。
drwxr-xr-x  3 asakunotomohiro  staff    96  1  9 16:02 ファイルの移動先ディレクトリ/
-rwxr-xr-x  1 asakunotomohiro  staff  2912  1  9 15:56 ファイル名変更.pl*
$ ll -d .
dr-xr-xr-x  7 asakunotomohiro  staff  224  1  9 16:22 ./	←☆変更権限がない。
$ perl ファイル名変更.pl	←☆変更実施。
ファイル作成実施。	←☆これは、今回この処理はコメントアウトしている。
以下、ディレクトリ内容確認。
	テストファイル.txt
以下、単純ファイル名変更。
ファイル名変更失敗(Permission denied)。	←☆失敗。
以下、ディレクトリ内容確認。
	テストファイル.txt
以上、単純ファイル名変更。
hoge.mdファイル削除。
ファイル削除失敗(No such file or directory)。 at test.pl line 79.
以上。
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff     0  1  9 16:22 テストファイル.txt	←☆当たり前だが、変わっていない。
drwxr-xr-x  3 asakunotomohiro  staff    96  1  9 16:02 ファイルの移動先ディレクトリ/
-rwxr-xr-x  1 asakunotomohiro  staff  2912  1  9 15:56 ファイル名変更.pl*
$
```

以下、ファイルをディレクトリに移動しつつファイル名を変更するプログラムであり、その変更後のファイル名をさらに変更しつつカレントディレクトリに戻すこともする。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub filemove() {
	my $changefile = shift;
	say "以下、ディレクトリ内容確認。";
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	opendir my $dh, $currentDir or die "ディレクトリオープン失敗($!)。";
	foreach my $filename (readdir $dh) {
		next if $filename =~ /^[.]/;	# ドットから始まる場合は、ループの先頭にスキップする。
		if( -f $filename && $filename eq $changefile ) {
			say "\t$filename";
		}
		elsif( -d $filename ) {
			say "\t以下、$filenameディレクトリ配下の状況。";
			opendir my $underdh, $filename or die "配下のディレクトリオープン失敗($!)。";
			foreach my $subfilename ( readdir $underdh ) {
				next if $subfilename =~ /^[.]/;	# 正規表現利用。
				if( -f "$filename/$subfilename" && $subfilename eq $changefile ) {
					say "\t\t$subfilename";
				}
			}
			say "\t以上、ここまでがディレクトリ配下の状況。";
		}
	}
}

sub filenameFunc() {
	my $filename = "テストファイル.txt";	# 変更前のファイル名。
	say "ファイル作成実施。";
	if( ! open FILE, '>>', $filename) {
		die "書き込み失敗($!)。"
	}

	# ここからが、ファイル移動作業。
	&filemove($filename);
	say "以下、ファイル移動。";
	my $dirname = "ファイルの移動先ディレクトリ";
	my $newfilename = "bar.txt";
	if( rename $filename => "$dirname/$newfilename" ){	# ディレクトリ移動及びファイル名変更。
		say "カレントディレクトリにある$filenameファイルを'$dirname/$newfilename'に移動成功。";
		$filename = $newfilename;
	}
	else{
		warn "$filenameファイル移動失敗($!)。\n";
	}
	# ここまでが、ファイル移動作業。
	&filemove($filename);
	# ここからが、ファイル移動後にファイル名変更作業。
	my $booname = "boo.md";
	say "以下、$dirnameディレクトリからファイル($filename)をカレントディレクトリに$boonameとして移動。";
	if( rename "$dirname/$newfilename" => "$booname" ){	# 変更実施。
		say "'$dirname/$newfilename'からカレントディレクトリに$boonameファイルを移動成功。";
		$filename = $booname;
	}
	else{
		warn "ファイル移動失敗($!)。\n";
	}
	# ここまでが、ファイル移動後にファイル名変更作業。
	&filemove($filename);

	say "$filenameファイル削除。";
	unlink "$filename" or warn "ファイル削除失敗($!)。";
}
&filenameFunc(@ARGV);
```

以下、上記のプログラムの実行記録。
```terminal
$ perl ファイル名変更.pl
ファイル作成実施。
以下、ディレクトリ内容確認。
	テストファイル.txt	←☆作成されたこのファイルを移動及び名前を変える。
	以下、ファイルの移動先ディレクトリディレクトリ配下の状況。
	以上、ここまでがディレクトリ配下の状況。
以下、ファイル移動。
カレントディレクトリにあるテストファイル.txtファイルを'ファイルの移動先ディレクトリ/bar.txt'に移動成功。
以下、ディレクトリ内容確認。
	以下、ファイルの移動先ディレクトリディレクトリ配下の状況。
		bar.txt	←☆ディレクトリに移動後、ファイル名が変更された。
	以上、ここまでがディレクトリ配下の状況。
以下、ファイルの移動先ディレクトリディレクトリからファイル(bar.txt)をカレントディレクトリにboo.mdとして移動。
'ファイルの移動先ディレクトリ/bar.txt'からカレントディレクトリにboo.mdファイルを移動成功。
以下、ディレクトリ内容確認。
	以下、ファイルの移動先ディレクトリディレクトリ配下の状況。
	以上、ここまでがディレクトリ配下の状況。
	boo.md	←☆カレントディレクトリに移動完了。
boo.mdファイル削除。	←☆後始末。
$
```


<a name="practicaluseFileoperationlinkandfile"></a>
### リンクとファイル

* リンクによる制限  
  [ハードリンク](#practicaluseFileoperationlinkandfilehardlink)(hard link)のこと(`link '元ファイル名', 'リンクファイル名' or warn "ハードリンク作成失敗$!"`)。  
  * ディレクトリに対してリンク作成は出来ない。  
  * ディスクを跨いだリンク付けはできない。  

  元のファイルと繋がっているため、書き込みなどの編集が反映される。  
  しかし、元のファイルが削除された場合もリンクファイルが実体として読み書きできる。  
  そのため、ハードリンクファイルなのか、本来のファイルなのか判断できない。  
  ~~これは困ると思うのだが、なぜこれがまかり通るのだろうか。~~  
  困らない理由は、元ファイル削除後は、ハードリンクファイルが元ファイルに昇華するため。  
  また、ハードリンクファイルを削除した場合、元ファイルも引きずられて消える場合がある。  

  * [ハードリンクファイル作成](#practicaluseFileoperationlinkandfilehardlink)  

* 上記の制限回避方法  
  * [シンボリックリンクファイル作成](#practicaluseFileoperationlinkandfilesymboliclink)(ソフトリンク・symbolic link・soft link)。  
    `symlink '元ファイル名', 'リンクファイル名' or "シンボリックリンク作成失敗$!"`
    * [ソフトリンクファイルから大本にたどる方法。](#practicaluseFileoperationlinkandfilesymboliclinkfollow)  
    * [存在しないファイルからソフトリンクファイルの作成。](#practicaluseFileoperationlinkandfilesymboliclinkmakeghost)  


<a name="practicaluseFileoperationlinkandfilehardlink"></a>
#### ハードリンクファイル作成
[様式](https://perldoc.jp/func/link)：
`link 元ファイル, リンクファイル`  

* 以下のプログラムでやりたいこと。  
  1. 元ファイルの作成。  
  1. 元ファイルへの書き込み。  
  1. ハードリンクファイル作成。  
  1. ハードリンクファイルへの書き込み。  
  1. 元ファイルへの書き込み。  
  1. ハードリンクファイルの内容確認。  
     元ファイルへの書き込みが反映されていることを確認するのが目的。  
  1. 元ファイルの内容確認。  
     ハードリンクファイルへの書き込みが反映されていることを確認するのが目的。  
  1. おまけで、ハードリンクファイル削除後、元ファイルの存在有無確認。  


以下、ハードリンクファイル作成用プログラム例）
```perl
use v5.24;

sub linkfunc() {
	my $hoge = "リンクファイル.txt";	# 変更前のファイル名。
	say "ファイル($hoge)作成実施。";
	die "書き込み失敗($!)。" unless open my $file_fh, '>>', $hoge;
	select $file_fh;	# 下記のフラッシュを有効にするには、ファイルハンドルを切り替える必要がある。
	$| = 1;	# 即座にフラッシュする。
	say $hoge;	# 書き込み。
	select STDOUT;

	my $cfile = 'リンクリンク.c';
	link $hoge, $cfile or warn "ハードリンクファイル作成失敗($!)。";

	die "$cfileファイルに書き込み失敗($!)。" unless open my $file_fh, '>>', $cfile;
	$| = 1;	# ファイルハンドルの切り替えをしていないため、意味がない結果になる。
	say $file_fh "リンクファイルに書き込み。";
	close $file_fh;	# $|が機能しないため、わざわざ閉じる必要がある。
	die "$hogeファイルに書き込み失敗($!)。" unless open my $file_fh, '>>', $hoge;
	say $file_fh "大本のファイルに書き込み。";
	close $file_fh;	# 書き込みを有効化するため、必要な処理。

	say "以下、$cfileファイル内容の出力。";
	die "$cfileファイルから読み込み失敗($!)。" unless open my $file_fh, '<', $cfile;
	while( <$file_fh> ) {
		chomp;
		say "\t$_";
	}
	#close $file_fh;	# 読み込みは不要なようだ。
	say "以下、$hogeファイル内容の出力。";
	die "$hogeファイルから読み込み失敗($!)。" unless open my $file_fh, '<', $hoge;
	while( <$file_fh> ) {
		chomp;
		say "\t$_";
	}
	close $file_fh;

	# 削除する順番は順不同で構わないようだ(ハードリンクファイル作成により実ファイルも消える可能性があるため、削除順序は大事だと思う)。
	unlink $cfile or warn "$cfileファイル削除失敗($!)。";
	unless( -e $cfile ) {
		say "$cfileファイルは削除済み";
	}
	if( -e $hoge ) {
		say "$hogeファイルは存在する。";
	}
	unlink $hoge or warn "$hogeファイル削除失敗($!)。";
	unless( -e $hoge ) {
		say "$hogeファイルは削除済み";
	}
}
```

以下、実行。
```terminal
$ ll
total 32
-rwxr-xr-x  1 asakunotomohiro  staff  1810  1 10 16:06 ハードリンクファイル作成.pl*
$ perl test.pl
ファイル(リンクファイル.txt)作成実施。
以下、リンクリンク.cファイル内容の出力。
	リンクファイル.txt
	リンクファイルに書き込み。
	大本のファイルに書き込み。
以下、リンクファイル.txtファイル内容の出力。
	リンクファイル.txt
	リンクファイルに書き込み。
	大本のファイルに書き込み。
$ ll
total 32
-rwxr-xr-x  1 asakunotomohiro  staff  1810  1 10 16:06 ハードリンクファイル作成.pl*
$
```
今回ハードリンクファイルを先に消したが、元ファイルも一緒になって消えることなく残った。  
Perlの挙動が把握できず(元ファイルが消えるのは条件次第だそうだが・・・)。  

<details><summary>ファイル操作としてのclose演算子の挙動確認プログラム</summary>

以下、上記プログラムからclose演算子をコメントアウトした場合の結果(ファイルハンドルへの書き込みもなし)。
```terminal
$ ll
total 32
-rwxr-xr-x  1 asakunotomohiro  staff  1844  1 10 16:12 ハードリンクファイル作成.pl*
$ perl test.pl
ファイル(リンクファイル.txt)作成実施。
以下、リンクリンク.cファイル内容の出力。	←☆読み込みが行われない。
以下、リンクファイル.txtファイル内容の出力。	←☆読み込みが行われない。
$ ll
total 48
-rw-r--r--  2 asakunotomohiro  staff   106  1 10 16:12 リンクリンク.c
-rw-r--r--  2 asakunotomohiro  staff   106  1 10 16:12 リンクファイル.txt
-rwxr-xr-x  1 asakunotomohiro  staff  1844  1 10 16:12 ハードリンクファイル作成.pl*
$ cat リンクリンク.c	←☆しかし、書き込まれている(しかし、書き込み順序が可笑しい)。
大本のファイルに書き込み。
リンクファイルに書き込み。
リンクファイル.txt
$ cat リンクファイル.txt	←☆しかし、書き込まれている(ただし、書き込み順序が可笑しい)。
大本のファイルに書き込み。
リンクファイルに書き込み。
リンクファイル.txt
$
```

</details>

<details><summary>ハードリンクファイルだけで(大本ファイルが無くて)も問題ないことの確認</summary>

以下、大本のファイルを削除後、ハードリンクファイル内容を確認した結果。
```terminal
$ ll
total 32
-rwxr-xr-x  1 asakunotomohiro  staff  1812  1 10 16:19 ハードリンクファイル作成.pl*
$ perl test.pl
ファイル(リンクファイル.txt)作成実施。
以下、リンクリンク.cファイル内容の出力。
	リンクファイル.txt
	リンクファイルに書き込み。
	大本のファイルに書き込み。
以下、リンクファイル.txtファイル内容の出力。
	リンクファイル.txt
	リンクファイルに書き込み。
	大本のファイルに書き込み。
$ ll
total 48
-rw-r--r--  2 asakunotomohiro  staff   106  1 10 16:19 リンクリンク.c	←☆ハードリンクファイル。
-rw-r--r--  2 asakunotomohiro  staff   106  1 10 16:19 リンクファイル.txt	←☆大本ファイル。
-rwxr-xr-x  1 asakunotomohiro  staff  1812  1 10 16:19 ハードリンクファイル作成.pl*
$ rm リンクファイル.txt	←☆大本ファイルの削除。
$ ll
total 40
-rw-r--r--  1 asakunotomohiro  staff   106  1 10 16:19 リンクリンク.c	←☆ハードリンクファイルのみある。
-rwxr-xr-x  1 asakunotomohiro  staff  1812  1 10 16:19 ハードリンクファイル作成.pl*
$ cat リンクリンク.c	←☆ハードリンクファイルであるにもかかわらず、大本ファイルの存在を無視して中身が保持されている。
リンクファイル.txt
リンクファイルに書き込み。
大本のファイルに書き込み。
$
```

</details>


<a name="practicaluseFileoperationlinkandfilesymboliclink"></a>
#### ソフトリンク(シンボリックリンク)ファイル作成

* 以下のプログラムでやりたいこと。  
  1. 元ファイルの作成。  
  1. 元ファイルへの書き込み。  
  1. ソフトリンクファイル作成。  
  1. ソフトリンクファイルへの書き込み。  
  1. 元ファイルへの書き込み。  
  1. ソフトリンクファイルの内容確認。  
     元ファイルへの書き込みが反映されていることを確認するのが目的。  
  1. 元ファイルの内容確認。  
     ソフトリンクファイルへの書き込みが反映されていることを確認するのが目的。  
  1. 後始末。

以下、ソフトリンクファイル作成用プログラム例）
```perl
use v5.24;

sub linkfunc() {
	my $hoge = "ソフトリンクファイル.txt";	# 変更前のファイル名。
	say "ファイル($hoge)作成実施。";
	die "書き込み失敗($!)。" unless open my $file_fh, '>>', $hoge;
	say $file_fh $hoge;	# 書き込み。
	close $file_fh;	# ファイルハンドル切り替えをしていない場合、わざわざ閉じる必要がある。

	my $cfile = 'シンボリックファイル.c';
	symlink $hoge, $cfile or warn "ソフトリンクファイル作成失敗($!)。";

	die "$cfileファイルに書き込み失敗($!)。" unless open my $file_fh, '>>', $cfile;
	say $file_fh "リンクファイルに書き込み。";
	close $file_fh;	# わざわざ閉じる必要がある。

	die "$hogeファイルに書き込み失敗($!)。" unless open my $file_fh, '>>', $hoge;
	say $file_fh "大本のファイルに書き込み。";
	close $file_fh;	# わざわざ閉じる必要がある。

	say "以下、$cfileファイル内容の出力。";
	die "$cfileファイルから読み込み失敗($!)。" unless open my $file_fh, '<', $cfile;
	while( <$file_fh> ) {
		chomp;
		say "\t$_";
	}
	say "以下、$hogeファイル内容の出力。";
	die "$hogeファイルから読み込み失敗($!)。" unless open my $file_fh, '<', $hoge;
	while( <$file_fh> ) {
		chomp;
		say "\t$_";
	}
	close $file_fh;

	# 削除する順番は順不同で構わないようだ。
	unlink $cfile or warn "$cfileファイル削除失敗($!)。";
	unlink $hoge or warn "$hogeファイル削除失敗($!)。";
}
&linkfunc(@ARGV);
```

以下、(ファイル削除処理はコメントアウト済みの)実行結果。
```terminal
$ ll
total 40
-rwxr-xr-x  1 asakunotomohiro  staff  1560  1 10 16:41 ソフトリンクファイル作成.pl*
$ perl ソフトリンクファイル作成.pl
ファイル(ソフトリンクファイル.txt)作成実施。
以下、シンボリックファイル.cファイル内容の出力。
	ソフトリンクファイル.txt
	リンクファイルに書き込み。
	大本のファイルに書き込み。
以下、ソフトリンクファイル.txtファイル内容の出力。
	ソフトリンクファイル.txt
	リンクファイルに書き込み。
	大本のファイルに書き込み。
$ ll
total 48
-rw-r--r--  1 asakunotomohiro  staff   115  1 10 16:41 ソフトリンクファイル.txt	←☆大本のファイル。
lrwxr-xr-x  1 asakunotomohiro  staff    34  1 10 16:41 シンボリックファイル.c@ -> ソフトリンクファイル.txt	←☆リンクファイルだとひと目で分かる。
-rwxr-xr-x  1 asakunotomohiro  staff  1560  1 10 16:41 ソフトリンクファイル作成.pl*
$ cat ソフトリンクファイル.txt
ソフトリンクファイル.txt
リンクファイルに書き込み。
大本のファイルに書き込み。
$ cat シンボリックファイル.c
ソフトリンクファイル.txt
リンクファイルに書き込み。
大本のファイルに書き込み。
$
```

<details><summary>元ファイルが存在しない場合のソフトリンクファイルの挙動確認作業</summary>

以下、リンクファイルの挙動確認作業。
```terminal
$ ll
total 48
-rw-r--r--  1 asakunotomohiro  staff   115  1 10 16:41 ソフトリンクファイル.txt
lrwxr-xr-x  1 asakunotomohiro  staff    34  1 10 16:41 シンボリックファイル.c@ -> ソフトリンクファイル.txt
-rwxr-xr-x  1 asakunotomohiro  staff  1560  1 10 16:41 ソフトリンクファイル作成.pl*
$ rm ソフトリンクファイル.txt	←☆大本のファイル削除。
$ ll
total 40
lrwxr-xr-x  1 asakunotomohiro  staff    34  1 10 16:41 シンボリックファイル.c@ -> ソフトリンクファイル.txt
-rwxr-xr-x  1 asakunotomohiro  staff  1560  1 10 16:41 ソフトリンクファイル作成.pl*
$ cat シンボリックファイル.c	←☆読み込めない。
cat: シンボリックファイル.c: No such file or directory
$
```
ハードリンクファイルとの違いが判明した。  

</details>


<a name="practicaluseFileoperationlinkandfilesymboliclinkfollow"></a>
#### ソフトリンクファイルから大本にたどる方法。
以下、リンクファイル判定プログラム。
```perl
use v5.24;

sub linkfunc() {
	my $hoge = "ファイル.txt";	# 大本のファイル名。
	die "書き込み失敗($!)。" unless open my $file_fh, '>>', $hoge;

	my $symfile = 'シンボリックファイル.c';
	symlink $hoge, $symfile or warn "ソフトリンクファイル作成失敗($!)。";

	my $linkfile = 'ハードリンクファイル.c';
	link $hoge, $linkfile or warn "ハードリンクファイル作成失敗($!)。";

	say "$hogeファイルの大本のファイルをたどる=>" . readlink $hoge;
	say "$symfileファイルの大本のファイルをたどる=>" . readlink $symfile;
	say "$linkfileファイルの大本のファイルをたどる=>" . readlink $linkfile;
}
&linkfunc(@ARGV);
```
以下、その結果。
```terminal
$ perl リンクファイル確認.pl
ファイル.txtファイルの大本のファイルをたどる=>
シンボリックファイル.cファイルの大本のファイルをたどる=>ファイル.txt
ハードリンクファイル.cファイルの大本のファイルをたどる=>
$ ll
total 48
lrwxr-xr-x  1 asakunotomohiro  staff    16  1 10 17:00 シンボリックファイル.c@ -> ファイル.txt	←☆ソフトリンクファイル。
-rw-r--r--  2 asakunotomohiro  staff     0  1 10 17:00 ファイル.txt	←☆大本ファイル。
-rw-r--r--  2 asakunotomohiro  staff     0  1 10 17:00 ハードリンクファイル.c	←☆ハードリンクファイル。
-rwxr-xr-x  1 asakunotomohiro  staff  1783  1 10 16:51 リンクファイル確認.pl*
$
```
シンボリックリンクでない場合の結果は、undefが返る。  
ハードリンクファイルの扱いはどうすれば良い？  


<a name="practicaluseFileoperationlinkandfilesymboliclinkmakeghost"></a>
#### 存在しないファイルからソフトリンクファイルの作成。
ファイルが存在しない場合、ハードリンクファイル作成はできない。  
しかし、ソフトリンクファイルの場合は、大本ファイルの存在有無にかかわらず、作成できる。  
以下、プログラム。
```perl
use v5.24;

sub linkfunc() {
	my $symfile = 'シンボリックファイル.c';
	symlink '存在しないファイル.txt', $symfile or warn "ソフトリンクファイル作成失敗($!)。";

	my $linkfile = 'ハードリンクファイル.c';
	link '存在しないファイル.txt', $linkfile or warn "ハードリンクファイル作成失敗($!)。";
}
&linkfunc(@ARGV);
```
以下、実行結果。
```terminal
$ ll
total 48
-rwxr-xr-x  1 asakunotomohiro  staff   379  1 10 17:13 リンクファイル作成.pl*
$ perl リンクファイル作成.pl
ハードリンクファイル作成失敗(No such file or directory)。 at リンクファイル作成.pl line 8.
$ ll
total 48
lrwxr-xr-x  1 asakunotomohiro  staff    31  1 10 17:13 シンボリックファイル.c@ -> 存在しないファイル.txt
-rwxr-xr-x  1 asakunotomohiro  staff   379  1 10 17:13 リンクファイル作成.pl*
$ cat シンボリックファイル.c	←☆存在しないファイルを開くことは出来ない。
cat: シンボリックファイル.c: No such file or directory
$
```
ハードリンクファイルは元ファイルと容量が同じだった。  
しかし、ソフトリンクファイルは、元ファイルと容量が異なることを考えれば、中身のないファイルだというのが分かる。  


<a name="practicaluseFileoperationSpecialvariables"></a>
### 特殊変数
一般的に変更不要だが、どうしても変更する場合は、処理終了後に戻すこと。  
また、通常は変更しないため、他のプログラムに影響しないように使うこと。  

* 種類。  
  * `$.`  
    読み取り時に、現在の行番号を保持する。  
  * `$/`  
    入力時の区切り文字を設定している。  
  * `$\`  
    出力時の区切り文字を設定している。  
  * `$,`  
    出力時の区切り文字を設定している。  
    上記`$\`とは当然違う箇所の区切り文字なので気をつけること。  
  * `$"`  
    リストの区切り文字(ダブルクォート文字列で囲まれたリスト表示に影響する)。  
  * `$0`  
    現在のプログラム名。  
  * `$^W`  
    警告スイッチ(`-w`)の現在の値。  
    設定により、オン／オフを切り替えられる。  
  * `$ARGV`  
    <ARGV>から読み込まれる現在のファイル。  
  * `@ARGV`  
    コマンドライン引数。  
  * `@F`  
    オートスプリット配列というものだが、それが何か分からない。  
  * [`DATAファイルハンドル`](#practicaluseFileoperationSpecialvariablesdata)  
    同じファイル内に記述した文字列を **\_\_END\_\_** になるまで読み込む。  


<a name="practicaluseFileoperationSpecialvariablesdata"></a>
#### DATAファイルハンドル
一部のファイル読み取り処理の動作確認用に、同じファイル内にファイル内容を記載しておき、それを読み取るという仕組み。  

以下、プログラム例）
```perl
sub datafilehandle() {
	while( <DATA> ) {
		print;
	}
}
&datafilehandle(@ARGV);

__END__	←☆mainパッケージでない場合、エラーになるため、そのときは__DATA__を使う。
テスト用
	ファイルハンドル
読み取れているか？
```

以下、実行結果。
```terminal
$ perl special.pl
テスト用
	ファイルハンドル
読み取れているか？
$
```
この技法は今後活用していこうと思う。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusejsonfile"></a>
<details><summary>応用知識-jsonデータ</summary>

JSONとは、
> JavaScriptのオブジェクト記法を用いたデータ交換フォーマット形式のこと。  

JavaScript Object Notationの略が**JSON**と言うことだと今回初めて知ったよ。  
要は、ブラウザとのやりとりに便利ってこと？  

* 簡易目次  
  * [JSONのデータ型](#practicalusejsonfiledatatype)  
  * [簡易プログラム(Perl⇒JSON)](#practicalusejsonfilesampleprogramperltojson)  
  * [簡易プログラム(Perl⇒JSON⇒ファイル書き出し)](#practicalusejsonfilesampleprogramperltojsontofileoutput)  
  * [簡易プログラム(JSONファイル⇒Perl)](#practicalusejsonfilesampleprogramjsonfiletoperl)  
  * [pretty(見やすく成形)オプション](#practicalusejsonfileoptionpretty)  
  * [space_before(前にスペース付与)オプション](#practicalusejsonfileoptionspace_before)  
  * [space_after(後ろにスペース付与)オプション](#practicalusejsonfileoptionspace_after)  
  * [relaxed((デコード時に整形する)オプション](#practicalusejsonfileoptionrelaxed)  
  * [canonical(並び替え)オプション](#practicalusejsonfileoptioncanonical)  
  * [allow_nonref(常に有効化された)オプション](#practicalusejsonfileoptionallownonref)  
  * [allow_unknown(よく分からない)オプション](#practicalusejsonfileoptionallowunknown)  
  * [allow_blessed(よく分からない)オプション](#practicalusejsonfileoptionallowblessed)  
  * [convert_blessed(よく分からない)オプション](#practicalusejsonfileoptionconvertblessed)  
  * [allow_tags(よく分からない)オプション](#practicalusejsonfileoptionallowtags)  
  * [boolean_values(よく分からない)オプション](#practicalusejsonfileoptionbooleanvalues)  
  * [filter_json_object(よく分からない)オプション](#practicalusejsonfileoptionfilterjsonobject)  
  * [filter_json_single_key_object(よく分からない)オプション](#practicalusejsonfileoptionfilterjsonsinglekeyobject)  
  * [shrink(よく分からない)オプション](#practicalusejsonfileoptionshrink)  
  * [max_depth(よく分からない)オプション](#practicalusejsonfileoptionmaxdepth)  
  * [max_size(よく分からない)オプション](#practicalusejsonfileoptionmaxsize)  
  * [encodeオプション](#practicalusejsonfileoptionencode)  
  * [decodeオプション](#practicalusejsonfileoptiondecode)  
  * [decode_prefix(よく分からない)オプション](#practicalusejsonfileoptiondecodeprefix)  
  * [allow_singlequote(よく分からない)オプション](#practicalusejsonfileoptionallowsinglequote)  
  * [allow_barekey(よく分からない)オプション](#practicalusejsonfileoptionallow)  
  * [allow_bignum(よく分からない)オプション](#practicalusejsonfileoptionallowbignum)  
  * [loose(よく分からない)オプション](#practicalusejsonfileoptionloose)  
  * [escape_slash(よく分からない)オプション](#practicalusejsonfileoptionescapeslash)  
  * [indent_length(よく分からない)オプション](#practicalusejsonfileoptionindentlength)  
  * [sort_by(よく分からない)オプション](#practicalusejsonfileoptionsortby)  
  * [incr_parse(よく分からない)オプション](#practicalusejsonfileoptionincrparse)  
  * [incr_text(よく分からない)オプション](#practicalusejsonfileoptionincrtext)  
  * [incr_skip(よく分からない)オプション](#practicalusejsonfileoptionincrskip)  
  * [incr_reset(よく分からない)オプション](#practicalusejsonfileoptionincrreset)  

ざっくりした説明で言うならば、[ハッシュ](#practicaluseHash)そのもの。  
以下、例）
```json
[	←☆無名配列リファレンス
    {	←☆無名ハッシュリファレンス
        "No":1,	←☆Noがキー・1が値。
        "Name":"初めてのPerl 第7版",
        "ISBN":"978-4-87311-824-6",
        "URL":"https://www.oreilly.co.jp/books/9784873118246/",
    }
    {	←☆2つ目の無名ハッシュリファレンス
        "No":2,	←☆Noがキー・2が値。
        "Name":"続・初めてのPerl 改訂第2版",
        "ISBN":"978-4-87311-628-0",
        "URL":"https://www.oreilly.co.jp/books/9784873116280/",
    }
]
```
JSONの場合は、キーもダブルクォーテーションで囲むことが必須になる。  
シングルクォートで囲むのは間違い。  
どちらにせよ、Perlのハッシュの場合、キーにはそんなもの不要で扱える。  

<a name="practicalusejsonfiledatatype"></a>
* JSONのデータ型
  * 文字列  
    ダブルクォーテーションで囲む。  
    例）"初めてのPerl 第7版"  
  * 数値  
    数字のみ。  
    例）1  
  * null  
    小文字で記述する。  
    例）null  
  * bool値  
    例）true  
  * オブジェクト  
    入れ子ができる。  
  * 配列  
    []記号で囲む。  
    例）"配列":[1, 2, 3, 4,]  


<a name="practicalusejsonfilesampleprogramperltojson"></a>
### 簡易プログラム
PerlのハッシュをJSONデータに変換。
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my %hash = (	←☆これを変換する。
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);

	my $json = JSON::PP->new->utf8->space_after->encode( decode('utf-8', \%hash ));
	say $json;	# "HASH(0x7fbf87805340)"	←☆なぜか文字列扱いされている(これでは取り出せない？)。

	my $json = JSON::PP->new->utf8->space_after->encode( decode('utf-8', %hash ));
	say $json;	# "4"

	my $output = decode( 'utf-8', encode_json ( \%hash ));	# 上記の処理とは逆だった。
		# 今回の処理で成功したのは、json形式に変換後、utf8に変換しているから正常に表示されている。
		# 今までのやり方は、utf8に変換後にjson形式にしようとしているため、ハッシュリファレンスがそのまま文字列扱いされている・・・のだろう。
	say $output;	# {"phone":"ガラケー","cable":"USB-TypeC","today":20220309,"apple":"Lightning"}

	my $string =  decode('utf-8', JSON::PP->new->utf8->space_after->encode( \%hash ) );	# ってことで、これも正解。
	say $string;	# {"today": 20220309,"phone": "ガラケー","cable": "USB-TypeC","apple": "Lightning"}
}
&json();
```


<a name="practicalusejsonfilesampleprogramperltojsontofileoutput"></a>
### 簡易プログラム
PerlのハッシュをJSONデータに変換後ファイルに書き出し。  
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my $filename = 'hashテスト書き込み.txt';
	my %hash = (
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);

	my $json = JSON::PP->new();

	my $string =  decode('utf-8', $json->utf8->pretty->canonical->encode( \%hash ) );
	say $string;	←☆JSONデータに書き換えられている(これをファイルに書き出す)。
		# {
		#    "apple" : "Lightning",
		#    "cable" : "USB-TypeC",
		#    "phone" : "ガラケー",
		#    "today" : 20220309
		# }
	say '-' x 30;

	open my $file_fh, '>', $filename
		or die "$filenameファイルオープン失敗($!)。";
	print {$file_fh} $string;	←☆JSONデータとしてファイルに書き込み。
	close $file_fh;

	open my $fileFh, '<', $filename
		or die "$filenameファイルオープン失敗($!)。";
	say $fileFh;	# GLOB(0x7fbb0481c6b0)
	foreach my $value ( <$fileFh> ) {
		print $value;	←☆ファイルに書き込まれたかを確認しているだけなので、JSONデータとして読み込んではいない。
			# {
			#    "apple" : "Lightning",
			#    "cable" : "USB-TypeC",
			#    "phone" : "ガラケー",
			#    "today" : 20220309
			# }
	}
}
&json();
```


<a name="practicalusejsonfilesampleprogramjsonfiletoperl"></a>
### 簡易プログラム
ファイルのJSONデータをPerlで読み込む。
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my $filename = 'JSONデータ.txt';
	open my $fileFh, '<', $filename
		or die "デスクトップの$filenameファイルオープン失敗($!)。";
	my @file = <$fileFh>;
	foreach my $value ( @file ) {
		chomp $value;
		say $value;
	}

	my $json = JSON::PP->new();
	my $string = $json->utf8(0)->decode( "@file" );	# UTF8がOFFになっているようだ？
	say $string;	# HASH(0x7fa95d001bd0)
	while( my( $key, $value ) = each ( %$string )) {
		say "$key->$value";	# 当たり前だが、出力は順不同。
			# today->20220309
			# phone->ガラケー
			# cable->USB-TypeC
			# apple->Lightning
	}
	say '-' x 30;
	$string->{phone} = 'スマートフォン';	# ハッシュデータとして書き換え。
	#my $output = decode('utf-8', $json->utf8(1)->pretty->canonical->encode( $string ));	# 書き換えたデータをJSONに置き換え。
	my $output = $json->utf8(0)->pretty->canonical->encode( $string );	# 上記と同じ結果になるようだ(今回UTF8-OFF)。
	say $output;
		# {
		#    "apple" : "Lightning",
		#    "cable" : "USB-TypeC",
		#    "phone" : "スマートフォン",	←☆書き換わっている。
		#    "today" : 20220309
		# }
}
&json();
```
UTF-8プラグマが何ともしがたい存在。  
それ以外は、普通のハッシュなどの扱いなので、困ることはないだろう。  


<a name="practicalusejsonfileoptionpretty"></a>
#### オプション-pretty
見やすいように成形するオプション。
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my %hash = (
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);
	my $json = JSON::PP->new();
	my $json = $json->pretty('真');	# もっとも読みやすく加工される。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;
	# {	←☆めちゃくちゃ見やすくなった(上記設定値を偽にした場合は、1行表示になる)。
	#    "apple" : "Lightning",
	#    "today" : 20220309,
	#    "phone" : "ガラケー",
	#    "cable" : "USB-TypeC"
	# }	←☆ただし、結局はハッシュなので、順不同で、都度変わる。
}
&json();
```
使う時には、有効化しておきたいオプションのひとつ。  


<a name="practicalusejsonfileoptionspacebefore"></a>
#### オプション-space\_before
前に余分なスペースを付けるオプション。
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my %hash = (
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);
	my $json = JSON::PP->new();
	#my $json = $json->space_before(0);	# 偽がデフォルト値のようだ。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"phone": "ガラケー","today": 20220309,"apple": "Lightning","cable": "USB-TypeC"}

	my $json = $json->space_before('真');	# 前に余分なスペースを付ける。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"phone" : "ガラケー","today" : 20220309,"apple" : "Lightning","cable" : "USB-TypeC"}
}
&json();
```
コロン`:`記号の前に付いているように見えるが、前って本当にコロンの前？  


<a name="practicalusejsonfileoptionspaceafter"></a>
#### オプション-space\_after
後ろに余分なスペースを付けるオプション。
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my %hash = (
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);

	my $json = JSON::PP->new();
	my $json = $json->space_after(0);	# 偽(後ろの余分なスペースを外す)。エンコード時に有効。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"today": 20220309,"phone": "ガラケー","apple": "Lightning","cable": "USB-TypeC"}
	my $json = $json->space_after('真');	# 真(後ろに余分なスペースを付ける)。エンコード時に有効。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"today": 20220309,"phone": "ガラケー","apple": "Lightning","cable": "USB-TypeC"}
}
&json();
```
変わっているように見えない。  


<a name="practicalusejsonfileoptionrelaxed"></a>
#### オプション-relaxed
データ末尾にもカンマを付けたり、シャープ・ダブルスラッシュ・スラッシュアスタリスクでコメント化など有効にするオプション。  

無効`my $json = $json->relaxed(0);`  
有効`my $json = $json->relaxed(1);`  


<a name="practicalusejsonfileoptioncanonical"></a>
#### オプション-canonical
並び替えるオプション。
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my %hash = (
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);

	my $json = JSON::PP->new();
	say '-' x 30;
	my $json = $json->canonical(0);	# 偽(標準動作)。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"today": 20220309,"cable": "USB-TypeC","apple": "Lightning","phone": "ガラケー"}
	my $json = $json->canonical('真');	# キーで並び替える(エンコード時に有効)。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"apple": "Lightning","cable": "USB-TypeC","phone": "ガラケー","today": 20220309}
}
&json();
```
欠点は、過負荷が発生すること。  
しかし、常に有効化したい。  


<a name="practicalusejsonfileoptionallownonref"></a>
#### オプション-allow\_nonref
常に有効化されたオプション。  
無効化の場合、エンコード時に、配列リファレンスもしくはハッシュリファレンスを渡さない場合エラーになるなど色々制約があるため、無効化する必要が無い。  
以下、変化が見られないプログラム。
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my %hash = (
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);

	my $json = JSON::PP->new();
	my $json = $json->allow_nonref(0);	# 偽。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"phone": "ガラケー","cable": "USB-TypeC","today": 20220309,"apple": "Lightning"}
	my $json = $json->allow_nonref('真');	# いいように変換(標準動作)。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"phone": "ガラケー","cable": "USB-TypeC","today": 20220309,"apple": "Lightning"}
}
&json();
```
スカラーなどを渡せばエラーが発生して変化がわかるのだろうが、そんな変化は見たくない。  
何より、エラーを発生することは全く求めていない。  


<a name="practicalusejsonfileoptionallowunknown"></a>
#### オプション-allow\_unknown
これ何？
```perl
use v5.24;
use JSON::PP;
use Encode;

sub json() {
	my %hash = (
			today => 20220309,
			apple => 'Lightning',
			cable => 'USB-TypeC',
			phone => 'ガラケー',
		);

	my $json = JSON::PP->new();
	my $json = $json->allow_unknown(0);	# 偽。
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"today": 20220309,"cable": "USB-TypeC","apple": "Lightning","phone": "ガラケー"}
	my $json = $json->allow_unknown('真');	# これは何をするオプション？
	my $string =  decode('utf-8', $json->utf8->space_after->encode( \%hash ) );
	say $string;	# {"today": 20220309,"cable": "USB-TypeC","apple": "Lightning","phone": "ガラケー"}
}
&json();
```


<a name="practicalusejsonfileoptionallowblessed"></a>
#### オプション-allow\_blessed
よく分からない。  
[bless演算子](#practicaluseblessoperator)が関わっているのは確かだろう。  


<a name="practicalusejsonfileoptionconvertblessed"></a>
#### オプション-convert\_blessed
よく分からない。  
[bless演算子](#practicaluseblessoperator)が関わっているのは確かだろう。  


<a name="practicalusejsonfileoptionallowtags"></a>
#### オプション-allow\_tags
よく分からない。  


<a name="practicalusejsonfileoptionbooleanvalues"></a>
#### オプション-boolean\_values
よく分からない。  


<a name="practicalusejsonfileoptionfilterjsonobject"></a>
#### オプション-filter\_json\_object
よく分からない。  


<a name="practicalusejsonfileoptionfilterjsonsinglekeyobject"></a>
#### オプション-filter\_json\_single\_key\_object
よく分からない。  


<a name="practicalusejsonfileoptionshrink"></a>
#### オプション-shrink
よく分からない。  


<a name="practicalusejsonfileoptionmaxdepth"></a>
#### オプション-max\_depth
よく分からない。  


<a name="practicalusejsonfileoptionmaxsize"></a>
#### オプション-max\_size
よく分からない。  


<a name="practicalusejsonfileoptionencode"></a>
#### オプション-encode
よく分からない。  


<a name="practicalusejsonfileoptiondecode"></a>
#### オプション-decode
よく分からない。  


<a name="practicalusejsonfileoptiondecodeprefix"></a>
#### オプション-decode\_prefix
よく分からない。  


<a name="practicalusejsonfileoptionallowsinglequote"></a>
#### オプション-allow\_singlequote
※JSON::PP限定  


<a name="practicalusejsonfileoptionallow\_barekey"></a>
#### オプション-allow\_barekey
※JSON::PP限定  


<a name="practicalusejsonfileoptionallowbignum"></a>
#### オプション-allow\_bignum
※JSON::PP限定  


<a name="practicalusejsonfileoptionloose"></a>
#### オプション-loose
※JSON::PP限定  


<a name="practicalusejsonfileoptionescapeslash"></a>
#### オプション-escape\_slash
※JSON::PP限定  


<a name="practicalusejsonfileoptionindentlength"></a>
#### オプション-indentlength
※JSON::PP限定  


<a name="practicalusejsonfileoptionsortby"></a>
#### オプション-sort\_by
※JSON::PP限定  


<a name="practicalusejsonfileoptionincrparse"></a>
#### オプション-incr\_parse
※インクリメンタルパーシング  


<a name="practicalusejsonfileoptionincrtext"></a>
#### オプション-incr\_text
※インクリメンタルパーシング  


<a name="practicalusejsonfileoptionincrskip"></a>
#### オプション-incr\_skip
※インクリメンタルパーシング  


<a name="practicalusejsonfileoptionincrreset"></a>
#### オプション-incr\_reset
※インクリメンタルパーシング  

</details>

<a name="practicaluseDirectorymanipulation"></a>
<details><summary>応用知識-ディレクトリ操作(入出力・File-I/O)</summary>

<a name="practicaluseDirectorymanipulationDirectory"></a>
### [ディレクトリ](https://perldoc.jp/docs/perl/5.22.1/perlport.pod)
移植性のあるプログラムを作成するにあたり、ファイルとファイルシステムについて考えておく必要がある。  
その中のひとつに、ディレクトリ名・ディレクトリのPath・ディレクトリへの権限・ホームディレクトリなどを考慮しておく必要がある。  
今回は、そんな大それた話ではない。  
以下、普通にディレクトリに特化した話をしていく。  


<a name="practicaluseDirectorymanipulationDirectorycurrent"></a>
### カレントディレクトリ及びディレクトリまたぎ(カレントディレクトリ移動)
現在のディレクトリを取得する。  
そして、カレントディレクトリの場所を移動する("ディレクトリ移動"では、ディレクトリを別の場所に移すように感じる)。  

以下、プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。
my $currentDir;

sub inputOutput() {
	$currentDir = getcwd();	# カレントディレクトリを保存。
	say $currentDir;	# /Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語

	{
	say "以下、カレントディレクトリを移動後、カレントディレクトリを表示する。";
	chdir '../ひな形/基礎知識用の勉強' or die "ディレクトリ移動失敗($!)。";
										# ディレクトリ移動失敗(Permission denied)。 at ディレクトリハンドル.pl line 10.
	my $dirchenge = getcwd();
	say $dirchenge;
		# /Users/asakunotomohiro/study勉強用Githubリポジトリ/ひな形/基礎知識用の勉強
	}
}
&inputOutput();
say getcwd();	# /Users/asakunotomohiro/study勉強用Githubリポジトリ/ひな形/基礎知識用の勉強
				# ブロックを抜け出たため、カレントディレクトリが戻ると思ったが、戻らず。

chdir or die "ディレクトリ移動失敗($!)。";	# 引数なしの場合、ホームディレクトリに移動する。
say '$ENV{HOME}：' . "<$ENV{HOME}>および、" . '$ENV{LOGDIR}：' . "<$ENV{LOGDIR}>";
				# $ENV{HOME}：</Users/asakunotomohiro>および、$ENV{LOGDIR}：<>
say getcwd();	# /Users/asakunotomohiro

chdir $currentDir or die "ディレクトリ移動失敗($!)。";	# カレントディレクトリに戻る。
say getcwd();	# /Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語
```
カレントディレクトリから移動した場合に関係なく、Perlプログラムを抜け出たときのカレントディレクトリは移動していない。  
そして、引数を渡さない場合、極力ホームディレクトリに移動する(Windowsの場合、失敗する)。  


<a name="practicaluseDirectorymanipulationDirectoryglob"></a>
### グロブ(globbing)
グロブとは、ファイル名パターンをマッチするファイル名に展開すること(正規表現ではない)。  

※[型グロブ](#practicaluseTypeglob)は別で説明している。  
※[正規表現](#practicaluseRegularexpression)は別で説明している(グロブでのマッチと正規表現でのマッチは意味が異なる)。  

以下、シェルのグロブ。
```terminal
$ ll
total 552
-rw-r--r--   1 asakunotomohiro  staff  261903  1  8 13:41 README.md
drwxr-xr-x  15 asakunotomohiro  staff     480  1  7 18:03 応用知識用の勉強/
-rw-r--r--   1 asakunotomohiro  staff   10153  1  7 17:54 環境構築(インストール).md
drwxr-xr-x   7 asakunotomohiro  staff     224  1  7 17:54 基礎知識用の勉強/
-rwxr-xr-x   1 asakunotomohiro  staff     132  1  7 17:54 version.pl*	←☆これを表示したい。
-rwxr-xr-x   1 asakunotomohiro  staff     160  1  7 17:54 helloWorld.pl*	←☆これを表示したい。
drwxr-xr-x   9 asakunotomohiro  staff     288  1  7 17:54 Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける/
$ ls *pl	←☆グロブを用いたファイル表示。
helloWorld.pl	version.pl
$
```

以下、Perl側でのグロブ利用プログラム。
```perl
use v5.24;

sub inputOutput() {
	my @plfiles = glob '*.pl';
	say "@plfiles";	# helloWorld.pl version.pl

	@plfiles = glob '*.pl *.md';	# 欲しいパターンが複数ある場合は、スペース区切りをする。
	foreach my $plfile ( @plfiles ) {
		say $plfile;
			# helloWorld.pl
			# version.pl
			# 環境構築(インストール).md
			# README.md
	}

	@plfiles = glob '*';	# ドットで始まるファイル以外を取り出す。
	foreach my $plfile ( @plfiles ) {
		say $plfile;
			# 基礎知識用の勉強
			# 応用知識用の勉強
			# 環境構築(インストール).md
			# helloWorld.pl
			# Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける
			# README.md
			# version.pl
	}

	@plfiles = glob '.*';	# ドットで始まるファイルを取り出す。
	foreach my $plfile ( @plfiles ) {
		say $plfile;
			# .
			# ..
			# .DS_Store
			# .README.md.swp
	}
}
&inputOutput();
```
シェルでグロブを利用した結果と同じになった。  
Perl5.6以前のバージョンは、`/bin/csh`を呼び出していたため、処理が遅くなっていたが、今は改善されている。  
cshを呼び出していないと言うこと？  
呼び出しているが、処理が早くなったと言うこと？  

以下、別のグロブの書き方プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub inputOutputGlob() {
	my @plfile = <*.pl>;
	say "@plfile";	# helloWorld.pl version.pl

	@plfile = glob <*.pl *.md>;	# この書き方は間違い。
	say "@plfile";	# helloWorld.pl

	@plfile = <*.pl *.md>;
	say "@plfile";	# helloWorld.pl version.pl 環境構築(インストール).md README.md

	@plfile = <*>;
	say "@plfile";	# 基礎知識用の勉強 応用知識用の勉強 環境構築(インストール).md helloWorld.pl Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける README.md version.pl

	my $period = './';
	@plfile = <$period>;	# この書き方は間違い(ファイルハンドル扱いになっている)。
	say "@plfile";	# . .. .DS_Store .README.md.swp

	my $period = '.';
	@plfile = <$period/.*>;
	say "@plfile";	# . .. .DS_Store .README.md.swp

	$currentDir = getcwd();
	@plfile = <$currentDir/.*>;
	#say "@plfile";	# フルPathで出力される。
	foreach my $file (@plfile) {
		say $file;
			# /Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語/.
			# /Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語/..
			# /Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語/.DS_Store
			# /Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語/.README.md.swp
	}
}
&inputOutputGlob();
```
今回は、glob演算子を使わず、レガシー(遺物)表記を用いた。  
そして、この表記のほうが一般的らしい。  
※レガシー表記は、[ファイルハンドル](#practicaluseFileoperationfilehandle)と勘違いされるため、気をつけて使うこと。  


<a name="practicaluseDirectorymanipulationDirectoryhandle"></a>
### ディレクトリハンドル
ファイルハンドルと同じように、ディレクトリハンドルが存在する。  
ファイルハンドルの場合はファイルの中身を取り出すが、ディレクトリハンドルはディレクトリの中身(ファイル名など)を取り出す。  

以下、裸のワード版プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub dirInputOutput() {
	my $currentDir = getcwd();
	opendir DIR, $currentDir or die "ディレクトリオープン失敗($!)。";
	say DIR;	# この行がなかったことになっている。
	foreach my $filename (readdir DIR) {
		say $filename;
	}

	closedir DIR;
}
&dirInputOutput(@ARGV);
```

以下、出力結果。
```terminal
.
..
基礎知識用の勉強
version.pl
.DS_Store
.README.md.swp
README.md
応用知識用の勉強
helloWorld.pl
環境構築(インストール).md
Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける
```
何も考えずに取得する。  

以下、スカラー変数版プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub dirInputOutput() {
	my $currentDir = getcwd();
	opendir my $dh, $currentDir or die "ディレクトリオープン失敗($!)。";
	say $dh;	# GLOB(0x7fd2578037a8)
	foreach my $filename (readdir $dh) {
		say $filename;
	}

	closedir $filename;
}
&dirInputOutput(@ARGV);
```
出力結果は、上記と同じ。  


#### ディレクトリハンドルの補填
ディレクトリハンドルを通常利用する場合、ファイル名(ディレクトリ名)のみが取り出され、フルPathでの取り出しが出来ない。  
そのため、フルPathにするには、自前で組み立てる必要がある。  
それ以外の欠点は、指定したディレクトリ配下を例外なく取り出すこと。  
上記のグロブで目的のファイルのみを取り出したようにできない。  
そのため、これも自前で取捨選択する必要がある。  
以下、そのプログラム例）
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub inputOutput() {
	my $currentDir = getcwd();
	opendir my $dh, $currentDir or die "ディレクトリオープン失敗($!)。";
	foreach my $filename (readdir $dh) {
		next if $filename =~ /^[.]/;	# 先頭がピリオドで始まる場合、先頭処理に戻る。
		say $filename;
	}

	closedir $dh;
}
&inputOutput(@ARGV);
```
これは、カレントディレクトリ`.`や親ディレクトリ`..`、それ以外にも隠しファイル`.[ファイル名]`を除外するプログラムになっている。  

以下、出力結果。
```terminal
基礎知識用の勉強
version.pl
README.md
応用知識用の勉強
helloWorld.pl
環境構築(インストール).md
Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける
```

以下、指定したファイルのみを取り出すプログラム(拡張子で判断する)。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub inputOutput() {
	my $currentDir = getcwd();
	opendir my $dh, $currentDir or die "ディレクトリオープン失敗($!)。";
	while (my $filename = readdir $dh) {
		next unless $filename =~ /\.pl\z/;	# 拡張子がplでない場合、先頭処理に戻る。
		say $filename;
	}

	closedir $dh;
}
&inputOutput(@ARGV);
```
以下、出力結果。
```terminal
version.pl
helloWorld.pl
```
今回のファイル取り出し方法は、フルPathにならないため、何もPathを指定せずにファイルを操作する場合は、カレントディレクトリのファイルだという前提でファイル操作が行われるため、気をつけること。  


<a name="practicaluseDirectorymanipulationDirectoryMakeDel"></a>
### ディレクトリ作成及び削除
ディレクトリを作成するには、**mkdir関数**を使うことで、ディレクトリの作成が完了する。  
様式：
`mkdir ディレクトリ名, 権限;`  
※権限部分は数字を渡す必要がある。  
[8進数](#understandnAryNotationChapter2)になっていればいいため、渡す方法は10進数でも16進数でも問題ない。  
しかし、普通は、8進数で渡す方が良いだろう。  

ディレクトリを削除するには、**rmdir演算子**を使うことで、ディレクトリの削除が完了する。  
様式：
`rmdir ディレクトリ名;`  

以下、作成プログラム例）
```perl
use v5.24;

my $hogeDir = "本日は晴天なり。";

sub dirMake() {
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(0755=>01363)。
	unless( -d $hogeDir ) {
		say "'$hogeDir'ディレクトリがない。";
	}
	say "以下、ディレクトリ作成実施。";
	mkdir $hogeDir, oct($permissions) or warn "ディレクトリ作成失敗($!)。";
	if( -d $hogeDir ) {
		say "'$hogeDir'ディレクトリがある。";
	}
	say "以下、ディレクトリ削除実施。";
	rmdir $hogeDir or warn "ディレクトリ削除失敗($!)。";
	if( -d $hogeDir ) {
		say "'$hogeDir'ディレクトリがある。";
	}
	else {
		say "'$hogeDir'ディレクトリ削除済み。";
	}
}
&dirMake(@ARGV);
```

以下、実施メッセージ内容。
```text
'本日は晴天なり。'ディレクトリがない。
以下、ディレクトリ作成実施。
'本日は晴天なり。'ディレクトリがある。
以下、ディレクトリ削除実施。
'本日は晴天なり。'ディレクトリ削除済み。
```

以下、削除対象のディレクトリ配下にファイルなどがある場合削除できないプログラム例）
```perl
use v5.24;

my $hoge = "本日は晴天なり。";
my @hoge = qw( 本日は 晴天なり。 本日は晴天なり。 );

sub directory() {
	my $dirFilename = $hoge . '/' . $hoge . '.txt';

	say "以下、ディレクトリを削除する。";
	rmdir $hoge or warn "ディレクトリ削除失敗($!)。";
				# ディレクトリ削除失敗(Directory not empty)。 at ディレクトリ作成及び削除.pl line 10.
	if( -d $hoge ) {
		say "\tディレクトリ削除失敗により、'$hoge'ディレクトリがある。";
	}
	say "以下、配下のファイルを削除する(ディレクトリを消すために)。";
	unlink $dirFilename or warn "'$dirFilename'ファイル削除失敗($!)。";
	say "以下、再度ディレクトリを削除する。";
	rmdir $hoge or warn "ディレクトリ削除失敗($!)。";
	unless( -d $hoge ) {
		say "\t'$hoge'ディレクトリ削除済み。";
	}

	say "以上。"
}
&directory(@ARGV);
```

以下、実行結果。
```terminal
$ ll -R
total 16
-rwxr-xr-x  1 asakunotomohiro  staff  941  1 12 11:38 ディレクトリ作成及び削除.pl*
drwxr-xr-x  3 asakunotomohiro  staff   96  1 12 11:36 本日は晴天なり。/

./本日は晴天なり。:
total 8
-rw-r--r--  1 asakunotomohiro  staff  51  1 12 11:36 本日は晴天なり。.txt	←☆このファイルが邪魔になっている。
$ cat 本日は晴天なり。/本日は晴天なり。.txt
本日は
晴天なり。
本日は晴天なり。
$ perl ディレクトリ作成及び削除.pl	←☆削除実施。
以下、ディレクトリを削除する。
ディレクトリ削除失敗(Directory not empty)。 at ディレクトリ作成及び削除.pl line 10.
	ディレクトリ削除失敗により、'本日は晴天なり。'ディレクトリがある。
以下、配下のファイルを削除する(ディレクトリを消すために)。
以下、再度ディレクトリを削除する。
	'本日は晴天なり。'ディレクトリ削除済み。
以上。
$ ll -R	←☆ディレクトリが消えている。
total 16
-rwxr-xr-x  1 asakunotomohiro  staff  941  1 12 11:38 ディレクトリ作成及び削除.pl*
$
```
この例から分かるとおり、削除対象のディレクトリ配下に、ファイルだけでなく、ディレクトリがある場合、さらなるプログラム追加が必要になる。  
それができるのは、[File::Path](https://perldoc.jp/docs/modules/File-Temp-0.22/Temp.pod)の**rmtree()関数**はずなのだが、Perlに付属していないのか、Helpに載っていなかったぞ!?  
[MetaCPAN](https://metacpan.org)に[File::Path](https://metacpan.org/pod/File::Path)がある？  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>


<a name="practicalusePropertymanipulation"></a>
<details><summary>応用知識-プロパティ操作(ファイル・ディレクトリ)</summary>

<a name="practicalusePropertymanipulationpermissionchange"></a>
### 権限(パーミッション)変更
ディレクトリに関するのは権限だけのようだ。  
タイムスタンプの変更が出来ても良さそうなのにな。  

様式：
`chmod 権限, ディレクトリ名;`  
ディレクトリ作成同様、権限部分は8進数を指定する必要がある。  

※注意事項として、カレントディレクトリ配下直下ファイルの権限を変更したところで、カレントディレクトリに全ての権限が付与されているならば、そのファイルはすべての権限が付与されていることになる。  
ファイルの権限を変更する場合は、そのファイルが収まっているディレクトリ権限が基準になる。  


以下、ディレクトリ権限が無いため、配下のディレクトリを削除できず、エラーが吐き出される。
```perl
use v5.24;

my $dirmaster = "本日は晴天なり。";

sub dirPermissions() {
	my $permissions = "0755";
	my $dirsubdir = "$dirmaster/晴れ";

	unless( -d $dirmaster ) {
		say "'$dirmaster'ディレクトリがない。";
	}
	say "直下にディレクトリを作成する。";
	mkdir $dirmaster, oct($permissions) or warn "ディレクトリ作成失敗($!)。";
	if( -d $dirmaster ) {
		say "'$dirmaster'ディレクトリから権限剥奪。";
		mkdir $dirsubdir, oct($permissions) or warn "サブディレクトリ作成失敗($!)。";
		chmod 0000, $dirmaster or warn "'$dirmaster'ディレクトリの権限変更失敗($!)。";
	}
	rmdir $dirsubdir or warn "サブディレクトリ削除失敗($!)。";
						# サブディレクトリ削除失敗(Permission denied)。 at 権限変更.pl line 21.
	chmod oct($permissions), $dirmaster or warn "'$dirmaster'ディレクトリの権限変更失敗($!)。";
	say "サブディレクトリ削除実施。" and rmdir $dirsubdir or warn "サブディレクトリ削除失敗($!)。";
	say "ディレクトリ削除実施。" and rmdir $dirmaster or warn "ディレクトリ削除失敗($!)。";
}
&dirPermissions(@ARGV);
```
上記の注意事項同様、対象ディレクトリの権限を変更しただけでは効果が無く、親ディレクトリの権限を変える必要がある。  
そして、それは思惑通り、上記の権限を全て0に付与し直し、その直後の削除処理は失敗した。  

以下、ファイルの権限変更用プログラム。
```perl
use v5.24;

sub filePermissions() {
	my $permissions = "0755";
	my @hoge = qw( 本日は 晴天なり。 本日は晴天なり。 );
	my $dirunderFile = $hoge[0] . '/' . $hoge[1];

	if( -d $hoge[0] ) {
		warn "同名の$hoge[0]ディレクトリが存在する。";
	}
	mkdir $hoge[0], oct($permissions) or warn "ディレクトリ作成失敗($!)。";
	if( -d $hoge[0] ) {
		say "$hoge[0]ディレクトリに、$hoge[1]ファイルを作成する。";

		open my $file_fh, '>', $dirunderFile
			or die "$dirunderFileのファイルオープン失敗($!)";
		foreach( @hoge ) {
			say $file_fh $_;
		}
		close $file_fh;

		say "以下、直下ディレクトリの権限を書き換え不可に変更する。";
		chmod 0555, $hoge[0] or warn "$hoge[0]ディレクトリの権限変更失敗($!)。";
	}
	say "以下、作成ディレクトリ配下のファイルを削除。";
	unlink $dirunderFile or warn "ファイル削除失敗($!)。";
						# ファイル削除失敗(Permission denied)。 at 権限変更.pl line 26.
	if( -f $dirunderFile ) {
		say "$dirunderFileファイル削除失敗。";
	}
	say "以下、直下ディレクトリの権限に755を付与する。";
	chmod oct($permissions), $hoge[0] or warn "$hoge[0]ディレクトリの権限変更失敗($!)。";
	unlink $dirunderFile or warn "ファイル削除失敗($!)。";
	unless( -f $dirunderFile ) {
		say "$dirunderFileファイル削除済み。";
		rmdir $hoge[0] or warn "ディレクトリ削除失敗($!)。";
		unless( -d $hoge[0] ) {
			say "$hoge[0]ディレクトリ削除成功。";
		}
	}
}
&filePermissions(@ARGV);
```

以下、実行結果。
```terminal
ファイル削除失敗(Permission denied)。 at 権限変更.pl line 26.
本日はディレクトリに、晴天なり。ファイルを作成する。
以下、直下ディレクトリの権限を書き換え不可に変更する。
以下、作成ディレクトリ配下のファイルを削除。
本日は/晴天なり。ファイル削除失敗。
以下、直下ディレクトリの権限に755を付与する。
本日は/晴天なり。ファイル削除済み。
本日はディレクトリ削除成功。
```
結局は、対象ディレクトリの親ディレクトリ権限に引きずられるのであり、対象ディレクトリや対象ファイルの権限ではない。  
プログラムを渡したり触られたりすることが想定される分には、対象のディレクトリとファイルに直接権限を与えるのが一般的だろう。  


<a name="practicalusePropertymanipulationownerchange"></a>
### ファイルオーナー変更
[オーナ変更](https://perldoc.jp/func/chown)には、ユーザIDとグループIDを指定する必要がある。  

<details><summary>ターミナル作業</summary>

以下、ユーザ情報一覧。
```terminal
$ dscl . -list /Users | tail -6
_xserverdocs
asakunotomohiro
daemon
Guest
nobody
root
$
```
アンダーバーから始まるユーザは何？  
自動生成ユーザ？  

以下、グループ一覧とそのID。
```terminal
$ dscl . -list /Groups PrimaryGroupID | tail -10
nogroup                  -1
operator                 5
owner                    10
procmod                  9
procview                 8	←☆今回のプログラムで利用するグループ。
staff                    20	←☆ファイル作成後に自動付与されるグループ？
sys                      3
tty                      4
utmp                     45
wheel                    0
$
```

以下、ユーザ名とそのID・・・のはず。
```terminal
$ dscl . -list /Users UniqueID | tail -6
_xserverdocs             251
asakunotomohiro          501	←☆ファイル作成後に自動付与されるユーザ(このユーザで作成したのだから当たり前)。
daemon                   1
Guest                    201	←☆今回のプログラムで利用するユーザ。
nobody                   -2
root                     0
$
```
ユニークIDと言うのがユーザIDと思って良いよね。  

以下、ユーザ名とグループID・・・のはず。
```terminal
$ dscl . -list /Users PrimaryGroupID | tail -6
_xserverdocs             251
asakunotomohiro          20
daemon                   1
Guest                    201
nobody                   -2
root                     0
$
```
ユーザIDと同じように見えて、異なる。  
ユーザ自身が作成したユーザ情報は、ユーザIDとグループIDが異なるようだ。  

ユーザIDからユーザ名を取得するのは結構な労力が必要なようだ。  
困った。  
検証するのがめんどくさい・・・ゆえに、目視確認かな・・・。  

</details>

プログラム側で書き換えに失敗した。
```terminal
$ ll hoge
-rw-r--r--  1 asakunotomohiro  staff  0  1 15 12:36 hoge
$ chown Guest:staff hoge
chown: hoge: Operation not permitted
$ chown Guest:wheel hoge
chown: hoge: Operation not permitted
$ chown Guest:owner hoge
chown: hoge: Operation not permitted
$ chown Guest:operator hoge
chown: hoge: Operation not permitted
$ ll hoge
-rw-r--r--  1 asakunotomohiro  staff  0  1 15 12:36 hoge
$
```
スーパーユーザのみが変更できるようだ。  
また、Perl側では変更失敗を検知できないようだ。  

以下、変更プログラム。
```perl
defined(my $useid = getpwnam 'Guest') or die 'ユーザ名からID取得失敗。';
defined(my $groupid = getgrnam 'procview') or die 'ユーザグループ名からID取得失敗。';
chown $useid, $groupid, glob '/home/hoge/*.txt';
```
スーパーユーザから実行することで、変更されるのだろう。  


<a name="practicalusePropertymanipulation"></a>
### ファイルタイムスタンプ変更
**utime関数**を使うことで、ファイルのアクセス時刻と更新時刻の変更が可能になる。  
作成時刻は？  
64bitマシンでない場合に利用する制限には、1970年から2038年までの範囲に収める必要がある。  

様式：
`utime アクセス時刻, 修正時刻, ファイル名;`  
これも例外処理のような実行結果は返さないようだ。  

以下、プログラム。
```perl
use v5.24;

my @array = qw( 本日は 晴天なり。 本日は晴天なり。);
sub timestamp() {
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks);
		# ファイルのstat(プロパティ)情報。

	my $dirunderFile = 'タイムスタンプ.txt';
	open my $file_fh, '>', $dirunderFile
		or die "$dirunderFileのファイルオープン失敗($!)";
	foreach( @array ) {
		say $file_fh $_;
	}
	close $file_fh;

	say "以下、ファイルのタイムスタンプ取得。";
	($dev, $ino, $mode, $nlink, $uid, $gid, $rdev,
	$size, $atime, $mtime, $ctime, $blksize, $blocks)
		= stat($dirunderFile);	# ファイルのstat情報。
	say "\t最終アクセス時刻：" . &timeformatChange(localtime $atime);
	say "\t最終更新時刻：" . &timeformatChange(localtime $mtime);
	say "\t最後のinode変更時刻：" . &timeformatChange(localtime $ctime);

	say "ファイルの時刻を書き換える。";
	say "\t1年前の時刻を現在時刻にする。";
	say "\tまた、その前日を修正時刻にする。";
	my $now = time - 24 * 60 * 60 * 365;	# 今から1年前の時刻を現在時刻にする。
	my $ago = $now - 24 * 60 * 60;			# さらに1日前を修正時刻にする。
	utime $now, $ago, $dirunderFile;

	say "以下、ファイルのタイムスタンプ取得。";
	($dev, $ino, $mode, $nlink, $uid, $gid,
	$rdev, $size, $atime, $mtime, $ctime, $blksize, $blocks)
		= stat($dirunderFile);	# ファイルのstat情報。
	say "\t最終アクセス時刻：" . &timeformatChange(localtime $atime);
	say "\t最終更新時刻：" . &timeformatChange(localtime $mtime);
	say "\t最後のinode変更時刻：" . &timeformatChange(localtime $ctime);

	unlink $dirunderFile or warn "ファイル削除失敗($!)。";
	unless( -f $dirunderFile ) {
		say "$dirunderFileファイル削除済み。";
	}
}
&timestamp(@ARGV);

sub timeformatChange {
	my ($sec, $min, $hour, $mday, $mon, $year, $wday, $yday, $isdst) = @_;
	my %dayweek = (
				0=>'日',	# Sunday
				1=>'月',	# Monday
				2=>'火',	# Tuesday
				3=>'水',	# Wednesday
				4=>'木',	# Thursday
				5=>'金',	# Friday
				6=>'土',	# Saturday
				);

	$mon += 1;					# 月が0始まりになるため、1加算する。
	$year += 1900;				# 1900年を加算することで、西暦になる。
	$wday = $dayweek{$wday};	# 日曜日が0始まりになり、それを変換する。
	$yday += 1;					# 1月1日が0始まりのため、1加算する。

	return "$year年$mon月$yday日($wday) $hour時$min分$sec秒";
}
```

以下、出力結果。
```terminal
以下、ファイルのタイムスタンプ取得。
	最終アクセス時刻：2022年1月15日(土) 15時2分3秒
	最終更新時刻：2022年1月15日(土) 15時2分3秒
	最後のinode変更時刻：2022年1月15日(土) 15時2分3秒
ファイルの時刻を書き換える。
	1年前の時刻を現在時刻にする。
	また、その前日を修正時刻にする。
以下、ファイルのタイムスタンプ取得。
	最終アクセス時刻：2021年1月15日(金) 15時2分3秒
	最終更新時刻：2021年1月14日(木) 15時2分3秒
	最後のinode変更時刻：2022年1月15日(土) 15時2分3秒
タイムスタンプ.txtファイル削除済み。
```

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusegrep"></a>
<details><summary>応用知識-grep演算子</summary>

リストから一部の要素を取り出す場合に用いる。  
また、その変更結果は、別リストになるため、元のリストは一切影響を受けない。  

todo:
いずれ、演算子を1つにまとめる。  


<a name="practicalusegrepsample"></a>
### 簡易プログラム
以下、grepを使ったプログラム例）
```perl
use v5.24;

sub grepSample() {
	# 以下、リストから"の"を含む文字列を取り出す。
	my @greplist = qw( 大荒木の もりの 下草老いぬれば 駒もすさめず 刈る人も なし );
	my @changeList;
	say "@greplist";	# 大荒木の もりの 下草老いぬれば 駒もすさめず 刈る人も なし
	my @changeList = grep { /の/ } @greplist;
	say "@changeList";	# 大荒木の もりの
}
&grepSample();
```
1行の処理で完結するのは便利。  

以下は、上記のやり方をmapを使わずに同じ結果を出すプログラム。
```perl
use v5.24;

sub notgrepSample() {
	# 以下、リストから"の"を含む文字列を取り出す。
	my @greplist = qw( 大荒木の もりの 下草老いぬれば 駒もすさめず 刈る人も なし );
	my @changeList;
	say "@greplist";	# 大荒木の もりの 下草老いぬれば 駒もすさめず 刈る人も なし
	foreach ( @greplist ) {
		if( /の/ ) {
			push @changeList, $_;
		}
	}
	say "@changeList";	# 大荒木の もりの
}
&notgrepSample();
```
同じ結果を出すならば、grepを使って構わないだろう。  

1行の単純式ならばブロック括弧は省略できる。  
`grep /検索単語/, @配列名;`  

※検索方法は、[正規表現](#practicaluseRegularexpression)のこと。  

以下、奇数を抜き出すプログラム。
```perl
use v5.24;

sub notgrepSample() {
	my @changeList = grep { $_ % 2 } 1..10;
	say "@changeList";	# 1 3 5 7 9
}
&notgrepSample();
```

以下、偶数を抜き出すプログラム。
```perl
use v5.24;

sub notgrepSample() {
	my @changeList;
	my @changeList = grep { $_ % 2 == 0 } 1..10;
	say "@changeList";	# 2 4 6 8 10
}
&notgrepSample();
```

以下、ファイル行数を数えるプログラム。
```perl
use v5.24;

sub grepFilelinecount() {
	my @filename = glob '~/Desktop/*.txt';	# グロブ利用。

	open my $file_fh, '<', $filename[0]
		or die "$filename[0]のファイルオープン失敗($!)";
	my $line = grep /./s, <$file_fh>;
	say "行数：$line";	# 空行も含めた結果が出てくる。
	close $file_fh;
}
&grepFilelinecount();
```

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusemap"></a>
<details><summary>応用知識-map演算子</summary>

リストの要素に変更を加える場合に用いる。  
また、その変更結果は、別リストになるため、元のリストは一切影響を受けない。  

todo:
いずれ、演算子を1つにまとめる。  


<a name="practicalusemapsample"></a>
### 簡易プログラム
以下、mapを使ったプログラム例）
```perl
use v5.24;

sub mapSample() {
	my @mapList = qw( 本日は 晴天なり。 我思う 故に我あり );
	# 以下、リストの文字列を<>記号で挟む。
	say "@mapList";		# 本日は 晴天なり。 我思う 故に我あり
	my @changeList = map { "<$_>" } @mapList;
	#my @changeList = map { sprintf("<%s>", $_) } @mapList;	←☆上記と同じ処理結果が出る。
	#my @changeList = map "<$_>", @mapList;	←☆上記と同じ処理結果が出る。
	say "@changeList";	# <本日は> <晴天なり。> <我思う> <故に我あり>
}
&mapSample();
```
1行の処理で完結するのは便利。  

以下は、上記のやり方をmapを使わずに同じ結果を出すプログラム。
```perl
use v5.24;

sub notmapSample() {
	my @array = qw( 本日は 晴天なり。 我思う 故に我あり );
	my @arraylist;
	# 以下、リストの文字列を<>記号で挟む。
	say "@array";	# 本日は 晴天なり。 我思う 故に我あり
	foreach my $value (@array) {
		push @arraylist, "<$value>";
	}
	say "@arraylist";	# <本日は> <晴天なり。> <我思う> <故に我あり>
}
&notmapSample();
```
同じ結果を出すならば、mapを使って構わないだろう。  

sprintfとの組み合わせも可能。  
`map { sprintf("<%s>", $_) } @配列名;`  

1行の単純式ならばブロック括弧は省略できる。  
`map "<$_>", @配列名;`  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseFiletest"></a>
<details><summary>応用知識-ファイルテスト</summary>

ファイルへの書き込み・読み込みのために、既に存在しているのか否か。  
ファイルの最終変更日時からの経過日数・ファイルの大きさ・読み書き実行権限状況・バイナリファイル・シンボリックリンクファイルなどの確認方法がファイルテストになる。  

* 目次  
  * [ファイルテスト演算子](#practicaluseFiletestoperator)  
    * [同ファイルに複数のファイルテスト演算子を用いる(第1弾)_記号](#practicaluseFiletestoperatorandoperator)  
    * [同ファイルに複数のファイルテスト演算子を用いる(第2弾)並列置き](#practicaluseFiletestoperatorstacking)  
  * [stat関数](#practicaluseFileteststatfunck)  
    * [stat関数-nlink](#practicaluseFileteststatfuncknlink)  
  * [lstat関数](#practicaluseFiletestlstatfunck)  
  * [エポック経過秒数をローカルタイム関数で変換](#practicaluseFiletestlocaltime)  
  * [ビット演算子](#practicaluseFiletestbitoperator)  

<details><summary>timeformatChange関数。</summary>

日付部分は、数字が羅列されているだけで、人間が見て判断できる形式ではない。  
そのため、書き換える必要がある。  
今回、それを関数にまとめたため、ここで定義する。  

```perl
sub timeformatChange {
	# この関数をどこからでも呼び出せるようにしたい。
	my ($sec, $min, $hour, $mday, $mon, $year, $wday, $yday, $isdst) = @_;
	my %dayweek = (
				0=>'日',	# Sunday
				1=>'月',	# Monday
				2=>'火',	# Tuesday
				3=>'水',	# Wednesday
				4=>'木',	# Thursday
				5=>'金',	# Friday
				6=>'土',	# Saturday
				);

	$mon += 1;					# 月が0始まりになるため、1加算する。
	$year += 1900;				# 1900年を加算することで、西暦になる。
	$wday = $dayweek{$wday};	# 日曜日が0始まりになり、それを変換する。
	$yday += 1;					# 1月1日が0始まりのため、1加算する。

	return "$year年$mon月$yday日($wday) $hour時$min分$sec秒";
}
```

個々のプログラムには付けない。  

</details>


<a name="practicaluseFiletestoperator"></a>
### ファイルテスト演算子
様式：
`-演算子 ファイルもしくはディレクトリなど`  
`-演算子`と言うのは、**演算子**部分が1文字のみになる(その後にファイルやディレクトリが続く)。  

以下、ファイル存在有無の例）
`say "'" . basename($0, '') . "'ファイル存在せり。" if -e $0;`  
出力結果：
'ファイルテスト演算子.pl'ファイル存在せり。  

上記は例であり、普通は、逆で使う。  
ファイルを作成する場合は、既に作られていたときに`die`でプログラムを終了するなど。  
今回のように、メッセージを出すために使うことはない。  
また、**die**を使う場合は、プログラマーが任意で強制終了させるだけなので、`$!`でのメッセージは存在しない。  

以下、ファイル未更新期間検知の例）
`warn "8日前のファイル" if -M 'hoge.txt' > 8;`  
出力結果：
8日前のファイル at ファイルテスト演算子.pl line xx.  
これは、[stat情報](#practicaluseFileteststatfunck)の**最終更新時刻(`$mtime`)** を見ている。  
※8日以上古いファイルであることが分かる。  

判定手段として、引数を省略した場合 **$_** が使われる。  
しかし、`my $testret = -s / 1024;`の場合、`-s $_ / 1024`とは解釈されない(この場合は正規表現としてのスラッシュ記号と判断される)。  
省略した場合に、意図した解釈をされる方法は`(-s) / 1024`とすること(これをすることで、`$_`が使われる故に、`(-s $_) / 1024`となる)。  
当然だが、`-s $hoge / 1024`のように、変数名を利用した方が良い。  

|[ファイルテスト](https://perldoc.jp/func/-X)|説明|
|:------------:|----|
|[`-r`](#practicaluseFiletestoperatorsmallr)|ファイルorディレクトリが実効**ユーザorグループ**で読み出し可。|
|[`-w`](#practicaluseFiletestoperatorsmallw)|ファイルorディレクトリが実効**ユーザorグループ**で書き込み可。|
|[`-x`](#practicaluseFiletestoperatorsmallx)|ファイルorディレクトリが実効**ユーザorグループ**で実行可。|
|[`-o`](#practicaluseFiletestoperatorsmallo)|ファイルorディレクトリが実効**ユーザ**の所有物。|
|||
|[`-R`](#practicaluseFiletestoperatorbigR)|ファイルorディレクトリが**実ユーザor実グループ**で読み出し可。|
|[`-W`](#practicaluseFiletestoperatorbigW)|ファイルorディレクトリが**実ユーザor実グループ**で書き込み可。|
|[`-X`](#practicaluseFiletestoperatorbigX)|ファイルorディレクトリが**実ユーザor実グループ**で実行可。|
|[`-O`](#practicaluseFiletestoperatorbigO)|ファイルorディレクトリが**実ユーザ**の所有物。|
|||
|[`-e`](#practicaluseFiletestoperatore)|ファイルorディレクトリが存在する。|
|[`-z`](#practicaluseFiletestoperatorz)|ファイルの大きさがゼロ(空)(ディレクトリの場合"**偽**")。|
|[`-s`](#practicaluseFiletestoperatorsamalls)|ファイルorディレクトリの大きさがゼロ以外(バイト単位での大きさを返す)。|
|||
|[`-f`](#practicaluseFiletestoperatorf)|エントリは通常ファイル。|
|[`-d`](#practicaluseFiletestoperatord)|エントリはディレクトリ。|
|[`-l`](#practicaluseFiletestoperatorl)|エントリはシンボリックリンク(ファイルシステムが非対応なら偽)。|
|[`-p`](#practicaluseFiletestoperatorp)|エントリは名前付きパイプ(FIFO)またはファイルハンドルはパイプ。|
|[`-S`](#practicaluseFiletestoperatorbigS)|エントリはソケット。|
|[`-b`](#practicaluseFiletestoperatorsmallb)|エントリはブロック特殊ファイル(例：マウント可能なディスク)。|
|[`-c`](#practicaluseFiletestoperatorsmallc)|エントリはキャラクタ特殊ファイル(例：I/Oデバイス)。|
|[`-t`](#practicaluseFiletestoperatorsmallt)|ファイルハンドルは**tty**にオープンされている(どういう意味？)。|
|||
|[`-u`](#practicaluseFiletestoperatoru)|ファイルorディレクトリの**setuid**ビットがセットされている。|
|[`-g`](#practicaluseFiletestoperatorg)|ファイルorディレクトリの**setgid**ビットがセットされている。|
|[`-k`](#practicaluseFiletestoperatork)|ファイルorディレクトリの**sticky**ビットがセットされている。|
|||
|[`-T`](#practicaluseFiletestoperatorbigT)|ファイルは**ASCII**または**UTF-8**テキストファイル(発見的に推測します)。|
|[`-B`](#practicaluseFiletestoperatorbigB)|ファイルは「**バイナリ**」ファイルっぽい(**-T**の反対)。|
|||
|[`-M`](#practicaluseFiletestoperatorM)|スクリプト実行開始時刻からファイル修正時刻を引いたもの(日単位)(stat関数の`$mtime`)。|
|[`-A`](#practicaluseFiletestoperatorA)|同様にアクセスがあってからの日数。|
|[`-C`](#practicaluseFiletestoperatorbigC)|同様に(Unixでは)**inode**が変更されてからの日数(それ以外のプラットフォームでは違うかもしれません)。|

不思議に思うのだが、**実効**って何？  
実行の間違い？  
しかし、[正誤表](https://www.oreilly.co.jp/books/9784873118246/)にないため、実効が正しいのか・・・。  


<a name="practicaluseFiletestoperatorandoperator"></a>
#### 同じファイルに、複数のファイルテスト演算子を用いる。
以降に、[重ね掛け](#practicaluseFiletestoperatorstacking)の説明をしているが、こちらのほうがいいだろう(同じif文内で使う場合に限る)。  
仮想ファイルハンドル`_`を使うことで、ファイルテスト演算子を重ね掛けできる。  
```perl
if( -r $filename and -w _ ) {
    ;
)
```
もし、この手法を使わずに、`if( -r $filename and -w $filename ) {`とした場合、左右に対してstat関数を呼び出すことになる。  
そのため、処理速度が大幅に低下する。  


また、以下のようにもできる。
```perl
if( -r $filename ) {
    ;
)
if( -w _ ) {
    ;
)
```
しかし、if文の途中で何かしらの処理をした場合、最初のファイルと異なるファイルを**-w**でファイルテストすることになる。  

<details><summary>プログラム例</summary>

以下、実際のプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub underscore() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。

	my $filename = 'file.txt';	# ファイル名のみ作成。

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	say $file_fh '本日は晴天なり。';	# ファイルへの書き込み。
	close $file_fh;

	if( -s $filename and -f _ ) {
		say "ファイルに書き込みあり。";	# こっちが動く。
	}
	else{
		say "ファイルが空、もしくはファイルではない。";
	}

	if( -d $filename ) {
		say "ここはディレクトリである。";	# 出力なし。
	}
	elsif( -f _ ) {
		say "我はファイルである。";	# こっちが動く(想定通り)。
	}
	else{
		say "我は誰だ？";
	}

	if( -d $filename ) {
		say "ディレクトリだと認定する。";	# 出力なし。
	}
	opendir my $dir_fh, $currentDir or die "ディレクトリオープン失敗($!)。";
	stat $dir_fh;	←☆ここが原因で`_`の中身が書き換わった。
	if( -f _ ) {	←☆_は、ディレクトリ情報が格納されている。
		say "我はファイルである。";
	}
	else{
		say "ファイルではない判定が成された。";	# ディレクトリであるため、こっちが動く。
	}
	closedir $dir_fh;	# なくてもいい。

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -f $filename ) {
		say "ファイル削除済み。";
	}
}
&underscore();
```
もし、`_`記号を用いる場合は、1つの**if**文に納めるべきであり、条件式を跨ぐ使い方は避けるべき。  

以下、出力結果。
```terminal
ファイルを作成する。
ファイルに書き込みあり。
我はファイルである。
ファイルではない判定が成された。
ファイル削除。
ファイル削除済み。
```

</details>


<a name="practicaluseFiletestoperatorstacking"></a>
#### ファイルテスト演算子の重ね掛けを押し縮める
上記の[同じファイルに複数のファイルテスト演算子を用いる]場合と同じになるのだが、今回はテスト方法を1つにまとめる。  
```perl
if( -w -r $filename ) {
    ;
)
```
単純な重ね掛けの場合は、`-r 〜 and -w _`だったことにより、[読み出し可能](#practicaluseFiletestoperatorsmallr)かをテスト後に、[書き込み可能](#practicaluseFiletestoperatorsmallw)かテストしている。  
今回の場合に限らないのだが、Perlはファイル名に最も近いファイルテストから実行する。  
そのため、同じ意味でテストする場合は、配置場所が逆になる。  
よほどのことが無ければ、逆になっても問題ないはず・・・きっと。。。  

<details><summary>重ね掛けのプログラム(-fと-sだけ)。</summary>

以下、プログラム追記。
```perl
use v5.24;

sub filetestStacking() {
	# ファイル名のみ作成。
	my $filename = 'filetest.txt';

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	say $file_fh '本日は晴天なり。';	# ファイルへの書き込み。
	close $file_fh;
	say ((-s $filename) . "バイト");

	if( -s -f $filename ) {
		say "ファイルに書き込みあり(-f⇒-sの順で判定)。";
	}

	if( -f -s $filename ) {
		say "ファイルに書き込みあり(-s⇒-fの順で判定)。";
	}

	if( -f $filename and -s _) {
		say "ファイルに書き込みあり(-f⇒-sの順で判定)。";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -f $filename ) {
		say "ファイルが空ファイル(削除済み)。";
	}
}
&filetestStacking();
```

以下、出力結果。
```terminal
ファイルを作成する。
25バイト
ファイルに書き込みあり(-f⇒-sの順で判定)。
ファイルに書き込みあり(-s⇒-fの順で判定)。
ファイルに書き込みあり(-f⇒-sの順で判定)。
ファイル削除。
ファイルが空ファイル(削除済み)。
```
ファイルに対して、存在有無・容量有無の2種類のため、順不同で同じ結果になるのだろう。  

</details>

分野の異なるファイルテストをする場合は注意する必要がある。  
例えば、[ディレクトリ](#practicaluseFiletestoperatord)かどうかをテスト後に、[ファイルサイズ](#practicaluseFiletestoperatorsamalls)が512バイト未満であることをテストする場合、
以下の方法では意図しない結果になる。
```perl
if( -s -d $filename < 512 ) {
    ;
}
```
これを展開したのが以下のプログラムになる。
```perl
if( (-d $filename and -s _ ) < 512 ) {
    ;
}
```
ファイルの場合、偽になるのだが、その偽の値が512より小さいかを判定していることになる。  
当然、偽は0として扱われるため、512より小さいと判断され、結果は真として処理が進むことになる。  
そのため、このような場合は、以下のように判定を分ける必要が出てくる。
```perl
if( -d $filename and -s _ < 512 ) {
    ;
}
```
これで正しく意図した処理が行われる。  

<details><summary>重ね掛けのプログラム(-fと-sに容量比較あり)。</summary>

以下、プログラム追記。
```perl
use v5.24;

sub filetestStacking() {
	my $filename = 'filetest.txt';	# ファイル名のみ作成。

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	say $file_fh '本日は晴天なり。';	# ファイルへの書き込み。
	close $file_fh;
	say ((-s $filename) . "バイト");	# 2種類の括弧は必須。

	if( -s -d $filename < 128 ) {
		say "ファイルに書き込みあり(-d -s ファイル名 < 128)ディレクトリで判定。";
	}
	else{
		say "ファイルが空ファイル(書き込みなし)。";	# 本来ここに来る。
	}

	if( -d -s $filename < 128 ) {
		say "ファイルに書き込みあり(-d -s ファイル名 < 128)ディレクトリで判定。";
	}
	else{
		say "ファイルが空ファイル(書き込みなし)。";	# 本来ここに来る。
	}

	if( -d $filename and -s _ < 128 ) {
		say "ファイルに書き込みあり( -d ファイル名 and -s _ < 128 )ここに来てはいけない。";
	}
	else{
		say "ディレクトリ判定( -d ファイル名 and -s _ < 128 )。";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -f $filename ) {
		say "ファイルが空ファイル(削除済み)。";
	}
}
&filetestStacking();
```

以下、出力結果。
```terminal
ファイルを作成する。
25バイト
ファイルに書き込みあり(-d -s ファイル名 < 128)ディレクトリで判定。
ファイルに書き込みあり(-d -s ファイル名 < 128)ディレクトリで判定。
ディレクトリ判定( -d ファイル名 and -s _ < 128 )。
ファイル削除。
ファイルが空ファイル(削除済み)。
```
これは、忘れそうな落とし穴に見える。  

</details>


<a name="practicaluseFiletestoperatorsmallr"></a>
#### ファイルテスト演算子(`-r`)
ファイルorディレクトリが実効ユーザもしくは、実効グループで読み出し可能。  

以下のroot権限付きのファイルに対してファイルテストを実行した場合、読み取れないと思っていた。
```terminal
$ sudo chown root ファイルテストr.txt
$ ll
total 16
-rwxr-xr-x  1 root             staff  2607  1 21 00:18 ファイルテストr.txt*	←☆rootユーザであり、プログラムの実行ユーザではない。
-rwxr-xr-x  1 asakunotomohiro  staff  2607  1 21 00:18 ファイルテスト演算子(オプションr).pl*	←☆動かすプログラム。
$
```
実際は、Perlプログラムから普通にファイルを削除できる。  
当然同じディレクトリにあるのではなく、別のディレクトリで実行しても同じように削除できた。  
もしかしたらディレクトリの権限を変える必要があったのかもしれない。  
しかし、それではファイルに対するファイルテストとは言えなくなってしまわないか？  
**unlink**演算子でrootユーザファイルを削除できたため、私の予想は合っているだろうが・・・。  

きっと他の演算子([w](#practicaluseFiletestoperatorsmallw)・[W](#practicaluseFiletestoperatorbigW)・[x](#practicaluseFiletestoperatorsmallx)・[X](#practicaluseFiletestoperatorbigX)・[o](#practicaluseFiletestoperatorsmallo)・[O](#practicaluseFiletestoperatorbigO))でも同じ事が言えるだろう。  


<a name="practicaluseFiletestoperatorsmallw"></a>
#### ファイルテスト演算子(`-w`)
ファイルorディレクトリが実効**ユーザorグループ**で書き込み可。  

使い方[不明](#practicaluseFiletestoperatorsmallr)。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorsmallx"></a>
#### ファイルテスト演算子(`-x`)
ファイルorディレクトリが実効**ユーザorグループ**で実行可。  

使い方[不明](#practicaluseFiletestoperatorsmallr)。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorsmallo"></a>
#### ファイルテスト演算子(`-o`)
ファイルorディレクトリが実効**ユーザ**の所有物。  

使い方[不明](#practicaluseFiletestoperatorsmallr)。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorbigR"></a>
#### ファイルテスト演算子(`-R`)
ファイルorディレクトリが**実ユーザor実グループ**で読み出し可。  

使い方[不明](#practicaluseFiletestoperatorsmallr)。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorbigW"></a>
#### ファイルテスト演算子(`-W`)
ファイルorディレクトリが**実ユーザor実グループ**で書き込み可。  

使い方[不明](#practicaluseFiletestoperatorsmallr)。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorbigX"></a>
#### ファイルテスト演算子(`-X`)
ファイルorディレクトリが**実ユーザor実グループ**で実行可。  

使い方[不明](#practicaluseFiletestoperatorsmallr)。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorbigO"></a>
#### ファイルテスト演算子(`-O`)
ファイルorディレクトリが**実ユーザ**の所有物。  

使い方[不明](#practicaluseFiletestoperatorsmallr)。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatore"></a>
#### ファイルテスト演算子(`-e`)
ファイルorディレクトリが存在する。  

<details><summary>ファイルに対するプログラム。</summary>

以下、ファイルが存在することの確認プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub filetestfunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。

	my $filename = $currentDir . '/filetest.txt';
	unless( -e $filename ) {
		say "ファイルが存在しない。";
	}

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename
		or die "$filenameのファイルオープン失敗($!)";
	close $file_fh;

	if( -e $filename ) {
		say "ファイルが存在する。";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -e $filename ) {
		say "ファイルが存在しない。";
	}
}
&filetestfunc();
```

以下、出力結果。
```terminal
ファイルが存在しない。
ファイルを作成する。
ファイルが存在する。
ファイル削除。
ファイルが存在しない。
```

</details>

<details><summary>ディレクトリに対するプログラム。</summary>

以下、ディレクトリが存在することの確認プログラム。
```perl
use v5.24;

sub dirtestfunc() {
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	my $dirname = 'dirtest';
	unless( -e $dirname ) {
		say "ディレクトリが存在しない。";
	}

	say "ディレクトリを作成する。";
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";

	if( -e $dirname ) {
		say "ディレクトリが存在する。";
	}

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	unless( -e $dirname ) {
		say "ディレクトリが存在しない。";
	}
}
&dirtestfunc();
```

以下、出力結果。
```terminal
ディレクトリが存在しない。
ディレクトリを作成する。
ディレクトリが存在する。
ディレクトリ削除。
ディレクトリが存在しない。
```

</details>

要は、ファイルかディレクトリの区別を付けずに存在有無確認ができるファイルテストと言うことになる(分かっていたことではあるが)。  
しかし、区別を付ける必要が無い理由が分からない。  


<a name="practicaluseFiletestoperatorz"></a>
#### ファイルテスト演算子(`-z`)
ファイルの大きさがゼロ(空)(ディレクトリの場合"**偽**")。  

<details><summary>ファイル容量なし向けのプログラム。</summary>

以下、ファイルサイズが0の場合のプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub filesizefunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。

	my $filename = $currentDir . '/filesize.txt';	←☆この直後でのファイルテストzは、ファイルが存在してしまう(ファイルが無いため)。

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	close $file_fh;

	if( -z $filename ) {
		say "ファイルが空ファイル(書き込みなし)。";
	}

	say "以下、ファイル作成直後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\tファイルの容量をバイト単位で表す\t\t：$size";
	say "\tファイルシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t：$blocks";

	if( -z $filename ) {
		say "ファイルが空ファイル(書き込みなし)。";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -z $filename ) {
		say "ファイルに書き込みあり。";
	}
}
&filesizefunc();
```

以下、出力結果。
```terminal
ファイルを作成する。
ファイルが空ファイル(書き込みなし)。
以下、ファイル作成直後の情報。
	ファイルの容量をバイト単位で表す		：0	←☆容量がない。
	ファイルシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数				：0
ファイルが空ファイル(書き込みなし)。
ファイル削除。
ファイルに書き込みあり。
```
ファイルが存在しない場合、書き込みありと認識されてしまう。  

</details>

<details><summary>ファイル容量あり用のプログラム。</summary>

以下、ファイルへの書き込みありプログラム。
```perl
use v5.24;

sub filesizefunc() {
	my $filename = 'filesize.txt';
	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	if( -z $filename ) {
		say "ファイルが空ファイル(書き込みなし)。";
	}

	say "ファイル書き込み実施。";
	foreach( qw( 本日は 晴天なり。) ) {
		say $file_fh $_;	# ファイルへの書き込み。
	}

	close $file_fh;	# ファイルを閉じる。

	if( -z $filename ) {
		say "ファイルが空ファイル(書き込みなし)。";
	}
	else{
		say "ファイル書き込みあり(容量0超え)。";
	}

	say "以下、ファイル作成直後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\tファイルの容量をバイト単位で表す\t\t：$size";
	say "\tファイルシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t：$blocks";

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -z $filename ) {
		say "ファイルに書き込みあり(ファイル削除済み)。";
	}
}
&filesizefunc();
```

以下、出力結果。
```terminal
ファイルを作成する。
ファイルが空ファイル(書き込みなし)。
ファイル書き込み実施。
ファイル書き込みあり(容量0超え)。	←☆容量までは分からない。
以下、ファイル作成直後の情報。
	ファイルの容量をバイト単位で表す		：26
	ファイルシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数				：8
ファイル削除。
ファイルに書き込みあり(ファイル削除済み)。
```
ファイル容量ありとディレクトリの両方が同じ結果になるのは困った問題だ。  
だからこそ、他のファイルテスト演算子と組み合わせる必要があるのだろう。  

</details>

<details><summary>ディレクトリに対するプログラム。</summary>

以下、ディレクトリに対する判断プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub filesizefunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	my $dirname = $currentDir . '/filesize.txt';
	say "ディレクトリを作成する。";
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";

	if( -z $dirname ) {
		say "ファイルが空ファイル(書き込みなし)。";
	}
	else{
		say "ファイルに書き込みあり(今回ディレクトリに対しての判断)。";
	}

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	say "\tディレクトリに対するハードリンクの個数\t：$nlink";
	say "\tファイルの容量をバイト単位で表す\t\t：$size";
	say "\tファイルシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t：$blocks";

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	if( -z $dirname ) {
		say "ファイルが空ファイル(書き込みなし)。";
	}
	else{
		say "ファイルに書き込みあり(今回ディレクトリに対しての判断)。";
	}
}
&filesizefunc();
```

以下、出力結果。
```text
ディレクトリを作成する。
ファイルに書き込みあり(今回ディレクトリに対しての判断)。
以下、ディレクトリ作成後の情報。
	ディレクトリに対するハードリンクの個数	：2
	ファイルの容量をバイト単位で表す		：64
	ファイルシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数				：0
ディレクトリ削除。
ファイルに書き込みあり(今回ディレクトリに対しての判断)。
```
ディレクトリに対して使うものではない。  

</details>


<a name="practicaluseFiletestoperatorsamalls"></a>
#### ファイルテスト演算子(`-s`)
ファイルorディレクトリの大きさがゼロ以外(バイト単位での大きさを返す)。  

<details><summary>ファイル容量あり向けのプログラム。</summary>

以下、ファイル書き込みありプログラム。
```perl
use v5.24;

sub filesizefunc() {
	my $filename = 'filesize.txt';	# ファイル名定義。

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	if( -s $filename ) {
		say "ファイルに書き込みあり。";
	}
	else{
		say "ファイルが空ファイル(書き込みないのは作成直後のため)。";
	}

	say "ファイル書き込み実施。";
	say $file_fh 'ファイルへの書き込み内容。';
	close $file_fh;

	if( -s $filename ) {
		my $size = -s $filename;
		say "ファイルに書き込みあり($size)。";
	}

	say "以下、ファイル作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\tファイルの容量をバイト単位で表す\t\t：$size";
	say "\tファイルシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t：$blocks";

	if( -s $filename ) {
		say "ファイルに書き込みあり。" . -s $filename;
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -s $filename ) {
		say "ファイルが空ファイル(書き込みなし)。" . -s $filename;
	}
}
&filesizefunc();
```

以下、出力結果。
```terminal
ファイルを作成する。
ファイルが空ファイル(書き込みないのは作成直後のため)。
ファイル書き込み実施。
ファイルに書き込みあり(40)。
以下、ファイル作成後の情報。
	ファイルの容量をバイト単位で表す		：40
	ファイルシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数				：8
ファイルに書き込みあり。40
ファイル削除。
ファイルが空ファイル(書き込みなし)。
```

</details>

<details><summary>ディレクトリに対するプログラム。</summary>

以下、ディレクトリに対する判断プログラム。
```perl
use v5.24;

sub dirsizefunc() {
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。
	my $dirname = 'dirsize';	# ディレクトリ名定義。

	say "ディレクトリを作成する。";
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";

	if( -s $dirname ) {
		say "ファイルに書き込みあり(今回ディレクトリに対しての判断)。" . -s $dirname;
	}

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	say "\tディレクトリの容量をバイト単位で表す\t\t：$size";
	say "\tディレクトリシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t\t：$blocks";

	if( -s $dirname ) {
		say "ディレクトリあり。" . -s $dirname;
	}

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	unless( -s $dirname ) {
		say "ディレクトリが空(削除済み)。" . -s $dirname;
	}
}
&dirsizefunc();
```

以下、出力結果。
```terminal
ディレクトリを作成する。
ファイルに書き込みあり(今回ディレクトリに対しての判断)。64
以下、ディレクトリ作成後の情報。
	ディレクトリの容量をバイト単位で表す		：64
	ディレクトリシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数					：0
ディレクトリあり。64
ディレクトリ削除。
ディレクトリが空(削除済み)。
```
ディレクトリ配下に何も無い状態だった場合も容量があると判断された。  
ディレクトリ配下を確認しているのではないと言うことなのだろう。  
ディレクトリの容量は、何を見ている？  
ディレクトリ情報？  

</details>


<a name="practicaluseFiletestoperatorf"></a>
#### ファイルテスト演算子(`-f`)
エントリは通常ファイル。  

<details><summary>ファイルに対するプログラム。</summary>

以下、プログラム(ファイルの場合"**真**"になる)。
```perl
use v5.24;

sub fileexistence() {
	# ファイル名のみ作成。
	my $filename = 'filesize.txt';	# ファイル名定義。

	unless( -f $filename ) {
		say "ファイル作成前。";
	}

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	close $file_fh;

	if( -f $filename ) {
		say "ファイルあり。";
	}

	say "以下、ファイル作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\tファイルに対するハードリンクの個数\t\t：$nlink";
	say "\tファイルの容量をバイト単位で表す\t\t：$size";
	say "\tファイルシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t：$blocks";

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -f $filename ) {
		say "ファイルなし。";
	}
}
&fileexistence();
```
上記オプション[`-e`](#practicaluseFiletestoperatore)と違い、ファイルの存在有無を確認するテストになるため、使うとすればこっち(`-f`)だろう。  

以下、出力結果。
```terminal
ファイル作成前。
ファイルを作成する。
ファイルあり。
以下、ファイル作成後の情報。
	ファイルに対するハードリンクの個数		：1
	ファイルの容量をバイト単位で表す		：0
	ファイルシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数				：0
ファイル削除。
ファイルなし。
```

</details>

<details><summary>ディレクトリに対するプログラム。</summary>

以下、ディレクトリに対してファイルテスト演算子のファイル存在有無プログラムを実施した。
```terminal
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub direxistence() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	# ディレクトリ名定義。
	my $dirname = $currentDir . '/dirsize';

	say "ディレクトリを作成する。";
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";

	unless( -f $dirname ) {
		say "ディレクトリなし。";
	}

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	say "\tファイルまたはディレクトリに対するハードリンクの個数：$nlink";
	say "\tディレクトリの容量をバイト単位で表す(ファイルテスト-sと同じ)：$size";
	say "\tディレクトリシステムI/Oでのブロックサイズ：$blksize";
	say "\t割り当てられたブロック数：$blocks";

	unless( -f $dirname ) {
		say "ディレクトリなし。";
	}

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	unless( -f $dirname ) {
		say "ディレクトリなし(削除済みの判断でなしとしたわけではない)。";
	}
}
&direxistence();
```
ディレクトリに対しては"偽"になるのだろう。  

以下、出力結果。
```terminal
ディレクトリを作成する。
ディレクトリなし。
以下、ディレクトリ作成後の情報。
	ファイルまたはディレクトリに対するハードリンクの個数：2
	ディレクトリの容量をバイト単位で表す(ファイルテスト-sと同じ)：64
	ディレクトリシステムI/Oでのブロックサイズ：4096
	割り当てられたブロック数：0
ディレクトリなし。
ディレクトリ削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
```
ディレクトリに対しては関係なく動かず、ファイルに対してだけ使えるファイルテスト演算子だと言うことだろう。  

</details>


<a name="practicaluseFiletestoperatord"></a>
#### ファイルテスト演算子(`-d`)
エントリはディレクトリ。  

<details><summary>ディレクトリ向けのプログラム。</summary>

以下、ディレクトリ確認用プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub direxistence() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	# ディレクトリ名定義。
	my $dirname = $currentDir . '/dirtest';
	unless( -d $dirname ) {
		say "ディレクトリなし(ディレクトリ名を定義したため)。";
	}

	say "ディレクトリを作成する。";
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";

	if( -d $dirname ) {
		say "ディレクトリあり(ディレクトリ作成直後の確認)。";
	}

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	say "\tディレクトリに対するハードリンクの個数\t\t：$nlink";
	say "\tディレクトリの容量をバイト単位で表す\t\t：$size";
	say "\tディレクトリシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t\t：$blocks";

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	unless( -d $dirname ) {
		say "ディレクトリなし(削除済み)。";
	}
}
&direxistence();
```
上記オプション[`-e`](#practicaluseFiletestoperatore)と違い、ディレクトリの存在有無を確認するテストになるため、使うとすればこっち(`-d`)だろう。  

以下、出力結果。
```terminal
ディレクトリなし(ディレクトリ名を定義したため)。
ディレクトリを作成する。
ディレクトリあり(ディレクトリ作成直後の確認)。
以下、ディレクトリ作成後の情報。
	ディレクトリに対するハードリンクの個数		：2
	ディレクトリの容量をバイト単位で表す		：64
	ディレクトリシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数					：0
ディレクトリ削除。
ディレクトリなし(削除済み)。
```

</details>

<details><summary>ファイルに対するプログラム。</summary>

以下、ファイルに対してディレクトリテスト演算子のファイル存在有無プログラムを実施した。
```perl
use v5.24;

sub fileexistence() {
	# ファイル名のみ作成。
	my $filename = 'filetest.txt';

	unless( -d $filename ) {
		say "ファイル作成前(ファイル名定義直後のため)。";
	}

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	close $file_fh;

	if( -d $filename ) {
		say "ファイルあり。";
	}
	else{
		say "ファイルなし(ディレクトリがあるという意味ではない)。";
	}

	say "以下、ファイル作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\tファイルに対するハードリンクの個数\t\t：$nlink";
	say "\tファイルの容量をバイト単位で表す\t\t：$size";
	say "\tファイルシステムI/Oでのブロックサイズ\t：$blksize";
	say "\t割り当てられたブロック数\t\t\t\t：$blocks";

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -s $filename ) {
		say "ファイルなし(削除済み)。";
	}
}
&fileexistence();
```

以下、出力結果。
```terminal
ファイル作成前(ファイル名定義直後のため)。
ファイルを作成する。
ファイルなし(ディレクトリがあるという意味ではない)。
以下、ファイル作成後の情報。
	ファイルに対するハードリンクの個数		：1
	ファイルの容量をバイト単位で表す		：0
	ファイルシステムI/Oでのブロックサイズ	：4096
	割り当てられたブロック数				：0
ファイル削除。
ファイルなし(削除済み)。
```

</details>


<a name="practicaluseFiletestoperatorl"></a>
#### ファイルテスト演算子(`-l`)
エントリはシンボリックリンク(ファイルシステムが非対応なら偽)。  

<details><summary>シンボリックリンクファイルに対するプログラム。</summary>

以下、プログラム。
```perl
use v5.24;

sub filetestLink() {
	my $filename = 'filetest.txt';	# ファイル名のみ定義。

	unless( -l $filename ) {
		say "ファイル作成前(ファイルがないと言う意味ではない)。";
	}

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	say $file_fh '本日は晴天なり。';	# ファイルへの書き込み。
	close $file_fh;

	if( -l $filename ) {
		say "シンボリックリンクファイルあり。";
	}
	else{
		say "シンボリックリンクファイルなし。";
	}

	say "以下、ファイル作成後の情報。";
	my ($dev, $ino, $mode, $nlink, $uid, $gid, $rdev,
		$size, $atime, $mtime, $ctime, $blksize, $blocks)
		= lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\tファイルに対するハードリンクの個数：\t$nlink";	# 今回、ハードではない。
	say "\tファイルの容量をバイト単位で表す：\t\t$size";
	say "\tファイルシステムI/Oでのブロックサイズ：\t$blksize";
	say "\t割り当てられたブロック数：\t\t\t\t$blocks";

	my $testfilename = 'シンボリックリンクファイル.test';
	symlink $filename, $testfilename or warn "ソフトリンクファイル作成失敗($!)。";
	say 'ファイルに対するソフトリンクあり($filename)' if readlink $filename;	←☆undefになるため、出力されない。
	say 'ファイルに対するソフトリンクあり($testfilename)' if readlink $testfilename;

	if( -l $filename ) {
		say "シンボリックリンクファイルあり(" . '$filename' . ")。";	←☆通常ファイルのため、出力されない。
	}
	elsif( -l $testfilename ) {
		say "シンボリックリンクファイルあり(" . '$testfilename' . ")。";	←☆こっちが出力される。
	}
	else{
		say "シンボリックリンクファイルなし。";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unlink $testfilename or warn "シンボリックリンクファイル削除失敗($!)。";
	if( -l $testfilename or -l $filename ) {
		say "シンボリックリンクファイルあり。";
	}
	else{
		say "シンボリックリンクファイルなし(削除済みの判断で'なし'としたわけではない)。";
	}
}
&filetestLink();
```

以下、実行結果。
```terminal
ファイル作成前(ファイルがないと言う意味ではない)。
ファイルを作成する。
シンボリックリンクファイルなし。
以下、ファイル作成後の情報。
	ファイルに対するハードリンクの個数：	1
	ファイルの容量をバイト単位で表す：		25
	ファイルシステムI/Oでのブロックサイズ：	4096
	割り当てられたブロック数：				8
ファイルに対するソフトリンクあり($testfilename)
シンボリックリンクファイルあり($testfilename)。
ファイル削除。
シンボリックリンクファイルなし(削除済みの判断で'なし'としたわけではない)。
```

</details>

<details><summary>シンボリックリンクディレクトリに対するプログラム。</summary>

以下、ディレクトリに対するプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub dirtestLink() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	# ディレクトリ名定義。
	my $dirname = $currentDir . '/testDir';

	say "ディレクトリを作成する。";
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";

	unless( -l $dirname ) {
		say "シンボリックリンクディレクトリではない。";
	}

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink, $uid, $gid, $rdev,
		$size, $atime, $mtime, $ctime, $blksize, $blocks)
		= lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	say "\tディレクトリに対するハードリンクの個数：\t$nlink";
	say "\tディレクトリの容量をバイト単位で表す：\t\t$size";
	say "\tディレクトリシステムI/Oでのブロックサイズ：\t$blksize";
	say "\t割り当てられたブロック数：\t\t\t\t\t$blocks";

	my $testdirname = 'シンボリックリンクディレクトリ';
	symlink $dirname, $testdirname or warn "ソフトリンクディレクトリ作成失敗($!)。";
	say 'ディレクトリに対するソフトリンクあり($dirname)' if readlink $dirname;	←☆実体ディレクトリのためメッセージ出力なし。
	say 'ディレクトリに対するソフトリンクあり($testdirname)' if readlink $testdirname;

	if( -l $dirname ) {
		say "シンボリックリンクディレクトリあり(" . '$dirname' . ")。";	←☆実体のためここには来ない。
	}
	elsif( -l $testdirname ) {
		say "シンボリックリンクディレクトリあり(" . '$testdirname' . ")。";	←☆これが出力される。
	}
	else{
		say "シンボリックリンクディレクトリなし。";
	}

	say "ディレクトリ削除。";
	unlink $testdirname or warn "シンボリックリンクディレクトリ削除失敗($!)。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	if( -l $testdirname or -l $dirname ) {
		say "ディレクトリ削除失敗。";
	}
	else{
		say "ディレクトリなし(削除済みの判断でなしとしたわけではない)。";
	}
}
&dirtestLink();
```

以下、実行結果。
```terminal
ディレクトリを作成する。
シンボリックリンクディレクトリではない。
以下、ディレクトリ作成後の情報。
	ディレクトリに対するハードリンクの個数：	2
	ディレクトリの容量をバイト単位で表す：		64
	ディレクトリシステムI/Oでのブロックサイズ：	4096
	割り当てられたブロック数：					0
ディレクトリに対するソフトリンクあり($testdirname)
シンボリックリンクディレクトリあり($testdirname)。
ディレクトリ削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
```
この判定を使う日は来るのだろうか。  

</details>


<a name="practicaluseFiletestoperatorp"></a>
#### ファイルテスト演算子(`-p`)
エントリは名前付きパイプ(FIFO)またはパイプのファイルハンドル。  

<details><summary>パイプに対するプログラム。</summary>

以下、プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub pipehandle() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。

	# ファイル名定義。
	my $filename = $currentDir . '/filehandle.txt';

	unless( -f $filename ) {
		say "ファイル作成前。";
	}

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename
		or die "$filenameのファイルオープン失敗($!)";
	close $file_fh;

	open my $file_fh, '-|', "cat $filename"
		or die "$filenameのファイルオープン失敗($!)";
		# このファイルハンドルは、子プロセスからの読み込み。
		# ※catコマンドの結果を受け取る用のファイルハンドル。

	if( -p $filename ) {
		# そもそもファイルハンドルではない変数と比較している。
		say "ファイルハンドルあり($filename)。" . '< $filename';
	}
	elsif( -p $file_fh ) {
		say "ファイルハンドルあり($file_fh)。" . '< $file_fh';#	←☆こっちが出力される。
	}
	else{
		say "ファイルハンドルなし。";
	}
	close $file_fh;
	die "閉鎖失敗 $?" if $?;

	say "ファイルハンドル閉じ済み。";
	if( -p $file_fh ) {
		# 閉じているため、ここには来ない。
		say "ファイルハンドルあり($file_fh)。" . '< $file_fh';
	}
	else{
		say "ファイルハンドルなし。";#	←☆これが出力されている。
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	if( -f $filename ) {
		say "ファイルあり。";
	}
	else{
		say "ファイルなし(削除済み)。";
	}
}
&pipehandle();
```
当然なのだろうが、ファイルハンドルは開いた状態で確認する必要がある。  
※パイプは、[ファイル操作(入出力・File-I/O)](#practicaluseFileoperation)の[プロセスをファイルハンドル化](#practicaluseFileoperationfilehandleprocesspipe)にて、説明済み。  

以下、出力結果。
```terminal
ファイル作成前。
ファイルを作成する。
ファイルハンドルあり(GLOB(0x7f8498878600))。< $file_fh
ファイルハンドル閉じ済み。
ファイルハンドルなし。
ファイル削除。
ファイルなし(削除済み)。
```
これらは、冒頭説明の後半部分に当たるはず。  
前半部分はどのようなプログラムにすれば良いのか分からない。  
逆か？  

</details>


<a name="practicaluseFiletestoperatorbigS"></a>
#### ファイルテスト演算子(`-S`)
エントリはソケット。  

[`-r`](#practicaluseFiletestoperatorsmallr)演算子とは違う理由だが、今の私には出来そうに無いため、先送りする。  
todo:
使い方を調べること。  
そもそも急いで気にする箇所では無いからな。  


<a name="practicaluseFiletestoperatorsmallb"></a>
#### ファイルテスト演算子(`-b`)
エントリはブロック特殊ファイル(例：マウント可能なディスク)。  

[`-r`](#practicaluseFiletestoperatorsmallr)演算子とは違う理由だが、今の私には出来そうに無いため、先送りする。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorsmallc"></a>
#### ファイルテスト演算子(`-c`)
エントリはキャラクタ特殊ファイル(例：I/Oデバイス)。  

[`-r`](#practicaluseFiletestoperatorsmallr)演算子とは違う理由だが、今の私には出来そうに無いため、先送りする。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorsmallt"></a>
#### ファイルテスト演算子(`-t`)
ファイルハンドルは**tty**にオープンされている(どういう意味？)。  
補足：(`-t STDIN`が真の場合)ユーザ入力待ちの状態とのこと(ファイルやパイプからの入力では無いと言うこと)。  

[`-r`](#practicaluseFiletestoperatorsmallr)演算子とは違う理由だが、今の私には出来そうに無いため、先送りする。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatoru"></a>
#### ファイルテスト演算子(`-u`)
ファイルorディレクトリの**setuid**ビットがセットされている。  

[`-r`](#practicaluseFiletestoperatorsmallr)演算子とは違う理由だが、今の私には出来そうに無いため、先送りする。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorg"></a>
#### ファイルテスト演算子(`-g`)
ファイルorディレクトリの**setgid**ビットがセットされている。  

[`-r`](#practicaluseFiletestoperatorsmallr)演算子とは違う理由だが、今の私には出来そうに無いため、先送りする。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatork"></a>
#### ファイルテスト演算子(`-k`)
ファイルorディレクトリの**sticky**ビットがセットされている。  

[`-r`](#practicaluseFiletestoperatorsmallr)演算子とは違う理由だが、今の私には出来そうに無いため、先送りする。  
todo:
使い方を調べること。  


<a name="practicaluseFiletestoperatorbigT"></a>
#### ファイルテスト演算子(`-T`)
ファイルは**ASCII**または**UTF-8**テキストファイル(発見的に推測します)。  
補足：バイナリ判定ではない場合テキストファイルと判定する。  
補足：ファイルの存在がない場合、もしくは読めない場合、偽になる。  
補足：ファイルが空の場合、真になる。  

<details><summary>テキストファイルに対するプログラム。</summary>

以下、通常ファイルに対するプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub filetestT() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。

	# ファイル名のみ作成。
	my $filename = $currentDir . '/filetestT.txt';

	unless( -T $filename ) {
		say "ファイル作成前。";
	}

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename
		or die "$filenameのファイルオープン失敗($!)";

	if( -T $filename ) {
		say "ファイルへの書き込み前だが、存在はしている。";	←☆中身がない場合、真になる。
	}

	foreach( qw( 本日は 晴天なり。) ) {
		say $file_fh $_;	# ファイルへの書き込み。
	}
	close $file_fh;

	if( -T $filename ) {
		say "ファイルあり(書き込み済み)。";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -s $filename ) {
		say "ファイルなし。";
	}
}
&filetestT();
```

以下、出力結果。
```terminal
ファイル作成前。
ファイルを作成する。
ファイルへの書き込み前だが、存在はしている。
ファイルあり(書き込み済み)。
ファイル削除。
ファイルなし。
```
予想通りの結果ではある。  

</details>

<details><summary>バイナリに対するプログラム。</summary>

以下、バイナリファイルに対するプログラム。
```perl
use v5.24;

sub bintest() {
	# 以下、通常の環境変数内のPathを加工したバイナリファイル指定になる。
	my $binname = $INC[0] =~ s:perl5.*:bin/instmodsh:r;
	if( -T $binname ) {
		say "テキストファイルあり。";
	}
	else{
		say "バイナリファイルあり。";
	}

	if( -B $binname ) {
		say 'バイナリファイルあり($binname)。';	←☆？
	}
}
&bintest();
```

以下、出力結果。
```terminal
バイナリファイルあり。
```
どういうこと？  

以下、バイナリファイルの確認。
```terminal
$ ll bin/instmodsh
-r-xr-xr-x  1 asakunotomohiro  staff  4194  5 23  2019 bin/instmodsh*
$
```
とにかく、ファイルでないのは分かった。  
難しい。  

</details>


<a name="practicaluseFiletestoperatorbigB"></a>
#### ファイルテスト演算子(`-B`)
ファイルは「**バイナリ**」ファイルっぽい(**-T**の反対)。  
補足：ファイル内容の先頭数千バイト分からNullバイト・珍しいコントロール文字・上位ビットの乱立などから判断する。  
補足：ファイルの存在がない場合、もしくは読めない場合、偽になる。  
補足：ファイルが空の場合、真になる。  

<details><summary>バイナリに対するプログラム。</summary>

以下、プログラム。
```perl
use v5.24;

sub filetestB() {
	# バイナリ名定義。
	my $binname = '/Applications/Safari.app/Contents/MacOS';
	if( -T $binname ) {
		say "テキストファイルあり。";
	}
	else{
		say "バイナリファイルあり。";
	}

	if( -B $binname ) {
		say 'バイナリファイルあり($binname)。';
	}
}
&filetestB();
```

以下、出力結果。
```terminal
バイナリファイルあり。
バイナリファイルあり($binname)。
```
なるほど。  
難しい。  

</details>

<details><summary>テキストファイルに対するプログラム。</summary>

以下、テキストファイルへの判定用プログラム。
```perl
use v5.24;

sub filetestB() {
	# ファイル名のみ作成。
	my $filename = 'Binfile.txt';

	unless( -B $filename ) {
		say "ファイル作成前。";
	}

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	if( -B $filename ) {
		say "テキストファイルへの書き込み前だが、存在はしている。";	←☆中身がない場合、真になる。
	}

	print $file_fh '本日は晴天なり。';	←☆ファイルにテキストを書き込む。
	close $file_fh;

	if( -B $filename ) {
		say "ファイルあり(書き込み済み)。";
	}
	else{
		say "ファイルなし(書き込み済み)。";	←☆テキストファイルなので、仕方ない。
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	if( -B $filename ) {
		say "ファイルあり。";
	}
	else{
		say "ファイルなし。";	←☆削除されていようがいまいが、バイナリファイルではないめ、こっちのメッセージを出力する。
	}
}
&filetestB();
```

以下、出力結果。
```terminal
ファイル作成前。
ファイルを作成する。
テキストファイルへの書き込み前だが、存在はしている。
ファイルなし(書き込み済み)。
ファイル削除。
ファイルなし。
```
~~これは使いどころが難しい~~。  
他のファイルテスト演算子と[組み合わせ](#practicaluseFiletestoperatorandoperator)が必要と言うことだろう。  

</details>


<a name="practicaluseFiletestoperatorM"></a>
#### ファイルテスト演算子(`-M`)
スクリプト実行開始時刻からファイル修正時刻を引いたもの(日単位)(stat関数の`$mtime`)。  
補足：ファイルが最後に変更されてからの日数(スクリプトの実行開始時刻が基準)。  
戻り値：浮動小数点数(2日と1秒は、**2.00001**値になる)。  
戻り値：プラスの場合は過去日だが、マイナスの場合は未来日になる。  


<details><summary>ファイルに対するプログラム。</summary>

以下、プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub testfileM() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。

	# ファイル名のみ作成。
	my $filename = $currentDir . '/testfile.txt';

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename
		or die "$filenameのファイルオープン失敗($!)";
	sleep 1;
	print $file_fh "ファイルへの書き込み実施。";
	sleep 1;
	close $file_fh;

	say "以下、ファイル作成後の情報。";
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($filename);	# ファイルのlstat(プロパティ)情報。
	my $mfiletime = -M $filename;	←☆この値がそのまま相対日だった。
	say "\t最終更新時刻(これ)：\t" . &timeformatChange(localtime $mtime);
	say "\t-Mオプション取得：\t\t$mfiletime\t(マイナス表記は未来日)";
	say "\t\t\t" . "-" x 30;
	say "\t最終アクセス時刻：\t\t" . &timeformatChange(localtime $atime);
	say "\t最後のinode変更時刻：\t" . &timeformatChange(localtime $ctime);

	if( -M $filename ) {
		say "ファイルあり。";
		my $mfiletime = -M $filename;
		say "\t" . '$mfiletime：' . "\t$mfiletime";
		say "\t" . '$mtime：' . "\t\t$mtime";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -M $filename ) {
		say "ファイルなし。";
	}
}
&testfileM();
```

以下、出力結果。
```terminal
ファイルを作成する。
以下、ファイル作成後の情報。
	最終更新時刻(これ)：	2022年1月24日(月) 23時50分45秒
	-Mオプション取得：		-2.31481481481481e-05
			------------------------------
	最終アクセス時刻：		2022年1月24日(月) 23時50分43秒
	最後のinode変更時刻：	2022年1月24日(月) 23時50分45秒
ファイルあり。
	$mfiletime：	-2.31481481481481e-05	←☆なぜに、2日と数時間後の未来に修正したことになっているのだろう。
	$mtime：		1643035845
ファイル削除。
ファイルなし。
```
if文での判定に使うものではないが、問題ないように見えてしまうと言うのは問題だな。  
`$mtime`が正常なのだろうが、**-M**が正常に動いていないように思うのは何故だろうか。  
これが使えない場合、**$mtime**もいずれ壊れることを考慮すべき事案になってしまうのだが、、、どうやって問題ないことを突き止めれば良いのだろうか。  
困った。  

</details>

<details><summary>ディレクトリに対するプログラム。</summary>

以下、ディレクトリに対する取得プログラム。
```perl
use v5.24;

sub testfileM() {
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。
	my $dirname = 'Mdirname'; # ディレクトリ名定義。

	say "ディレクトリを作成する。";
	sleep 1;
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";
	sleep 3;

	if( -M $dirname ) {
		say "ディレクトリあり。";
	}
	else{
		say "ディレクトリなし。";
	}

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink, $uid, $gid,
		$rdev, $size, $atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	my $mdirtime = -M $dirname;
	say "\t最終アクセス時刻：\t\t" . &timeformatChange(localtime $atime);
	say "\t最終更新時刻(これ)：\t" . &timeformatChange(localtime $mtime);
	say "\t-Mオプション取得：\t\t$mdirtime(マイナス表記は未来)";
	say "\t最後のinode変更時刻：\t" . &timeformatChange(localtime $ctime);

	if( -M $dirname ) {
		say "ディレクトリあり($mdirtime)。";
	}
	else{
		say "ディレクトリなし($mdirtime)。";
	}

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	if( -M $dirname ) {
		say "ディレクトリあり。";
	}
	else{
		say "ディレクトリなし(削除済みの判断でなしとしたわけではない)。";
	}
}
&testfileM();
```

以下、出力結果。
```terminal
ディレクトリを作成する。
ディレクトリあり。
以下、ディレクトリ作成後の情報。
	最終アクセス時刻：		2022年1月25日(火) 0時21分31秒
	最終更新時刻(これ)：	2022年1月25日(火) 0時21分31秒
	-Mオプション取得：		-1.15740740740741e-05(マイナス表記は未来)
	最後のinode変更時刻：	2022年1月25日(火) 0時21分31秒
ディレクトリあり(-1.15740740740741e-05)。
ディレクトリ削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
```
今回、**sleep**で一呼吸置いてから動かすようにしたが、それがない場合は更新時刻が0で取得された。  
ディレクトリに対して使うのは止めた方が良いかもしれない。  
ファイルの時もそうだったが、なぜ未来日で取得されているのか全く分からない。  

</details>


<a name="practicaluseFiletestoperatorA"></a>
#### ファイルテスト演算子(`-A`)
最後にアクセスされてからの日数(スクリプトの実行開始時刻が基準)。  
戻り値：浮動小数点数(2日と1秒は、**2.00001**値になる)。  
戻り値：プラスの場合は過去日だが、マイナスの場合は未来日になる。  

<details><summary>ファイルに対するプログラム。</summary>

以下、ファイルに対する取得プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub filetestA() {
	my $filename = 'filetestA.txt'; # ファイル名のみ定義。

	say "ファイル作成。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	sleep 1;
	say $file_fh '本日は晴天なり。';	# ファイルへの書き込み。
	close $file_fh;

	say "ファイル読み込み(この処理がない場合、取得結果が0になる)。";
	sleep 1;
	open my $file_fh, '<', $filename or die "$filenameのファイルオープン失敗($!)";
	while( defined(my $line = <$file_fh>) ) {
		chomp $line;	# 改行削除。
		say "\t$.行目-内容：$line";
	}
	close $file_fh;

	my $afiletime = '';
	if( defined( -A $filename )) {
		$afiletime = -A $filename;
		say "ファイルあり($afiletime)。";
	}

	say "以下、ファイル作成後の情報。";
	my ($dev, $ino, $mode, $nlink, $uid, $gid, $rdev,
		$size, $atime, $mtime, $ctime, $blksize, $blocks)
		= lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\t最終アクセス時刻(これ)：\t" . &timeformatChange(localtime $atime);
	say "\t-Aオプション取得：\t\t\t$afiletime(マイナス表記は未来)";
	say "\t最終更新時刻：\t\t\t\t" . &timeformatChange(localtime $mtime);
	say "\t最後のinode変更時刻：\t\t" . &timeformatChange(localtime $ctime);

	if( -A $filename ) {
		say "ファイルあり。";
		say "\t" . '$afiletime：' . "\t$afiletime";
		say "\t" . '$atime：' . "\t\t$atime";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -A $filename ) {
		say "ディレクトリなし(削除済みの判断でなしとしたわけではない)。";
	}
}
&filetestA();
```

以下、プログラム実行。
```terminal
$ perl ファイルテスト演算子\(オプションA\).pl
ファイル作成。
ファイル読み込み(この処理がない場合、取得結果が0になる)。
	1行目-内容：本日は晴天なり。
ファイルあり(-2.31481481481481e-05)。
以下、ファイル作成後の情報。
	最終アクセス時刻(これ)：	2022年1月26日(水) 16時22分4秒	←☆これであっているよね。
	-Aオプション取得：			-2.31481481481481e-05(マイナス表記は未来)	←☆なぜマイナス？
	最終更新時刻：				2022年1月26日(水) 16時22分3秒
	最後のinode変更時刻：		2022年1月26日(水) 16時22分3秒
ファイルあり。
	$afiletime：	-2.31481481481481e-05
	$atime：		1643181724
ファイル削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
$
```

以下、読み込み処理部分をコメントアウトした結果の実行。
```terminal
$ perl ファイルテスト演算子\(オプションA\).pl
ファイル作成。
ファイルあり(0)。	←☆本来0は偽になる。
以下、ファイル作成後の情報。
	最終アクセス時刻(これ)：	2022年1月26日(水) 16時23分36秒
	-Aオプション取得：			0(マイナス表記は未来)	←☆プラスもマイナスもない。
	最終更新時刻：				2022年1月26日(水) 16時23分37秒
	最後のinode変更時刻：		2022年1月26日(水) 16時23分37秒
ファイル削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
$
```

</details>

<details><summary>ディレクトリに対するプログラム。</summary>

以下、ディレクトリに対する取得プログラム。
```perl
use v5.24;

sub dirtestA() {
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。
	my $dirname = 'dirfiletest';	# ディレクトリ名定義。

	say "ディレクトリ作成。";
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";
	sleep 1;

	say "以下、ディレクトリ内容読み込み(この処理がない場合、取得結果が0になる)。";
	opendir my $dh, $dirname or die "ディレクトリオープン失敗($!)。";
	foreach my $dirfile (readdir $dh) {
	#	say $dirfile;
	}
	sleep 1;

	my $adirtime = '';
	if( -A $dirname ) {
		$adirtime = -A $dirname;
		say "ディレクトリあり($adirtime)。";
	}

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink, $uid, $gid,
		$rdev, $size, $atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	say "\t最終アクセス時刻(これ)：\t" . &timeformatChange(localtime $atime);
	say "\t-Aオプション取得：\t\t\t$adirtime(マイナス表記は未来)";
	say "\t最終更新時刻：\t\t\t\t" . &timeformatChange(localtime $mtime);
	say "\t最後のinode変更時刻：\t\t" . &timeformatChange(localtime $ctime);

	if( -A $dirname ) {
		say "ディレクトリあり。";
	}

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	unless( -A $dirname ) {
		say "ディレクトリなし(削除済みの判断でなしとしたわけではない)。";
	}
}
&dirtestA();
```

以下、実行結果。
```terminal
$ perl ファイルテスト演算子\(オプションA\).pl
ディレクトリ作成。
以下、ディレクトリ内容読み込み(この処理がない場合、取得結果が0になる)。
ディレクトリあり(-1.15740740740741e-05)。
以下、ディレクトリ作成後の情報。
	最終アクセス時刻(これ)：	2022年1月26日(水) 16時35分54秒
	-Aオプション取得：			-1.15740740740741e-05(マイナス表記は未来)
	最終更新時刻：				2022年1月26日(水) 16時35分53秒
	最後のinode変更時刻：		2022年1月26日(水) 16時35分53秒
ディレクトリあり。
ディレクトリ削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
$
```

以下、読み込み処理部分をコメントアウトした結果の実行。
```terminal
$ perl ファイルテスト演算子\(オプションA\).pl
ディレクトリ作成。	←☆ディレクトリ作成後のメッセージが出ていない。
以下、ディレクトリ作成後の情報。
	最終アクセス時刻(これ)：	2022年1月26日(水) 16時36分27秒
	-Aオプション取得：			(マイナス表記は未来)
	最終更新時刻：				2022年1月26日(水) 16時36分27秒
	最後のinode変更時刻：		2022年1月26日(水) 16時36分27秒
ディレクトリ削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
$
```
**defined**がない場合、変数に0が入っているときに、偽になる。  
そのため、今回ディレクトリが作成されているが、作成されていないことにされてしまっている。  

</details>


<a name="practicaluseFiletestoperatorbigC"></a>
#### ファイルテスト演算子(`-C`)
Unixでは**iノード**が変更されてからの日数(それ以外のOSでは違うかもしれない)。  
補足：iノードには、ファイル内容以外のファイルに関する全ての情報が格納されている(スクリプトの実行開始時刻が基準)。  
戻り値：浮動小数点数(2日と1秒は、**2.00001**値になる)。  
戻り値：プラスの場合は過去日だが、マイナスの場合は未来日になる。  

<details><summary>ファイルに対するプログラム。</summary>

以下、ファイルに対する取得プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub filetestC() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。

	my $filename = $currentDir . '/filetestC.txt';	# ファイル名のみ作成。

	say "ファイルを作成する。";
	open my $file_fh, '>', $filename or die "$filenameのファイルオープン失敗($!)";
	sleep 1;	# この処理がない場合、取得結果が0になる。
	say $file_fh '本日は晴天なり。';
	close $file_fh;

	my $cfiletime = -C $filename;
	if( defined( $cfiletime )) {
		say "ファイルあり($cfiletime)。";
	}

	say "以下、ファイル作成後の情報。";
	my ($dev, $ino, $mode, $nlink, $uid, $gid,
		$rdev, $size, $atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($filename);	# ファイルのlstat(プロパティ)情報。
	say "\t最終アクセス時刻：\t\t\t" . &timeformatChange(localtime $atime);
	say "\t最終更新時刻：\t\t\t\t" . &timeformatChange(localtime $mtime);
	say "\t最後のinode変更時刻(これ)：\t" . &timeformatChange(localtime $ctime);
	say "\t-Cオプション取得：\t\t\t$cfiletime(マイナス表記は未来)";
	my $mfiletime = -M $filename;
	say "\t-Mオプション取得：\t\t\t$mfiletime(マイナス表記は未来)";

	if( -C $filename ) {
		say "ファイルあり。";
		say "\t" . '$cfiletime：' . "\t$cfiletime";
		say "\t" . '$ctime：' . "\t\t$ctime";
	}

	say "ファイル削除。";
	unlink $filename or warn "ファイル削除失敗($!)。";
	unless( -C $filename ) {
		say "ファイルなし(削除済みの判断でなしとしたわけではない)。";
	}
}
&filetestC();
```

以下、プログラム実行。
```terminal
$ perl ファイルテスト演算子\(オプションC\).pl
ファイルを作成する。
ファイル読み込み(この処理がない場合、取得結果が0になる)。
ファイルあり(-1.15740740740741e-05)。
以下、ファイル作成後の情報。
	最終アクセス時刻：			2022年1月26日(水) 17時33分42秒
	最終更新時刻：				2022年1月26日(水) 17時33分43秒
	最後のinode変更時刻(これ)：	2022年1月26日(水) 17時33分43秒
	-Cオプション取得：			-1.15740740740741e-05(マイナス表記は未来)
	-Mオプション取得：			-1.15740740740741e-05(マイナス表記は未来)
ファイルあり。
	$cfiletime：	-1.15740740740741e-05
	$ctime：		1643186023
ファイル削除。
ファイルなし(削除済みの判断でなしとしたわけではない)。
$
```
**最終更新時刻**と**最後のinode変更時刻**が同じ結果になっているため、本当に検証が正しい方法で行われているのか判断できない。  
困った。  

以下、読み込み処理部分をコメントアウトした結果の実行。
```terminal
$ perl ファイルテスト演算子\(オプションC\).pl
ファイルを作成する。
ファイル読み込み(この処理がない場合、取得結果が0になる)。
ファイルあり(0)。
以下、ファイル作成後の情報。
	最終アクセス時刻：			2022年1月26日(水) 17時35分6秒
	最終更新時刻：				2022年1月26日(水) 17時35分6秒
	最後のinode変更時刻(これ)：	2022年1月26日(水) 17時35分6秒
	-Cオプション取得：			0(マイナス表記は未来)
	-Mオプション取得：			0(マイナス表記は未来)
ファイル削除。
ファイルなし(削除済みの判断でなしとしたわけではない)。
$
```

</details>

<details><summary>ディレクトリに対するプログラム。</summary>

以下、ディレクトリに対する取得プログラム。
```perl
use v5.24;

sub dirtestC() {
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。
	my $dirname = 'dirFiletestC';	# ディレクトリ名定義。

	say "ディレクトリを作成する。";
	sleep 1;	# これがない場合、取得結果が0になる。
	mkdir $dirname, oct($permissions) or warn "ディレクトリ作成失敗($!)。";

	my $cdirtime = -C $dirname;
	if( defined( $cdirtime )) {
		say "ディレクトリあり($cdirtime)。";
	}
	sleep 1;

	say "以下、ディレクトリ作成後の情報。";
	my ($dev, $ino, $mode, $nlink, $uid, $gid,
		$rdev, $size, $atime, $mtime, $ctime,
		$blksize, $blocks) = lstat($dirname);	# ファイルのlstat(プロパティ)情報。
	say "\t最終アクセス時刻：\t\t\t" . &timeformatChange(localtime $atime);
	say "\t最終更新時刻：\t\t\t\t" . &timeformatChange(localtime $mtime);
	say "\t最後のinode変更時刻(これ)：\t" . &timeformatChange(localtime $ctime);
	say "\t-Cオプション取得：\t\t\t$cdirtime(マイナス表記は未来)";
	my $mdirtime = -M $dirname;
	say "\t-Mオプション取得：\t\t\t$mdirtime(マイナス表記は未来)";
	my $adirtime = -A $dirname;
	say "\t-Aオプション取得：\t\t\t$adirtime(マイナス表記は未来)";

	if( -C $dirname ) {
		say "ディレクトリあり。";
	}

	say "ディレクトリ削除。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	unless( -C $dirname ) {
		say "ディレクトリなし(削除済みの判断でなしとしたわけではない)。";
	}
}
&dirtestC();
```

以下、プログラム実行。
```terminal
$ perl ファイルテスト演算子\(オプションC\).pl
ディレクトリを作成する。
ディレクトリあり(-1.15740740740741e-05)。
以下、ディレクトリ作成後の情報。
	最終アクセス時刻：			2022年1月26日(水) 17時51分9秒
	最終更新時刻：				2022年1月26日(水) 17時51分9秒
	最後のinode変更時刻(これ)：	2022年1月26日(水) 17時51分9秒
	-Cオプション取得：			-1.15740740740741e-05(マイナス表記は未来)
	-Mオプション取得：			-1.15740740740741e-05(マイナス表記は未来)
	-Aオプション取得：			-1.15740740740741e-05(マイナス表記は未来)
ディレクトリあり。
ディレクトリ削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
$
```

以下、読み込み処理部分をコメントアウトした結果の実行。
```terminal
$ perl ファイルテスト演算子\(オプションC\).pl
ディレクトリを作成する。
ディレクトリあり(0)。
以下、ディレクトリ作成後の情報。
	最終アクセス時刻：			2022年1月26日(水) 17時51分41秒
	最終更新時刻：				2022年1月26日(水) 17時51分41秒
	最後のinode変更時刻(これ)：	2022年1月26日(水) 17時51分41秒
	-Cオプション取得：			0(マイナス表記は未来)
	-Mオプション取得：			0(マイナス表記は未来)
	-Aオプション取得：			0(マイナス表記は未来)
ディレクトリ削除。
ディレクトリなし(削除済みの判断でなしとしたわけではない)。
$
```
困った(よく分からないままになっている)。  

</details>

todo:
再調査が必要。  


<a name="practicaluseFileteststatfunck"></a>
#### stat関数
上記[ファイルテスト演算子](#practicaluseFiletestoperator)では取得できない(テストで得られない)情報がある。  
そのテストで得られない情報を今回の[stat関数](https://perldoc.perl.org/functions/stat)で取得する。  
Perlの公式ページでは、[日本語版](https://perldoc.jp)がないようだ。  
[Linux-stat](https://linuxjm.osdn.jp/html/GNU_coreutils/man1/stat.1.html)・
[oracle-stat](https://docs.oracle.com/cd/E19109-01/tsolaris7/805-8078/6j7jiictj/index.html)・
[hitachi-stat](http://itdoc.hitachi.co.jp/manuals/3021/3021313330/JPAS0351.HTM)。  

<details><summary>展開：プログラム。</summary>

以下、プログラム。
```perl
use v5.24;

sub statfunc() {
	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks)
		= stat($0);	# 自身のファイルのstat情報。;

	say "ファイルのデバイス番号：$dev";
	say "iノード番号：$ino";
	say "ファイルの権限ビットとそれ以外の数ビットを合わせたもの(ls -lで取得されるもの)：$mode";
	say "ファイルまたはディレクトリに対するハードリンクの個数：$nlink";
	say "ファイルの所有者を表すユーザID：$uid";
	say "ファイルの所有者を表すグループID：$gid";
	say "デバイス識別子(特殊ファイルのみ)：$rdev";
	say "ファイルの容量をバイト単位で表す(ファイルテスト-sと同じ)：$size";
	say "最終アクセス時刻：$atime";
	say "最終更新時刻：$mtime";
	say "最後のinode変更時刻：$ctime";
	say "ファイルシステムI/Oでのブロックサイズ：$blksize";
	say "割り当てられたブロック数：$blocks";

}
&statfunc();
```

以下、出力結果。
```terminal
ファイルのデバイス番号：16777220
iノード番号：67541375
ファイルの権限ビットとそれ以外の数ビットを合わせたもの(ls -lで取得されるもの)：33261
ファイルまたはディレクトリに対するハードリンクの個数：1
ファイルの所有者を表すユーザID：501
ファイルの所有者を表すグループID：20
デバイス識別子(特殊ファイルのみ)：0
ファイルの容量をバイト単位で表す(ファイルテスト-sと同じ)：914
最終アクセス時刻：1642473484
最終更新時刻：1642473483
最後のinode変更時刻：1642473483
ファイルシステムI/Oでのブロックサイズ：4096
割り当てられたブロック数：8
```

</details>


<a name="practicaluseFileteststatfuncknlink"></a>
##### stat関数-nlink
ここは、上記のstat関数で取得したなかのnlinkに特化する。  

<details><summary>展開：プログラム(ハードリンク個数確認用)。</summary>

以下、ファイルに対するハードリンクの個数を検知するプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub nlinkfunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $entity = '実体ファイル.txt';
	my $virtual = '虚像.md';
	my $nlinkFile = $currentDir . '/' . $entity;
	open my $file_fh, '>', $nlinkFile
		or die "$nlinkFileのファイルオープン失敗($!)";
	my @write = qw( 本日は 晴天なり。 本日は晴天なり。 );
	foreach( @write ) {
		say $file_fh $_;
	}
	close $file_fh;

	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($nlinkFile);	# ファイルのstat情報。;

	say "以下、stat情報のnlinkについて。";
	say "\tファイルに対するハードリンクの個数(実体からの紐付け)：\t$nlink";	# 1

	say "以下、ハードリンクを作成。";
	link $nlinkFile, $virtual or warn "ハードリンクファイル作成失敗($!)。";
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($nlinkFile);	# ファイルのstat情報。;
	say "\tファイルに対するハードリンクの個数(実体からの紐付け)：\t$nlink";	# 2
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($virtual);	# ファイルのstat情報。;
	say "\tファイルに対するハードリンクの個数(ハードリンクファイルからの紐付け)：\t$nlink";	# 2

	say "大本のファイル削除。";
	unlink $nlinkFile or warn "$nlinkFileファイル削除失敗($!)。";
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($virtual);	# ファイルのstat情報。;
	say "\tファイルに対するハードリンクの個数(ハードリンクファイルからの紐付け)：\t$nlink";	# 1	←☆ハードリンクが実体ファイルに変わると言うことなのだろう。

	say "ハードリンクファイル削除。";
	unlink $virtual or warn "$virtualファイル削除失敗($!)。";
}
&nlinkfunc();
```

以下、出力結果。
```terminal
以下、stat情報のnlinkについて。
	ファイルに対するハードリンクの個数(実体からの紐付け)：	1
以下、ハードリンクを作成。
	ファイルに対するハードリンクの個数(実体からの紐付け)：	2
	ファイルに対するハードリンクの個数(ハードリンクファイルからの紐付け)：	2
大本のファイル削除。
	ファイルに対するハードリンクの個数(ハードリンクファイルからの紐付け)：	1
ハードリンクファイル削除。
```

</details>

ディレクトリのハードリンクに対しての検出方法が分からない・・・。  
そもそもディレクトリのハードリンクを作成できない。  
**ハードリンクディレクトリ作成失敗(Operation not permitted)。 at xxxx.pl line xxxx.**  
と言うエラーになり、作成方法が分からない。  
何より、作成も何もディレクトリに対してハードリンクは[作れない](#practicaluseFileoperationlinkandfile)はずなのだが・・・。  

<details><summary>ハードリンクディレクトリ作成失敗プログラム</summary>

以下、一応のプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

my $dirLinkTest = 'testDir';
my @dirLinkTest = qw( 本日は 晴天なり。 本日は晴天なり。 );
sub nlinkfunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。
	mkdir $dirLinkTest, oct($permissions) or warn "ディレクトリ作成失敗($!)。";
	my $nlinkDir = $currentDir . '/' . $dirLinkTest;

	my ($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($nlinkDir);	# ディレクトリのstat情報。;

	say "以下、stat情報のnlinkについて。";
	say "\tディレクトリに対するハードリンクの個数：\t$nlink";	# 2	←☆ディレクトリなので、リンクが無くても2になるのが正しい。

	say "以下、ハードリンクを作成。";
	my $hardLinkDir = $currentDir . '/別ディレクトリ/';
	link $nlinkDir, $hardLinkDir . 'test' or warn "ハードリンクディレクトリ作成失敗($!)。";
		# ハードリンクディレクトリ作成失敗(Operation not permitted)。 at stat関数-nlinkに特化.pl line 22.

	say "以下、ソフトリンクを作成(1個目)。";
	symlink $nlinkDir, $dirLinkTest[0] or warn "シンボリックリンクディレクトリ作成失敗($!)。";
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($nlinkDir);	# ファイルのstat情報。;
	say "\tディレクトリに対するハードリンクの個数：\t$nlink";	# 2	←☆ディレクトリなので、リンクが無くても2になるのが正しい。

	say "以下、ソフトリンクを作成(2個目)。";
	symlink $nlinkDir, $dirLinkTest[1] or warn "シンボリックリンクディレクトリ作成失敗($!)。";
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($nlinkDir);	# ファイルのstat情報。;
	say "\tディレクトリに対するハードリンクの個数：\t$nlink";	# 2	←☆ディレクトリなので、リンクが無くても2になるのが正しい。

	say "1個目のソフトリンクファイル削除。";
	unlink $dirLinkTest[0] or warn "$dirLinkTest[0]ディレクトリ削除失敗($!)。";
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($nlinkDir);	# ファイルのstat情報。;
	say "\tディレクトリに対するハードリンクの個数：\t$nlink";	# 2	←☆ディレクトリなので、リンクが無くても2になるのが正しい。

	say "大本のファイル削除。";
	rmdir $nlinkDir or warn "$nlinkDirディレクトリ削除失敗($!)。";
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($dirLinkTest[1]);	# ファイルのstat情報。;
	say "\tディレクトリに対するハードリンクの個数：\t$nlink";	# 空文字列(undef)

	say "2個目のハードリンクファイル削除。";
	unlink $dirLinkTest[1] or warn "$dirLinkTest[1]ディレクトリ削除失敗($!)。";
	($dev, $ino, $mode, $nlink,
		$uid, $gid, $rdev, $size,
		$atime, $mtime, $ctime,
		$blksize, $blocks) = stat($dirLinkTest[1]);	# ファイルのstat情報。;
	say "\tディレクトリに対するハードリンクの個数：\t$nlink";	# 空文字列(undef)
}
&nlinkfunc();
```
※このプログラムにバグがある。  
　ディレクトリを作成した上で、そのディレクトリからリンクを張っているのだが、ディレクトリを作り損ねることがあるようで、その状態でリンクを張るため、ディレクトリではなくファイルっぽいリンクができあがってしまう。  

</details>

OSによっては、コマンドオプションとの併用で、ディレクトリに対するハードリンク作成が出来るようだ。  
Perlからハードリンクディレクトリ作成はできそうにない。  


<a name="practicaluseFiletestlstatfunck"></a>
#### lstat関数
シンボリックリンク(ソフトリンク)を[stat関数](#practicaluseFileteststatfunck)に渡した場合、実体ファイルの情報を取得する。  

<details><summary>シンボリックリンクファイルをstat関数で情報取得するプログラム。</summary>

以下、stat関数利用プログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

sub statfunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $entity = $currentDir . '/実体ファイル.txt';
	open my $file_fh, '>', $entity
		or die "$entityのファイルオープン失敗($!)";
	close $file_fh;
	my $virtual = '仮想.md';
	symlink $entity, $virtual or warn "シンボリックリンクファイル作成失敗($!)。";

	say "以下、stat情報を実体ファイルとシンボリックリンクファイルで比較した。";
	my @stat_entity = stat($entity);	# ファイルのstat情報。;
	my @stat_virtual = stat($virtual);	# ファイルのstat情報。;

	while( my($index, $value) = each @stat_entity ) {
		unless( $value eq $stat_virtual[$index] ){
			say "実体($value)!=リンクファイル($stat_virtual[$index])";
		}
	}

	unlink $virtual or warn "$virtualファイル削除失敗($!)。";
	unlink $entity or warn "$entityファイル削除失敗($!)。";

	say "以上。"
}
&statfunc();
```

以下、出力結果。
```terminal
以下、stat情報を実体ファイルとシンボリックリンクファイルで比較した。
以上。
```
何も出力されていないということは、実体ファイルの情報とシンボリックリンクファイルの情報が全て一致していたと言うこと。  
要は、シンボリックリンクファイルの情報ではなく、実体ファイルの情報だと言うこと。  

</details>

<details><summary>展開：プログラム。</summary>

以下、**lstat関数**を使い、シンボリックリンクファイルの情報を取得するプログラム。
```perl
use v5.24;
use Cwd;	# カレントディレクトリ呼び出しモジュール。

my $stat_memo = [
	["dev", "ファイルのデバイス番号", ],
	["ino", "ファイルのiノード番号", ],
	["mode", "ファイルの権限ビットとそれ以外の数ビットを合わせたもの", ],
	["nlink", "ファイルまたはディレクトリに対するハードリンクの個数", ],
	["uid", "ファイルの所有者を表すユーザID", ],
	["gid", "ファイルの所有者を表すグループID", ],
	["rdev", "デバイス識別子(特殊ファイルのみ)", ],
	["size", "ファイルの容量をバイト単位で表す", ],
	["atime", "最終アクセス時刻", ],
	["mtime", "最終更新時刻", ],
	["ctime", "最後のinode変更時刻", ],
	["blksize", "ファイルシステムI/Oでのブロックサイズ", ],
	["blocks", "割り当てられたブロック数", ],
];

sub lstatfunc() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $entity = $currentDir . '/実体ファイル.txt';
	open my $file_fh, '>', $entity or die "$entityのファイルオープン失敗($!)";
	close $file_fh;
	my $virtual = '仮想.md';
	sleep 1;
	symlink $entity, $virtual or warn "シンボリックリンクファイル作成失敗($!)。";

	say "以下、lstat情報を実体ファイルとシンボリックリンクファイルで比較した。";
	my @stat_entity = lstat($entity);	# ファイルのlstat情報。;	←☆実体ファイルにもlstat関数を用いている。
	my @stat_virtual = lstat($virtual);	# ファイルのlstat情報。;

	foreach my $index ( 0..$#stat_entity ) {
		if( $stat_entity[$index] eq $stat_virtual[$index] ){
			say "　一致結果の$stat_memo->[$index][0]情報\t\t$stat_entity[$index]";
		}
		else{
			say "不一致結果の$stat_memo->[$index][0]情報\t$stat_entity[$index]=!$stat_virtual[$index]\t$stat_memo->[$index][1]";
		}
	}

	unlink $virtual or warn "$virtualファイル削除失敗($!)。";
	unlink $entity or warn "$entityファイル削除失敗($!)。";
}
&lstatfunc();
```

以下、出力結果。
```terminal
　一致結果のdev情報			16777220
不一致結果のino情報			67645192=!67645197		←☆ファイルのiノード番号
不一致結果のmode情報		33188=!41453			←☆ファイルの権限ビットとそれ以外の数ビットを合わせたもの
　一致結果のnlink情報		1
　一致結果のuid情報			501
　一致結果のgid情報			20
　一致結果のrdev情報		0
不一致結果のsize情報		0=!53					←☆ファイルの容量をバイト単位で表す
不一致結果のatime情報		1642645640=!1642645641	←☆最終アクセス時刻
不一致結果のmtime情報		1642645640=!1642645641	←☆最終更新時刻
不一致結果のctime情報		1642645640=!1642645641	←☆最後のinode変更時刻
　一致結果のblksize情報		4096
　一致結果のblocks情報		0
```
不一致箇所があるのが分かる(見やすいように加工済み)。  

</details>

上記、プログラム側での実体ファイル情報取得用にもlstat関数を用いている。  
これが可能なのは、シンボリックリンク以外を引数にした場合、**stat関数**と全く同じ結果を返すことができるからに他ならない。  


<a name="practicaluseFiletestlocaltime"></a>
#### エポック経過秒数をローカルタイム関数で変換
システム時間の起点となるエポック(epoch)からの経過秒数を人間が読みやすい形式に変換するには、**localtime関数**を用いる。  

* localtime関数利用制限(制約？)。  
  * 月は0始まりにより、1加算することで、1月から12月までを表せるようになる。  
  * 年は1900年を加算する必要がある。  
  * 曜日は、日曜日が0始まりになり、それ以降は月曜日が1、火曜日が2と加算されていく。  
  * 日付は、1月1日が0始まりになり、12月31日は364(閏年の場合は365)になるため、1加算する必要がある。  

<details><summary>展開：プログラム。</summary>

以下、プログラム。
```perl
use v5.24;
use File::Basename;	# ファイル名のみ取得(ディレクトリ部分除去)。

sub localtimestat() {
	my $myname = basename($0, '');	# 自身のファイル名取得。
	my %dayweek = (
				0=>'日曜日',	# Sunday
				1=>'月曜日',	# Monday
				2=>'火曜日',	# Tuesday
				3=>'水曜日',	# Wednesday
				4=>'木曜日',	# Thursday
				5=>'金曜日',	# Friday
				6=>'土曜日',	# Saturday
				);

	my ($dev, $ino, $mode, $nlink, $uid, $gid, $rdev,
	$size, $atime, $mtime, $ctime, $blksize, $blocks)
			= stat($0);	# 自身のファイルのstat(プロパティ)情報。
	say "以下、'$myname'ファイル情報。";
	say "\t最終アクセス時刻：$atime";

	say "上記はエポック経過秒数になるため、以下、年月日に変換する。";
	my ($sec, $min, $hour, $mday, $mon, $year, $wday, $yday, $isdst) = localtime $atime;
	$mon += 1;	# 月は0始まりなので、1加算が必要。
	$year += 1900;	# 年は1900年を加算する必要がある。
	$wday = $dayweek{$wday};	# 日曜日から0始まりになる。
	$yday += 1;	# 1月1日が0始まりなので、1加算が必要。
	say "\tatime(最終アクセス時刻)：$year年$mon月$yday日($wday) $hour時$min分$sec秒";
}
&localtimestat(@ARGV);
```

以下、出力結果。
```terminal
以下、'localtime関数.pl'ファイル情報。
	最終アクセス時刻：1642224034
上記はエポック経過秒数になるため、以下、年月日に変換する。
	atime(最終アクセス時刻)：2022年1月15日(土曜日) 14時20分34秒
```

</details>


<a name="practicaluseFiletestbitoperator"></a>
#### ビット演算子
[論理演算子](#subConditional2)にまとめたかったひとつではある。  

| 式 | 意味 |
|----|------|
|`10 & 12`|[ビットAND演算子](https://perldoc.jp/docs/perl/5.24.1/perlop.pod#Bitwise32And)(両方のオペランドが1になっているビットを1にする（この例では8になる）)。|
|`10 | 12`|[ビットOR演算子](https://perldoc.jp/docs/perl/5.24.1/perlop.pod#Bitwise32Or32and32Exclusive32Or)(片方のオペランドが1になっているビットを1にする（この例では14になる）)。|
|`10 ^ 12`|[ビットXOR演算子](https://perldoc.jp/docs/perl/5.24.1/perlop.pod#Bitwise32Or32and32Exclusive32Or)(片方のオペランドだけが1になっているビットを1にする（この例では6になる）)。|
|`6 << 2`|[左シフト演算子](https://perldoc.jp/docs/perl/5.24.1/perlop.pod#Shift32Operators)(左オペランドを右オペランドで示されたビット数だけ左に移動する。右端には0が補われる。（この例では24になる）)
|`25 >> 2`|[右シフト演算子](https://perldoc.jp/docs/perl/5.24.1/perlop.pod#Shift32Operators)(左オペランドを右オペランドで示されたビット数だけ右に移動する。右端から押し出されたビットは捨てられる。（この例では6になる）)
|`~10`|[ビット否定演算子](https://perldoc.jp/docs/perl/5.24.1/perlop.pod#Symbolic32Unary32Operators)(全てのビットを反転した数を返す。（この例では0xFFFFFFF5になる）)。


<details><summary>展開：プログラム。</summary>

以下、プログラム。
```perl
use v5.24;

sub bitFiletest() {
	say 10 & 12;	# ビットAND演算子の出力結果：8
	say 10 | 12;	# ビットOR演算子の出力結果：14
	say 10 ^ 12;	# ビットOR演算子の出力結果：6
	say 6 << 2;	# 左シフト演算子の出力結果：24
	say 25 >> 2;	# 右シフト演算子の出力結果：6
	printf "%x\n", ~10;	# ビット否定演算子の出力結果：fffffffffffffff5
}
&bitFiletest();
```
ビット否定演算子は、別名、単項ビット反転演算子とも言うそうだ。  
単項演算子のひとつなのだろう。  

</details>

todo:
そもそも使うかどうかも分からないものに時間を使うのはどうかと思うため、ここで打ち切った。
機会があれば勉強を再開しようと思う。  
例えば、本格的にファイル権限などを操作する時に重要になることだろう。  
何より、ビット演算子の活用は、C言語以外でお目に掛ったことがない。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusePackages"></a>
<details><summary>応用知識-パッケージ</summary>

どちらかと言えば、基礎知識5種類の関数のうちスコープに当てはまりそうな気がする。  


<a name="practicalusePackagesmain"></a>
### パッケージ
パッケージはスコープ(範囲対象)のひとつと思えば良い。  

```perl
use v5.24;

sub sample() {
	say "mainパッケージ";	←☆パッケージの区切りをしていない場合、メインパッケージ扱いされる。
}

package Subboo;	←☆ここ以降がサブbooパッケージ。
sub sample(){
	say "Subbooパッケージ";
}
&sample("boo");	# Subbooパッケージ	←☆パッケージないのサンプル関数を呼び出す。

main::sample();	# mainパッケージ	←☆外部パッケージのサンプル関数を呼び出すため、それを明記している。

Subbar::sample();	# Subbarパッケージ	←☆外部パッケージのサンプル関数を呼び出すため、それを明記している。;

package Subbar;	←☆ここ以降がサブbarパッケージ。
sub sample(){
	say "Subbarパッケージ";
}
```

上記は、1つづつパッケージに関数などが納められている。  
私の想定した入れ子ができると思ったが出来そうにない。  
例えば、AパッケージにBパッケージが入っているようなこと。  
この定義は、上記の挙動通り、別パッケージになる。  
また、入れ子ではなく、パッケージの階層を深くすることはできる。  
その理由は、かぶらないようにするためだろう。  
以下、そのプログラム。

```perl
use v5.24;

sub sample(){	←☆パッケージ名を付けていないため、メインパッケージになる。
	say "mainパッケージ";
}
my $hoge = "本日は晴天なり。" . __PACKAGE__;

package Subboo::bar::hoge;
sub sample(){
	say "Subboo入れ子パッケージhoge";
}
&sample();	# Subパッケージhoge

package Subboo::bar::barboo;
my $hoge = "本日はお日柄も良く" . __PACKAGE__;
sub sample(){
	say "Subboo入れ子パッケージbarboo";
}
&sample();	# Subboo入れ子パッケージbarboo

package Subboo;
sub sample(){
	say "Subboo単体パッケージ";
}
say $hoge;	# 本日はお日柄も良くSubboo::bar::barboo

package Subboo::bar::hoge;
my $hoge = "はれときどきぶた" . __PACKAGE__;
sub sample(){	←☆同じパッケージ名の同じ関数名が上記にある。
	say "Subパッケージhoge";
}

say $hoge;	# はれときどきぶたSubboo::bar::hoge

package main;	←☆ここ以降メインパッケージだと思っているが、違うのか？
Subboo::bar::hoge::sample();	←☆同じパッケージ名の同じ関数名の1つを呼ぶ。
								# Subパッケージhoge	←☆後ろにある関数が呼ばれる。

Subboo::sample();	# Subboo単体パッケージ

Subboo::bar::hoge::sample();	# Subパッケージhoge

say $hoge;	# はれときどきぶたSubboo::bar::hoge	←☆メインパッケージの変数を利用したつもりだったが(myもourも駄目)？
say $main::hoge;	# 空文字列(undef)	←☆変数宣言がmyの場合空文字なのはなぜ？
say $main::hoge;	# 本日は晴天なり。main	←☆変数宣言をmyからourにした結果。

Subboo::bar::barboo::sample();	# Subboo入れ子パッケージbarboo

sample();	←☆先頭のメインパッケージにある関数を呼ぶ。
			#	出力結果：mainパッケージ
```
上記の後半にメインパッケージを宣言し、冒頭のメインパッケージで変数宣言したが、それが後半で利用できなくなっている。  
要は、レキシカル変数と言うのはパッケージに属していないという説明に合致する。  
なるほど・・・こういう意味だったのか・・・なかなか文字だけの説明では理解できない部分があり、やってみるだけの価値があると思わせる結果が出てきた。  

勝手に、パッケージの重ね掛けと命名したが、よくよく見れば入れ子かな・・・しかしな・・・。  
とりあえず、階層を深くし、途中のパッケージ名を変えることで、機能ごとに分ける価値が生まれる・・・と思う。  

外部パッケージ内の[レキシカル変数](#subVariable1)を利用できない説明をしている。  


#### パッケージ内でのバージョン指定
パッケージ内での利用Perlバージョンを指定する場合、バージョン変数に設定する。  
`$VERSION = 1.00;`  
当たり前だが、**my**を付けてはならない。  
また、付ける必要がある場合は、完全修飾のバージョン指定が必要になる。  

```perl
package Subboo::bar::hoge;
use strict;
$Subboo::bar::hoge::VERSION = 1.00;
```


#### パッケージ変数
利用不可。  
バージョンの問題から変数宣言時に`my`を付ける必要がある。  
これを付けた場合、[レキシカル変数](#subVariable2)になってしまう。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseAutoload"></a>
<details><summary>応用知識-自動ロード</summary>

基本的に、関数呼び出し時に、その関数がない場合エラーになる。  
それを回避するために、スタブ(?)とした関数を呼び出せるようになっている。  
それをキャッチオールサブルーチンと言い、それをAUTOLOADとも言う。  
※自動ロード時に発生する関数名が`$AUTOLOAD`に格納されるのだが、**v5.10**以下に限定されている(回避方法不明)。  
```perl
use v5.24;

Sub::hoge::boo::sample();
	# 出力結果：Sub入れ子パッケージsample関数

	# 以下、キャッチオールサブルーチン未定義での呼び出し結果。
	#Sub::hoge::boo::testFunc();
	# 出力結果：Undefined subroutine &Sub::hoge::boo::testFunc called at 自動ロード(Autoload).pl line 7.

	# 以下、キャッチオールサブルーチン定義実施後の呼び出し結果。
Sub::hoge::boo::testFunc();
	# 出力結果：未定義関数(Sub::hoge::boo::testFunc)呼び出し。

	# 以下、キャッチオールサブルーチン定義実施後の呼び出し結果(v5.11以降)。
	#Sub::hoge::boo::testFunc();
	# 出力結果：Global symbol "$AUTOLOAD" requires explicit package name (did you forget to declare "my $AUTOLOAD"?) at 自動ロード(Autoload).pl line 28.

	# 以下、キャッチオールサブルーチン定義実施後の呼び出し結果(v5.11以降)。
	#		my $AUTOLOAD;
	#Sub::hoge::boo::testFunc();
	# 出力結果：未定義関数()呼び出し。

use v5.10;	# ここ以降、このバージョンで動く。

package Sub::hoge::boo;
sub AUTOLOAD{
	#	my $AUTOLOAD;
	say "未定義関数($AUTOLOAD)呼び出し。";
}

sub sample(){
	say "Sub入れ子パッケージsample関数";
}
```

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseClosure"></a>
<details><summary>応用知識-クロージャ</summary>

今まで、[リファレンス](#practicalusePointer)での[無名関数](#practicalusePointerAnonymousfuncreference)だと思っていたが、違うようだ。  
Perlの**クロージャ**とは、**関数外で宣言された変数を関数内で呼び出すこと**を指す。  

以下、基本的なクロージャプログラム。
```perl
use v5.24;

{	←☆このブロック外から`$hoge`変数を使えない(唯一使う方法は、sample関数経由をすること)。
	my $hoge = "borhogebar";	←☆関数外で宣言された変数を関数内で使っていることに意味がある。
	sub sample(){	←☆この関数名がクロージャとして宣言されたことになる。
		say "$hoge";
	}
	&sample();
	#	出力結果：borhogebar
}
    #say "$hoge";
    #	出力結果：Global symbol "$hoge" requires explicit package name (did you forget to declare "my $hoge"?) at クロージャの基本.pl line 13.
    #			Execution of クロージャの基本.pl aborted due to compilation errors.

&sample();
	#	出力結果：borhogebar
```

要は、関数外での変数利用は、関数内からのみにすることがクロージャの役割と言うこと。  
それをするためには、ブロックで囲む必要があると言うこと。  

以下、変数の生存期間が呼び出され後も生きていることの確認。
```perl
use v5.24;

sub closure
{
	my $hoge = "borhogebar" . $_[0];
	sub sample(){
		say "$hoge";
	}
	&sample();
}
&sample();
	# 出力結果：空文字列(undef)

&closure();
	# 出力結果：borhogebar

&closure("引数");
	# 出力結果：borhogebar	←☆上記1回目の呼び出しにて、変数が作られているため、今回の呼び出しでは、前回作成した変数を使い回している。
```
クロージャで気をつける箇所が、この変数の生存期間(スコープ)部分になる。  

以下、何とか変数の生存期間を無視できるようになった(当たり前だが、クロージャの使い方として間違っているだろう)。
```perl
use v5.24;

sub closure
{
	my $hoge = "borhogebar" . $_[0];
	my $func = sub {
		return "$hoge";
	};
	say $func->();
}
&closure();
	# 出力結果：borhogebar

&closure("引数");
	# 出力結果：borhogebar引数

&closure("2回目の呼び出し");
	# 出力結果：borhogebar2回目の呼び出し
```

クロージャの利点は、変数の使い回しのはずなので、このプログラムは根本的に間違っているはず。  

以下、クロージャと無名関数の正しい使い方のはず(特に後半部分)。
```perl
use v5.24;

sub closure
{
	my $hoge = 20211211 + $_[0];
	sub {
		$hoge += $_[0];	# 変数への加算
	};
}
my $func = &closure(1);	# 20211212を基準になる。
say &closure();
	# 出力結果：CODE(0x7fbc1a002ba0)

say &closure->();	# 20211212
	# 出力結果：20211211

say &closure->(0);	# 20211212+0
	# 出力結果：20211211

say &closure->(100);	# 20211212+100
	# 出力結果：20211311

say &closure->(1);	# 20211212+1
	# 出力結果：20211212

say "上記は、全て単発呼び出しになっている。以下は、変数を使い回している(変数への加算が行われている)。";

say $func->(111);	# 20211212+111
	# 出力結果：20211323

say $func->(5);	# 20211212+111+5
	# 出力結果：20211328
```

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseTypeglob"></a>
<details><summary>応用知識-型グロブ</summary>

※通常の[グロブ](#practicaluseDirectorymanipulationDirectoryglob)は、ディレクトリ操作(#practicaluseDirectorymanipulationDirectorycurrent)で説明している。  


数時間調べたが、結局[型グロブ](https://perldoc.jp/docs/perl/5.8.8/perldata.pod)が何か分からなかった。  
書籍の中で、`FILE`と言う文言に対して、`$FILE`・`@FILE`・`%FILE`・`&FILE`の説明をしているが、**FILE**に限定されていると言うことか？  
もしくは、FILEが固有変数で、好きに割り当てることにより、柔軟なプログラムになると言うことか？  
普通のファイルを指す変数だと思ったが、違う？  
その場合、普通のファイルを使う場合とかぶる？  
違うようだ。  
`*`記号を使うことを説明しているようで、あとに続く名前は何でも良いようだ。  

変数の宣言をする場合、**my**を付けてはならない。  
付けるのは、**our**だ。  


```perl
use v5.24;

our $boo = "本日は晴天なり。";
our @boo = ("本日は", "晴天なり。");
our %boo = (
				1=>"boo",
				2=>"bar",
				3=>"hoge",
			);
sub boo() {
		say "boo関数";
		my $bar = "晴天なり。";
		my @bar = (20211211, 20211212, );
		my %bar = (
						$bar[0]=>$bar . "本日は",
						$bar[1]=>$bar . "bar",
						);
		return 0;
	};

my $hoge = \*boo;	# 型グロブのリファレンス作成。

say $boo;	# 本日は晴天なり。
say *boo;	# *main::boo
say \*boo;	# GLOB(0x7f83e581c188)
say $hoge;	# GLOB(0x7f83e581c188)

say "-" x 30;

say ${*hoge};	# 空文字列(undef)
say ${*$hoge};	# 本日は晴天なり。

say "-" x 30;

say &{*$hoge}();	# boo関数
say "@{*$hoge}";	# 本日は 晴天なり。
say ${*$hoge}[0];	# 本日は
say ${*$hoge}[1];	# 晴天なり。
say %{*$hoge};		# 2bar3hoge1boo
say "%{*$hoge}{1}";	# %{*GLOB(0x7fa06a003388)}{1}
say %{*$hoge}{1};	# 1boo
say %{*$hoge}{2};	# 2bar
say %{*$hoge}{3};	# 3hoge
```
しどろもどろで作ったプログラムのため、あっているのか分からないが、とりあえず紐付けはできた・・・ようだ。  


#### 型グロブ内のリファレンス利用
理解できないため、先送り。  


#### シンボルリファレンス
理解できないため、先送り。  
そもそも通常の環境ですら使われない技術とのこと。  
オブジェクト指向プログラミングでも疲れないが、今回は無理矢理使うため、勉強項目として設けられているようだ・・・何ともかんとも・・・。  

※バグの温床になる技術になるため、使わないようにすること。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusecpan"></a>
<details><summary>応用知識-CPAN(モジュール利用)</summary>

[CPAN](https://www.cpan.org)から欲しいモジュールを探す。  
[meta-CPAN](https://metacpan.org)というのもある。  
また、サンプルスクリプトなどもあるようだ。  


#### CPANからモジュールのインストール方法。
CPAN.pmモジュール利用が一般的らしい。  

<details><summary>起動方法と終了方法</summary>

以下、起動方法及び終了。
```terminal
$ perl -MCPAN -e shell	←☆起動方法。
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.28)
Enter 'h' for help.

cpan[1]> quit	←☆終了方法その1。
Terminal does not support GetHistory.
Lockfile removed.
$ perl -MCPAN -e shell
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.28)
Enter 'h' for help.

cpan[1]> exit	←☆終了方法その2。
Terminal does not support GetHistory.
Lockfile removed.
$ perl -MCPAN -e shell
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.28)
Enter 'h' for help.

cpan[1]> q	←☆終了方法その3。
Terminal does not support GetHistory.
Lockfile removed.
$
```
1文字でも終了できるのかと思い、`d`を入力したとき、何かをインストールしてしまった。  
そして、初起動時のメッセージが消えてしまったよ。  

</details>

以下、モジュールインストール。
```terminal
$ perl -MCPAN -e shell
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.28)
Enter 'h' for help.

cpan[1]> install Text::Balanced	←☆インストール実施。
Reading '/Users/asakunotomohiro/.cpan/Metadata'
  Database was generated on Mon, 13 Dec 2021 07:17:03 GMT
Text::Balanced is up to date (2.04).

cpan[2]> q
Terminal does not support GetHistory.
Lockfile removed.
$
```
~~簡単に終わったが、インストールしたことをどのように検証すればいいのだろう。~~  
インストール失敗。  
これを`use`する？  
手作業でのインストールは大変とのこと。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseObjectorientation"></a>
<details><summary>応用知識-オブジェクト指向</summary>

<details><summary>参考文献</summary>

* 1冊目  
  書籍名：オブジェクト指向Perlマスターコース―オブジェクト指向の概念とPerlによる実装方法  
概要
> Perlによるオブジェクト指向プログラミングの実践技法を紹介します。  
> 継承、ポリモーフィズム、カプセル化などのオブジェクト指向の概念を分かりやすく解説し、それら概念をPerlで実装する具体的な方法をサンプルコードを示しながら詳説します。  
> 保守性と再利用性に富んだPerlプログラムを構築するためのテクニックが凝縮された一冊といえるでしょう。  

20年以上前の本ではあるが、最近出版されたオブジェクト指向を対象とした、かつ、Perl言語の2つを組み合わせはない。  
Java言語当たりを対象としたオブジェクト指向本が主流になっている。  
残念ではあるが、そもそもがオブジェクト指向向けの言語ではないのだから当たり前と言えば当たり前ではある。  

* 目次  
  1. 章 オブジェクト指向入門
  1. 章 Perl入門
  1. 章 オブジェクト指向Perl入門
  1. 章 配列とスカラのbless
  1. 章 その他のデータ型のbless
  1. 章 継承
  1. 章 ポリモーフィズム
  1. 章 クラス生成の自動化
  1. 章 統合
  1. 章 演算子のオーバーロード
  1. 章 カプセル化
  1. 章 総称
  1. 章 多重ディスパッチ
  1. 章 永続オブジェクト
  1. 付録
  * 付録A クイックリファレンス
  * 付録B 他の言語との比較
  * 付録C 参考文献
  * 付録D 用語集

</details>


### [オブジェクト指向](https://perldoc.jp/docs/perl/5.10.0/perltoot.pod)
オブジェクト指向とは何かという初心者として始める。  
C言語出身なもので・・・。  

Perlとオブジェクト指向との関係は、後付けのものであり、生来ではない。  
そのため、中途半端になっているそうだ。  
例えば、型保証と適切なデータカプセル化を強制しておらず、継承も完全なサポートになっていないそうだ。  
そして、オブジェクト経由でのメソッド呼び出しは、通常のPerlサブルーチン呼び出しよりも著しく遅いそうだ。  
もっとも、今から20年以上前のことなので、今はどうなっているのか分からない。  

非オブジェクト指向プログラムに比べて20〜50%の速度低下があるとは言え、20年以上前の出来事であるため、最近発売された[MacBook Pro-Apple M1 Maxチップ](https://www.apple.com/jp/mac/)を使いさえすれば、瞬く間にコンパイルが終わるだろう。  


<a name="objectorientedPerl4894713004one"></a>
#### 第1章 オブジェクト指向入門
* 概要
オブジェクト指向の基本事項(オブジェクト・クラス・属性・メソッド・継承・ポリモーフィズム・集約・インタフェイス・総称性・永続性)について復習する。  

* オブジェクト指向理論5種類。  
  この5種類を把握することで、オブジェクト指向の大半を理解したと言い切れる(残りの少しを会得しづらいのだろう)。  
  * **[オブジェクトとは](#objectorientedPerl4894713004oneObject)**  
    データの特定・アクセス・修正・保護を行う手段の提供。  
  * **[クラスとは](#objectorientedPerl4894713004oneClass)**  
    特定オブジェクトからのアクセス可能なデータ種類及びアクセス方法を記述したものの提供。  
  * **[メソッドとは](#objectorientedPerl4894713004oneMethod)**  
    オブジェクトのデータに対するアクセス・修正・処理を行うための手段の提供。  
  * **[継承とは](#objectorientedPerl4894713004oneInheritance)**  
    オブジェクトの既存クラスにデータもしくはメソッドを追加する手段の提供。  
  * **[ポリモーフィズム(多態性)とは](#objectorientedPerl4894713004oneDiversity)**  
    個々のオブジェクトに属するクラスに応じて、同じメッセージに対して異なった応答を行うことが可能な手段の提供。  
    プログラミング言語によっては、かなりしんどい定義方法になる。  

余談：
執筆時点でオブジェクト指向プログラミングは30年の歴史があったようだ。  
そのため、現在では、半世紀ほどの歴史がある概念だった。  
私が学生時代からあるのだから当然と言えば当然か。  
半世紀ほど前にオブジェクト指向プログラミングに触れた程度の人は忘れていることを考慮し、1章目で概念から説明を始めたようだ。  

懺悔：
これらの説明だけでも数十ページある。  
要は、挫折した。  
todo: 後日読み直す。  


<a name="objectorientedPerl4894713004oneObject"></a>
##### オブジェクトとは


別名：
クラスインスタンス・インスタンス変数  


<a name="objectorientedPerl4894713004oneClass"></a>
##### クラスとは


別名：
ユーザ定義型・オブジェクトテンプレート・メタオブジェクト・パッケージ・モジュール  


<a name="objectorientedPerl4894713004oneMethod"></a>
##### メソッドとは


別名：？  


<a name="objectorientedPerl4894713004oneInheritance"></a>
##### 継承とは


別名：
サブクラス化・クラスの特殊化・導出  


<a name="objectorientedPerl4894713004oneDiversity"></a>
##### ポリモーフィズム(多態性)とは


別名：？  


<a name="objectorientedPerl4894713004two"></a>
#### 第2章 Perl入門
Perlにおけるオブジェクト指向は、標準的な言語機能(ハッシュ・パッケージ・サブルーチン・リファレンス)を用いることで実現するらしく、他のプログラミング言語では考えられないほど少ない機能で実現する必要がある。  
この他に、結合要素というのを使うそうだ。  

* Perlの中核要素  
  * [スカラ(変数)](#variable変数)  
    厳密には、変数とスカラは異なる。  
  * [配列](#arrangement配列)  
  * [ハッシュ](#practicaluseHash)  
  * [関数(サブルーチン)](#function関数)  
  * [リファレンス・リファレント](#practicalusePointer)  
  * [パッケージ](#practicalusePackages)  

* Perlの非中核要素  
  * [モジュール](#practicaluseFunctionLibuse)  
  * [自動ロード](#practicaluseAutoload)  
  * [クロージャ](#practicaluseClosure)  
  * [型グロブ](#practicaluseTypeglob)  

* [CPAN](#practicalusecpan)  
  * 利用方法  
  * CPAN内の検索方法  


<a name="objectorientedPerl4894713004three"></a>
#### 第3章 オブジェクト指向Perl入門


<a name="objectorientedPerl4894713004four"></a>
#### 第4章 配列とスカラのbless


<a name="objectorientedPerl4894713004five"></a>
#### 第5章 その他のデータ型のbless


<a name="objectorientedPerl4894713004six"></a>
#### 第6章 継承


<a name="objectorientedPerl4894713004seven"></a>
#### 第7章 ポリモーフィズム


<a name="objectorientedPerl4894713004eight"></a>
#### 第8章 クラス生成の自動化


<a name="objectorientedPerl4894713004nine"></a>
#### 第9章 統合


<a name="objectorientedPerl4894713004ten"></a>
#### 第10章 演算子のオーバーロード


<a name="objectorientedPerl4894713004eleven"></a>
#### 第11章 カプセル化


<a name="objectorientedPerl4894713004twelve"></a>
#### 第12章 総称


<a name="objectorientedPerl4894713004thirteen"></a>
#### 第13章 多重ディスパッチ


<a name="objectorientedPerl4894713004fourteen"></a>
#### 第14章 永続オブジェクト


<a name="objectorientedPerl4894713004appendixa"></a>
#### 付録A クイックリファレンス


<a name="objectorientedPerl4894713004appendixb"></a>
#### 付録B 他の言語との比較


<a name="objectorientedPerl4894713004appendixc"></a>
#### 付録C 参考文献


<a name="objectorientedPerl4894713004appendixd"></a>
#### 付録D 用語集


[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>


<a name="practicaluseSmartmatch"></a>
<details><summary>応用知識-スマートマッチ演算子</summary>

この技術(`~~`)を使うことで、[given-when](#practicaluseGivenwhen)と組み合わせ、Switch構文を構築可能になる。  
今回参考にする書籍は、[初めてのPerl-第6版](https://www.oreilly.co.jp/books/9784873115672/)の**2012/07/24初版第1版発行**になる。  
ダムマッチの説明はしない。  


### 利用バージョンの歴史。
Perl5.10.0で今回のスマートマッチ演算子が導入された。  
そして、このときは問題点があり、Perl5.10.1で解消した。  
そのため、Perl5.10.0を使わず、Perl5.10.1以降を使うために、正確なバージョン指定が必要になる。  
記入例）
`use 5.010001;	# 最低5.10.1必須。`  

詳しくは、[Perlの文法(perlsyn)](https://perldoc.jp/docs/perl/5.8.8/perlsyn.pod)を参照すること。  


#### 初期v5.10.0
可変(commutative)扱いとのこと。  
オペランドの順序は関係ないということ。  
※今回、このバージョンの検証はしない。  


#### 初期v5.10.1
非可変になった。  
そのため、オペランドの順序が意味を持つようになった。  


<a name="practicaluseSmartmatchoperand"></a>
##### スマートマッチ演算子とオペランドの組み合わせ。
オペランドの順序が重要になる。  

以下、まとめた表。  
|プログラム例|正規表現型|
|------------|----------|
|`%bar ~~ %boo`|ハッシュのキーが全て等しい。|
|`%bar ~~ @bar`または`@boo ~~ %boo`|最低でもハッシュのキーの1つが配列に含まれている。|
|`%bar ~~ /$bar/`または`/$boo/ ~~ %boo`|最低でもキーの1つが正規表現に一致する。|
|`$bar ~~ %hoge`|`$hoge{$bar}`が存在する。|
|`@bar ~~ @boo`|配列の内容が等しい。|
|`@bar ~~ /$boo/`|最低でも@barの1つの要素が正規表現に一致する。|
|`$bar ~~ undef`|`$bar`が未定義である。|
|`$bar ~~ /$boo/`|正規表現。|
|`20211221 ~~ '2021.1221'`|**数値風文字列**に、数値として等しい。|
|`'bar' ~~ 'bar'`|文字列として等しい。|
|`20211221 ~~ 12212021`|数値として等しい。|

* 組み合わせ例  
  * [大まかなプログラム例](#practicaluseSmartmatchProgram)  
  * [変数の扱い。](#practicaluseSmartmatchVariable)  
  * [配列の扱い。](#practicaluseSmartmatchArray)  
  * [ハッシュの扱い。](#practicaluseSmartmatchHash)  
  * [無名関数リファレンス(無名サブルーチン)の扱い。](#practicaluseSmartmatchfunction)  


<a name="practicaluseSmartmatchProgram"></a>
### 実際のプログラム。
どのような挙動が正解か不明。  

以下、正しい解釈だと思う(コメント含め)。
```perl
use v5.10.1;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

sub smartMatch {
	my $val = shift;
	my @array = ('本日は(晴天)なり。', 42, 'abc', );
	my %hash  = (20211220=>'本日は晴天なり。', hoge=>20211221, );

	# 以下、%hashに$valが含まれていれば発見したことになる(正規表現を使わなくて良いのか？)。
	if(     $val   ~~ %hash   ){ say "ハッシュキー発見($val)。" }
	# 以下、$valに'a'が含まれていれば発見したことになる。
	elsif ( 'a'    ~~ $val    ){ say "a発見($val)。" }
	# 以下、@arrayに$valが含まれていれば発見したことになる(正規表現を使わなくて良いのか？何より、順序はこれでいいのか？)。
	elsif ( $val   ~~ @array  ){ say "配列値発見($val)。" }
	# 以下、どれにも当てはまらなければその他のメッセージが出力される。
	else { say "previous case not true" }
}
&smartMatch(1);						# previous case not true
&smartMatch(20211220);				# ハッシュキー発見(20211220)。
&smartMatch('本日は(晴天)なり。');	# 配列値発見(本日は(晴天)なり。)。
&smartMatch('a');					# a発見(a)。
```

以下、スマートマッチ演算子を使わず、ハッシュのキーを完全一致で探す方法例）
```perl
use v5.10.1;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

sub smartMatch {
	my $val = shift;
	my @array = ('本日は(晴天)なり。', 42, 'abc', );
	my %hash  = (20211220=>'本日は晴天なり。', hoge=>20211221, );

	# 以下、%hashに指定のキー($val)がある場合、メッセージを出す。
	if ( exists $hash{$val} ) {
		# キーの完全一致が大前提
		say $hash{$val} . "発見。";
	}
}
&smartMatch(1);						# 空文字列
&smartMatch(20211220);				# 本日は晴天なり。発見。
&smartMatch('本日は晴天なり。');	# 空文字列
&smartMatch('a');					# 空文字列
```

以下、スマートマッチ演算子を使わず、ハッシュのキーを正規表現で探す方法-例）
```perl
use v5.10.1;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

sub smartMatch {
	my $val = shift;
	my @array = ('本日は(晴天)なり。', 42, 'abc', );
	my %hash  = (20211220=>'本日は晴天なり。', hoge=>20211221, );

	# 以下は、キーの一部でも一致していた場合、キーと同じと判断する(乱暴)。
	my $matched = 0;
	foreach my $key ( keys %hash ) {
		# key値が$valの正規表現パターンに一致する場合、マッチ変数にkey値を代入後、for文を抜ける。
		do { $matched = $key; last } if $key =~ /$val/;
	}
	if ( $matched ) {
		# 上記検索に掛かった場合、以下のメッセージを出力する。
		say "$valはハッシュのキーと一致した($hash{$matched})。";
	}
}
&smartMatch(1);	# 1はハッシュのキーと一致した(本日は晴天なり。)。	←☆引き数値が含まれているかどうかなのでこうなる(想定通り)。
&smartMatch(20211220);				# 20211220はハッシュのキーと一致した(本日は晴天なり。)。
&smartMatch('本日は晴天なり。');	# 空文字列
&smartMatch('a');					# 空文字列
&smartMatch('hoge');				# hogeはハッシュのキーと一致した(20211221)。
&smartMatch(20211221);				# 空文字列
```
この時点で混乱している。


<a name="practicaluseSmartmatchVariable"></a>
#### 変数の扱い。
変数へのスマートマッチ演算子の検証。  

* 検証内容。  
  * [スマートマッチ演算子のみ。](#practicaluseSmartmatchVariablesmart)  
  * [スマートマッチ演算子及び正規表現検索を組み合わせ。](#practicaluseSmartmatchVariablesmartregular)  
  * [正規表現検索のみ(スマートマッチ演算子なし)。](#practicaluseSmartmatchVariableregularexpression)  

<a name="practicaluseSmartmatchVariablesmart"></a>
以下、スマートマッチ演算子のみを用いた比較(比較という言葉が適切なのか？)。
```perl
use v5.10.1;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

package mainSmartMatch::main;
sub smartmatch {
	my $val = shift;
	my $matchChar = "本日は晴天なり。";

	if( $matchChar ~~ $val ) {
		say "$matchCharに$valが含まれている。";
	}
}
say "以下、実行。";
&smartmatch(1);						# 出力なし。
&smartmatch('本');					# 出力なし。
&smartmatch('本日は晴天なり。');	# 本日は晴天なり。に本日は晴天なり。が含まれている。
&smartmatch('本日は 晴天なり。');	# 出力なし。
&smartmatch('なり');				# 出力なし。
```
完全一致するものだけが検索にかかった。  


<a name="practicaluseSmartmatchVariablesmartregular"></a>
以下、スマートマッチ演算子及び正規表現検索を組み合わせた比較。
```perl
package mainSmartMatch::regex;
sub smartmatch {
	my $val = shift;
	my $matchChar = "本日は晴天なり。";

	if( $matchChar ~~ /$val/ ) {
		say "$matchCharに$valが含まれている。";
	}
}
say "以下、実行。";
&smartmatch(1);						# 出力なし。
&smartmatch('本');					# 本日は晴天なり。に本が含まれている。
&smartmatch('本日は晴天なり。');	# 本日は晴天なり。に本日は晴天なり。が含まれている。
&smartmatch('本日は 晴天なり。');	# 出力なし。
&smartmatch('なり');				# 本日は晴天なり。になりが含まれている。
```
1文字でも含まれていることで、検索に掛かるようになった。  


<a name="practicaluseSmartmatchVariableregularexpression"></a>
以下、スマートマッチ演算子を使わず、正規表現検索のみで比較した。
```perl
package subPackage::Function;
sub smartmatch {
	my $val = shift;
	my $variable = "本日は晴天なり。";

	if( $variable =~ /$val/ ) {
		say "$variableに$valが含まれている。";
	}
}
say "以下、実行。";
&smartmatch(1);						# 出力なし。
&smartmatch('本');					# 本日は晴天なり。に本が含まれている。
&smartmatch('本日は晴天なり。');	# 本日は晴天なり。に本日は晴天なり。が含まれている。
&smartmatch('本日は 晴天なり。');	# 出力なし。
&smartmatch('なり。');				# 本日は晴天なり。になり。が含まれている。
```
スマートマッチ演算子との組み合わせ結果と同じになった。  
変数に対してはこんなものなのだろう。  
リファレンスを絡ませたらどうなるのだろう・・・。  


<a name="practicaluseSmartmatchArray"></a>
#### 配列の扱い。
配列へのスマートマッチ演算子の検証。  

* 検証内容。  
  * [スマートマッチ演算子のみ。](#practicaluseSmartmatchArraysmart)  
  * [正規表現検索のみ。](#practicaluseSmartmatchArrayregularexpression)  
  * [スマートマッチ演算子と正規表現検索の組み合わせ。](#practicaluseSmartmatchArraysmartregular)  
  * [比較演算子のみを用いている。](#practicaluseSmartmatchArraycomparisonoperator)  

<a name="practicaluseSmartmatchArraysmart"></a>
以下、スマートマッチ演算子のみのプログラム例）
```perl
use v5.10.1;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

sub smartMatch {
	my $val = shift;
	my @matchChar = ("本日は晴天なり。", "就職活動", "収入欲す", "hoge", );

	# 左の値が右に含まれているかを調べる。
	if( $val ~~ @matchChar ) {
	#if( @matchChar ~~ $val ) {	←☆これは何も検索に掛からず。
		say "\"@matchChar\"に\"$val\"が含まれている。";
	}
}
&smartMatch(1);						# 出力なし。
&smartMatch('入');					# 出力なし。
&smartMatch('本日は晴天なり。');	# "本日は晴天なり。 就職活動 収入欲す hoge"に"本日は晴天なり。"が含まれている。
&smartMatch('就職活動 収入欲す');	# 出力なし。
```
柔軟性はないようにみえるが、配列から要素を取り出す必要が無いのは便利だと思う。  
※柔軟性ありの認識は、このプログラムに正規表現検索をあわせたものを指す。  

<a name="practicaluseSmartmatchArrayregularexpression"></a>
以下、正規表現検索のみのプログラム例）
```perl
sub smartMatch {
	my $val = shift;
	my @matchChar = ("本日は晴天なり。", "就職活動", "収入欲す", "hoge", );

	foreach my $hoge (@matchChar) {
		# 今回の場合は、右のパターンに一致するかどうかを見ている。
		if( $hoge =~ /$val/ ) {
			say "\"@matchChar\"に\"$val\"が含まれている。";
		}
	}
}
&smartMatch(1);						# 出力なし。
&smartMatch('入');					# "本日は晴天なり。 就職活動 収入欲す hoge"に"入"が含まれている。
&smartMatch('本日は晴天なり。');	# "本日は晴天なり。 就職活動 収入欲す hoge"に"本日は晴天なり。"が含まれている。
&smartMatch('就職活動 収入欲す');	# 出力なし。
```
当たり前だが、配列要素を検索するため、配列から1つづつ取り出す必要がある。  
その検索結果は、直後プログラムのスマートマッチ演算子と正規表現検索の組み合わせプログラム例と同等。  

<a name="practicaluseSmartmatchArraysmartregular"></a>
以下、スマートマッチ演算子と正規表現検索の組み合わせプログラム例）
```perl
sub smartMatch {
	my $val = shift;
	my @matchChar = ("本日は晴天なり。", "就職活動", "収入欲す", "hoge", );

	# 以下、どちらの処理でも同じ結果が得られる。
	#if( /$val/ ~~ @matchChar ) {
	if( @matchChar ~~ /$val/ ) {
		say "\"@matchChar\"に\"$val\"が含まれている。";
	}
}
&smartMatch(1);						# 出力なし。
&smartMatch('入');					# "本日は晴天なり。 就職活動 収入欲す hoge"に"入"が含まれている。
&smartMatch('本日は晴天なり。');	# "本日は晴天なり。 就職活動 収入欲す hoge"に"本日は晴天なり。"が含まれている。
&smartMatch('就職活動 収入欲す');	# 出力なし。
```
**入**の1文字だけでも一致したことで検索成功の判断をする。  
これこそがスマートマッチ演算子の最短プログラムの尤もたる例だろう。  


<a name="practicaluseSmartmatchArraycomparisonoperator"></a>
以下は、[比較演算子](#Conditional条件分岐)のみを用いているプログラム例）
```perl
sub smartMatch {
	my $val = shift;
	my @matchChar = ("本日は晴天なり。", "就職活動", "収入欲す", "hoge", );

	foreach my $hoge (@matchChar) {
		# 今回の場合は、右のパターンに一致するかどうかを見ている。
		if( "$hoge" eq "$val" ) {
			say "\"@matchChar\"に\"$val\"が含まれている。";
		}
	}
}
&smartMatch(1);						# 出力なし。
&smartMatch('入');					# 出力なし。
&smartMatch('本日は晴天なり。');	# "本日は晴天なり。 就職活動 収入欲す hoge"に"本日は晴天なり。"が含まれている。
&smartMatch('就職活動 収入欲す');	# 出力なし。
```
これはこれで実用性があるだろう・・・要は、スマートマッチ演算子のみのプログラムで十分だと言うこと。  


<a name="practicaluseSmartmatchHash"></a>
#### ハッシュの扱い。
ハッシュへのスマートマッチ演算子の検証。  

* 組み合わせ。  
  * [スマートマッチ演算子のみ。](#practicaluseSmartmatchHashsmart)  
  * [スマートマッチ演算子と正規表現検索の組み合わせ。](#practicaluseSmartmatchHashsmartregular)  
  * [正規表現検索のみ。](#practicaluseSmartmatchHashsmartregularexpression)  
  * [ハッシュのキーと完全一致のみ。](#practicaluseSmartmatchHashKeycomparisonoperator)  
  * [ハッシュの値と完全一致のみ(直接値を取り出して比較)(スマートマッチ演算子は使えない)。](#practicaluseSmartmatchHashvaluecomparisonoperator)  
  * [ハッシュの値と完全一致のみ(キー取り出し後に値と比較)(スマートマッチ演算子は使えない)。](#practicaluseSmartmatchHashkeyandvaluecomparison)  
  * [配列要素のひとつがハッシュのキーのひとつに一致する。](#practicaluseSmartmatchHasharraymatch)  

<a name="practicaluseSmartmatchHashsmart"></a>
以下、スマートマッチ演算子のみのプログラム例）
```perl
use v5.10.1;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

my @arrayChar = ("本日は晴天なり。", "クリスマス", "ジングルベル", "シングルベル", );
my %matchChar = ("本日は晴天なり。"=>20211221, 4774135046=>"オブジェクト指向", singlebell=>"ジングルベル", );

package mainSmartMatch::main;
say "以下、" . __PACKAGE__;
sub smartMatch {
	my $val = shift;

	if( $val ~~ %matchChar ) {
		say "\"%matchChar\"に\"$val\"が含まれている。";
	}
}
say "以下、実行。";
&smartMatch(1);						# 出力なし。
&smartMatch('晴');					# 出力なし。
&smartMatch('本日は晴天なり。');	# "%matchChar"に"本日は晴天なり。"が含まれている。
&smartMatch('本日は 晴天なり。');	# 出力なし。
&smartMatch('ジングルベル');		# 出力なし。
&smartMatch(20211221);				# 出力なし。
```
普通の結果が出てきたように感じるが、ハッシュからキーを取り出す作業が発生しない分、使い勝手はよさげかな。  

<a name="practicaluseSmartmatchHashsmartregular"></a>
以下、スマートマッチ演算子と正規表現検索の組み合わせプログラム例）
```perl
package subPackage::regex;
say "以下、" . __PACKAGE__;
sub smartMatch {
	my $val = shift;

	if( %matchChar ~~ /$val/ ) {
		say "\"%matchChar\"に\"$val\"が含まれている。";
	}
}
say "以下、実行。";
&smartMatch(1);						# "%matchChar"に"1"が含まれている。
&smartMatch('晴');					# "%matchChar"に"晴"が含まれている。
&smartMatch('本日は晴天なり。');	# "%matchChar"に"本日は晴天なり。"が含まれている。
&smartMatch('本日は 晴天なり。');	# 出力なし。
&smartMatch('ジングルベル');		# 出力なし。
&smartMatch(20211221);				# 出力なし。
```
股が緩い感じ・・・信用できない結果が出てきたが、これも用途に応じて使い分ける必要があるのだろう。  

<a name="practicaluseSmartmatchHashsmartregularexpression"></a>
以下、正規表現検索のみのプログラム例）
```perl
package subPackage::Function::regex;
say "以下、" . __PACKAGE__;
sub smartMatch {
	my $val = shift;

	foreach my $singlebell (keys %matchChar) {
		# 今回の場合は、右のパターンに一致するかどうかを見ている(本来の挙動通り)。
		if( $singlebell =~ /$val/ ) {
			say "\"%matchChar($singlebell)\"に\"$val\"が含まれている。";
		}
	}
}
say "以下、実行。";
&smartMatch(1);						# "%matchChar(4774135046)"に"1"が含まれている。
&smartMatch('晴');					# "%matchChar(本日は晴天なり。)"に"晴"が含まれている。
&smartMatch('本日は晴天なり。');	# "%matchChar(本日は晴天なり。)"に"本日は晴天なり。"が含まれている。
&smartMatch('本日は 晴天なり。');	# 出力なし。
&smartMatch('ジングルベル');		# 出力なし。
&smartMatch(20211221);				# 出力なし。
```
スマートマッチ演算子と正規表現検索の組み合わせ結果と同じなんだが・・・どういうこと!?  

<a name="practicaluseSmartmatchHashKeycomparisonoperator"></a>
ハッシュのキーのみと完全一致するプログラム例）
```perl
package subPackage::Function::normal;
say "以下、" . __PACKAGE__;
sub smartMatch {
	my $val = shift;

	foreach my $singlebell ( keys %matchChar ) {
		# 今回の場合は、右のパターンに一致するかどうかを見ている(本来の挙動通り)。
		if( "$singlebell" eq "$val" ) {
			say "\"%matchChar($singlebell)\"に\"$val\"が含まれている。";
		}
	}
}
say "以下、実行。";
&smartMatch(1);						# 出力なし。
&smartMatch('晴');					# 出力なし。
&smartMatch('本日は晴天なり。');	# "%matchChar(本日は晴天なり。)"に"本日は晴天なり。"が含まれている。
&smartMatch('本日は 晴天なり。');	# 出力なし。
&smartMatch('ジングルベル');		# 出力なし。
&smartMatch(20211221);				# 出力なし。
```
スマートマッチ演算子のみのプログラムと全く同じ結果になっているように思うため、使う価値はあるかもね。  

<a name="practicaluseSmartmatchHashvaluecomparisonoperator"></a>
以下、ハッシュの値を取り出すのはスマートマッチ演算子ではできないようだ。
```perl
package subPackage::Function::values;
say "以下、" . __PACKAGE__;
sub smartMatch {
	my $val = shift;

	foreach my $singlebell ( values %matchChar ) {
		# 今回の場合は、右のパターンに一致するかどうかを見ている(本来の挙動通り)。
		if( "$singlebell" eq "$val" ) {
			say "\"%matchChar($singlebell)\"に\"$val\"が含まれている。";
		}
	}
}
say "以下、実行。";
&smartMatch(1);						# 出力なし。
&smartMatch('晴');					# 出力なし。
&smartMatch('本日は晴天なり。');	# 出力なし。
&smartMatch('本日は 晴天なり。');	# 出力なし。
&smartMatch('ジングルベル');		# "%matchChar(ジングルベル)"に"ジングルベル"が含まれている。
&smartMatch(20211221);				# "%matchChar(20211221)"に"20211221"が含まれている。
```
まぁ当然かな。  

<a name="practicaluseSmartmatchHashkeyandvaluecomparison"></a>
上記と同じ(キーを取り出し、そのキーを基準に値を取り出して比較している)。
```perl
package subPackage::Function::keys;
say "以下、" . __PACKAGE__;
sub smartMatch {
	my $val = shift;

	foreach my $singlebell ( keys %matchChar ) {
		# 今回の場合は、右のパターンに一致するかどうかを見ている(本来の挙動通り)。
		if( "$matchChar{$singlebell}" eq "$val" ) {
			say "\"%matchChar($singlebell->$matchChar{$singlebell})\"に\"$val\"が含まれている。";
		}
	}
}
say "以下、実行。";
&smartMatch(1);						# 出力なし。
&smartMatch('晴');					# 出力なし。
&smartMatch('本日は晴天なり。');	# 出力なし。
&smartMatch('本日は 晴天なり。');	# 出力なし。
&smartMatch('ジングルベル');		# "%matchChar(singlebell->ジングルベル)"に"ジングルベル"が含まれている。
&smartMatch(20211221);				# "%matchChar(本日は晴天なり。->20211221)"に"20211221"が含まれている。
```
回りくどいことをするだけ無駄なのだが、試しにやってみた。  

<a name="practicaluseSmartmatchHasharraymatch"></a>
以下、配列要素のひとつがハッシュのキーのひとつに一致することの比較プログラム例）
```perl
package subPackage::Function::array;
say "以下、" . __PACKAGE__;
sub smartMatch {
	my $val = shift;

	if(%matchChar ~~ @arrayChar) {
		say "マッチ。"
	}
}
say "以下、実行。";
&smartMatch();	# マッチ。
```
何に使うのか分からないが、とりあえず、このようなことができる。  


<a name="practicaluseSmartmatchfunction"></a>
#### 無名関数リファレンスの扱い。
比較プログラムは作ってみたが、挙動がいまいちつかめず、何のために比較するのか分からなかった。  

<a name="practicaluseSmartmatchfunctionsample"></a>
以下、例）
```perl
use v5.10.1;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

sub smartMatch {
	my $val = shift;
	my $boo = sub {
			say "無名関数リファレンス";
			1;
		};
	my $bar = sub {
			say "無名関数リファレンス";
			0;
		};

	say "無名関数リファレンス呼び出し。";
	$boo->();	# 無名関数リファレンス

	if( $val ~~ $boo ) {
		say "無名関数リファレンスに引数($val)を渡せる。";
	}
}
&smartMatch("boo");	# 無名関数リファレンスに引数(boo)を渡せる。
```
よく分かっていないのだが、if文にスマートマッチ演算子と関数リファレンスを組み合わせた場合、関数呼び出しが発生する。  
そのため、何のために比較をしたのかよく分からない。  
呼び出さずに比較できないだろうか。  

<a name="practicaluseSmartmatchforeach"></a>
#### foreachとwhenの組み合わせ。
[switch-case(given-when)](#practicaluseGivenwhen)で説明すべきか迷うぐらい、扱いに困る組み合わせ。  
**when**部分のみと**foreach**の組み合わせでループ処理が成立する。  

以下、サンプル
```perl
use v5.24;
no warnings 'experimental::smartmatch';	# 警告抑止。

sub hoge {
	my $val = shift;
	my $countO = 0;	# oのみをカウントする変数。
	my $countZ = 0;	# o以外をカウントする変数。
	my @string = split //, $val;
	foreach (@string) {
		when (/[o]/)   { $countO++ }
		when (/[^o]/)  { $countZ++ }
		default        { say "その他の選択結果。" };
	};
	say '$countO：' . "$countO";
	say '$countZ：' . "$countZ";
}

&hoge("boo");
		# $countO：2
		# $countZ：1
```
引数として渡した文字列を1文字づつ数えるプログラム。  
配列の中に入っている文字列を**foreach**で取り出し、**when**で仕分ける。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseGivenwhen"></a>
<details><summary>応用知識-switchステートメント(given-when)</summary>

基本的に、Perlは、C言語の構文を拝借している。  
そのため、goto文なども採用しているのがその理由だ。  
しかし、Switch文だけは採用を見送ったようだが、v5.10で取り込んだだけでなく、改良されたとのこと。  
その後、v5.18で採用が見送られそうな感じになったようだ(現在の最新はv5.24)。  


<a name="practicaluseGivenwhenswitch"></a>
### [switchステートメント](https://perldoc.jp/docs/modules/Switch-2.09/Switch.pod)
[初めてのPerl-第5版](https://www.oreilly.co.jp/books/9784873114279/)の付録Dにて、新機能として**switch**が紹介されているだけで、安定バージョンはない。  
何より、未だに実験扱い。  

以下、`use`で読み込むだけのプログラム。
```perl
use v5.24;
use Switch;

say "switchを使いたい。";
```

以下、出力結果。
```terminal
Can't locate Switch.pm in @INC (you may need to install the Switch module) (@INC contains: 〜 ) at switch.pl line 2.
BEGIN failed--compilation aborted at switch失敗.pl line 2.
```
要は、標準搭載していないってことだよね。  
何でやねん。  


<a name="practicaluseGivenwhensmartmatchandgivenwhen"></a>
### スマートマッチとギブンフェン
[初めてのPerl](https://www.oreilly.co.jp/books/)[第6版](https://www.oreilly.co.jp/books/9784873115672/)を見返すことで、15章にそれらしいことが書いてある。  

* 15章目次：スマートマッチとgiven-when  
  1. [スマートマッチ演算子](#practicaluseSmartmatch)  
  1. [スマートマッチの優先順位](#practicaluseSmartmatchoperand)  
  1. [given文](#practicaluseGivenwhen)  
     ※ここで説明している。  
  1. ダムマッチ  
  1. 多くの項目に対してwhenを使う  
  1. 練習問題  

これらは、[第7版](https://www.oreilly.co.jp/books/9784873118246/)に記載されていない。  
ぬぅ。  
※[foreachとwhenの組み合わせ](#practicaluseSmartmatch)は、別途説明あり。  

<details><summary>警告出力ありのスマートマッチ演算子利用例</summary>

警告が出て構わないのであれば、以下のプログラムでSwitch文が使える。
```perl
use v5.24;

sub hoge {
	my $val = shift;
	given ($val) {
		# given is experimental at givenWhen_v5.24失敗v2.pl line 5.
		when (1)    { say "number 1" }	# when is experimental at givenWhen_v5.24失敗v2.pl line 7.	←☆このメッセージ出力余分。
		when ("a")  { say "string a" }	# when is experimental at givenWhen_v5.24失敗v2.pl line 8.	←☆このメッセージ出力余分。
		default     { say "previous case not true" };
	};
}
&hoge(1);	# number 1
&hoge('a');	# string a
&hoge(20211220);	# previous case not true
```
[メッセージ診断](https://perldoc.jp/docs/perl/5.22.1/perldiag.pod)  

</details>

上記の余分なメッセージを抑止したのが、以下の警告抑止後のプログラム例になる。
```perl
use v5.24;
no warnings 'experimental::smartmatch';	# 警告抑止。

sub givenwhen {
	my $val = shift;
	given ($val) {
		when (1)    { say "number 1" }
		when ("a")  { say "string a" }
		default     { say "previous case not true" };
	};
}
&givenwhen(1);			# number 1
&givenwhen('a');		# string a
&givenwhen(20211220);	# previous case not true
```

<details><summary>if文とスマートマッチ演算子の併用(見にくい結果になった)</summary>

以下、if文を使う(しかし、スマートマッチ演算子の併用をした場合、上記の"Given-when"と変わらないどころか見にくくなる)。
```perl
use v5.24;
no warnings 'experimental::smartmatch';	←☆スマートマッチ演算子`~~`を使うため、警告表示の抑止処理が必要。

sub hoge {
	my $val = shift;
	my @array = ('hoge', 42, 20211220, );
	my %hash  = (20211220=>'hoge', boo=>20211221, );
	if(    $val ~~ 1          ){ say "number 1" }
	elsif( $val ~~ "a"        ){ say "string a" }
	elsif( $val ~~ [1..10,42] ){ say "number in list v1" }
	elsif( $val ~~ @array     ){ say "number in list v2" }
	elsif( $val ~~ /\w+/      ){ say "pattern v1" }
	elsif( $val ~~ qr/\w+/    ){ say "pattern v2" }
	elsif( $val ~~ %hash      ){ say "entry in hash v1" }
	elsif( $val ~~ \%hash     ){ say "entry in hash v2" }
	elsif( $val ~~ \&sub      ){ say "arg to subroutine" }
	else { say "previous case not true" }
}
&hoge(1);			# number 1
&hoge('a');			# string a
&hoge(42);			# number in list v1
&hoge(20211220);	# number in list v2
```
何の役にも立たない。  
スマートマッチ演算子をif文で使う場合、**given-when**を使えば良い。  

</details>

<details><summary>if文と正規表現検索の組み合わせ(望んでいない結果が出てくる)</summary>

以下、if文を使う(正規表現との組み合わせのため、望ましい結果は出てこない)。
```perl
use v5.24;
no warnings 'experimental::smartmatch';	# 警告抑止(スマートマッチ演算子~~のために必要)。

sub hoge {
	$_ = shift;
	my @array = ('hoge', 42, 20211220, );
	my %hash  = (20211220=>'hoge', boo=>20211221, );
	if(    /1/          ){ say "number 1" }
	elsif( /"a"/        ){ say "string a" }
	elsif( /[1..10,42]/ ){ say "number in list v1" }
	elsif( /@array/     ){ say "number in list v2" }
	elsif( /\w+/        ){ say "pattern v1" }
	elsif( qr/\w+/      ){ say "pattern v2" }
	elsif( /%hash/      ){ say "entry in hash v1" }
	elsif( /\%hash/     ){ say "entry in hash v2" }
	elsif( /\&sub/      ){ say "arg to subroutine" }
	else { say "previous case not true" }
}
&hoge(1);	# number 1	←☆本来の挙動とあっているだろう。
&hoge('a');	# pattern v1	←☆本来の挙動からズレている(思惑と違う)。
&hoge(42);	# number in list v1	←☆本来の挙動とあっているだろう。
&hoge(20211220);	# number 1	←☆本来の挙動からズレている(ハッシュの中身を正規表現で検索できるのか？)。
```
良い具合に動いてくれない。  

</details>

※when部分で比較方法を省略した場合スマートマッチ演算子`~~`が用いられる。  
例）`when('a')`の場合`when($_ ~~ 'a')`のこと。  
例）`when($_ eq 'a')`の場合、`when($_ eq 'a')`のこと。  


<a name="practicaluseGivenwhencontinue"></a>
#### コンティニュ文付きの処理。
以下、**continue**文付きのプログラム例）
```perl
use v5.24;
no warnings 'experimental::smartmatch';	# 警告抑止。

sub hoge {
	my $val = shift;
	given ($val) {
		say "$valをwhen句で比較する。";
		when (1)   { say "number 1" }
		say "以下、hと比較。";
		when ("h") { say "string h" }
		say "以下、1文字と比較。";
		when (/o/) { say "string o"; continue}
		when (/g/) { say "string g"; continue}
		when (/e/) { say "string e"; continue}
		default    { say "previous case not true" };
	};
}
&hoge(1);
		# 1をwhen句で比較する。
		# number 1

&hoge("h");
		# hをwhen句で比較する。
		# 以下、hと比較。
		# string h

&hoge("hoge");
		# hogeをwhen句で比較する。
		# 以下、hと比較。
		# 以下、1文字と比較。
		# string o
		# string g
		# string e
		# previous case not true

&hoge("hoge");
	# 以下、continue文がない場合の出力結果。
		# hogeをwhen句で比較する。
		# 以下、hと比較。
		# 以下、1文字と比較。
		# string o
```
continueがあることにより、文字列が尽きるまで**given**に戻り、比較処理が続く・・・ようだ。  

当たり前のことだが、**when**での比較文字列は、長いのを先に持ってこなければ処理が届かない場合がある。  
上記のプログラム例で言えば、**string h**を検知した時点で、(**continue**がない場合)処理が終了するため、短いのを前に持ってきた場合は意図していない結果が出てくると言うこと。  
※**注意**：検証した結果、長短関係なかった(最初に配置したのが優先されるだけでした)。  


気になるのは、**continue**文を置くことで、**default**が実行されると言うこと(困る)。回避方法はないものか。  
回避させるには最後の**when**の`/e/`から**continue**を取り除けば良いのだろうけど・・・。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseRegularexpression"></a>
<details><summary>応用知識-正規表現(Regular expression)</summary>

### 正規表現
言わずもがな。  
Perlの正規表現は各界隈で有名になっているため、「Perl互換性正規表現(Perl-Compatible Regualr Expression・PCRE)」と呼ばれる技術でPerlの正規表現に近づけた正規表現を謳い文句にした検索能力を持つツールが多い。  

様式：
`m/検索文字列/`  
※どのような文字列式に対しても検索できる(例：`$value =~ /serch/`)。  

実際の細かい正規表現仕様は別途「[正規表現の勉強\_作業メモなど何でも詰め込む.md](../検索利用メモ/正規表現の勉強_作業メモなど何でも詰め込む.md)」ファイルに譲ることにする。  
同ディレクトリ配下に正規表現用の勉強資材が散在しているため、参考になれば幸い。  

今回[tr演算子](https://perldoc.jp/docs/perl/5.10.0/perlop.pod)は説明していない(そもそも正規表現ではなく、置換演算子)。  


<a name="practicaluseRegularexpressionMatchoperator"></a>
### マッチ演算子(match operator)
正規表現の利用方法例）
```perl
use v5.24;

sub regexSample {
	$_ = shift;
	if( /hoge/ ) {	←☆スラッシュに囲まれた文字を正規表現で検索する。
		say "hogeにマッチした。";
	}
	else{
		say "検索に掛からず($_)。";
	}
}
&regexSample("hoge");	# hogeにマッチした。
&regexSample("Hoge");	# 検索に掛からず(Hoge)。
```


<a name="practicaluseRegularexpressionPatternmatchoperator"></a>
### パターンマッチ演算子(pattern match operator)
上記のマッチ演算子は、スラッシュ記号で挟んであっただけだが、今回は正規表現検索を明記する。  
そのため、囲む記号は任意に変更できる。  

例えば、`m(パターン)`・`m[パターン]`など。  
そして、対にならない記号の場合は、同じ記号を用いることで囲みを表現できる。  
例えば、`m!パターン!`・`m^パターン^`など。  


<a name="practicaluseRegularexpressionMatchmodifier"></a>
### マッチ修飾子
[マッチ演算子](#practicaluseRegularexpressionMatchoperator)の閉じ括弧(デリミタ)の後ろに付けるフラグのこと。  
このフラグにより、大小文字区別有無`/i`・ドット記号の挙動変更`/s`・空白文字の認識変更`/x`などを制御する。  
また、文字の解釈も変更できる。  
例えば、ASCIIコード文字を扱う`/a`・Unicodeを扱う`/u`・ロケールに従う`/l`など。  


<a name="practicaluseRegularexpressionJoinoperator"></a>
### 結合演算子(binding operator)=~
右側にあるパターンを左側の文字にマッチさせる。  
※代入演算子ではないため、気をつけること。  

以下、例）
```perl
use v5.24;

sub regexSample {
	my $hoge = shift;
	# 以下のパターンを任意の変数で検索する。
	if( $hoge =~ /hoge/ ) {
		say "hogeにマッチした(大小文字区別あり)。";
	}
	elsif( $hoge =~ m!hoge!i ) {
		say "hogeにマッチした(大小文字区別なし)。";
	}
	else{
		say "検索に掛からず($hoge)。";
	}
}
&regexSample("hoge");	# hogeにマッチした(大小文字区別あり)。
&regexSample("Hoge");	# hogeにマッチした(大小文字区別なし)。
```


<a name="practicaluseRegularexpressionMatchvariable"></a>
### マッチ変数
キャプチャ機能を使うために、括弧`()`で囲む必要がある。  

以下、例）
```perl
use v5.24;

sub regexSample {
	my $hoge = shift;
	# 括弧で囲んだ文字列をキャプチャ機能で記録し、$[数字]で呼び出す。
	if( $hoge =~ /本日は晴天なり2021(年12月)20日/ ) {
		say "マッチした(大小文字区別あり)。$1";
	}
	elsif( $hoge =~ m,本日は晴天(なり2021)/12/20,i ) {
		say "マッチした(大小文字区別なし)。$1";
		say '$0：' . $0;
	}
	else{
		say "検索に掛からず($hoge)。";
	}
}
&regexSample("本日は晴天なり2021年12月20日");	# マッチした(大小文字区別あり)。年12月
&regexSample("本日は晴天なり2021/12/20");		# マッチした(大小文字区別なし)。なり2021
												# $0：マッチ変数.pl
```
上記2つ目の検索に[パターンマッチ演算子](#practicaluseRegularexpressionPatternmatchoperator)を使うことでスラッシュ記号へのエスケープシーケンスが不要になっている。  

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseSubstitutedisplacement"></a>
<details><summary>応用知識-置換演算子(Substitution operator)</summary>

<a name="practicaluseSubstitutedisplacementmain"></a>
### 置換演算子
[正規表現(マッチ演算子)](#practicaluseRegularexpression)を用いた上で、文字列の置き換えをする演算子になる。  

様式：
`s/検索文字列/置き換え文字列/`  
※左辺値が必須になる(上記で言えば`$_`に対して置換する)(例：`$value =~ s#serch#replace#;`)。  
　この例での`=~`は、結合演算子のこと。  
※検索に失敗した場合、何もしない。  

以下、例）
```perl
use v5.24;

sub replaceSample {
	$_ = shift;
	say "置換前：$_";
	if( s/boo/bar/ ) {
		say "置換結果：$_";
	}
	else{
		say "検索に掛からず($_)。";
	}
}
&replaceSample("boo");	# 置換結果：bar
&replaceSample("Boo");	# 検索に掛からず(Boo)。
```


<a name="practicaluseSubstitutedisplacementdelimiter"></a>
### デリミタ(挟む記号)
正規表現の場合は、挟むのは2個だけだった(`m//`)。  
置換演算子の場合は、3個使う。  
そのため、対になる場合は、それぞれに使う必要が出てくる(`s{検索文字列}[置換文字列]`)。  
対にならない場合は、3個だけで囲む(`s#検索文字列#置換文字列#`)。
組み合わせる場合は、それぞれ囲む必要がある(`s{検索文字列}#置換文字列#`)。  

以下、囲み記号をデフォルトから変更。  
```perl
use v5.24;

sub delimiterSample {
	$_ = shift;
	say "置換前：$_";
	if( s{boo}<bar> ) {	←☆括弧で囲む。
		say "置換結果：$_";
	}
}
&delimiterSample("boo");
```
アンダーバーでの囲みはできないようだ。  
`s_boo_bar_;	# Bareword "s_boo_bar_" not allowed while "strict subs" in use at XXXX.pl line xxxx.`


<a name="practicaluseSubstitutedisplacementqualifier"></a>
### 置換修飾子
[正規表現](#practicaluseRegularexpression)の[マッチ修飾子](#practicaluseRegularexpressionMatchmodifier)が使える。  
他にもグローバル置換フラグ(`/g`)を使える。  

* 修飾子(フラグ)  
  * `/i`フラグ  
    大小文字区別なし。  
  * `/s`フラグ  
    `.`記号に改行文字を含めて検索する。  
  * `/x`フラグ  
    空白文字を検索から除外する(`#`記号でコメントを付けたり改行で見やすく段落を付けられる)。  
  * `/m`フラグ  
    行頭と行末のアンカーを指定する(改行ごとに`^`と`$`が機能する)。  
  * `/g`フラグ  
    1回の置換で終わらず、見つかる限り置換する。  


<a name="practicaluseSubstitutedisplacementJoinoperator"></a>
### 結合演算子=~
正規表現での使い方と同じ。  
`$value =~ s/検索文字列/置換文字列/`  


<a name="practicaluseSubstitutedisplacementNondestructive"></a>
### 非破壊置換/r
原本を保存する通常利用の置換作業は、`(my $boo = $bar) =~ s{bar}<boo>;`として、**$bar**に原本があり、**$boo**に置換後の結果が入る。  
今回の`/r`修飾子を付けることで、先に置換が行われる。  
その後、置換結果を新しい変数に代入する。  

以下、r修飾子を付けたプログラム。
```perl
use v5.24;

sub nondestructive {
	my $bar = shift;
	say "置換前：$bar";
	my $boo = $bar =~ s{bar}<boo>r;
	say "置換後：$boo";
}
&nondestructive("bar");
```

以下、出力結果。
```terminal
置換前：bar
置換後：boo
```


<a name="practicaluseSubstitutedisplacementHugecock"></a>
### 大文字への置換
現在の文字を大文字に変換する場合、`\U`エスケープを使い、この後ろに続く文字を大文字化する。  
`\E`により、大文字化を止める。  

以下、プログラム。
```perl
use v5.24;

sub bigGenitals{
	my $bar = shift;
	say "置換前：$bar";
	my $boo = $bar =~ s{(a)}<\U$1>r;	←☆barのaだけを大文字にする。
	say "置換後：$boo";
}
&bigGenitals("bar");
```

以下、出力結果。
```terminal
置換前：bar
置換後：bAr
```


<a name="practicaluseSubstitutedisplacementHugecock"></a>
### 小文字への置換
現在の文字を大文字に変換する場合、`\U`エスケープを使い、この後ろに続く文字を大文字化する。  
`\E`により、大文字化を止める。  

以下、プログラム。
```perl
use v5.24;

sub lowercase{
	my $boo = shift;
	say "置換前：$boo";
	my $bar = $boo =~ s{(O)}<\L$1>r;	←☆小文字化する処理。
	say "置換後：$bar";
}
&lowercase("BOO");
```

以下、出力結果。
```terminal
置換前：BOO
置換後：BoO	←☆1つ目のoだけが小文字化するのは、グローバル修飾子をつけていないため。
```


<a name="practicaluseSubstitutedisplacementLargesmallconversion"></a>
### 大小文字変換
上記の大文字化`\U`・小文字化`\L`は、後ろに続く文字全てが対象になる。  
そのため、それをせき止める場合は、`\E`を使うことで、変換が終わる。  
また、1文字の大文字化は`\u`を使い、1文字の小文字化は`\l`を使う。  
そして、`\u\L`とした場合、先頭を大文字にし、残りを小文字にする(順不同`\L\u`でも可)。  

以下、プログラム。
```perl
use v5.24;

sub luConversion{
	my $boo = shift;
	say "大文字変換前：$boo";	# hEllOwoRld
	say "大文字変換後：\U$boo";	# HELLOWORLD

	say "小文字変換前：$boo";	# hEllOwoRld
	say "小文字変換後：\L$boo";	# helloworld

	say "先頭大文字の残り小文字：\u\L$boo";	# Helloworld
	say "先頭大文字の残り小文字：\L\u$boo";	# Helloworld

	say "先頭大文字の残り小文字(指定方法間違い)：\U\l$boo";	# hELLOWORLD

	say "以下、関数利用。";
	say lc( $boo );			# helloworld	←☆全て小文字化。
	say uc( $boo );			# HELLOWORLD	←☆全て大文字化。
	say fc( $boo );			# helloworld	←☆Unicodeの大小文字の扱いに従う。
	say ucfirst( $boo );	# HEllOwoRld	←☆先頭大文字化。
}
&luConversion("hEllOwoRld");
```

* 関数用の参照先URL  
  * lc関数：<https://perldoc.jp/func/lc>  
  * uc関数：<https://perldoc.jp/func/uc>  
  * fc関数：<https://perldoc.jp/func/fc>  
  * ucfirst関数：<https://perldoc.jp/func/ucfirst>  


<a name="practicaluseSubstitutedisplacementMetaquote"></a>
### メタクォート
エスケープ文字を使わず、特殊記号をエスケーするには、メタクォート`\Q`を使う。  

以下、プログラム。
```perl
use v5.24;

sub metacoat{
	$_ = shift;
	say "置換前：$_";
	if( s/\Qtoday(Happy(\E(Neet)/本日は$1晴天なり。/ ) {
		say "置換後：$_";
	}
	else{
		say "検索に掛からず($_)。";
	}
}
&metacoat("today(Happy(Neet");
```
**today(Happy(Neet**を通常文字列として扱う場合、本来ならば、**(**をエスケープし、**\(**にしておく必要がある。  
しかし、`\Q`を使うことで、**\**記号を省略できる。  
また、大小文字変換`\U`・`\L`と同じように、`\E`を使うことで、エスケープを止める。  

以下、出力結果。
```terminal
置換前：today(Happy(Neet
置換後：本日はNeet晴天なり。
```

<details><summary>メタクォート用関数</summary>

```perl
use v5.24;

sub metacoat{
	$_ = shift;
	say "置換前：$_";
	my $string = quotemeta('today(Happy(Neet');	←☆この文字列の中に、\Eを含めたところで無駄になる。
	if( s/$string/本日は晴天なり。/ ) {
		say "置換後：$_";
	}
}
&metacoat("today(Happy(Neet");
```

以下、出力結果。
```terminal
置換前：today(Happy(Neet
置換後：本日は晴天なり。
```

</details>


<a name="practicaluseSubstitutedisplacementsplitoperator"></a>
### split演算子
カンマ区切り(CSVファイル)を除くが、正規表現を用いて文字列を分割する。  
様式：
`my @split = split /区切り文字/, 文字列`  

以下、プログラム。
```perl
use v5.24;

sub split {
	$_ = shift;
	say "分割前：$_";
	my @happy = split /。/, $_;
	foreach my $value ( @happy ) {
		say $value;
	}
}
&split( "本日は,晴天なり。本日は,面接なり。" );
```

以下、出力結果。
```terminal
分割前：本日は,晴天なり。本日は,面接なり。
本日は,晴天なり
本日は,面接なり
```

todo:
特別解釈のされ方があるため、それを調べる。  


<a name="practicaluseSubstitutedisplacementjoinfunc"></a>
### join関数
正規表現を使わない。  

様式：
`my $value = join 結合文字, 分割済みの文字列;`  

以下、プログラム。
```perl
use v5.24;

sub jonfunc {
	my @joinarray = qw( 本日は 晴天なり。 そろそろ 花粉症の 時期なり。);
	my $glue = '--->';
	my $value = join $glue, @joinarray;
	say "$value";
}
&jonfunc();
```

以下、出力結果。
```terminal
本日は--->晴天なり。--->そろそろ--->花粉症の--->時期なり。
```


<a name="practicaluseSubstitutedisplacementlistcontext"></a>
#### join関数の逆として、正規表現で必要部分を抜き出す。
[join関数](#practicaluseSubstitutedisplacementjoinfunc)の場合は、不要部分の指定により、結合が行われる。  
今回は、正規表現を使い、残したい部分を指定する。  

以下、プログラム。
```perl
use v5.24;

sub listcontext {
	$_ = shift;
	my @boo = /([a-z]+)/igs;
	say "@boo";	# boo bar
}
&listcontext("boo, bar 20220128, 本日は晴天なり。");
```

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusesqlDBI"></a>
<details><summary>応用知識-SQL/DBI</summary>

SQL(Structured Query Language：構造化問い合わせ言語)  

唐突に何の脈絡もなく、本当に突然データベース接続がしたくなったため、手に取った。  
SQL構文の勉強は別途行うことと、何より必要に迫られた勉強ではなく、本当に唐突に何の脈絡もなく始めただけなので、概略だけに留める。  

そして、調べて思ったことは、DBIと言うのはインタフェイスのことで有り、ODBCと同じような扱いなのだと言うこと。  
DBIとODBCを組み合わせるのかと思ったが、全く違った。  
そのため、インタフェイスと言うだけのことはあり、令和のこの時代にもデータベースと接続する方法として、未だにDBIを使っている。  
素晴らしい。  
ODBCは仕事で使ったことあるが、DBI(Database Interface)はない。  
これからが楽しみだ。  

* 目次  
  * [問い合わせ言語用語](#practicalusesqlDBIquerylanguageparlance)  
  * [データ型](#practicalusesqlDBIdatatype)  
  * 演算子  
    * [比較演算子](#practicalusesqlDBIcomparisonoperator)  
    * [論理演算子](#practicalusesqlDBIlogicaloperator)  
  * [DBIプログラミング](#practicalusesqlDBImaindbiprogramming)  
  * [データソース名](#practicalusesqlDBIdatasource)  
  * [接続と切断](#practicalusesqlDBIconnectanddisconnect)  
    * [SQLiteの特徴](#practicalusesqlDBIconnectanddisconnectsqliteconnectfeature)  
  * [エラー処理](#practicalusesqlDBIerrorhandling)  
  * [ユーティリティメソッドと関数](#practicalusesqlDBIutilitymethodandfunction)  
  * [簡単な問い合わせの発行](#practicalusesqlDBIissuingsimpleinquiry)  
    * フェッチ・dump\_results・finish  
  * [非Select文の実行](#practicalusesqlDBInonselectexecution)  
    * doメソッド  
  * [文へのパラメタバインド](#practicalusesqlDBIparameterbinding)  
    * prepare・bind\_param

※参考書籍：[入門 Perl DBI](https://www.oreilly.co.jp/books/4873110505/)  


<a name="practicalusesqlDBIquerylanguageparlance"></a>
### 問い合わせ言語用語

* C.R.U.D.用語  
  * フェッチ(Fetching)・選択(selecting)  
    データベース内からデータを取り出す操作。  
    SQLのSELECTによって実現する。  
  * 格納(Storing)・挿入(inserting)  
    データベース内にデータを格納する操作。  
    SQLのINSERTによって実現する。  
  * 更新(Updating)  
    データベース内のデータを変更する操作。  
    SQLのUPDATEによって実現する。  
  * 削除(Deleting)  
    データベース内のデータを削除する操作。  
    SQLのDELETEによって実現する。  

* C.R.U.D.  
  下記の頭文字をとり、上記の操作を表す。  
  * **C**
    Create  
  * **R**
    Read  
  * **U**
    Update  
  * **D**
    Delete  


<a name="practicalusesqlDBIdatatype"></a>
### データ型
Perlのデータ型は寛容に出来ており、SQLは厳格に出来ている。  
その取り持ちが必要になる。  

* データ型の種類。  
  * 数値データ型  
  * 文字データ型  
  * 日付データ型  
  * バイナリオブジェクトデータ型  
  * Null値  


<a name="practicalusesqlDBIcomparisonoperator"></a>
### 比較演算子
Whereで使われる演算子。  

比較演算子
|比較内容|演算子|補足|
|--------|----------|------------|----|
|等号|`=`|正確(厳格)に比較する。|
|不等|`<>`・`!=`・`^=`・`~=`など|等しくないことを比較する。|
|より大きい|`>`||
|より小さい|`<`||
|以上(等しいもしくは大きい)|`>=`||
|以下(等しいもしくは小さい)|`<=`||
|含み比較|`IN`|`ID IN (1, 2, 3)`などの括弧内に含まれる値があるかどうかを比較する。|
|検索比較|`LIKE`|`name LIKE '%hoge%'`などの文字列をワイルドカード込みで検索比較する(記法が複数あるため例示できない)。|


<a name="practicalusesqlDBIlogicaloperator"></a>
### 論理演算子
Whereで使われる演算子。  

以下の演算子を用いる。
|演算子|意味|備考|
|------|----|----|
|`AND`|論理積||
|`OR`|論理和||
|`NOT`|否定||


<a name="practicalusesqlDBImaindbiprogramming"></a>
### DBIプログラミング
前提：`use DBI;`  

* DBIアーキテクチャ  
  * DBIそのもの。  
  * データベース用のドライバ(通称、DBD・(Database Driver)と呼ぶ)。  
    例）**Oracleドライバ**・**mySQLドライバ**・**PostgreSQLドライバ**など。  
    DBD表現例）**[DBD::Oracle](http://perldoc.jp/docs/modules/DBD-Oracle-1.14/Oracle.pod)**・**[DBD::mysql](https://perldoc.jp/docs/modules/DBD-mysql-2.1026/DBD/mysql.pod)**・**[DBD::Pg](https://perldoc.jp/docs/modules/DBD-Pg-1.22/Pg.pod)** など。  

* ハンドルの種類  
  * [ドライバハンドル](#practicalusesqlDBImaindbiprogrammingdriverhandle)  
  * [DBIハンドル(データベースハンドル)](#practicalusesqlDBImaindbiprogrammingdbihandle)  
  * [ステートメントハンドル](#practicalusesqlDBImaindbiprogrammingstatementhandle)  


<a name="practicalusesqlDBImaindbiprogrammingdriverhandle"></a>
#### ドライバハンドル
ロードされたハンドルのこと(現時点では、どこのデータベースとも関わりが無い)。  

* 利用可能メソッド  
  * data\_sources  
    接続の列挙用メソッド。  
  * connect  
    データベースへの接点を作るメソッド。  

また、通常は、意識しないハンドルになる(connectメソッド実行時にすでに動いているため)。  

※全体的に説明が理解できない。  


<a name="practicalusesqlDBImaindbiprogrammingdbihandle"></a>
#### DBIハンドル(データベースハンドル)
DBIからインスタンス生成したオブジェクトのこと。  
特定のデータベースへの接続方法を持ち、それがカプセル化されている。  
様式：
`my $dbh = DBI->connect( $data_source, ・・・ );`  
※ドライバハンドルの子に相当する。  

※これも具体的な想像が出来ず、理解できない部分がある。  
複数のデータベースに、1つのオブジェクトから同時接続できる？  
※そもそもデータベースハンドルとは、**$dbh**のこと？  


<a name="practicalusesqlDBImaindbiprogrammingstatementhandle"></a>
#### ステートメントハンドル
データベースへのSQL操作を行うハンドル。  
※データベースハンドルの子に相当する。  

例）
`my $sth = $dbh->prepare('select * from hoge');`  
ステートメントハンドルとは、**$sth**のこと？  


<a name="practicalusesqlDBIdatasource"></a>
### データソース名
**dbi::ドライバ名**にて、データベースに接続する。  
以下、端末で利用できるドライバ名の一覧取得。  
`DBI->available_drivers();`  

以下、利用例）
```perl
use v5.24;
use DBI;	←☆必須。

sub main() {
	my @drivers = DBI->available_drivers();
	say "@drivers";	# DBM ExampleP File Gofer Mem Proxy Sponge	←☆この情報だけでは何も分からない。
}
main();
```
とりあえず実行できた。  

<details><summary>DBIモジュールのインストール。</summary>

※~~私の環境では、DBIがインストールされておらず、呼び出せなかった。~~  
ようやく長い格闘の末、インストールできた。  

CPANに繋がらない。
```terminal
$ perldoc DBI
No documentation found for "DBI".
$ perl -MCPAN -e shell

cpan shell -- CPAN exploration and modules installation (v2.29)
Enter 'h' for help.

cpan[1]> install DBI
Reading '.cpan/Metadata'
  Database was generated on Sat, 15 Jan 2022 03:55:46 GMT
　　　・
　　　・
　　　・
Giving up on '.cpan/sources/authors/id/T/TI/TIMB/DBI-1.643.tar.gz'
Note: Current database in memory was generated on Sat, 15 Jan 2022 03:55:46 GMT

cpan[2]> quit
Lockfile removed.
$
```

以下、SSL関連と思い、インストール。
```terminal
$ brew install ssl*
Warning: You are using macOS 10.14.
We (and Apple) do not provide support for this old version.
　　　・
　　　・
　　　・
Error: An exception occurred within a child process:
  NoMethodError: super: no superclass method `on_linux' for #<Formulary::FormulaNamespacea75a85ca396df0bd5be983e48a50d88d::OpensslAT11:0x00007fb89c2633b8>
$ echo $?
1
$
```
そもそもがSSL導入に失敗するのだが？  
ゆえに、以下の再挑戦も失敗する。
```terminal
$ perl -MCPAN -e shell

cpan shell -- CPAN exploration and modules installation (v2.29)
Enter 'h' for help.

cpan[1]> install DBI
Reading '.cpan/Metadata'
　　　・・・

cpan[2]> q
Lockfile removed.
$
```

以下、成功。
```terminal
$ brew install cpanm
Warning: You are using macOS 10.14.
We (and Apple) do not provide support for this old version.
You will encounter build failures with some formulae.
　　　・
　　　・
　　　・
Removing: Library/Logs/Homebrew/openssl@3... (7 files, 7.2MB)
$ cpanm DBI
--> Working on DBI
Fetching http://www.cpan.org/authors/id/T/TI/TIMB/DBI-1.643.tar.gz ... OK
Configuring DBI-1.643 ... OK
Building and testing DBI-1.643 ... OK
Successfully installed DBI-1.643
1 distribution installed
$
```
まさか・・・こんなこととは・・・。  
[Perl/Tk](#practicaluseGUIPerlTk)でも[インストール](#practicaluseTkinstall)ができなかった。  
それは、CPANを使っていたからなのだろう。  

</details>

データソースとドライバが紐付けられているプログラム。
```perl
use v5.24;
use DBI;

sub main() {
	my @drivers = DBI->available_drivers();

	foreach my $value ( @drivers ) {
		say "$value";
		my @datasources = DBI->data_sources( $value );
		foreach my $source ( @datasources ) {
			say "\tデータソース：$source";
		}
	}
}
main();
```

以下、実行結果。
```terminal
DBM ExampleP File Gofer Mem Proxy SQLite Sponge mysqlPP
DBM
	データソース：DBI:DBM:f_dir=.
	データソース：DBI:DBM:f_dir=基礎知識用の勉強
	データソース：DBI:DBM:f_dir=応用知識用の勉強
	データソース：DBI:DBM:f_dir=Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける
ExampleP
	データソース：dbi:ExampleP:dir=.
File
	データソース：DBI:File:f_dir=.
	データソース：DBI:File:f_dir=基礎知識用の勉強
	データソース：DBI:File:f_dir=応用知識用の勉強
	データソース：DBI:File:f_dir=Pythonで学ぶアルゴリズムの教科書 一生モノの知識と技術を身につける
Gofer
Mem
Proxy	←☆なぜ項目がない？
SQLite	←☆なぜ項目がない？
Sponge
mysqlPP
	データソース：dbi:mysqlPP:
```
**ADO**・**CSV**・**XBase**などないのだが、どうなっている？  
**ODBC**があってほしかった。  

ゆくゆくは、ここにmySQLやPostgreSQLなどが表示されるようになるわけね。  
どうやって？  
いまだによく分かっていない。  
ドライバを別途インストール必須なのは分かったが、ドライバが何なのかが分からない。  

<details><summary>Proxyモジュールのインストール。</summary>

以下、上記プログラム実行結果。
```terminal
install_driver(Proxy) failed: Can't locate RPC/PlClient.pm in @INC (you may need to install the RPC::PlClient module) (@INC 〜) at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/Proxy.pm line 29.
BEGIN failed--compilation aborted at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/Proxy.pm line 29.
Compilation failed in require at (eval 29) line 3.
Perhaps a module that DBD::Proxy requires hasn't been fully installed
 at データソース名.pl line 13.
```
なぜか実行失敗。  
またか・・・。  

以下、導入作業。
```terminal
$ cpanm RPC::PlClient
--> Working on RPC::PlClient
Fetching http://www.cpan.org/authors/id/M/MN/MNOONING/PlRPC/PlRPC-0.2020.tar.gz ... OK
　　　・
　　　・
　　　・
Successfully installed PlRPC-0.2020
2 distributions installed
$
```
実行時に警告が出てきた。  
Perl実行でネットワーク接続を許可するか、みたいな・・・許可したが、よかったか？  

</details>


<a name="practicalusesqlDBIconnectanddisconnect"></a>
### 接続と切断
接続様式：
`$dbh = DBI->connect( データソース名, ユーザ名, パスワード, オプション, );`  
具体例）
`$dbh = DBI->connect( $data_source, $username, $password, \%attr );`  

切断様式：
`$rc = $dbh->disconnect();`  


* データベース利用時の必要情報。  
  * データソース名  
  * ユーザ名  
  * パスワード

* オプション  
  * DBIで自動エラー処理の提供。  


<a name="practicalusesqlDBIconnectanddisconnectpostgres"></a>
#### 利用するデータベースの構築。
[仮想環境](../仮想環境/README.md)の[Docker](../仮想環境/docker_作業メモなど何でも詰め込む.md)を利用する。  

<details><summary>DockerでのPostgreSQLサーバ起動作業。</summary>

以下、作業手順。
```terminal
$ docker ps --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run -dit --name postgres20220225 -p 8080:80 -e POSTGRES_PASSWORD=1234 -v "$HOME/docker作成データ/":/var/lib/postgresql/data postgres	←☆ドッカーでのデータベース作成。
b3cf3c81b383bceeee7ff8a50469b07bd00fcd75f5c467a2d5c467ded6b90337
$ docker ps	←☆起動成功。
CONTAINER ID   IMAGE      COMMAND                  CREATED         STATUS         PORTS                            NAMES
b3cf3c81b383   postgres   "docker-entrypoint.s…"   9 seconds ago   Up 8 seconds   5432/tcp, 0.0.0.0:8080->80/tcp   postgres20220225
$
```
※パスワード設定は必須。  

以下、PostgreSQLの起動確認。
```terminal
$ docker exec -it postgres20220225 psql -U postgres
psql (14.0 (Debian 14.0-1.pgdg110+1))
Type "help" for help.

postgres=# \l	←☆バックスラッシュに小文字のL字。
                                 List of databases	←☆既存のデータベースが確認できる。
   Name    |  Owner   | Encoding |  Collate   |   Ctype    |   Access privileges
-----------+----------+----------+------------+------------+-----------------------
 postgres  | postgres | UTF8     | en_US.utf8 | en_US.utf8 | 
 template0 | postgres | UTF8     | en_US.utf8 | en_US.utf8 | =c/postgres          +
           |          |          |            |            | postgres=CTc/postgres
 template1 | postgres | UTF8     | en_US.utf8 | en_US.utf8 | =c/postgres          +
           |          |          |            |            | postgres=CTc/postgres
(3 rows)

postgres=#	←☆Ctrl+dで抜け出る(\qだけで抜けられる)。
\q
$
```
DBIドライバを確認するが、Perlからは認識できていなかった。  
データベースは手動で作成する？  
しかし、DBIドライバとは関係ないよね。  

</details>

<details><summary>DockerでのMySQLサーバ起動作業。</summary>

以下、作業手順。
```terminal
$ docker ps	←☆起動していない。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run --name mysql20220226 -p 8080:80 -e MYSQL_ROOT_PASSWORD=1234 -v "$HOME/docker作成データ/":/var/lib/postgresql/data -d mysql	←☆ドッカーでのデータベース作成。
508bf183b95781009985c522f26cd0243cb804e4e0a1bb1fe3af3750e06a207f
$ docker ps	←☆起動確認。
CONTAINER ID   IMAGE     COMMAND                  CREATED         STATUS         PORTS                                       NAMES
508bf183b957   mysql     "docker-entrypoint.s…"   7 seconds ago   Up 6 seconds   3306/tcp, 33060/tcp, 0.0.0.0:8080->80/tcp   mysql20220226
$
```

以下、MySQLの起動確認。
```terminal
$ docker exec -it mysql20220226 bash -p
root@d128841fe79c:/# mysql -u root -p -h 127.0.0.1	←☆このIPアドレスは何？
Enter password:	←☆1234
Welcome to the MySQL monitor.  Commands end with ; or \g.
　　　・・・

mysql> ^DBye	 ←☆ctrl+d
root@d128841fe79c:/# exit
$
```

以下、外部向けのIPアドレスが設定されていない。
```terminal
$ docker container inspect --format="{{.NetworkSettings.IPAddress}}" mysql20220226

$
```
なぜに何も出てこない？  

</details>


<a name="practicalusesqlDBIconnectanddisconnectsqliteconnect"></a>
#### SQLite接続テスト。
PerlからMySQLに接続する方法は2種類あるようだ。  

* DBIモジュールのためのデータベースドライバ
  * [PostgreSQL-Perlだけで構築されたDBIドライバ](https://perldoc.jp/docs/modules/DBD-PgPP-0.05/PgPP.pod)  
    **DBD::PgPP**
  * [PostgreSQL](https://perldoc.jp/docs/modules/DBD-Pg-1.22/Pg.pod)  
    **DBD::Pg**  
  * [SQLite-DBIドライバでの自己完結型(Self Contained)RDBMS](https://perldoc.jp/docs/modules/DBD-SQLite-0.19/SQLite.pod)  
    **DBD::SQLite**
  * [MySQL-Perlだけで構築されたDBIドライバ](https://perldoc.jp/docs/modules/DBD-mysqlPP-0.03/mysqlPP.pod)  
    **DBD::mysqlPP**
  * [MySQL](https://perldoc.jp/docs/modules/DBD-mysql-2.1026/DBD/mysql.pod)  
    **DBD::mysql**  
  * [Oracle](http://perldoc.jp/docs/modules/DBD-Oracle-1.14/Oracle.pod)  
    **DBD::Oracle**  
  * [DB2](https://perldoc.jp/docs/modules/DBD-DB2-0.76/DB2.pod)  
    **DBD::DB2**

DBIデータベースドライバ作成として、[DBI::DBD](https://perldoc.jp/docs/modules/DBI-1.612/DBI/DBD.pod)を使ったガイドも付いている。  
DBIのためのODBCドライバ用の[DBD::ODBC](https://perldoc.jp/docs/modules/DBD-ODBC-1.05/ODBC.pod)がある。  
これらは、何の話？  

<a name="practicalusesqlDBIconnectanddisconnectpostgresqlconnect"></a>
<details><summary>PostgreSQL導入失敗。</summary>

ここの項目ボツ。  

#### PostgreSQL接続テスト。
**DBI->connect**を使った接続が古く、将来は使えなくなるそうだ・・・どういうこと？  
現在は、非推奨の接続方法のようだ。  

PostgreSQL用のDBIドライバをどのように導入すればいい？
```terminal
$ cpanm DBD::Pg	←☆なぜ失敗する？
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
Configuring DBD-Pg-3.15.1 ... N/A
! No MYMETA file is found after configure. Your toolchain is too old?
! Configure failed for DBD-Pg-3.15.1. See .cpanm/work/1645789457.89632/build.log for details.
$
$ cat .cpanm/work/1645789457.89632/build.log
cpanm (App::cpanminus) 1.9018 on perl 5.034000 built for darwin-2level
Work directory is .cpanm/work/1645789457.89632
You have make /usr/bin/make
　　　・
　　　・
　　　・
Path to pg_config?
No POSTGRES_HOME defined, cannot find automatically
Configuring DBD::Pg 3.15.1
-> N/A
-> FAIL No MYMETA file is found after configure. Your toolchain is too old?	←☆古い？どうやって新しくする？
-> FAIL Configure failed for DBD-Pg-3.15.1. See .cpanm/work/1645789457.89632/build.log for details.
$
$ cpanm IO::Socket
--> Working on IO::Socket
Fetching http://www.cpan.org/authors/id/T/TO/TODDR/IO-1.48.tar.gz ... OK
Configuring IO-1.48 ... OK
Building and testing IO-1.48 ... OK
Successfully installed IO-1.48 (upgraded from 1.46)
1 distribution installed
$ perl -MDBI -e’print $DBI::VERSION’ ; echo
Unrecognized character \xE2; marked by <-- HERE after <-- HERE near column 1 at -e line 1.

$ perl -MDBD::Pg -e’print $DBD::Pg::VERSION’ ; echo
Can't locate DBD/Pg.pm in @INC (you may need to install the DBD::Pg module) (@INC contains: 〜).
BEGIN failed--compilation aborted.

$
```
解決方法が全く分からない。  

以下、環境変数の設定後、再度インストール。
```terminal
$ export PGPORT=5432
$ cpanm DBD::Pg
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
Configuring DBD-Pg-3.15.1 ... OK
Building and testing DBD-Pg-3.15.1 ... 2022-03-01 21:20:28.783 JST [5356] FATAL:  role "postgres" does not exist
2022-03-01 21:20:28.787 JST [5357] FATAL:  role "postgres" does not exist
FAIL
! Installing DBD::Pg failed. See /Users/asakunotomohiro/.cpanm/work/1646137219.4919/build.log for details. Retry with --force to force install it.
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \q
$ psql postgres
psql (14.2)
Type "help" for help.

template1=# \du
                                      List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+-----------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {}

template1=#
\q
$ createuser postgres	←☆ユーザの追加。
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \du
                                      List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+-----------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {}
 postgres        |                                                            | {}	←☆追加された。

postgres=#
\q
$ cpanm DBD::Pg
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
Configuring DBD-Pg-3.15.1 ... OK
Building and testing DBD-Pg-3.15.1 ... 2022-03-01 21:24:37.623 JST [5902] ERROR:  permission denied for database postgres
2022-03-01 21:24:37.623 JST [5902] STATEMENT:  CREATE SCHEMA dbd_pg_testschema	←☆エラーの内容が変わった。
FAIL
! Installing DBD::Pg failed. See /Users/asakunotomohiro/.cpanm/work/1646137467.5464/build.log for details. Retry with --force to force install it.
$
```

以下、上記の続き。
```terminal
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# create schema dbd_pg_testschema;	←☆スキーマの作成。
CREATE SCHEMA
postgres=# \dn
           List of schemas
       Name        |      Owner
-------------------+-----------------
 dbd_pg_testschema | asakunotomohiro
 public            | asakunotomohiro
(2 rows)

postgres=# \q
$ cpanm DBD::Pg
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
Configuring DBD-Pg-3.15.1 ... OK
Building and testing DBD-Pg-3.15.1 ... 2022-03-01 22:02:32.347 JST [6699] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:32.347 JST [6699] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:32.798 JST [6702] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:32.798 JST [6702] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:33.049 JST [6704] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:33.049 JST [6704] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:33.293 JST [6706] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:33.293 JST [6706] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:33.541 JST [6708] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:33.541 JST [6708] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:33.768 JST [6710] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:33.768 JST [6710] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:34.005 JST [6712] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:34.005 JST [6712] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:34.234 JST [6714] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:34.234 JST [6714] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:34.473 JST [6716] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:34.473 JST [6716] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:34.723 JST [6718] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:34.723 JST [6718] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:34.971 JST [6720] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:34.971 JST [6720] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:35.201 JST [6722] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:35.201 JST [6722] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:35.470 JST [6724] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:35.470 JST [6724] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:02:35.715 JST [6726] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:02:35.715 JST [6726] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
FAIL
! Installing DBD::Pg failed. See /Users/asakunotomohiro/.cpanm/work/1646139742.6259/build.log for details. Retry with --force to force install it.
$
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \dn
           List of schemas
       Name        |      Owner
-------------------+-----------------
 dbd_pg_testschema | asakunotomohiro
 public            | asakunotomohiro
(2 rows)

postgres=# ALTER SCHEMA dbd_pg_testschema OWNER TO postgres;	←☆スキーマの名前変更。
ALTER SCHEMA
postgres=# \dn
           List of schemas
       Name        |      Owner
-------------------+-----------------
 dbd_pg_testschema | postgres
 public            | asakunotomohiro
(2 rows)

postgres=# \q
$ cpanm DBD::Pg
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
Configuring DBD-Pg-3.15.1 ... OK
Building and testing DBD-Pg-3.15.1 ... 2022-03-01 22:06:59.714 JST [7270] ERROR:  permission denied for database postgres
2022-03-01 22:06:59.714 JST [7270] STATEMENT:  CREATE SCHEMA dbd_pg_testschema	←☆スキーマの名前を変えたら駄目だったようだ。
FAIL
! Installing DBD::Pg failed. See /Users/asakunotomohiro/.cpanm/work/1646140011.6831/build.log for details. Retry with --force to force install it.
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \dn	←☆ロールに従った箇所に移動する？
     List of schemas
  Name  |      Owner
--------+-----------------
 public | asakunotomohiro
(1 row)

postgres=# \q
$
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \du
                                      List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+-----------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {}
 postgres        |                                                            | {}

postgres=# GRANT postgres TO asakunotomohiro;	←☆権限を付与？
GRANT ROLE
postgres=# \du
                                       List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+------------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {postgres}	←☆何か付いた。
 postgres        |                                                            | {}

postgres=# CREATE ROLE postgres CREATEDB;	←☆データベース作成権限付与・・・失敗。
2022-03-01 22:36:39.658 JST [8532] ERROR:  role "postgres" already exists
2022-03-01 22:36:39.658 JST [8532] STATEMENT:  CREATE ROLE postgres CREATEDB;
ERROR:  role "postgres" already exists
postgres=# \q
$
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \du	←☆postgresユーザ不在。
                                      List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+-----------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {}

postgres=# CREATE ROLE postgres CREATEDB;	←☆ユーザ作成。
CREATE ROLE
postgres=# \du
                                      List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+-----------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {}
 postgres        | Create DB, Cannot login                                    | {}	←☆postgresユーザがいる。

postgres=# GRANT postgres TO asakunotomohiro;	←☆スーパユーザに属させる？
GRANT ROLE
postgres=# \du
                                       List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+------------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {postgres}	←☆何か付いた。
 postgres        | Create DB, Cannot login                                    | {}	←☆ログイン権限なし。

postgres=# \q
$ cpanm DBD::Pg
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
Configuring DBD-Pg-3.15.1 ... OK
Building and testing DBD-Pg-3.15.1 ... 2022-03-01 22:46:18.070 JST [9159] FATAL:  role "postgres" is not permitted to log in
2022-03-01 22:46:18.074 JST [9160] FATAL:  role "postgres" is not permitted to log in
FAIL
! Installing DBD::Pg failed. See /Users/asakunotomohiro/.cpanm/work/1646142368.8723/build.log for details. Retry with --force to force install it.
$
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \du
                                       List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+------------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {postgres}
 postgres        | Create DB, Cannot login                                    | {}

postgres=# ALTER ROLE postgres LOGIN;	←☆ログイン権限付与。
ALTER ROLE
postgres=# \du
                                       List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+------------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {postgres}
 postgres        | Create DB                                                  | {}	←☆ログイン可能になったようだ。

postgres=# \q
$ cpanm DBD::Pg
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
Configuring DBD-Pg-3.15.1 ... OK
Building and testing DBD-Pg-3.15.1 ... 2022-03-01 22:48:48.490 JST [9697] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:48.490 JST [9697] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:49.118 JST [9700] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:49.118 JST [9700] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:49.445 JST [9702] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:49.445 JST [9702] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:49.783 JST [9704] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:49.783 JST [9704] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:50.102 JST [9706] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:50.102 JST [9706] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:50.448 JST [9708] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:50.448 JST [9708] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:50.787 JST [9710] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:50.787 JST [9710] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:51.185 JST [9713] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:51.185 JST [9713] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:51.556 JST [9719] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:51.556 JST [9719] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:51.919 JST [9721] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:51.919 JST [9721] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:52.250 JST [9724] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:52.250 JST [9724] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:52.588 JST [9726] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:52.588 JST [9726] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:52.956 JST [9728] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:52.956 JST [9728] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
2022-03-01 22:48:53.279 JST [9730] ERROR:  must be owner of schema dbd_pg_testschema
2022-03-01 22:48:53.279 JST [9730] STATEMENT:  DROP SCHEMA dbd_pg_testschema CASCADE
FAIL
! Installing DBD::Pg failed. See /Users/asakunotomohiro/.cpanm/work/1646142518.9256/build.log for details. Retry with --force to force install it.
$
$ psql postgres
psql (14.2)
Type "help" for help.

postgres=# \du
                                       List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+------------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {postgres}
 postgres        | Create DB                                                  | {}

postgres=# CREATE ROLE postgres CREATEROLE;	←☆ロール作成権限付与失敗。
2022-03-01 22:52:23.346 JST [9890] ERROR:  role "postgres" already exists
2022-03-01 22:52:23.346 JST [9890] STATEMENT:  CREATE ROLE postgres CREATEROLE;
ERROR:  role "postgres" already exists
postgres=# CREATE ROLE postgres PASSWORD '1234';	←☆パスワード権限付与失敗。
2022-03-01 22:53:00.211 JST [9890] ERROR:  role "postgres" already exists
2022-03-01 22:53:00.211 JST [9890] STATEMENT:  CREATE ROLE postgres PASSWORD '1234';
ERROR:  role "postgres" already exists
postgres=# CREATE ROLE postgres SUPERUSER;	←☆スーパユーザ権限付与失敗。
2022-03-01 22:53:37.219 JST [9890] ERROR:  role "postgres" already exists
2022-03-01 22:53:37.219 JST [9890] STATEMENT:  CREATE ROLE postgres SUPERUSER;
ERROR:  role "postgres" already exists
postgres=# \du
                                       List of roles
    Role name    |                         Attributes                         | Member of
-----------------+------------------------------------------------------------+------------
 asakunotomohiro | Superuser, Create role, Create DB, Replication, Bypass RLS | {postgres}
 postgres        | Create DB                                                  | {}

postgres=# \q
$
```
断念。  
本格的に調べる必要がある・・・それには、PostgreSQL専用書籍が必要と言うこと。  

何をやっている？
```terminal
$ cpanm DBD::SQLite
--> Working on DBD::SQLite
Fetching http://www.cpan.org/authors/id/I/IS/ISHIGAKI/DBD-SQLite-1.70.tar.gz ... OK
Configuring DBD-SQLite-1.70 ... OK
Building and testing DBD-SQLite-1.70 ... OK
Successfully installed DBD-SQLite-1.70
1 distribution installed
$
```
欲しくないドライバがインストールできたぞ。  

解決法方法が全く分からない。  
しかたないため、Makefileからインストールをしようとしたが、ここでもこける。  
```terminal
$ perl Makefile.PL
Configuring DBD::Pg 3.15.1
Path to pg_config?
No POSTGRES_HOME defined, cannot find automatically
$ export POSTGRES_HOME=/usr/local/pgsql
$ export POSTGRES_DATA='$HOME/docker作成データ/'
$ export POSTGRES_INCLUDE=/usr/local/pgsql/include
$ export POSTGRES_LIB=/usr/local/pgsql/lib
$ perl Makefile.PL
Configuring DBD::Pg 3.15.1
Path to pg_config?
PostgreSQL version: 0 (default port: 0)
　　　・
　　　・
　　　・
==> Searching for a previously deleted formula (in the last month)...
Error: No previously deleted formula found.
==> Searching taps on GitHub...
Error: No formulae found in taps.
$
```
前回と同じになった。  

ゆえに、本物をインストールした。
```terminal
$ brew install postgresql
Warning: You are using macOS 10.14.
We (and Apple) do not provide support for this old version.
　　　・
　　　・
　　　・
  brew services restart postgresql
Or, if you don't want/need a background service you can just run:
  /usr/local/opt/postgresql/bin/postgres -D /usr/local/var/postgres
$
```
あぁこれをしてしまっては、私の完全なる敗北だ。  

さらに敗北感を味わうのは、何の意味も成さなかったこと。
```terminal
$ cpanm DBD::Pg
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz ... OK
　　　・
　　　・
　　　・
Searching DBD::Pg () on cpanmetadb ...
--> Working on DBD::Pg
Fetching http://www.cpan.org/authors/id/T/TU/TURNSTEP/DBD-Pg-3.15.1.tar.gz
-> OK
Unpacking DBD-Pg-3.15.1.tar.gz
　　　・
　　　・
　　　・
Writing Makefile for DBD::Pg
Writing MYMETA.yml and MYMETA.json
-> OK
　　　・
　　　・
　　　・
# Adjusted:                   initdb
# Error was: Unix-domain socket path ".cpanm/work/1645798310.2394/DBD-Pg-3.15.1/dbdpg_test_database/data/socket/.s.PGSQL.5440" is too long (maximum 103 bytes) at t/dbdpg_test_setup.pl line 608.
Bailout called.  Further testing stopped:  Cannot continue: connection failed
FAILED--Further testing stopped: Cannot continue: connection failed
make: *** [test_dynamic] Error 255
-> FAIL Installing DBD::Pg failed. See .cpanm/work/1645798310.2394/build.log for details. Retry with --force to force install it.
$
```
まだやることあるのか・・・辛い。  

</details>

<a name="practicalusesqlDBIconnectanddisconnectmysqlconnect"></a>
<details><summary>MySQL導入失敗。</summary>

ここの項目ボツ。  

#### MySQL接続テスト。
MySQL用のDBDをインストールしていない場合、接続に失敗する(当たり前)。  
そのため、以下、導入。
```terminal
$ cpanm DBD::mysql
--> Working on DBD::mysql
Fetching http://www.cpan.org/authors/id/D/DV/DVEEDEN/DBD-mysql-4.050.tar.gz ... OK
　　　・
　　　・
　　　・
Successfully installed Devel-CheckLib-1.14
Configuring DBD-mysql-4.050 ... N/A
! Configure failed for DBD-mysql-4.050. See /Users/asakunotomohiro/.cpanm/work/1645802437.3658/build.log for details.
3 distributions installed
$
```
こちらは[PostgreSQL](#practicalusesqlDBIconnectanddisconnectpostgresqlconnect)と比べてすんなり完了および成功した。  
よかった。  
しかし、接続できない状況は変わらず・・・困った。  
通常であれば、**@INC**に入っているはずなのだが、インストール成功しているのに入っていないと言うこと？  
Path通しが出来ていない？  

よく分からず、Perlのみで構成されたドライバをインストールした。
```terminal
$ cpanm DBD::mysqlPP
--> Working on DBD::mysqlPP
Fetching http://www.cpan.org/authors/id/T/TS/TSUCCHI/DBD-mysqlPP-0.07.tar.gz ... OK
　　　・
　　　・
　　　・
Building and testing DBD-mysqlPP-0.07 ... OK
Successfully installed DBD-mysqlPP-0.07
3 distributions installed
$
```
これを導入後、`DBI->data_sources("mysqlPP");`を実行してもエラーが発生しなかった。  
導入前に試していないのでなんとも言えないが、**mysql**ではだめだった。  
PostgreSQL用の**Pg**・**PgPP**も駄目だった(ドライバインストールが出来ないのだから当たり前だが)。  

以下、プログラム実行例。
```perl
use v5.24;
use DBI;

sub main() {
	my @databases = DBI->data_sources("mysqlPP");
	foreach my $source ( @databases ) {
		say "$source";	# dbi:mysqlPP:
	}
}
main();
```
これは、上記の[データソース名](#practicalusesqlDBIdatasource)での実行を個別指定したプログラムになる。  
</details>

**DBD::SQLite**は全てのものをディストリビューションに含んでいると言うことは、これ以外で用意するものがないと言うことか。  
素晴らしいな。  

以下、データベースと言う名のファイルへの接続。
```perl
use v5.24;
use DBI;

sub main() {
	my $databasefilename = '../../Perl-sqlDBI作成データ/sqlite.db';
	my $dbh = DBI->connect(
			"dbi:SQLite:database=$databasefilename",
			"",	# ユーザ名。
			"",	# パスワード。
			{'RaiseError' => 1},
		) or die "接続失敗。";
}
main();
```
これだけで、指定場所に**sqlite.db**ファイルが作られた。  
で、ユーザ名やパスワード欄が空なまま作られたのだが、これでいいのか？  

以下、上記で接続したデータベースを切断する。
```perl
my $rc = $dbh->disconnect() or warn "$dbhからの切断失敗\n";
```
SQLiteなので、本当に切断できるのか不安だ。  
しかし、本来プログラムが終了する直前まで接続するのがCPUを無駄遣いしなくて済むらしいから気にする必要は無いのかもね。

<a name="practicalusesqlDBIconnectanddisconnectsqliteconnectfeature"></a>
※ファイルへの書き込みをデータベースとしているため、ユーザ権限という概念が存在しない。  
また、以下にSQLiteの特徴を挙げる。  

* SQLiteでできること。  
  SQLコマンドはSQL92に準拠している。  
  * テーブル  
  * ビュー  
  * インデックス  
  * トランザクション  
  * トリガーの一部  
  * 主キー・外部キーなどのフィールド制約  
  * 自動番号付与  

* SQLiteでできないこと。  
  * トリガーの一部機能  
  * フィールドの追加以外のAlter Tableコマンド  
  * 右外部結合及び完全外部結合  
    ※外部結合(OuterJoin)および和集合演算(Union)などはできる。  
  * ビューへの書き込み  
  * GrantおよびRevokeコマンド  


<a name="practicalusesqlDBIerrorhandling"></a>
### エラー処理
DBIのエラー処理は、例外を用いることで簡単に原因追及できるようになっている。  
自動メッセージ発行後、**warn()**・**die()** のどちらかを実行する。  

以下、プログラム。
```perl
use v5.24;
use DBI;

sub main() {
	# データベース(ファイル)名定義。
	my $database = '../../Perl-sqlDBI作成データ/sqlite.db';

	my %option = (	# 警告レベルメッセージ出力なし。
			PrintError => 0,	# warn経由でエラー報告無し。
			RaiseError => 0,	# die経由でエラー報告無し。
		);

	my $dbh1 = DBI->connect(
			"dbi:SQLite:database=$database",
			"",	# ユーザ名。
			"",	# パスワード。
			\%option,
		) or die "接続失敗($database)。";
	$dbh1->{PrintError} = 1;	# 警告レベルの自動エラー報告を有効にする。

	my $sth = $dbh1->prepare('select * from hoge')
		or die "SQL文の準備失敗。";
		# DBD::SQLite::db prepare failed: no such table: hoge at エラー処理(SQLite版).pl line 22.	←☆20行目の警告レベル設定を変更していない場合、このメッセージは出力されず、自前で用意したメッセージだけが出る(以下の1行のみ)。
		# SQL文の準備失敗。 at エラー処理(SQLite版).pl line 22.

	$sth->execute
		or die "SQL文の実行失敗。";

	#my @selectret = $sth->fetchrow_array();	# セレクト文の結果取得。

	unlink $database or warn "ファイル削除失敗($!)。";	# 上記の処理でプログラムが終了しているため、後始末が行われない。
	my $rc = $dbh1->disconnect
			or warn "$databaseからの切断失敗\n";
	say "$rc";	# 1
}
main();
```
後始末を行うためにもオブジェクト指向プログラミングが有効なのだろう。  
今回は、エラーを発生させるために、わざわざ警告レベルメッセージを抑止後、データベースへの接続成功後に有効化した。  
今回作成した限りでは、接続自体も失敗する可能性があるため、最初から有効にしておくのが良いだろう(当たり前だろうが)。  

※基本的に、**PrintError**は、標準で有効化されている。  
あとは、**RaiseError**を手動で有効化すれば良い。  

* 組み合わせ。
  * PrintError => X	←☆warn経由でエラー報告有無の設定。
  * RaiseError => X	←☆die経由でエラー報告有無の設定。
  * dir処理あり。  

<details><summary>展開。</summary>

以下、**PrintError(0)**・**RaiseError(0)**
```perl
    # 略。
PrintError => 0,	# warn経由でエラー報告無し。
RaiseError => 0,	# die経由でエラー報告無し。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge')
	or die "SQL文の準備失敗。";
```

以下、出力結果。
```terminal
SQL文の準備失敗。 at XXXX.pl line xx.
```

以下、**PrintError(1)**・**RaiseError(0)**
```perl
PrintError => 1,	# warn経由でエラー報告有り。
RaiseError => 0,	# die経由でエラー報告無し。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge')
	or die "SQL文の準備失敗。";
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
SQL文の準備失敗。 at XXXX.pl line xx.
```

以下、**PrintError(0)**・**RaiseError(1)**
```perl
PrintError => 0,	# warn経由でエラー報告無し。
RaiseError => 1,	# die経由でエラー報告有り。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge')
	or die "SQL文の準備失敗。";
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
```

以下、**PrintError(1)**・**RaiseError(1)**
```perl
PrintError => 1,	# warn経由でエラー報告有り。
RaiseError => 1,	# die経由でエラー報告有り。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge')
	or die "SQL文の準備失敗。";
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
```
両方有効にするのはきついな。  

</details>

* 組み合わせ。
  * PrintError => X	←☆warn経由でエラー報告有無の設定。
  * RaiseError => X	←☆die経由でエラー報告有無の設定。
  * prepareメソッド実行にdir処理なし。  

<details><summary>展開。</summary>

以下、**PrintError(0)**・**RaiseError(0)**
```perl
PrintError => 0,	# warn経由でエラー報告なし。
RaiseError => 0,	# die経由でエラー報告なし。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge');	←☆こちらにdieがない。
$sth->execute
	or die "SQL文の実行失敗。";
```

以下、出力結果。
```terminal
Can't call method "execute" on an undefined value at XXXX.pl line xx.
```

以下、**PrintError(0)**・**RaiseError(1)**
```perl
PrintError => 0,	# warn経由でエラー報告なし。
RaiseError => 1,	# die経由でエラー報告有り。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge');	←☆こちらにdieがない。
$sth->execute
	or die "SQL文の実行失敗。";
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
```

以下、**PrintError(1)**・**RaiseError(0)**
```perl
PrintError => 1,	# warn経由でエラー報告有り。
RaiseError => 0,	# die経由でエラー報告なし。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge');	←☆こちらにdieがない。	←☆こちらにdieがない。
$sth->execute
	or die "SQL文の実行失敗。";
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
Can't call method "execute" on an undefined value at XXXX.pl line xx.
```

以下、**PrintError(1)**・**RaiseError(1)**
```perl
PrintError => 1,	# warn経由でエラー報告有り。
RaiseError => 1,	# die経由でエラー報告有り。
}
    # 略。
my $sth = $dbh1->prepare('select * from hoge');	←☆こちらにdieがない。
$sth->execute
	or die "SQL文の実行失敗。";
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
```
両方有効にするのはきついな。  

</details>

* 組み合わせ。
  * PrintError => X	←☆warn経由でエラー報告有無の設定。
  * RaiseError => X	←☆die経由でエラー報告有無の設定。
  * どのメソッド実行にもdir処理およびwarn処理なし。  

<details><summary>展開。</summary>

以下、**PrintError(0)**・**RaiseError(0)**
```perl
PrintError => 0,	# warn経由でエラー報告なし。
RaiseError => 0,	# die経由でエラー報告なし。
}
    # 略(ここ以降die及びwarnなし)。
```

以下、出力結果。
```terminal
Can't call method "execute" on an undefined value at XXXX.pl line xx.
```

以下、**PrintError(0)**・**RaiseError(1)**
```perl
PrintError => 0,	# warn経由でエラー報告なし。
RaiseError => 1,	# die経由でエラー報告有り。
}
    # 略(ここ以降die及びwarnなし)。
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
```

以下、**PrintError(1)**・**RaiseError(0)**
```perl
PrintError => 1,	# warn経由でエラー報告有り。
RaiseError => 0,	# die経由でエラー報告なし。
}
    # 略(ここ以降die及びwarnなし)。
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
Can't call method "execute" on an undefined value at XXXX.pl line xx.
```

以下、**PrintError(1)**・**RaiseError(1)**
```perl
PrintError => 1,	# warn経由でエラー報告有り。
RaiseError => 1,	# die経由でエラー報告有り。
}
    # 略(ここ以降die及びwarnなし)。
```

以下、出力結果。
```terminal
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
DBD::SQLite::db prepare failed: no such table: hoge at XXXX.pl line xx.
```
どんな状況だろうが、両方を有効化している場合は、2つ同じのが出る訳ね。  

</details>

デフォルト値のままでも問題なさそうだな(勉強ならばってことだけど)。  
PrintError => 1	←☆warn経由でエラー報告有り。  
RaiseError => 0	←☆die経由でエラー報告なし。  

ゆくゆくは、デフォルト値を入れ替える。  
PrintError => 0	←☆warn経由でエラー報告なし。  
RaiseError => 1	←☆die経由でエラー報告有り。  
そして、独自のエラーチェック処理を入れる。  

プログラム実行時のエラーで、終了させたくない場合は、両方をOffにし、独自のエラーチェック処理で作業が継続できるようにうまく立ち回れるプログラムにする必要があると言うこと。  


<a name="practicalusesqlDBIerrorhandlingdiagnose"></a>
#### エラー診断
エラーが出るだけでは心許ない。  
そのため、詳細な内容は、以下のメソッドで取得できる。  

* エラー診断用メソッド。  
  このメソッドは、ハンドル変数に利用するもの(connectメソッドの戻り値から利用する・prepareメソッドの戻り値から利用するなど)。  
  * err  
    エラー発生に関するエラー番号が返ってくる。  
    データベース依存になるため、無駄な番号の場合もあり、当てにしない方が良い。  
  * errstr  
    上記errで返される番号に紐付いたエラーメッセージが返ってくるため、一応は役に立つようだ。  
  * state  
    SQLSTATEの5文字エラー文字列が返ってくるため、あまり役に立たないようだ。  

以下、使用例）
```perl
use v5.24;
use DBI;

sub main() {
	# データベース(ファイル)名定義。
	my $permissions = "0755";	# このまま使う場合、10進数と解釈される(8進数に置き換える必要がある)。
	my $dirname = 'testDBDir';
	my $database = "./$dirname/sqlite.db";
	mkdir $dirname, 0555 or warn "ディレクトリ($dirname)作成失敗($!)。";
	#say "ディレクトリ作成失敗($!)。" if( -d $dirname );

	my %option = (	# 警告レベルメッセージ出力なし。
			PrintError => 0,	# warn経由でエラー報告無し。
			RaiseError => 0,	# die経由でエラー報告無し。
		);

	my $dbh1 = '接続用';
	my $err = eval{
		$dbh1 = DBI->connect(	←☆ここ。
			"dbi:SQLite:database=$database",
			"",	# ユーザ名。
			"",	# パスワード。
			\%option,
		) or die "接続失敗(" . $DBI::errstr . ")。";	←☆ここ。
	};
	print "DBI->connect失敗：$@";	# DBI->connect失敗：接続失敗(unable to open database file)。 at XXXX.pl line 19.	←☆これ。

	my $rc = '切断用';
	$err = eval{
		$rc = $dbh1->disconnect
			or warn "$databaseからの切断失敗(" . $dbh1->errstr . ")。";
	};
	print "$rc-$@";	# 切断用-Can't call method "disconnect" on an undefined value at XXXX.pl line 30.
	#unlink $database or warn "ファイル削除失敗($!)。";	←☆そもそもファイルが作られない(権限が無いため)。
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
	#say "ディレクトリ削除失敗($!)。" if( -d $dirname );	# ディレクトリが存在すると言うこと。
}
main();
```
[eval(エラートラップ)](#practicaluseevalexceptionhandling)での対処により、ディレクトリ削除まで出来るようにしている。  

<a name="practicalusesqlDBIerrorhandlingdiagnoseprogram"></a>
<details><summary>正常に動くプログラム。</summary>

```perl
use v5.24;
use DBI;

sub main() {
	# データベース(ファイル)名定義。
	my $database = './sqlite.db';

	my %option = (	# 警告レベルメッセージ出力なし。
			PrintError => 0,	# warn経由でエラー報告無し。
			RaiseError => 0,	# die経由でエラー報告無し。
		);

	my $dbh1 = DBI->connect(
			"dbi:SQLite:database=$database",
			"",	# ユーザ名。
			"",	# パスワード。
			\%option,
		) or die "接続失敗(" . $DBI::errstr . ")。";

	my $sth = $dbh1->do('create table hoge( boo INTEGER, bar varchar(20) )')
		or die "テーブル作成失敗(" . $dbh1->errstr . ")。";

	#my $sth = $dbh1->do('insert into hoge (boo, bar) values ("ほげ", "ぼげぇ〜");')
	#	or die "データ挿入失敗(" . $dbh1->errstr . ")。";
	my $sth = $dbh1->prepare('insert into hoge (boo, bar) values (?, ?);')
		or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute('ほげ', 'ぼげぇ〜')
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";

	my $sth = $dbh1->prepare('select * from hoge')
		or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";

	# 以下、1レコード文のみ取得しているため、本来ならば、whileで全データを総なめする必要がある。
	my @table = $sth->fetchrow_array();
	say "テーブル内容：@table";	# ほげ ぼげぇ〜

	$sth->finish();	# 強制的にフェッチを切断した(切断しない場合、下記のエラーが発生する)。
			# DBI::db=HASH(0x7f86fc964878)->disconnect invalidates 1 active statement handle (either destroy statement handles or call finish on them before disconnecting) at XXXX.pl line xx.
	my $rc = $dbh1->disconnect
			or warn "$databaseからの切断失敗(" . $dbh1->errstr . ")。";
	say "$rc";	# 1
	unlink $database or warn "ファイル削除失敗($!)。";
}
&main();
```
本来であれば、取得したデータを使う必要があるのだろうが、今回は強制切断により、接続を中止した。  

</details>

**$dbh1->errstr**の出力用プログラム(上記からプログラム抜粋)。
```perl
my $sth = $dbh1->do('create table hoge')
	or die "テーブル作成の準備失敗(" . $dbh1->errstr . ")。";
	# テーブル作成の準備失敗(incomplete input)。 at エラー処理(SQLite版).pl line 20.
```

**$sth->errstr**の出力用プログラム(上記からプログラム抜粋)。
```perl
my $sth = $dbh1->do('insert into hoge (boo, bar) values ("ほげ", "ぼげぇ〜");')
	or die "データ挿入失敗(" . $dbh1->errstr . ")。";	←☆ここ。
	# データ挿入失敗(no such table: hoge)。 at エラー処理(SQLite版).pl line 23.	←☆これ。
```


<a name="practicalusesqlDBIutilitymethodandfunction"></a>
### ユーティリティメソッドと関数
今後のデータベース処理に対して有用なメソッドなどがある。  

* 有用メソッド例）  
  * [クォートメソッド。](#practicalusesqlDBIutilitymethodandfunctionquote)  
  * [数値テスト。](#practicalusesqlDBIutilitymethodandfunctionquotenumerical)  
  * [DBI動作追跡。](#practicalusesqlDBIutilitymethodandfunctiondbitracking)  
  * [文字列整形。](#practicalusesqlDBIutilitymethodandfunctionplasticsurgery)  


<a name="practicalusesqlDBIutilitymethodandfunctionquote"></a>
#### クォートメソッド
文字列をクォートし、文字列内に含まれる特殊記号をエスケープする。  
これは、エスケープ処理などは、データベースに依存するため、必要メソッドに渡すだけでそれらを行ってくれる優れた機能。  
様式：
`$dbh->quote( $string );`  
この **$string** に、**I don't want to die**などがあり、シングルクォートをエスケープしてくれるというわけ。  

todo:
データベースにデータを入れてから挙動を確認すること。  


<a name="practicalusesqlDBIutilitymethodandfunctionquotenumerical"></a>
#### 数値テスト
数値らしいものを判定する関数に、looks\_like\_numberがある。  
上記クォートメソッドでクォートするかどうかの判断に役立つそうだ。

以下、プログラム。
```perl
use v5.24;
use DBI;

sub main() {
	my @values = (
			20220228,
			undef,
			'本日は晴天なり。',
			0x0F,
			'hoge',
			'0x0F',
		);
	my @numbers = DBI::looks_like_number( @values );
	while (my ($index, $value) = each @numbers) {
		print "values[$index]--->「";
		if( defined $value ) {
			if( $numbers[$index] ) {
				say "$values[$index]」は数値。";
			}
			else{
				say "$values[$index]」は文字列。";
			}
		}
		else{
			say "undef」。";
		}
	}
}
main();
```

以下、実行結果。
```terminal
values[0]--->「20220228」は数値。
values[1]--->「undef」。
values[2]--->「本日は晴天なり。」は文字列。
values[3]--->「15」は数値。
values[4]--->「hoge」は文字列。
values[5]--->「0x0F」は文字列。
```


<a name="practicalusesqlDBIutilitymethodandfunctiondbitracking"></a>
#### DBI動作追跡
様式：
`DBI->trace()`  

出力内容は、
**->** から始まる行ならば、メソッドに入ることを示す。  
**<-** から始まる行ならば、メソッドから戻ることを示す。  
また、出力の先頭は半角スペース4分が付与されている。  

|追跡水準|意味|
|:------:|----|
|0|追跡無効。|
|[1](#practicalusesqlDBIutilitymethodandfunctiondbitrackingone)|戻り値とエラーを示しながらDBIメソッドの実行を追跡する。|
|[2](#practicalusesqlDBIutilitymethodandfunctiondbitrackingtwo)|1に加え、出力先を指定する。|
|[3](#practicalusesqlDBIutilitymethodandfunctiondbitrackingthree)|2に加え、より内部的なドライバの追跡情報も示す。|
|[4](#practicalusesqlDBIutilitymethodandfunctiondbitrackingfour)|今まで以上に役立つ詳細な内容を示す。|

上記とは別に、環境変数での設定も可能になっている。  
環境変数名：**DBI\_TRACE**  

|設定値|設定効果|
|:----:|--------|
|1|DBI-\>trace(1);|
|ログファイル名|DBI-\>trace(2, ログファイル名);|
|4=ログファイル名|DBI-\>trace(4, ログファイル名);|
※ログファイル名だけの指定ならば、水準2として動く。  

ちなみに、DBIの部分は、各変数名(**$dbh**・**$sth**など)でも対応可能。  
例）
`$dbh->trace(2);`  


<a name="practicalusesqlDBIutilitymethodandfunctiondbitrackingone"></a>
##### 水準1
何もないより、あったほうがログを出している感が得られる内容(重複表現か？)。  

<details><summary>使用プログラム。</summary>

以下のプログラムを他の水準でも使う。  
```perl
use v5.24;
use DBI;

sub main() {
	my $permissions = "0755";	# このままでは10進数と解釈される(8進数に置き換え必須)。
	my $dirname = 'testDBDir';
	mkdir $dirname, 0755 or warn "ディレクトリ($dirname)作成失敗($!)。";
	my $database = "./$dirname/sqlite.db";

	my %option = (	# 警告レベルメッセージ出力なし。
			PrintError => 0,	# warn経由でエラー報告無し。
			RaiseError => 0,	# die経由でエラー報告無し。
		);

	my $dbh1 = '接続用';
	DBI->trace(1);	# 今回重要な処理。
	my $err = eval{
		$dbh1 = DBI->connect(
			"dbi:SQLite:database=$database",
			"",	# ユーザ名。
			"",	# パスワード。
			\%option,
		) or die "接続失敗(" . $DBI::errstr . ")。";
	};
	print "DBI->connect失敗：$@" if $@;

	my $rc = '切断用';
	$err = eval{
		$rc = $dbh1->disconnect
			or warn "$databaseからの切断失敗(" . $dbh1->errstr . ")。";
	};
	print "$err切断失敗-$@" if $@;
	unlink $database or warn "データベースファイル削除失敗($!)。";
	rmdir $dirname or warn "ディレクトリ削除失敗($!)。";
}
main();
```

</details>

<details><summary>出力結果。</summary>

```terminal
    DBI 1.643-nothread default trace level set to 0x0/1 (pid 87223 pi 0) at DBI動作追跡処理(SQLite版).pl line 16 via DBI動作追跡処理(SQLite版).pl line 36
    -> DBI->connect(dbi:SQLite:database=./testDBDir/sqlite.db, , ****, HASH(0x7fea7d13e218))
    -> DBI->install_driver(SQLite) for darwin perl=5.034000 pid=87223 ruid=501 euid=501
       install_driver: DBD::SQLite version 1.70 loaded from perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/SQLite.pm
    <- install_driver= DBI::dr=HASH(0x7fea7d2e9380)
    <- connect('database=./testDBDir/sqlite.db', '', ...)= ( DBI::db=HASH(0x7fea7d29a770) ) [1 items] at DBI.pm line 679
    <- STORE('RaiseError', 0)= ( 1 ) [1 items] at DBI.pm line 731
    <- STORE('PrintError', 0)= ( 1 ) [1 items] at DBI.pm line 731
    <- STORE('AutoCommit', 1)= ( 1 ) [1 items] at DBI.pm line 731
    <- STORE('Username', '')= ( 1 ) [1 items] at DBI.pm line 734
    <- connected('dbi:SQLite:database=./testDBDir/sqlite.db', '', ...)= ( undef ) [1 items] at DBI.pm line 741
    <- connect= DBI::db=HASH(0x7fea7d29a770)
    <- STORE('dbi_connect_closure', CODE(0x7fea7d01c230))= ( 1 ) [1 items] at DBI.pm line 750
sqlite trace: Closing DB at dbdimp.c line 735
sqlite trace: rc = 0 at dbdimp.c line 737
    <- disconnect= ( 1 ) [1 items] at DBI動作追跡処理(SQLite版).pl line 29
    <- DESTROY(DBI::db=HASH(0x7fea7d29a6c8))= ( undef ) [1 items] at DBI動作追跡処理(SQLite版).pl line 34
    <- disconnect_all= ( '' ) [1 items] at DBI.pm line 758
!   <- DESTROY(DBI::dr=HASH(0x7fea7d2e9380))= ( undef ) [1 items] during global destruction
```

</details>

水準2に比べ、メソッドに入る処理(**->**)が隠れたままになっていること。  


<a name="practicalusesqlDBIutilitymethodandfunctiondbitrackingtwo"></a>
##### 水準2
プログラムは、上記水準1を使い、引数部分を変更するだけ。  
`DBI->trace(2, undef);`  
undefにすることで、出力先をSTDERRにしている。  
ファイル名を設定した場合は、そのファイルに書き出す。  

<details><summary>出力結果。</summary>

```terminal
    DBI 1.643-nothread default trace level set to 0x0/2 (pid 87454 pi 0) at DBI動作追跡処理(SQLite版).pl line 16 via DBI動作追跡処理(SQLite版).pl line 36
    -> DBI->connect(dbi:SQLite:database=./testDBDir/sqlite.db, , ****, HASH(0x7ff90a061a18))
    -> DBI->install_driver(SQLite) for darwin perl=5.034000 pid=87454 ruid=501 euid=501
       install_driver: DBD::SQLite version 1.70 loaded from perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/SQLite.pm
    <- install_driver= DBI::dr=HASH(0x7ff90b1d9b80)
    -> connect for DBD::SQLite::dr (DBI::dr=HASH(0x7ff90b1d9b80)~0x7ff90b1da7b0 'database=./testDBDir/sqlite.db' '' **** HASH(0x7ff90a073ef8))
    <- connect= ( DBI::db=HASH(0x7ff90b18c7b8) ) [1 items] at DBI.pm line 679
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c710)~INNER 'RaiseError' 0)
    <- STORE= ( 1 ) [1 items] at DBI.pm line 731
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c710)~INNER 'PrintError' 0)
    <- STORE= ( 1 ) [1 items] at DBI.pm line 731
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c710)~INNER 'AutoCommit' 1)
    <- STORE= ( 1 ) [1 items] at DBI.pm line 731
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c710)~INNER 'Username' '')
    <- STORE= ( 1 ) [1 items] at DBI.pm line 734
    -> connected in DBD::_::db for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c7b8)~0x7ff90b18c710 'dbi:SQLite:database=./testDBDir/sqlite.db' '' **** HASH(0x7ff90a061a18))
    <- connected= ( undef ) [1 items] at DBI.pm line 741
    <- connect= DBI::db=HASH(0x7ff90b18c7b8)
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c710)~INNER 'dbi_connect_closure' CODE(0x7ff909805430))
    <- STORE= ( 1 ) [1 items] at DBI.pm line 750
    -> disconnect for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c7b8)~0x7ff90b18c710)
sqlite trace: Closing DB at dbdimp.c line 735
sqlite trace: rc = 0 at dbdimp.c line 737
    <- disconnect= ( 1 ) [1 items] at DBI動作追跡処理(SQLite版).pl line 29
    -> DESTROY for DBD::SQLite::db (DBI::db=HASH(0x7ff90b18c710)~INNER)
    <- DESTROY= ( undef ) [1 items] at DBI動作追跡処理(SQLite版).pl line 34
    -- DBI::END ($@: , $!: )
    -> disconnect_all for DBD::SQLite::dr (DBI::dr=HASH(0x7ff90b1d9b80)~0x7ff90b1da7b0)
    <- disconnect_all= ( '' ) [1 items] at DBI.pm line 758
!   -> DESTROY in DBD::_::common for DBD::SQLite::dr (DBI::dr=HASH(0x7ff90b1da7b0)~INNER)
!   <- DESTROY= ( undef ) [1 items] during global destruction
```

</details>

水準1に比べて、出力量が増えた。  
倍になった？  


<a name="practicalusesqlDBIutilitymethodandfunctiondbitrackingthree"></a>
##### 水準3
プログラムは、上記水準1を使い、引数部分を変更するだけ。  
`DBI->trace(3, undef);`  
undefにすることで、出力先をSTDERRにしている。  
ファイル名を設定した場合は、そのファイルに書き出す。  

<details><summary>出力結果。</summary>

```terminal
    DBI 1.643-nothread default trace level set to 0x0/3 (pid 87580 pi 0) at DBI動作追跡処理(SQLite版).pl line 16 via DBI動作追跡処理(SQLite版).pl line 36
    -> DBI->connect(dbi:SQLite:database=./testDBDir/sqlite.db, , ****, HASH(0x7fdc15126618))
    -> DBI->install_driver(SQLite) for darwin perl=5.034000 pid=87580 ruid=501 euid=501
       install_driver: DBD::SQLite version 1.70 loaded from perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/SQLite.pm
    <- install_driver= DBI::dr=HASH(0x7fdc152d1f80)
    -> connect for DBD::SQLite::dr (DBI::dr=HASH(0x7fdc152d1f80)~0x7fdc152d2bb0 'database=./testDBDir/sqlite.db' '' **** HASH(0x7fdc15137af8))
sqlite trace: login './testDBDir/sqlite.db' (version 3.36.0) at dbdimp.c line 485
    <- sqlite_collation_needed= ( undef ) [1 items] at SQLite.pm line 141 via  at DBI動作追跡処理(SQLite版).pl line 18
    <- sqlite_create_function= ( 1 ) [1 items] at SQLite.pm line 142 via  at DBI動作追跡処理(SQLite版).pl line 18
    <- sqlite_register_fts3_perl_tokenizer= ( 0 ) [1 items] at SQLite.pm line 143 via  at DBI動作追跡処理(SQLite版).pl line 18
    <- connect= ( DBI::db=HASH(0x7fdc152833b8) ) [1 items] at DBI.pm line 679 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fdc15283310)~INNER 'RaiseError' 0)
    STORE DBI::db=HASH(0x7fdc15283310) 'RaiseError' => 0
    <- STORE= ( 1 ) [1 items] at DBI.pm line 731 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fdc15283310)~INNER 'PrintError' 0)
    STORE DBI::db=HASH(0x7fdc15283310) 'PrintError' => 0
    <- STORE= ( 1 ) [1 items] at DBI.pm line 731 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fdc15283310)~INNER 'AutoCommit' 1)
    <- STORE= ( 1 ) [1 items] at DBI.pm line 731 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fdc15283310)~INNER 'Username' '')
    STORE DBI::db=HASH(0x7fdc15283310) 'Username' => ''
    <- STORE= ( 1 ) [1 items] at DBI.pm line 734 via  at DBI動作追跡処理(SQLite版).pl line 18
    -> connected in DBD::_::db for DBD::SQLite::db (DBI::db=HASH(0x7fdc152833b8)~0x7fdc15283310 'dbi:SQLite:database=./testDBDir/sqlite.db' '' **** HASH(0x7fdc15126618))
    <- connected= ( undef ) [1 items] at DBI.pm line 741 via  at DBI動作追跡処理(SQLite版).pl line 17
    <- connect= DBI::db=HASH(0x7fdc152833b8)
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fdc15283310)~INNER 'dbi_connect_closure' CODE(0x7fdc150053b8))
    STORE DBI::db=HASH(0x7fdc15283310) 'dbi_connect_closure' => CODE(0x7fdc150053b8)
    <- STORE= ( 1 ) [1 items] at DBI.pm line 750 via  at DBI動作追跡処理(SQLite版).pl line 18
    -> disconnect for DBD::SQLite::db (DBI::db=HASH(0x7fdc152833b8)~0x7fdc15283310)
sqlite trace: Closing DB at dbdimp.c line 735
sqlite trace: rc = 0 at dbdimp.c line 737
    <- disconnect= ( 1 ) [1 items] at DBI動作追跡処理(SQLite版).pl line 29 via  at DBI動作追跡処理(SQLite版).pl line 28
    <> DESTROY(DBI::db=HASH(0x7fdc152833b8)) ignored for outer handle (inner DBI::db=HASH(0x7fdc15283310) has ref cnt 1)
    -> DESTROY for DBD::SQLite::db (DBI::db=HASH(0x7fdc15283310)~INNER)
    <- DESTROY= ( undef ) [1 items] at DBI動作追跡処理(SQLite版).pl line 34 via  at DBI動作追跡処理(SQLite版).pl line 34
    -- DBI::END ($@: , $!: )
    -> disconnect_all for DBD::SQLite::dr (DBI::dr=HASH(0x7fdc152d1f80)~0x7fdc152d2bb0)
    <- disconnect_all= ( '' ) [1 items] at DBI.pm line 758 via  at DBI動作追跡処理(SQLite版).pl line 0
!   -> DESTROY in DBD::_::common for DBD::SQLite::dr (DBI::dr=HASH(0x7fdc152d2bb0)~INNER)
!   <- DESTROY= ( undef ) [1 items] during global destruction
!   <> DESTROY for DBI::dr=HASH(0x7fdc152d1f80) ignored (inner handle gone)
```

</details>

水準2の情報に加えて、より内部的なドライバ情報まで含まれている。  
多い。  


<a name="practicalusesqlDBIutilitymethodandfunctiondbitrackingfour"></a>
##### 水準4
プログラムは、上記水準1を使い、引数部分を変更するだけ。  
`DBI->trace(4, undef);`  
undefにすることで、出力先をSTDERRにしている。  
ファイル名を設定した場合は、そのファイルに書き出す。  

<details><summary>出力結果。</summary>

```terminal
    DBI 1.643-nothread default trace level set to 0x0/4 (pid 87767 pi 0) at DBI動作追跡処理(SQLite版).pl line 16 via DBI動作追跡処理(SQLite版).pl line 36
    -> DBI->connect(dbi:SQLite:database=./testDBDir/sqlite.db, , ****, HASH(0x7fb93893e218))
    -> DBI->install_driver(SQLite) for darwin perl=5.034000 pid=87767 ruid=501 euid=501
       install_driver: DBD::SQLite version 1.70 loaded from perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/SQLite.pm
    <- install_driver= DBI::dr=HASH(0x7fb938ae9380)
    -> connect for DBD::SQLite::dr (DBI::dr=HASH(0x7fb938ae9380)~0x7fb938ae9fb0 'database=./testDBDir/sqlite.db' '' **** HASH(0x7fb93894f6f8))
sqlite trace: login './testDBDir/sqlite.db' (version 3.36.0) at dbdimp.c line 485
    -> sqlite_collation_needed for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a7b8)~0x7fb938a9a710 CODE(0x7fb938a6b118))
    <- sqlite_collation_needed= ( undef ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/SQLite.pm line 141 via  at DBI動作追跡処理(SQLite版).pl line 18
    -> sqlite_create_function for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a7b8)~0x7fb938a9a710 'REGEXP' 2 CODE(0x7fb938a6b250))
    <- sqlite_create_function= ( 1 ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/SQLite.pm line 142 via  at DBI動作追跡処理(SQLite版).pl line 18
    -> sqlite_register_fts3_perl_tokenizer for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a7b8)~0x7fb938a9a710)
    <- sqlite_register_fts3_perl_tokenizer= ( 0 ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBD/SQLite.pm line 143 via  at DBI動作追跡処理(SQLite版).pl line 18
    <- connect= ( DBI::db=HASH(0x7fb938a9a7b8) ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 679 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a710)~INNER 'RaiseError' 0)
    STORE DBI::db=HASH(0x7fb938a9a710) 'RaiseError' => 0
    <- STORE= ( 1 ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 731 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a710)~INNER 'PrintError' 0)
    STORE DBI::db=HASH(0x7fb938a9a710) 'PrintError' => 0
    <- STORE= ( 1 ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 731 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a710)~INNER 'AutoCommit' 1)
    <- STORE= ( 1 ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 731 via  at DBI動作追跡処理(SQLite版).pl line 17
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a710)~INNER 'Username' '')
    STORE DBI::db=HASH(0x7fb938a9a710) 'Username' => ''
    <- STORE= ( 1 ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 734 via  at DBI動作追跡処理(SQLite版).pl line 18
    -> connected in DBD::_::db for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a7b8)~0x7fb938a9a710 'dbi:SQLite:database=./testDBDir/sqlite.db' '' **** HASH(0x7fb93893e218))
    <- connected= ( undef ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 741 via  at DBI動作追跡処理(SQLite版).pl line 17
    <- connect= DBI::db=HASH(0x7fb938a9a7b8)
    -> STORE for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a710)~INNER 'dbi_connect_closure' CODE(0x7fb93881c1b8))
    STORE DBI::db=HASH(0x7fb938a9a710) 'dbi_connect_closure' => CODE(0x7fb93881c1b8)
    <- STORE= ( 1 ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 750 via  at DBI動作追跡処理(SQLite版).pl line 18
    -> disconnect for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a7b8)~0x7fb938a9a710)
sqlite trace: Closing DB at dbdimp.c line 735
sqlite trace: rc = 0 at dbdimp.c line 737
    <- disconnect= ( 1 ) [1 items] at DBI動作追跡処理(SQLite版).pl line 29 via  at DBI動作追跡処理(SQLite版).pl line 28
    <> DESTROY(DBI::db=HASH(0x7fb938a9a7b8)) ignored for outer handle (inner DBI::db=HASH(0x7fb938a9a710) has ref cnt 1)
    -> DESTROY for DBD::SQLite::db (DBI::db=HASH(0x7fb938a9a710)~INNER)
    <- DESTROY= ( undef ) [1 items] at DBI動作追跡処理(SQLite版).pl line 34 via  at DBI動作追跡処理(SQLite版).pl line 34
    dbih_clearcom 0x7fb938a9a710 (com 0x7fb938464cb0, type 2) done.

    -- DBI::END ($@: , $!: )
    -> disconnect_all for DBD::SQLite::dr (DBI::dr=HASH(0x7fb938ae9380)~0x7fb938ae9fb0)
    <- disconnect_all= ( '' ) [1 items] at perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/DBI.pm line 758 via  at DBI動作追跡処理(SQLite版).pl line 0
!   -> DESTROY in DBD::_::common for DBD::SQLite::dr (DBI::dr=HASH(0x7fb938ae9fb0)~INNER)
!   <- DESTROY= ( undef ) [1 items] during global destruction
    dbih_clearcom 0x7fb938ae9380 (com 0x7fb9384cd560, type 1) done.

!   <> DESTROY for DBI::dr=HASH(0x7fb938ae9380) ignored (inner handle gone)
```

</details>

さらに役立つ詳細内容が出力されるのは理解した・・・していない。  
これが役立つ情報なのか全く判断できない。  
それほど莫大な量に翻弄されていると言うこと。  


<a name="practicalusesqlDBIutilitymethodandfunctionplasticsurgery"></a>
#### 文字列整形
人間が見やすい形式に整えるメソッド。  

* 種類。  
  * neat()  
    単一スカラー値に作用する。  
  * neat\_list()  
    スカラー値のリストに作用する。  

文字列がクォートされるが、数字やundefはクォートされない。  
また、第2引数に文字数を指定するが、それはクォート文字も含んでの数字になる。  

<a name="practicalusesqlDBIutilitymethodandfunctionplasticsurgeryneat"></a>
以下、neat()の実行。
```perl
use v5.24;
use DBI;

sub main() {
	my $main = "main's neat() 関数";
	say DBI::neat($main);		# 日本語部分が文字化けする。
	say DBI::neat($main, 14);	# 'main's ne...'
	my $main = 20220228 + 1;
	say DBI::neat($main);		# 20220229
	say DBI::neat( undef );		# undef
}
main();
```

<a name="practicalusesqlDBIutilitymethodandfunctionplasticsurgeryneatlist"></a>
以下、neat\_list()の実行。
```perl
use v5.24;
use DBI;

sub main() {
	my $scalar = 'Plastic surgery';
	my @main = ("main's neat() function", '', 20220228+1, undef, $scalar);
	say DBI::neat_list(\@main);					# 'main's neat() function', '', 20220229, undef, 'Plastic surgery'
	say DBI::neat_list(\@main, 10);				# 'main'...', '', 20220229, undef, 'Plast...'
	say DBI::neat_list(\@main, 10, "] >|< [");	# 'main'...'] >|< [''] >|< [20220229] >|< [undef] >|< ['Plast...'
}
main();
```
内部で、neatを呼び出しているようだ(本当に？)。  


<a name="practicalusesqlDBIissuingsimpleinquiry"></a>
### 簡単な問い合わせの発行
DBIを使ってデータベースからデータを取り出すことは、次の4つの段階を繰り返す。  

* データ取り出し。  
  1. 準備段階(prepare)では、SQL文を解析し、有効化したステートメントハンドル(例：$sth)を取得する。  
     `my $sth = $dbh->prepare('select * Table;');`  
     蛇足：[非select文の実行](#practicalusesqlDBInonselectexecution)には、
     `my $sth = $dbh->do('insert into Table(abc) values(20220302);');`
     のように、doメソッドを用いる。  
  1. そのステートメントハンドルが正常な場合、それを使い、SQL文を実行する段階。  
     `$sth->execute();`  
     実行成功の場合の戻り値：true  
     そうでない場合、undef。  
  1. SQL文の実行後、フェッチ(fetch)段階として、ステートメントハンドルを使い、結果を取得する。  
     `my @table = $sth->fetchrow_array();`  
     全データのフェッチにより、終了する(何が終了するの？)。  
     途中で終了する場合は、**finish()**メソッドを使う。
     後からフェッチを再開する場合は、**execute()**をする必要があるとのこと(2つ目の手順)。  
     ※逆行(逆走)できないため、戻る場合は最初からやり直しになる。  
  1. ステートメントハンドルなどを切断する段階。  


<a name="practicalusesqlDBIissuingsimpleinquiryonthefly"></a>
#### 動的なWebサイトの構築
何をすれば良いのか全く分からない。  

todo:
後日調べる。  


<a name="practicalusesqlDBIissuingsimpleinquiryfetch"></a>
#### フェッチ
フェッチ時のデータが無くなり次第、空リストを返す。  
そして、エラーが発生した場合もループ処理を抜け出るため、ループ直後にエラー判定処理を入れておくべし。  

以下、[エラー診断](#practicalusesqlDBIerrorhandlingdiagnose)での[プログラム](#practicalusesqlDBIerrorhandlingdiagnoseprogram)から抜粋。  
```perl
	#my @table = $sth->fetchrow_array();	←☆1レコードのみ出すのは中止。
	my @table = ();
	say "テーブル内容：@table" while @table = $sth->fetchrow_array();	# ほげ ぼげぇ〜	←☆whileで全て抜き出す。
	die "フェッチ作業失敗 $DBI::errstr" if $DBI::err;	←☆ここで確認して大丈夫か？

	#$sth->finish();	# 強制的にフェッチを切断した。	←☆上記で全データ取り出したことにより、強制切断も中止。
	my $rc = $dbh1->disconnect
			or warn "$databaseからの切断失敗(" . $dbh1->errstr . ")。";
```

P119に誤字がある。  
最後の段落に**fetchrow_array**を使わず、**fetchrow_array**を使うことで〜ってある。  
同じやん。  
誤字やん。  
fetchrow\_arrayrefを使えってことでしょうね。  
以下、それを使ったプログラム(抜粋していることは変わらない)。
```perl
	eval{
	my $table = '';
	say "テーブル内容：@{$table}" while $table = $sth->fetchrow_arrayref();	# 配列リファレンスからデータを取り出す。
			# 出力結果：ほげ ぼげぇ〜	←☆配列ではなく、項目ごとに取り出す場合は、以下参照。
	#say "テーブル内容：$table->[0], $table->[1]" while $table = $sth->fetchrow_arrayref();
			# 出力結果：ほげ, ぼげぇ〜	←☆配列なので、左端の項目から0添え字が割り振られるのだろう。
	};
```
配列のリファレンス取得は扱いにくいというか、利便性に欠けそうに思う。  
しかし、通常のフェッチよりは、性能上の利点はある。  

また、ハッシュ版のフェッチ方法もある。  
当然リファレンス利用前提だ。  
以下、そのプログラム(その部分のみ抜粋)。
```perl
	eval{
	my $table = '';
	#say "テーブル内容：$table" while $table = $sth->fetchrow_hashref();	# ハッシュリファレンスからデータを取り出す。
			# 出力結果：HASH(0x7fe61e93f8a8)	←☆項目内容の取り出しは、項目名をキーとする。
	say "テーブル内容：$table->{boo}, $table->{bar}" while $table = $sth->fetchrow_hashref();
			# 出力結果：ほげ, ぼげぇ〜
	};
```
今回は取得に成功したが、データベースによっては、項目名を全て大文字もしくは、全て小文字にする場合がある。  
そのため、事前に小文字に指定するか、もしくは全て大文字に指定しておく方が吉。  

以下、項目名を全て小文字化した作業。
```perl
	eval{
	my $table = '';
	say "テーブル内容：$table->{boo}, $table->{bar}" while $table = $sth->fetchrow_hashref('NAME_lc');
			# 出力結果：ほげ, ぼげぇ〜
	};
```

以下、項目名を全て大文字化した作業。
```perl
	eval{
	my $table = '';
	say "テーブル内容：$table->{BOO}, $table->{BAR}" while $table = $sth->fetchrow_hashref('NAME_uc');
			# 出力結果：ほげ, ぼげぇ〜
	};
```
項目名の大小文字化は性能上何ら影響はないとのこと。  

一番の問題点は、キーは、一意であるため、**id**などのように、他テーブルとの結合で名前が重複する場合、どちらか一方のテーブルの**id**項目のみ取得できる。  
ハッシュリファレンスを使わなければ回避できるはず。  
そんなことせずとも、項目名にエイリアスを付けることで、普通に回避できる。  


<a name="practicalusesqlDBIissuingsimpleinquiryfetchdumpresults"></a>
#### フェッチ-機敏出力
素早くフェッチ後、出力するメソッドは、**dump_results()** を使う。  

以下、それを使ったプログラム(必要箇所のみ[抜粋](#practicalusesqlDBIerrorhandlingdiagnoseprogram))。
```perl
	#$sth->execute('ほげ', 'ぼげぇ〜')	←☆文字化けした。
	$sth->execute('hoge', 'hOgEe')
　　　・
　　　・
　　　・
	my $table = $sth->dump_results();	←☆出力処理がない状態で出力された。
			# 出力結果：
                    'hoge', 'hOgEe'	←☆今回1行のみをテーブルに入れていたため、1行の出力になったが、基本は全レコードを出力する。
                    1 rows
```
これは、内部で[**neat_list**](#practicalusesqlDBIutilitymethodandfunctionplasticsurgeryneatlist)を使っているため、データ転送などに使うものではない。  
ユーザがその場でテーブル内容を確認するためだけに使う開発者向けのメソッド。  

引数に書式を渡すことで、成形した形を出力させる。  
`my $table = $sth->dump_results(5, '\n', ':');`  
※今回1行レコードのみのため、出力結果ほぼ変わらず。  


<a name="practicalusesqlDBIissuingsimpleinquiryfetchfinish"></a>
#### フェッチ-途中退場
ステートメントハンドルは、生きたままになっているため、再利用できる。
※フェッチを中断しただけであって、他のは生きている。  

以下、それを使ったプログラム(必要箇所のみ[抜粋](#practicalusesqlDBIerrorhandlingdiagnoseprogram))。
```perl
	$sth->execute('ほげ1', 'ぼげぇ〜1')	←☆3レコード追加。
	$sth->execute('ほげ2', 'ぼげぇ〜2')
	$sth->execute('ほげ3', 'ぼげぇ〜3')
　　　・
　　　・
　　　・
	eval{
		my $table = '';
		$table = $sth->fetchrow_arrayref();	←☆1レコードのみ取得。
		say "テーブル内容：$table->[0], $table->[1]";
            #テーブル内容：ほげ1, ぼげぇ〜1

		$sth->finish();	# 強制的にフェッチを切断した。

		$sth->execute or die "SQL文の実行失敗(" . $sth->errstr . ")。";	←☆再度SQL文実行(これがない場合、以下のフェッチ処理は動かない)。
		while( $table = $sth->fetchrow_arrayref()){	←☆再度フェッチするため、1レコード目から再開する(切断しているため、続きからの再開ではない)。
			say "テーブル内容：$table->[0], $table->[1]";
                #テーブル内容：ほげ1, ぼげぇ〜1
                #テーブル内容：ほげ2, ぼげぇ〜2
                #テーブル内容：ほげ3, ぼげぇ〜3
		}
	};
```
ピンポイントで1レコードのみ取得した瞬間に切断する場合に、**finish**メソッドを使うようだ。  

また、以下のように、ブロック内で宣言する場合は、ブロックから抜け出た時点で変数が破棄されるため、フェッチが残っていることの警告は出てこない。
```perl
{
	my $sth = $dbh1->prepare('select * from hoge')	←☆新しい変数に代入する(SQL文作成)。
		or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute or die "SQL文の実行失敗(" . $sth->errstr . ")。";	←☆SQL文実行。
	my $table = $sth->fetchrow_arrayref();	←☆フェッチする。
};	←☆フェッチが残っているのだが、このブロックを抜け出た瞬間に、フェッチ作業がなかったことになり、警告は出ない。
```
**fetchrow_\***メソッドでフェッチした直後に、**$sth**などの変数を破棄することでも同様の結果になる。  

todo:
Kids属性及びActiveKids属性を調べる。  


<a name="practicalusesqlDBInonselectexecution"></a>
### 非Select文の実行
Select操作と異なり、データの挿入・削除・更新操作は、1回の実行だけで完結する。  
フェッチ作業は一切不要な状態で処理が完了する。  
そのため、prepare・executeは使わない(冗長だ)。  
そして、今回必要なメソッドは、**do**メソッドになる。  
これを用いることで、上記3種類の操作が可能になる。  

例）
`my $rows = $dbh->do("delete from hoge where boo = 'bar'");`  
※ここで、文字列を[囲んだ](#practicalusesqlDBIutilitymethodandfunctionquote)方が良いのだろう。  

実行結果の戻り値内容は、操作結果の行数もしくはundef(エラーの場合)が返ってくる。  
上記例で、5レコードが削除された場合、**$rows**には、5が格納されている。  
また、操作結果を戻さないデータベースの場合は、**-1**が返る。  
そして、操作結果が0レコードの場合は、**0E0**が返る。  
これは、if文などでは0を偽扱いするため、それを防ぐ目的から純粋な0は返さない。  
エラーの場合のみ、falseになる値を返す。  


<a name="practicalusesqlDBIparameterbinding"></a>
### 文へのパラメタバインド
SQL文に使う文字列を動的に変更するための仕組みのことだろう。  

以下、バインドプログラム例）
```perl
use v5.24;
use DBI;

sub main() {
	# データベース(ファイル)名定義。
	my $database = './sqlite.db';

	my %option = (	# 警告レベルメッセージ出力なし。
			PrintError => 0,	# warn経由でエラー報告無し。
			RaiseError => 0,	# die経由でエラー報告無し。
		);

	my $dbh1 = DBI->connect(
			"dbi:SQLite:database=$database",
			"",	# ユーザ名。
			"",	# パスワード。
			\%option,
		) or die "接続失敗(" . $DBI::errstr . ")。";

	my $sth = '';
	eval{
	$sth = $dbh1->prepare('create table hoge( boo INTEGER, bar varchar(20) )')
		or die "テーブル作成の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute
		or die "テーブル作成失敗(" . $sth->errstr . ")。";
	};
	print "テーブル作成失敗->$@" if $@;

	eval{
	$sth = $dbh1->prepare('insert into hoge (boo, bar) values (?, ?);')
		or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->bind_param(1, 'ほげ');	# quoteメソッドは不要(のように見えて、内部で呼び出している)。
	$sth->bind_param(2, 'ぶぅ');	# quoteメソッドは不要(のように見えて、内部で呼び出している)。
	$sth->execute()	←☆結局は、この処理が必要。
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";
	};
	print "insert作業失敗->$@" if $@;

	eval{
	$sth = $dbh1->prepare('select * from hoge')
		or die "select文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute
		or die "select文の実行失敗(" . $sth->errstr . ")。";
	};
	print "select文実行失敗$@" if $@;

	eval{
	my $table = '';
	say "テーブル内容：$table->[0], $table->[1]"
		while $table = $sth->fetchrow_arrayref();	# 全データ取り出し。
	};
	print "フェッチ作業失敗->$@" if $@;

	eval{
	my $rc = $dbh1->disconnect
		or warn "$databaseからの切断失敗(" . $dbh1->errstr . ")。";
	};
	unlink $database or warn "ファイル削除失敗($!)。";
}
&main();
```
データベース固有のパラメタバインドはあるが、汎用性に欠けているため、今回の方法を用いるのが吉。  

以下、別の方法でのパラメタバインド用プログラム(その部分のみ抜粋)
```perl
$sth = $dbh1->prepare("
		insert into hoge (boo, bar)
		values (?, ?);
	") or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
$sth->execute('ほげ', 'ぼげぇ〜')
```
特に問題なく使える。  
そして、この場合の設定型は、SQL\_VARCHARが付与される。  
この型指定できない問題の回避には、一度パラメタバインドメソッドをかませる必要がある。  
以下、例）
```perl
$sth = $dbh1->prepare("
		insert into hoge (boo, bar)
		values (?, ?);
	") or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
`$sth->bind_param(1, 20220302, SQL_INTEGER);`
$sth->execute(20220302)	←☆数列として扱われる。  
```
素直にパラメタバインドだけで十分に思うが？  

以下、パラメタバインドを使わない場合の埋め込みプログラムその1(その部分のみ抜粋)。
```perl
$sth = $dbh1->prepare('
		insert into hoge (boo, bar)
		values (' . $dbh1->quote('項目1つ目') . ',' . $dbh1->quote('2つ目の項目内容') . ');
	') or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
```
非常に煩わしい。  
これは面倒くさい。  
出力結果：項目1つ目, 2つ目の項目内容  

以下、パラメタバインドを使わない場合の埋め込みプログラムその2(その部分のみ抜粋)。
```perl
my $column1 = '20220302';	←☆数列のみ登録可能。対策以下その3参照。
my $column2 = '12345678';	←☆数列のみ登録可能。対策以下その3参照。
$sth = $dbh1->prepare("
		insert into hoge (boo, bar)
		values ($column1, $column2);
	") or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
```
出力結果：20220302, 12345678  

以下、パラメタバインドを使わない場合の埋め込みプログラムその3(その部分のみ抜粋)。
```perl
	my $column1 = $dbh1->quote('本日は');	←☆文字列は、クォート必須。
	my $column2 = $dbh1->quote('晴天なり。');	←☆文字列は、クォート必須。
	$sth = $dbh1->prepare("
			insert into hoge (boo, bar)
			values ($column1, $column2);
		") or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
```
出力結果：本日は, 晴天なり。  

バインド可能な文字列は、テーブルに対する変化可能な値のみになる。  
要は、**prepare**で解析可能にしておく必要がある。  
具体的には、**FROM**や**WHERE**などの文字をバインド出来ないと言うこと(それに続く文字のみをバインドすること)。  
```perl
$sth = $dbh1->prepare("
		insert into hoge (boo, bar)
		?;	←☆ここをバインド。
    ・
    ・
    ・
$sth->bind_param(1, 'values ($column1, $column2)');	←☆valuesを含めるような書き方は出来ない。
```
**near "?": syntax error**になる。  

型指定する場合は、パラメタバインドの第3引数に型を指定する。  
例）
`$sth->bind_param(1, 20220302, SQL_VARCHAR);`
その時、**use DBI qw(:sql_types);**の呼び出しが必須になる。  
※そもそもどんな型があるのか分からない。  


<a name="practicalusesqlDBIparameterbindinginputoutput"></a>
#### 入出力パラメタのバインド
**bind_param_inout**メソッドを使う。  
しかし、これは、限定されたデータベースのみ利用可能であり、しかも限定された場面でのみ有効なようだ。  
オラクルではできるようだ。  


<a name="practicalusesqlDBIparameterbindingoutputbind"></a>
#### 出力列のバインド
select結果の出力をPerl側の変数に紐付けることで、処理速度が向上する。  
別名バインド列と言う。  

以下、簡単なプログラム例を示す。
```perl
use v5.24;
use DBI;
use DBI qw(:sql_types);

sub main() {
	my $database = './sqlite.db';	# データベース(ファイル)名定義。

	my %option = (	# 警告レベルメッセージ出力なし。
			PrintError => 0,	# warn経由でエラー報告無し。
			RaiseError => 0,	# die経由でエラー報告無し。
		);

	my $dbh1 = DBI->connect(
			"dbi:SQLite:database=$database",
			"",	# ユーザ名。
			"",	# パスワード。
			\%option,
		) or die "接続失敗(" . $DBI::errstr . ")。";

	my $sth = '';
	eval{
	$sth = $dbh1->prepare('create table hoge( boo INTEGER, bar varchar(20) )')
		or die "テーブル作成の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute
		or die "テーブル作成失敗(" . $sth->errstr . ")。";
	};
	print "テーブル作成失敗->$@" if $@;

	eval{
	$sth = $dbh1->prepare("
			insert into hoge (boo, bar)
			values (?, ?);
		") or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute('ほげ1', 'ぼげぇ〜1')
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";
	$sth->execute('ほげ2', 'ぼげぇ〜2')
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";
	$sth->execute('ほげ3', 'ぼげぇ〜3')
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";
	};
	print "insert作業失敗->$@" if $@;

	eval{
	$sth = $dbh1->prepare('select boo from hoge')
		or die "select文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute
		or die "select文の実行失敗(" . $sth->errstr . ")。";
	};
	print "select文実行失敗$@" if $@;

	# 以下、紐付け。
	my ( $boo, );
	$sth->bind_col( 1, \$boo );	←☆この部分。

	eval{
	say "項目内容：$boo" while $sth->fetch;	# 全データ取り出し。	←☆フェッチ方法が簡単になっている。
	};
	print "フェッチ作業失敗->$@" if $@;

	eval{
	my $rc = $dbh1->disconnect
		or warn "$databaseからの切断失敗(" . $dbh1->errstr . ")。";
	};
	unlink $database or warn "ファイル削除失敗($!)。";
}
&main();
```
確実に取得項目が分かっているという場合は、使うべき技法だろう。  
これでは指定項目が増加するたびに紐付け作業が増加する。  
それを1行で収めるのが**bind_columns**メソッドになる。  
以下、使用例）
```perl
my ( $boo, $bar, $hoge, );
$sth->bind_columns( undef, \$boo, \$bar, \$hoge, );
```
※上記の全体プログラムから変更箇所のみ抜粋した。  
また、第1引数は、undef固定なのだが、**DBI 1.08**以降の場合は、省略可能。  
そして、私の環境では省略できた。  


<a name="practicalusesqlDBIparameterbindingmethoddoprepare"></a>
#### doメソッドとprepareメソッドの使い分け。
doメソッドは、簡単にテーブル更新などが出来るようになっているが、処理性能に難があるため、使いどころを間違えた場合、処理速度の足を引っ張ることになるため、注意が必要である。  

doメソッドの様式：
`my $rc = $dbh->do(非select文) || die $dbh->errstr;`  
`my $rc = $dbh->do(非select文, \%attr) || die $dbh->errstr;`  
`my $rv = $dbh->do(非select文, \%attr, @bind_values) || die $dbh->errstr;`  
※select文でも使って構わないが、値を取得することが出来ないため、無駄な処理になる。  
第1引数の部分は、`q{}`で囲むのが良いようだが、どういう意味？  
そのまま使えそうではあるが・・・変数に格納した場合の説明だろうか(その変数に変数を埋め込んでいる場合は`qq{}`を用いる？)。  
executeする必要はなくなるが、何度もdo呼ぶ場合は、prepareとexecuteの組み合わせのほうが効率は良い。  

prepareメソッドの様式：
`my $sth = $dbh->prepare(select文) || die $dbh->errstr;`  
`my $sth = $dbh->prepare(select文, \%attr) || die $dbh->errstr;`  
単純なデータベースエンジン向けに、可搬性の高いプログラムを組む場合は、フェッチ中に次の準備もしくは実行することは避けるべきであり、SQL文の終了用にセミコロン`;`を付けるべきでもないとのこと。  

以下、doメソッドを使った処理速度を低下させるプログラム。
```perl
use v5.24;
use DBI;

sub main() {
	# データベース(ファイル)名定義。
	my $database = './sqlite.db';

	my %option = (	# 警告レベルメッセージ出力なし。
			PrintError => 0,	# warn経由でエラー報告無し。
			RaiseError => 0,	# die経由でエラー報告無し。
		);

	my $dbh1 = DBI->connect(
			"dbi:SQLite:database=$database",
			"",	# ユーザ名。
			"",	# パスワード。
			\%option,
		) or die "接続失敗(" . $DBI::errstr . ")。";

	my $sth = '';
	eval{
	$sth = $dbh1->do('create table hoge( boo INTEGER, bar varchar(20) )')
		or die "テーブル作成失敗(" . $dbh1->errstr . ")。";
	};
	say "$@" if $@;

	my $sth = '';
	eval{
	my @values = qw( 本日は 晴天なり。 );
	while( my ($index, $value) = each @values ){	←☆ここで繰り返している。
		# 以下の処理は、何度もSQL文が準備され、何度も実行され、何度も破棄されている(要は資源の無駄使い)。
		$sth = $dbh1->do("insert into hoge (boo, bar) values (?, ?);", undef, $index, $value)
			or die "データ挿入失敗(" . $dbh1->errstr . ")。";
	}
	};
	say "$@" if $@;

	eval{
	$sth = $dbh1->prepare('select * from hoge')
		or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
	$sth->execute
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";
	};
	say "$@" if $@;

	my @table = ();
	say "テーブル内容：@table" while @table = $sth->fetchrow_array();

	my $rc = $dbh1->disconnect
			or warn "$databaseからの切断失敗(" . $dbh1->errstr . ")。";
	unlink $database or warn "ファイル削除失敗($!)。";
}
&main();
```
上記の資源の無駄遣いをしている箇所は、以下のように修正できる。  
```perl
	my $sth = $dbh1->prepare('insert into hoge (boo, bar) values (?, ?);')	←☆ループの外でSQL文を準備する。
		or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
	eval{
	my @values = qw( 本日は 晴天なり。 );
	while( my ($index, $value) = each @values ){	←☆ここのループ開始部分は変わらない。
	$sth->execute($index, $value)	←☆引数を与え、実行する(無駄がなくなる)。
		or die "SQL文の実行失敗(" . $sth->errstr . ")。";
	}
	};
	say "$@" if $@;
```
無駄かどうかは言われなければ気づかないように思うのだが、慣れれば普通に使い分けできるようになるのだろうか。  
これで処理速度は上がったが、専用ツールに比べれば、当然Perlは遅い。  


<a name="practicalusesqlDBIparameterbindingatomicbatchfetch"></a>
#### アトミックフェッチ処理とバッチフェッチ処理

* 2種類の処理がある。  
  * [アトミックフェッチ処理](#practicalusesqlDBIparameterbindingatomicbatchfetchatomic)  
    1レコードのみ取得する。  
  * [バッチフェッチ処理](#practicalusesqlDBIparameterbindingatomicbatchfetchbatch)  
    全レコードを一度に取得する(2次元配列)。  


<a name="practicalusesqlDBIparameterbindingatomicbatchfetchatomic"></a>
##### アトミックフェッチ処理
1レコードだけを取得するため、Where句か何かで絞り込む必要があるのかもしれない。  
便利ではあるのだが、使い道が思いつかない。  

以下、該当プログラム。
```perl
my( $boo, $bar ) = $dbh1->selectrow_array('select * from hoge')
	or die "1レコード取得失敗(" . $dbh1->errstr . ")。";
say "テーブル内容：$boo, $bar";	# 0, 本日は
```
本来のテーブル内容は、2レコードある。
```text
0 本日は
1 晴天なり。
```

ちなみに、リファレンス版もある。  
**selectrow_arrayref**メソッド。  


<a name="practicalusesqlDBIparameterbindingatomicbatchfetchbatch"></a>
##### バッチフェッチ処理
これも2種類ある。  
そして、これは、一度に大量のデータを取得することになるため、テーブル内容を把握せずに使う場合、メモリが枯渇する可能性がある。  

* メソッド一覧。  
  * fetchall\_arrayref  
    [引数無し。](#practicalusesqlDBIparameterbindingatomicbatchfetchbatchfetchnoarg)  
    [配列引数。](#practicalusesqlDBIparameterbindingatomicbatchfetchbatchfetcharray)  
    [ハッシュ引数。](#practicalusesqlDBIparameterbindingatomicbatchfetchbatchfetchhash)  
  * [selectall\_arrayref](#practicalusesqlDBIparameterbindingatomicbatchfetchbatchselect)  

これらの利用は、evalで囲む必要があるのか？  
その辺の判断がまだ分かっていない。  
実行に失敗する可能性があるのだから必要だとは思っているのだが・・・。  

<a name="practicalusesqlDBIparameterbindingatomicbatchfetchbatchfetchnoarg"></a>
以下、**fetchall_arrayref**メソッド利用の引数無しプログラム(必要部分のみ抜粋)。
```perl
$sth = $dbh1->prepare('select * from hoge')	←☆アスタリスクでの項目取得になるため、テーブルに依存する。
	or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
$sth->execute or die "SQL文の実行失敗(" . $sth->errstr . ")。";
$tabledata = $sth->fetchall_arrayref();	←☆1回のみ実行(結果は2次元配列)。
foreach my $row ( @$tabledata ) {	←☆リファレンスから取り出し。
	my ( $boo, $bar, ) = @$row;	←☆さらに取り出し。
	say "テーブル内容：$boo, $bar";
    # 出力結果。
        # テーブル内容：0, 本日は
        # テーブル内容：1, 晴天なり。
```

<a name="practicalusesqlDBIparameterbindingatomicbatchfetchbatchfetcharray"></a>
以下、**fetchall_arrayref**メソッド利用の配列用引数ありプログラム(必要部分のみ抜粋)。
```perl
$sth = $dbh1->prepare('select bar, boo from hoge')	←☆barに値。booにインデックス。
	or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
$sth->execute or die "SQL文の実行失敗(" . $sth->errstr . ")。";
$tabledata = $sth->fetchall_arrayref([0]);	←☆barのみ取得。
foreach my $row ( @$tabledata ) {
	my ( $boo, $bar, ) = @$row;	←☆boo変数に、barカラム内容が格納される。
	say "テーブル内容：$boo, $bar";
    # 出力結果。
        # テーブル内容：本日は, 
        # テーブル内容：晴天なり。, 
}
```

<a name="practicalusesqlDBIparameterbindingatomicbatchfetchbatchfetchhash"></a>
以下、**fetchall_arrayref**メソッド利用のハッシュ用引数ありプログラム(必要部分のみ抜粋)。
```perl
$sth = $dbh1->prepare('select * from hoge')
	or die "SQL文の準備失敗(" . $dbh1->errstr . ")。";
$sth->execute or die "SQL文の実行失敗(" . $sth->errstr . ")。";
$tabledata = $sth->fetchall_arrayref( { boo=>1, bar=>2, } );	←☆ハッシュを引数にしている(テーブルの項目名と一致させる必要がある)。
foreach my $row ( @$tabledata ) {
	say "テーブル内容：$row->{boo}, $row->{bar}";
}
```
※テーブルの項目名が大文字だろうが、ハッシュに使うキーは小文字にしておくこと。  
項目名に合わせて大文字にしたときは、取得に失敗した。  
※また、複数テーブル利用により、同名の項目名がある場合は取得が出来ない。
これは、ハッシュを利用する場合は、[フェッチ](#practicalusesqlDBIissuingsimpleinquiryfetch)全般に言えることなのかもしれない。  

<a name="practicalusesqlDBIparameterbindingatomicbatchfetchbatchselect"></a>
以下、**selectall_arrayref**メソッド利用の引数無しプログラム(必要部分のみ抜粋)。
```perl
$tabledata = $dbh1->selectall_arrayref( 'select boo, bar from hoge' );
foreach my $row ( @$tabledata ) {
	say "テーブル内容：$row->[0], $row->[1]";
}
    # 出力結果。
        # テーブル内容：0, 本日は
        # テーブル内容：1, 晴天なり。
```


<a name="practicalusesqlDBIadvancedtechnique"></a>
### DBIの上級テクニック


<a name="practicalusesqlDBIandodbc"></a>
### ODBCとDBI


<a name="practicalusesqlDBIshellanddatabaseproxy"></a>
### DBIシェルとデータベースプロキシ。

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicalusemsExcel"></a>
<details><summary>応用知識-Microsoft製品(Excel)</summary>

今回は、マイクロソフト製品のExcelを取り扱えるようにする。  
そして、やり方は複数ある(Perlなのだから当たり前)。  

* Excelの操作種類(モジュールの種類)  
  * [Win32::OLE](#practicalusemsExcelwinold)  
    Perl本体に同封モジュール。  
  * [Spreadsheet::ParseExcel](#practicalusemsExcelparseExcel)  
    別途モジュール導入が必須。  
    ※Excel2003まで対応可能(拡張子xlsのみ)。  
  * [Spreadsheet::ParseXLSX](#practicalusemsExcelparseXLSX)  
    別途モジュール導入が必須。  
    ※Excel2007以降も対応可能(拡張子xlsx)。  


<a name="practicalusemsExcelwinold"></a>
### Win32::OLE
[Win32::OLE](https://metacpan.org/pod/Win32::OLE)は・・・10年ほど前から更新が止まっているようだ(最終更新日は2014年？)。  
しかし、Perlプログラム本体に標準装備されていると思われるモジュールである。  
[OLEオートメーション拡張](https://perldoc.jp/docs/modules/libwin32-0.26/Win32/OLE.pod)(日本語訳)。  

利用断念。  
64ビットWindowsOSでは動かない。  
レジストリをいじることで動くようにできるのだろうが、Perlの範疇を超えるため、一時中断する。  

* メソッド一覧。  
  * new(プログラムID, [終了メソッド名] )  
    新しいインスタンスを開始する(失敗した場合はundefが返る)。  
    * 引数：プログラムID  
      アプリケーションのOLEプログラムIDもしくはクラスIDを指定する。  
      また、リモートサーバ上でDCOMを介して作成するには、配列参照を使用する(端末名も含んでいる必要がある)。  
      プログラムIDを指定する場合は、ローカル端末で解決を試み、可能であればリモートレジストリを参照する。  
      安全に動かすにはクラスIDを用いること(こちらのほうが高速に動く)。  
    * 引数：終了メソッド名  
  * EnumAllObjects( [関数リファレンス] )  
    利用できるOLEオブジェクト数を取得する。  
    基本的にはデバッグツールとして用いる。  
    todo: 全く理解できない説明。  
  * FreeUnusedLibraries()  
  * GetActiveObject( クラス, [終了メソッド名] )  
  * GetObject( MONIKER, [DESTRUCTOR])  
    todo: 全く分からない。モニカって何？  
  * Initialize( [COINIT定数] )  
    スレッド関係のようだ。  
    todo: 理解できない説明(完全に後回しにする内容だろう)。  
  * Invoke( メソッド, [引数] )  
    メソッドを呼び出す代わりに使う(メソッド名に使えない文字列を使っている場合に用いる)。  
  * LastError()  
    最後のエラー値を取得する。  
  * LetProperty( NAME, ARGS, VALUE )  
    プロパティ割り当て。  
  * MessageLoop()  
    OLEイベントの待機用に使う？  
  * QuitMessageLoop()  
    MessageLoopメソッドの中止をするメソッド。  
  * Option( オプション )  
    オプションの取得？  
  * QueryObjectType( オブジェクト )  
  * SetProperty( NAME, ARGS, VALUE )  
  * SpinMessageLoop  
  * Uninitialize  
  * WithEvents( OBJECT, [HANDLER, [INTERFACE] ] )  

* 関数一覧。  
  * HRESULT(ERROR)  
  * in(COLLECTION)  
  * valof(OBJECT)  
  * with(OBJECT, PROPERTYNAME => VALUE, ...)  

* モジュールオプション一覧。  
  オプションと変数名の違いが分からない。  
  * 変数名：CP  
  * 変数名：LCID  
  * オプション名：Variant  
  * 変数名：Warn  
  * オプション名：_NewEnum  
  * オプション名：_Unique  


<a name="practicalusemsExcelparseExcel"></a>
### [Spreadsheet::ParseExcel](https://metacpan.org/pod/Spreadsheet::ParseExcel)
[CPAN](#practicalusecpan)を用いて、モジュール導入が必要になる。  
本モジュールは、2003年版のExcelファイルまでの形式のみに対応する。  
そのため、[Office Open XML形式](https://docs.microsoft.com/ja-jp/previous-versions/office-development/aa338205(v=office.12)?redirectedfrom=MSDN)の2007年版以降のExcel(xlsx)ファイルの対応は、[Spreadsheet::ParseXLSX](https://metacpan.org/pod/Spreadsheet::ParseXLSX)を利用すること。  

[Win32::OLE](#practicalusemsExcelwinold)に比べれば、専用に作られるだけあって使い勝手は良いのだろう。  
しかし、2007年以降のみのExcelファイルを対象にすることが多いため、今回のモジュール利用は、導入のみに留める。  

<details><summary>モジュールのインストール。</summary>

以下、インストール。
```terminal
$ perl -e 'use Spreadsheet::ParseExcel;'	←☆モジュール未導入確認。
Can't locate Spreadsheet/ParseExcel.pm in @INC (you may need to install the Spreadsheet::ParseExcel module) (@INC contains: perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0 perl5/perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level perl5/perlbrew/perls/perl-5.34.0/lib/5.34.0) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
$ cpanm -v Spreadsheet::ParseExcel	←☆モジュールインストール。
cpanm (App::cpanminus) 1.9018 on perl 5.034000 built for darwin-2level
Work directory is .cpanm/work/1649769206.34168
You have make /usr/bin/make
You have /usr/bin/curl: curl 7.54.0 (x86_64-apple-darwin18.0) libcurl/7.54.0 LibreSSL/2.6.5 zlib/1.2.11 nghttp2/1.24.1
You have /usr/bin/tar: bsdtar 2.8.3 - libarchive 2.8.3
You have /usr/bin/unzip
Searching Spreadsheet::ParseExcel () on cpanmetadb ...
--> Working on Spreadsheet::ParseExcel
Fetching http://www.cpan.org/authors/id/D/DO/DOUGW/Spreadsheet-ParseExcel-0.65.tar.gz ... OK
Unpacking Spreadsheet-ParseExcel-0.65.tar.gz
　　　・
　　　・
　　　・
Expiring 56 work directories.
cannot unlink file for .cpanm/work/1645789912.89736/build.log: Permission denied at /usr/local/bin/cpanm line 549.
cannot restore permissions to 0100644 for .cpanm/work/1645789912.89736/build.log: Permission denied at /usr/local/bin/cpanm line 549.
cannot remove directory for .cpanm/work/1645789912.89736: Directory not empty at /usr/local/bin/cpanm line 549.
5 distributions installed
$ perl -e 'use Spreadsheet::ParseExcel;'	←☆エラーが出ないため、インストールに成功したと見なす。
$
```

</details>


<a name="practicalusemsExcelparseXLSX"></a>
### [Spreadsheet::ParseXLSX](https://metacpan.org/pod/Spreadsheet::ParseXLSX)
[CPAN](#practicalusecpan)を用いて、モジュール導入が必要になる。  
本モジュールは、2007年版以降のExcelファイル形式(拡張子xlsx)にも対応している([Spreadsheet::ParseExcel](#practicalusemsExcelparseExcel)は2003年版まで)。  


<details><summary>Mac側へのモジュールのインストール。</summary>

以下、インストール。
```terminal
$ perl -e 'use Spreadsheet::ParseXLSX;'	←☆モジュール未導入確認。
Can't locate Spreadsheet/ParseXLSX.pm in @INC (you may need to install the Spreadsheet::ParseXLSX module) (@INC contains: perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0 perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level perlbrew/perls/perl-5.34.0/lib/5.34.0) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
$ cpanm -v Spreadsheet::ParseXLSX	←☆モジュールインストール。
cpanm (App::cpanminus) 1.9018 on perl 5.034000 built for darwin-2level
Work directory is .cpanm/work/1649771298.37054
You have make /usr/bin/make
You have /usr/bin/curl: curl 7.54.0 (x86_64-apple-darwin18.0) libcurl/7.54.0 LibreSSL/2.6.5 zlib/1.2.11 nghttp2/1.24.1
You have /usr/bin/tar: bsdtar 2.8.3 - libarchive 2.8.3
You have /usr/bin/unzip
Searching Spreadsheet::ParseXLSX () on cpanmetadb ...
--> Working on Spreadsheet::ParseXLSX
Fetching http://www.cpan.org/authors/id/D/DO/DOY/Spreadsheet-ParseXLSX-0.27.tar.gz ... OK
Unpacking Spreadsheet-ParseXLSX-0.27.tar.gz
x Spreadsheet-ParseXLSX-0.27
x Spreadsheet-ParseXLSX-0.27/README
x Spreadsheet-ParseXLSX-0.27/Changes
x Spreadsheet-ParseXLSX-0.27/LICENSE
x Spreadsheet-ParseXLSX-0.27/dist.ini
x Spreadsheet-ParseXLSX-0.27/t
x Spreadsheet-ParseXLSX-0.27/t/rich.t
x Spreadsheet-ParseXLSX-0.27/META.yml
x Spreadsheet-ParseXLSX-0.27/MANIFEST
x Spreadsheet-ParseXLSX-0.27/t/bug-8.t
x Spreadsheet-ParseXLSX-0.27/t/bug-4.t
x Spreadsheet-ParseXLSX-0.27/t/basic.t
x Spreadsheet-ParseXLSX-0.27/t/bug-7.t
x Spreadsheet-ParseXLSX-0.27/t/bug-6.t
x Spreadsheet-ParseXLSX-0.27/t/bug-3.t
x Spreadsheet-ParseXLSX-0.27/t/bug-2.t
x Spreadsheet-ParseXLSX-0.27/t/bug-5.t
x Spreadsheet-ParseXLSX-0.27/META.json
x Spreadsheet-ParseXLSX-0.27/t/bug-11.t
x Spreadsheet-ParseXLSX-0.27/t/bug-12.t
x Spreadsheet-ParseXLSX-0.27/t/bug-14.t
x Spreadsheet-ParseXLSX-0.27/t/bug-15.t
x Spreadsheet-ParseXLSX-0.27/t/bug-61.t
x Spreadsheet-ParseXLSX-0.27/t/bug-10.t
x Spreadsheet-ParseXLSX-0.27/t/bug-38.t
x Spreadsheet-ParseXLSX-0.27/t/bug-32.t
x Spreadsheet-ParseXLSX-0.27/t/bug-41.t
x Spreadsheet-ParseXLSX-0.27/t/bug-16.t
x Spreadsheet-ParseXLSX-0.27/t/bug-29.t
x Spreadsheet-ParseXLSX-0.27/t/bug-17.t
x Spreadsheet-ParseXLSX-0.27/t/bug-57.t
x Spreadsheet-ParseXLSX-0.27/t/bug-13.t
x Spreadsheet-ParseXLSX-0.27/t/bug-6-2.t
x Spreadsheet-ParseXLSX-0.27/Makefile.PL
x Spreadsheet-ParseXLSX-0.27/t/tab-color.t
x Spreadsheet-ParseXLSX-0.27/t/encryption.t
x Spreadsheet-ParseXLSX-0.27/t/page-Setup.t
x Spreadsheet-ParseXLSX-0.27/t/00-compile.t
x Spreadsheet-ParseXLSX-0.27/t/hidden-sheet.t
x Spreadsheet-ParseXLSX-0.27/t/data
x Spreadsheet-ParseXLSX-0.27/t/data/Test.xlsx
x Spreadsheet-ParseXLSX-0.27/xt/release
x Spreadsheet-ParseXLSX-0.27/xt/release/eol.t
x Spreadsheet-ParseXLSX-0.27/t/data/bug-4.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-2.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-7.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-8.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-6.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-3.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-5.xlsx
x Spreadsheet-ParseXLSX-0.27/t/target-abspath.t
x Spreadsheet-ParseXLSX-0.27/t/column-formats.t
x Spreadsheet-ParseXLSX-0.27/t/data/bug-38.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-16.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-10.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-57.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-15.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-11.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-29.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-32.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-12.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-41.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-13.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-61.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-14.xlsx
x Spreadsheet-ParseXLSX-0.27/t/cell-to-row-col.t
x Spreadsheet-ParseXLSX-0.27/t/data/bug-17b.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-17a.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/bug-6-2.xlsx
x Spreadsheet-ParseXLSX-0.27/xt/author
x Spreadsheet-ParseXLSX-0.27/xt/author/no-tabs.t
x Spreadsheet-ParseXLSX-0.27/t/data/bug-32-2.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/tab-color.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/page-Setup.xlsx
x Spreadsheet-ParseXLSX-0.27/xt/author/pod-syntax.t
x Spreadsheet-ParseXLSX-0.27/t/data/hidden-sheet.xlsx
x Spreadsheet-ParseXLSX-0.27/xt/author/pod-coverage.t
x Spreadsheet-ParseXLSX-0.27/t/hidden-row-and-column.t
x Spreadsheet-ParseXLSX-0.27/t/data/column-formats.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/target-abspath.xlsx
x Spreadsheet-ParseXLSX-0.27/lib/Spreadsheet
x Spreadsheet-ParseXLSX-0.27/lib/Spreadsheet/ParseXLSX.pm
x Spreadsheet-ParseXLSX-0.27/t/data/hidden-row-and-column.xlsx
x Spreadsheet-ParseXLSX-0.27/t/data/encryption-agile-123q.xlsx
x Spreadsheet-ParseXLSX-0.27/lib/Spreadsheet/ParseXLSX
x Spreadsheet-ParseXLSX-0.27/lib/Spreadsheet/ParseXLSX/Decryptor.pm
x Spreadsheet-ParseXLSX-0.27/lib/Spreadsheet/ParseXLSX/Decryptor
x Spreadsheet-ParseXLSX-0.27/lib/Spreadsheet/ParseXLSX/Decryptor/Agile.pm
x Spreadsheet-ParseXLSX-0.27/lib/Spreadsheet/ParseXLSX/Decryptor/Standard.pm
x Spreadsheet-ParseXLSX-0.27/t/data/encryption-standard-default-password.xlsx
Entering Spreadsheet-ParseXLSX-0.27
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Running Makefile.PL
Configuring Spreadsheet-ParseXLSX-0.27 ... Checking if your kit is complete...
Looks good
Warning: prerequisite Crypt::Mode::CBC 0 not found.
Warning: prerequisite Crypt::Mode::ECB 0 not found.
Warning: prerequisite Graphics::ColorUtils 0 not found.
Warning: prerequisite XML::Twig 0 not found.
Generating a Unix-style Makefile
Writing Makefile for Spreadsheet::ParseXLSX
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Spreadsheet::ParseExcel 0.61 ... Yes (0.65)
Checking if you have IPC::Open3 0 ... Yes (1.21)
Checking if you have Crypt::Mode::ECB 0 ... No
Checking if you have File::Temp 0 ... Yes (0.2311)
Checking if you have MIME::Base64 0 ... Yes (3.16)
Checking if you have XML::Twig 0 ... No
Checking if you have blib 1.01 ... Yes (1.07)
Checking if you have Graphics::ColorUtils 0 ... No
Checking if you have strict 0 ... Yes (1.12)
Checking if you have Crypt::Mode::CBC 0 ... No
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have base 0 ... Yes (2.27)
Checking if you have Encode 0 ... Yes (3.08)
Checking if you have Digest::SHA 0 ... Yes (6.02)
Checking if you have Test::More 0.88 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have IO::Handle 0 ... Yes (1.48)
Checking if you have Scalar::Util 0 ... Yes (1.55)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Archive::Zip 0 ... Yes (1.68)
Checking if you have OLE::Storage_Lite 0 ... Yes (0.20)
==> Found dependencies: Crypt::Mode::ECB, XML::Twig, Graphics::ColorUtils, Crypt::Mode::CBC
Searching Crypt::Mode::ECB (0) on cpanmetadb ...
--> Working on Crypt::Mode::ECB
Fetching http://www.cpan.org/authors/id/M/MI/MIK/CryptX-0.076.tar.gz ... OK
Unpacking CryptX-0.076.tar.gz
x CryptX-0.076/
x CryptX-0.076/Changes
x CryptX-0.076/CryptX.xs
x CryptX-0.076/inc/
x CryptX-0.076/inc/CryptX_AuthEnc_CCM.xs.inc
x CryptX-0.076/inc/CryptX_AuthEnc_ChaCha20Poly1305.xs.inc
x CryptX-0.076/inc/CryptX_AuthEnc_EAX.xs.inc
x CryptX-0.076/inc/CryptX_AuthEnc_GCM.xs.inc
x CryptX-0.076/inc/CryptX_AuthEnc_OCB.xs.inc
x CryptX-0.076/inc/CryptX_BigInt_LTM.xs.inc
x CryptX-0.076/inc/CryptX_Checksum_Adler32.xs.inc
x CryptX-0.076/inc/CryptX_Checksum_CRC32.xs.inc
x CryptX-0.076/inc/CryptX_Cipher.xs.inc
x CryptX-0.076/inc/CryptX_Digest.xs.inc
x CryptX-0.076/inc/CryptX_Digest_SHAKE.xs.inc
x CryptX-0.076/inc/CryptX_KeyDerivation.xs.inc
x CryptX-0.076/inc/CryptX_Mac_BLAKE2b.xs.inc
x CryptX-0.076/inc/CryptX_Mac_BLAKE2s.xs.inc
x CryptX-0.076/inc/CryptX_Mac_F9.xs.inc
x CryptX-0.076/inc/CryptX_Mac_HMAC.xs.inc
x CryptX-0.076/inc/CryptX_Mac_OMAC.xs.inc
x CryptX-0.076/inc/CryptX_Mac_Pelican.xs.inc
x CryptX-0.076/inc/CryptX_Mac_PMAC.xs.inc
x CryptX-0.076/inc/CryptX_Mac_Poly1305.xs.inc
x CryptX-0.076/inc/CryptX_Mac_XCBC.xs.inc
x CryptX-0.076/inc/CryptX_Mode_CBC.xs.inc
x CryptX-0.076/inc/CryptX_Mode_CFB.xs.inc
x CryptX-0.076/inc/CryptX_Mode_CTR.xs.inc
x CryptX-0.076/inc/CryptX_Mode_ECB.xs.inc
x CryptX-0.076/inc/CryptX_Mode_OFB.xs.inc
x CryptX-0.076/inc/CryptX_PK_DH.xs.inc
x CryptX-0.076/inc/CryptX_PK_DSA.xs.inc
x CryptX-0.076/inc/CryptX_PK_ECC.xs.inc
x CryptX-0.076/inc/CryptX_PK_Ed25519.xs.inc
x CryptX-0.076/inc/CryptX_PK_RSA.xs.inc
x CryptX-0.076/inc/CryptX_PK_X25519.xs.inc
x CryptX-0.076/inc/CryptX_PRNG.xs.inc
x CryptX-0.076/inc/CryptX_Stream_ChaCha.xs.inc
x CryptX-0.076/inc/CryptX_Stream_Rabbit.xs.inc
x CryptX-0.076/inc/CryptX_Stream_RC4.xs.inc
x CryptX-0.076/inc/CryptX_Stream_Salsa20.xs.inc
x CryptX-0.076/inc/CryptX_Stream_Sober128.xs.inc
x CryptX-0.076/inc/CryptX_Stream_Sosemanuk.xs.inc
x CryptX-0.076/lib/
x CryptX-0.076/lib/Crypt/
x CryptX-0.076/lib/Crypt/AuthEnc/
x CryptX-0.076/lib/Crypt/AuthEnc/CCM.pm
x CryptX-0.076/lib/Crypt/AuthEnc/ChaCha20Poly1305.pm
x CryptX-0.076/lib/Crypt/AuthEnc/EAX.pm
x CryptX-0.076/lib/Crypt/AuthEnc/GCM.pm
x CryptX-0.076/lib/Crypt/AuthEnc/OCB.pm
x CryptX-0.076/lib/Crypt/AuthEnc.pm
x CryptX-0.076/lib/Crypt/Checksum/
x CryptX-0.076/lib/Crypt/Checksum/Adler32.pm
x CryptX-0.076/lib/Crypt/Checksum/CRC32.pm
x CryptX-0.076/lib/Crypt/Checksum.pm
x CryptX-0.076/lib/Crypt/Cipher/
x CryptX-0.076/lib/Crypt/Cipher/AES.pm
x CryptX-0.076/lib/Crypt/Cipher/Anubis.pm
x CryptX-0.076/lib/Crypt/Cipher/Blowfish.pm
x CryptX-0.076/lib/Crypt/Cipher/Camellia.pm
x CryptX-0.076/lib/Crypt/Cipher/CAST5.pm
x CryptX-0.076/lib/Crypt/Cipher/DES.pm
x CryptX-0.076/lib/Crypt/Cipher/DES_EDE.pm
x CryptX-0.076/lib/Crypt/Cipher/IDEA.pm
x CryptX-0.076/lib/Crypt/Cipher/KASUMI.pm
x CryptX-0.076/lib/Crypt/Cipher/Khazad.pm
x CryptX-0.076/lib/Crypt/Cipher/MULTI2.pm
x CryptX-0.076/lib/Crypt/Cipher/Noekeon.pm
x CryptX-0.076/lib/Crypt/Cipher/RC2.pm
x CryptX-0.076/lib/Crypt/Cipher/RC5.pm
x CryptX-0.076/lib/Crypt/Cipher/RC6.pm
x CryptX-0.076/lib/Crypt/Cipher/SAFERP.pm
x CryptX-0.076/lib/Crypt/Cipher/SAFER_K128.pm
x CryptX-0.076/lib/Crypt/Cipher/SAFER_K64.pm
x CryptX-0.076/lib/Crypt/Cipher/SAFER_SK128.pm
x CryptX-0.076/lib/Crypt/Cipher/SAFER_SK64.pm
x CryptX-0.076/lib/Crypt/Cipher/SEED.pm
x CryptX-0.076/lib/Crypt/Cipher/Serpent.pm
x CryptX-0.076/lib/Crypt/Cipher/Skipjack.pm
x CryptX-0.076/lib/Crypt/Cipher/Twofish.pm
x CryptX-0.076/lib/Crypt/Cipher/XTEA.pm
x CryptX-0.076/lib/Crypt/Cipher.pm
x CryptX-0.076/lib/Crypt/Digest/
x CryptX-0.076/lib/Crypt/Digest/BLAKE2b_160.pm
x CryptX-0.076/lib/Crypt/Digest/BLAKE2b_256.pm
x CryptX-0.076/lib/Crypt/Digest/BLAKE2b_384.pm
x CryptX-0.076/lib/Crypt/Digest/BLAKE2b_512.pm
x CryptX-0.076/lib/Crypt/Digest/BLAKE2s_128.pm
x CryptX-0.076/lib/Crypt/Digest/BLAKE2s_160.pm
x CryptX-0.076/lib/Crypt/Digest/BLAKE2s_224.pm
x CryptX-0.076/lib/Crypt/Digest/BLAKE2s_256.pm
x CryptX-0.076/lib/Crypt/Digest/CHAES.pm
x CryptX-0.076/lib/Crypt/Digest/Keccak224.pm
x CryptX-0.076/lib/Crypt/Digest/Keccak256.pm
x CryptX-0.076/lib/Crypt/Digest/Keccak384.pm
x CryptX-0.076/lib/Crypt/Digest/Keccak512.pm
x CryptX-0.076/lib/Crypt/Digest/MD2.pm
x CryptX-0.076/lib/Crypt/Digest/MD4.pm
x CryptX-0.076/lib/Crypt/Digest/MD5.pm
x CryptX-0.076/lib/Crypt/Digest/RIPEMD128.pm
x CryptX-0.076/lib/Crypt/Digest/RIPEMD160.pm
x CryptX-0.076/lib/Crypt/Digest/RIPEMD256.pm
x CryptX-0.076/lib/Crypt/Digest/RIPEMD320.pm
x CryptX-0.076/lib/Crypt/Digest/SHA1.pm
x CryptX-0.076/lib/Crypt/Digest/SHA224.pm
x CryptX-0.076/lib/Crypt/Digest/SHA256.pm
x CryptX-0.076/lib/Crypt/Digest/SHA384.pm
x CryptX-0.076/lib/Crypt/Digest/SHA3_224.pm
x CryptX-0.076/lib/Crypt/Digest/SHA3_256.pm
x CryptX-0.076/lib/Crypt/Digest/SHA3_384.pm
x CryptX-0.076/lib/Crypt/Digest/SHA3_512.pm
x CryptX-0.076/lib/Crypt/Digest/SHA512.pm
x CryptX-0.076/lib/Crypt/Digest/SHA512_224.pm
x CryptX-0.076/lib/Crypt/Digest/SHA512_256.pm
x CryptX-0.076/lib/Crypt/Digest/SHAKE.pm
x CryptX-0.076/lib/Crypt/Digest/Tiger192.pm
x CryptX-0.076/lib/Crypt/Digest/Whirlpool.pm
x CryptX-0.076/lib/Crypt/Digest.pm
x CryptX-0.076/lib/Crypt/KeyDerivation.pm
x CryptX-0.076/lib/Crypt/Mac/
x CryptX-0.076/lib/Crypt/Mac/BLAKE2b.pm
x CryptX-0.076/lib/Crypt/Mac/BLAKE2s.pm
x CryptX-0.076/lib/Crypt/Mac/F9.pm
x CryptX-0.076/lib/Crypt/Mac/HMAC.pm
x CryptX-0.076/lib/Crypt/Mac/OMAC.pm
x CryptX-0.076/lib/Crypt/Mac/Pelican.pm
x CryptX-0.076/lib/Crypt/Mac/PMAC.pm
x CryptX-0.076/lib/Crypt/Mac/Poly1305.pm
x CryptX-0.076/lib/Crypt/Mac/XCBC.pm
x CryptX-0.076/lib/Crypt/Mac.pm
x CryptX-0.076/lib/Crypt/Misc.pm
x CryptX-0.076/lib/Crypt/Mode/
x CryptX-0.076/lib/Crypt/Mode/CBC.pm
x CryptX-0.076/lib/Crypt/Mode/CFB.pm
x CryptX-0.076/lib/Crypt/Mode/CTR.pm
x CryptX-0.076/lib/Crypt/Mode/ECB.pm
x CryptX-0.076/lib/Crypt/Mode/OFB.pm
x CryptX-0.076/lib/Crypt/Mode.pm
x CryptX-0.076/lib/Crypt/PK/
x CryptX-0.076/lib/Crypt/PK/DH.pm
x CryptX-0.076/lib/Crypt/PK/DSA.pm
x CryptX-0.076/lib/Crypt/PK/ECC.pm
x CryptX-0.076/lib/Crypt/PK/Ed25519.pm
x CryptX-0.076/lib/Crypt/PK/RSA.pm
x CryptX-0.076/lib/Crypt/PK/X25519.pm
x CryptX-0.076/lib/Crypt/PK.pm
x CryptX-0.076/lib/Crypt/PRNG/
x CryptX-0.076/lib/Crypt/PRNG/ChaCha20.pm
x CryptX-0.076/lib/Crypt/PRNG/Fortuna.pm
x CryptX-0.076/lib/Crypt/PRNG/RC4.pm
x CryptX-0.076/lib/Crypt/PRNG/Sober128.pm
x CryptX-0.076/lib/Crypt/PRNG/Yarrow.pm
x CryptX-0.076/lib/Crypt/PRNG.pm
x CryptX-0.076/lib/Crypt/Stream/
x CryptX-0.076/lib/Crypt/Stream/ChaCha.pm
x CryptX-0.076/lib/Crypt/Stream/Rabbit.pm
x CryptX-0.076/lib/Crypt/Stream/RC4.pm
x CryptX-0.076/lib/Crypt/Stream/Salsa20.pm
x CryptX-0.076/lib/Crypt/Stream/Sober128.pm
x CryptX-0.076/lib/Crypt/Stream/Sosemanuk.pm
x CryptX-0.076/lib/CryptX.pm
x CryptX-0.076/lib/Math/
x CryptX-0.076/lib/Math/BigInt/
x CryptX-0.076/lib/Math/BigInt/LTM.pm
x CryptX-0.076/LICENSE
x CryptX-0.076/Makefile.PL
x CryptX-0.076/MANIFEST
x CryptX-0.076/META.json
x CryptX-0.076/META.yml
x CryptX-0.076/ppport.h
x CryptX-0.076/README.md
x CryptX-0.076/src/
x CryptX-0.076/src/ltc/
x CryptX-0.076/src/ltc/ciphers/
x CryptX-0.076/src/ltc/ciphers/aes/
x CryptX-0.076/src/ltc/ciphers/aes/aes.c
x CryptX-0.076/src/ltc/ciphers/aes/aes_tab.c
x CryptX-0.076/src/ltc/ciphers/anubis.c
x CryptX-0.076/src/ltc/ciphers/blowfish.c
x CryptX-0.076/src/ltc/ciphers/camellia.c
x CryptX-0.076/src/ltc/ciphers/cast5.c
x CryptX-0.076/src/ltc/ciphers/des.c
x CryptX-0.076/src/ltc/ciphers/idea.c
x CryptX-0.076/src/ltc/ciphers/kasumi.c
x CryptX-0.076/src/ltc/ciphers/khazad.c
x CryptX-0.076/src/ltc/ciphers/kseed.c
x CryptX-0.076/src/ltc/ciphers/multi2.c
x CryptX-0.076/src/ltc/ciphers/noekeon.c
x CryptX-0.076/src/ltc/ciphers/rc2.c
x CryptX-0.076/src/ltc/ciphers/rc5.c
x CryptX-0.076/src/ltc/ciphers/rc6.c
x CryptX-0.076/src/ltc/ciphers/safer/
x CryptX-0.076/src/ltc/ciphers/safer/safer.c
x CryptX-0.076/src/ltc/ciphers/safer/saferp.c
x CryptX-0.076/src/ltc/ciphers/safer/safer_tab.c
x CryptX-0.076/src/ltc/ciphers/serpent.c
x CryptX-0.076/src/ltc/ciphers/skipjack.c
x CryptX-0.076/src/ltc/ciphers/tea.c
x CryptX-0.076/src/ltc/ciphers/twofish/
x CryptX-0.076/src/ltc/ciphers/twofish/twofish.c
x CryptX-0.076/src/ltc/ciphers/twofish/twofish_tab.c
x CryptX-0.076/src/ltc/ciphers/xtea.c
x CryptX-0.076/src/ltc/encauth/
x CryptX-0.076/src/ltc/encauth/ccm/
x CryptX-0.076/src/ltc/encauth/ccm/ccm_add_aad.c
x CryptX-0.076/src/ltc/encauth/ccm/ccm_add_nonce.c
x CryptX-0.076/src/ltc/encauth/ccm/ccm_done.c
x CryptX-0.076/src/ltc/encauth/ccm/ccm_init.c
x CryptX-0.076/src/ltc/encauth/ccm/ccm_memory.c
x CryptX-0.076/src/ltc/encauth/ccm/ccm_process.c
x CryptX-0.076/src/ltc/encauth/ccm/ccm_reset.c
x CryptX-0.076/src/ltc/encauth/chachapoly/
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_add_aad.c
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_decrypt.c
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_done.c
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_encrypt.c
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_init.c
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_memory.c
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_setiv.c
x CryptX-0.076/src/ltc/encauth/chachapoly/chacha20poly1305_setiv_rfc7905.c
x CryptX-0.076/src/ltc/encauth/eax/
x CryptX-0.076/src/ltc/encauth/eax/eax_addheader.c
x CryptX-0.076/src/ltc/encauth/eax/eax_decrypt.c
x CryptX-0.076/src/ltc/encauth/eax/eax_decrypt_verify_memory.c
x CryptX-0.076/src/ltc/encauth/eax/eax_done.c
x CryptX-0.076/src/ltc/encauth/eax/eax_encrypt.c
x CryptX-0.076/src/ltc/encauth/eax/eax_encrypt_authenticate_memory.c
x CryptX-0.076/src/ltc/encauth/eax/eax_init.c
x CryptX-0.076/src/ltc/encauth/gcm/
x CryptX-0.076/src/ltc/encauth/gcm/gcm_add_aad.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_add_iv.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_done.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_gf_mult.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_init.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_memory.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_mult_h.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_process.c
x CryptX-0.076/src/ltc/encauth/gcm/gcm_reset.c
x CryptX-0.076/src/ltc/encauth/ocb3/
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_add_aad.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_decrypt.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_decrypt_last.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_decrypt_verify_memory.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_done.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_encrypt.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_encrypt_authenticate_memory.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_encrypt_last.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_init.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_int_ntz.c
x CryptX-0.076/src/ltc/encauth/ocb3/ocb3_int_xor_blocks.c
x CryptX-0.076/src/ltc/hashes/
x CryptX-0.076/src/ltc/hashes/blake2b.c
x CryptX-0.076/src/ltc/hashes/blake2s.c
x CryptX-0.076/src/ltc/hashes/chc/
x CryptX-0.076/src/ltc/hashes/chc/chc.c
x CryptX-0.076/src/ltc/hashes/helper/
x CryptX-0.076/src/ltc/hashes/helper/hash_file.c
x CryptX-0.076/src/ltc/hashes/helper/hash_filehandle.c
x CryptX-0.076/src/ltc/hashes/helper/hash_memory.c
x CryptX-0.076/src/ltc/hashes/helper/hash_memory_multi.c
x CryptX-0.076/src/ltc/hashes/md2.c
x CryptX-0.076/src/ltc/hashes/md4.c
x CryptX-0.076/src/ltc/hashes/md5.c
x CryptX-0.076/src/ltc/hashes/rmd128.c
x CryptX-0.076/src/ltc/hashes/rmd160.c
x CryptX-0.076/src/ltc/hashes/rmd256.c
x CryptX-0.076/src/ltc/hashes/rmd320.c
x CryptX-0.076/src/ltc/hashes/sha1.c
x CryptX-0.076/src/ltc/hashes/sha2/
x CryptX-0.076/src/ltc/hashes/sha2/sha224.c
x CryptX-0.076/src/ltc/hashes/sha2/sha256.c
x CryptX-0.076/src/ltc/hashes/sha2/sha384.c
x CryptX-0.076/src/ltc/hashes/sha2/sha512.c
x CryptX-0.076/src/ltc/hashes/sha2/sha512_224.c
x CryptX-0.076/src/ltc/hashes/sha2/sha512_256.c
x CryptX-0.076/src/ltc/hashes/sha3.c
x CryptX-0.076/src/ltc/hashes/sha3_test.c
x CryptX-0.076/src/ltc/hashes/tiger.c
x CryptX-0.076/src/ltc/hashes/whirl/
x CryptX-0.076/src/ltc/hashes/whirl/whirl.c
x CryptX-0.076/src/ltc/hashes/whirl/whirltab.c
x CryptX-0.076/src/ltc/headers/
x CryptX-0.076/src/ltc/headers/tomcrypt.h
x CryptX-0.076/src/ltc/headers/tomcrypt_argchk.h
x CryptX-0.076/src/ltc/headers/tomcrypt_cfg.h
x CryptX-0.076/src/ltc/headers/tomcrypt_cipher.h
x CryptX-0.076/src/ltc/headers/tomcrypt_custom.h
x CryptX-0.076/src/ltc/headers/tomcrypt_hash.h
x CryptX-0.076/src/ltc/headers/tomcrypt_mac.h
x CryptX-0.076/src/ltc/headers/tomcrypt_macros.h
x CryptX-0.076/src/ltc/headers/tomcrypt_math.h
x CryptX-0.076/src/ltc/headers/tomcrypt_misc.h
x CryptX-0.076/src/ltc/headers/tomcrypt_pk.h
x CryptX-0.076/src/ltc/headers/tomcrypt_pkcs.h
x CryptX-0.076/src/ltc/headers/tomcrypt_private.h
x CryptX-0.076/src/ltc/headers/tomcrypt_prng.h
x CryptX-0.076/src/ltc/LICENSE
x CryptX-0.076/src/ltc/mac/
x CryptX-0.076/src/ltc/mac/blake2/
x CryptX-0.076/src/ltc/mac/blake2/blake2bmac.c
x CryptX-0.076/src/ltc/mac/blake2/blake2bmac_file.c
x CryptX-0.076/src/ltc/mac/blake2/blake2bmac_memory.c
x CryptX-0.076/src/ltc/mac/blake2/blake2bmac_memory_multi.c
x CryptX-0.076/src/ltc/mac/blake2/blake2smac.c
x CryptX-0.076/src/ltc/mac/blake2/blake2smac_file.c
x CryptX-0.076/src/ltc/mac/blake2/blake2smac_memory.c
x CryptX-0.076/src/ltc/mac/blake2/blake2smac_memory_multi.c
x CryptX-0.076/src/ltc/mac/f9/
x CryptX-0.076/src/ltc/mac/f9/f9_done.c
x CryptX-0.076/src/ltc/mac/f9/f9_file.c
x CryptX-0.076/src/ltc/mac/f9/f9_init.c
x CryptX-0.076/src/ltc/mac/f9/f9_memory.c
x CryptX-0.076/src/ltc/mac/f9/f9_memory_multi.c
x CryptX-0.076/src/ltc/mac/f9/f9_process.c
x CryptX-0.076/src/ltc/mac/hmac/
x CryptX-0.076/src/ltc/mac/hmac/hmac_done.c
x CryptX-0.076/src/ltc/mac/hmac/hmac_file.c
x CryptX-0.076/src/ltc/mac/hmac/hmac_init.c
x CryptX-0.076/src/ltc/mac/hmac/hmac_memory.c
x CryptX-0.076/src/ltc/mac/hmac/hmac_memory_multi.c
x CryptX-0.076/src/ltc/mac/hmac/hmac_process.c
x CryptX-0.076/src/ltc/mac/omac/
x CryptX-0.076/src/ltc/mac/omac/omac_done.c
x CryptX-0.076/src/ltc/mac/omac/omac_file.c
x CryptX-0.076/src/ltc/mac/omac/omac_init.c
x CryptX-0.076/src/ltc/mac/omac/omac_memory.c
x CryptX-0.076/src/ltc/mac/omac/omac_memory_multi.c
x CryptX-0.076/src/ltc/mac/omac/omac_process.c
x CryptX-0.076/src/ltc/mac/pelican/
x CryptX-0.076/src/ltc/mac/pelican/pelican.c
x CryptX-0.076/src/ltc/mac/pelican/pelican_memory.c
x CryptX-0.076/src/ltc/mac/pmac/
x CryptX-0.076/src/ltc/mac/pmac/pmac_done.c
x CryptX-0.076/src/ltc/mac/pmac/pmac_file.c
x CryptX-0.076/src/ltc/mac/pmac/pmac_init.c
x CryptX-0.076/src/ltc/mac/pmac/pmac_memory.c
x CryptX-0.076/src/ltc/mac/pmac/pmac_memory_multi.c
x CryptX-0.076/src/ltc/mac/pmac/pmac_ntz.c
x CryptX-0.076/src/ltc/mac/pmac/pmac_process.c
x CryptX-0.076/src/ltc/mac/pmac/pmac_shift_xor.c
x CryptX-0.076/src/ltc/mac/poly1305/
x CryptX-0.076/src/ltc/mac/poly1305/poly1305.c
x CryptX-0.076/src/ltc/mac/poly1305/poly1305_file.c
x CryptX-0.076/src/ltc/mac/poly1305/poly1305_memory.c
x CryptX-0.076/src/ltc/mac/poly1305/poly1305_memory_multi.c
x CryptX-0.076/src/ltc/mac/xcbc/
x CryptX-0.076/src/ltc/mac/xcbc/xcbc_done.c
x CryptX-0.076/src/ltc/mac/xcbc/xcbc_file.c
x CryptX-0.076/src/ltc/mac/xcbc/xcbc_init.c
x CryptX-0.076/src/ltc/mac/xcbc/xcbc_memory.c
x CryptX-0.076/src/ltc/mac/xcbc/xcbc_memory_multi.c
x CryptX-0.076/src/ltc/mac/xcbc/xcbc_process.c
x CryptX-0.076/src/ltc/math/
x CryptX-0.076/src/ltc/math/fp/
x CryptX-0.076/src/ltc/math/fp/ltc_ecc_fp_mulmod.c
x CryptX-0.076/src/ltc/math/ltm_desc.c
x CryptX-0.076/src/ltc/math/multi.c
x CryptX-0.076/src/ltc/math/radix_to_bin.c
x CryptX-0.076/src/ltc/math/rand_bn.c
x CryptX-0.076/src/ltc/math/rand_prime.c
x CryptX-0.076/src/ltc/math/tfm_desc.c
x CryptX-0.076/src/ltc/misc/
x CryptX-0.076/src/ltc/misc/adler32.c
x CryptX-0.076/src/ltc/misc/base16/
x CryptX-0.076/src/ltc/misc/base16/base16_decode.c
x CryptX-0.076/src/ltc/misc/base16/base16_encode.c
x CryptX-0.076/src/ltc/misc/base32/
x CryptX-0.076/src/ltc/misc/base32/base32_decode.c
x CryptX-0.076/src/ltc/misc/base32/base32_encode.c
x CryptX-0.076/src/ltc/misc/base64/
x CryptX-0.076/src/ltc/misc/base64/base64_decode.c
x CryptX-0.076/src/ltc/misc/base64/base64_encode.c
x CryptX-0.076/src/ltc/misc/bcrypt/
x CryptX-0.076/src/ltc/misc/bcrypt/bcrypt.c
x CryptX-0.076/src/ltc/misc/burn_stack.c
x CryptX-0.076/src/ltc/misc/compare_testvector.c
x CryptX-0.076/src/ltc/misc/copy_or_zeromem.c
x CryptX-0.076/src/ltc/misc/crc32.c
x CryptX-0.076/src/ltc/misc/crypt/
x CryptX-0.076/src/ltc/misc/crypt/crypt.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_argchk.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_cipher_descriptor.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_cipher_is_valid.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_constants.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_cipher.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_cipher_any.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_cipher_id.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_hash.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_hash_any.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_hash_id.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_hash_oid.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_find_prng.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_fsa.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_hash_descriptor.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_hash_is_valid.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_inits.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_ltc_mp_descriptor.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_prng_descriptor.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_prng_is_valid.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_prng_rng_descriptor.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_register_all_ciphers.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_register_all_hashes.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_register_all_prngs.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_register_cipher.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_register_hash.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_register_prng.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_sizes.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_unregister_cipher.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_unregister_hash.c
x CryptX-0.076/src/ltc/misc/crypt/crypt_unregister_prng.c
x CryptX-0.076/src/ltc/misc/error_to_string.c
x CryptX-0.076/src/ltc/misc/hkdf/
x CryptX-0.076/src/ltc/misc/hkdf/hkdf.c
x CryptX-0.076/src/ltc/misc/mem_neq.c
x CryptX-0.076/src/ltc/misc/padding/
x CryptX-0.076/src/ltc/misc/padding/padding_depad.c
x CryptX-0.076/src/ltc/misc/padding/padding_pad.c
x CryptX-0.076/src/ltc/misc/pbes/
x CryptX-0.076/src/ltc/misc/pbes/pbes.c
x CryptX-0.076/src/ltc/misc/pbes/pbes1.c
x CryptX-0.076/src/ltc/misc/pbes/pbes2.c
x CryptX-0.076/src/ltc/misc/pkcs12/
x CryptX-0.076/src/ltc/misc/pkcs12/pkcs12_kdf.c
x CryptX-0.076/src/ltc/misc/pkcs12/pkcs12_utf8_to_utf16.c
x CryptX-0.076/src/ltc/misc/pkcs5/
x CryptX-0.076/src/ltc/misc/pkcs5/pkcs_5_1.c
x CryptX-0.076/src/ltc/misc/pkcs5/pkcs_5_2.c
x CryptX-0.076/src/ltc/misc/ssh/
x CryptX-0.076/src/ltc/misc/ssh/ssh_decode_sequence_multi.c
x CryptX-0.076/src/ltc/misc/ssh/ssh_encode_sequence_multi.c
x CryptX-0.076/src/ltc/misc/zeromem.c
x CryptX-0.076/src/ltc/modes/
x CryptX-0.076/src/ltc/modes/cbc/
x CryptX-0.076/src/ltc/modes/cbc/cbc_decrypt.c
x CryptX-0.076/src/ltc/modes/cbc/cbc_done.c
x CryptX-0.076/src/ltc/modes/cbc/cbc_encrypt.c
x CryptX-0.076/src/ltc/modes/cbc/cbc_getiv.c
x CryptX-0.076/src/ltc/modes/cbc/cbc_setiv.c
x CryptX-0.076/src/ltc/modes/cbc/cbc_start.c
x CryptX-0.076/src/ltc/modes/cfb/
x CryptX-0.076/src/ltc/modes/cfb/cfb_decrypt.c
x CryptX-0.076/src/ltc/modes/cfb/cfb_done.c
x CryptX-0.076/src/ltc/modes/cfb/cfb_encrypt.c
x CryptX-0.076/src/ltc/modes/cfb/cfb_getiv.c
x CryptX-0.076/src/ltc/modes/cfb/cfb_setiv.c
x CryptX-0.076/src/ltc/modes/cfb/cfb_start.c
x CryptX-0.076/src/ltc/modes/ctr/
x CryptX-0.076/src/ltc/modes/ctr/ctr_decrypt.c
x CryptX-0.076/src/ltc/modes/ctr/ctr_done.c
x CryptX-0.076/src/ltc/modes/ctr/ctr_encrypt.c
x CryptX-0.076/src/ltc/modes/ctr/ctr_getiv.c
x CryptX-0.076/src/ltc/modes/ctr/ctr_setiv.c
x CryptX-0.076/src/ltc/modes/ctr/ctr_start.c
x CryptX-0.076/src/ltc/modes/ecb/
x CryptX-0.076/src/ltc/modes/ecb/ecb_decrypt.c
x CryptX-0.076/src/ltc/modes/ecb/ecb_done.c
x CryptX-0.076/src/ltc/modes/ecb/ecb_encrypt.c
x CryptX-0.076/src/ltc/modes/ecb/ecb_start.c
x CryptX-0.076/src/ltc/modes/ofb/
x CryptX-0.076/src/ltc/modes/ofb/ofb_decrypt.c
x CryptX-0.076/src/ltc/modes/ofb/ofb_done.c
x CryptX-0.076/src/ltc/modes/ofb/ofb_encrypt.c
x CryptX-0.076/src/ltc/modes/ofb/ofb_getiv.c
x CryptX-0.076/src/ltc/modes/ofb/ofb_setiv.c
x CryptX-0.076/src/ltc/modes/ofb/ofb_start.c
x CryptX-0.076/src/ltc/pk/
x CryptX-0.076/src/ltc/pk/asn1/
x CryptX-0.076/src/ltc/pk/asn1/der/
x CryptX-0.076/src/ltc/pk/asn1/der/bit/
x CryptX-0.076/src/ltc/pk/asn1/der/bit/der_decode_bit_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/bit/der_decode_raw_bit_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/bit/der_encode_bit_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/bit/der_encode_raw_bit_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/bit/der_length_bit_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/boolean/
x CryptX-0.076/src/ltc/pk/asn1/der/boolean/der_decode_boolean.c
x CryptX-0.076/src/ltc/pk/asn1/der/boolean/der_encode_boolean.c
x CryptX-0.076/src/ltc/pk/asn1/der/boolean/der_length_boolean.c
x CryptX-0.076/src/ltc/pk/asn1/der/choice/
x CryptX-0.076/src/ltc/pk/asn1/der/choice/der_decode_choice.c
x CryptX-0.076/src/ltc/pk/asn1/der/custom_type/
x CryptX-0.076/src/ltc/pk/asn1/der/custom_type/der_decode_custom_type.c
x CryptX-0.076/src/ltc/pk/asn1/der/custom_type/der_encode_custom_type.c
x CryptX-0.076/src/ltc/pk/asn1/der/custom_type/der_length_custom_type.c
x CryptX-0.076/src/ltc/pk/asn1/der/general/
x CryptX-0.076/src/ltc/pk/asn1/der/general/der_asn1_maps.c
x CryptX-0.076/src/ltc/pk/asn1/der/general/der_decode_asn1_identifier.c
x CryptX-0.076/src/ltc/pk/asn1/der/general/der_decode_asn1_length.c
x CryptX-0.076/src/ltc/pk/asn1/der/general/der_encode_asn1_identifier.c
x CryptX-0.076/src/ltc/pk/asn1/der/general/der_encode_asn1_length.c
x CryptX-0.076/src/ltc/pk/asn1/der/general/der_length_asn1_identifier.c
x CryptX-0.076/src/ltc/pk/asn1/der/general/der_length_asn1_length.c
x CryptX-0.076/src/ltc/pk/asn1/der/generalizedtime/
x CryptX-0.076/src/ltc/pk/asn1/der/generalizedtime/der_decode_generalizedtime.c
x CryptX-0.076/src/ltc/pk/asn1/der/generalizedtime/der_encode_generalizedtime.c
x CryptX-0.076/src/ltc/pk/asn1/der/generalizedtime/der_length_generalizedtime.c
x CryptX-0.076/src/ltc/pk/asn1/der/ia5/
x CryptX-0.076/src/ltc/pk/asn1/der/ia5/der_decode_ia5_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/ia5/der_encode_ia5_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/ia5/der_length_ia5_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/integer/
x CryptX-0.076/src/ltc/pk/asn1/der/integer/der_decode_integer.c
x CryptX-0.076/src/ltc/pk/asn1/der/integer/der_encode_integer.c
x CryptX-0.076/src/ltc/pk/asn1/der/integer/der_length_integer.c
x CryptX-0.076/src/ltc/pk/asn1/der/object_identifier/
x CryptX-0.076/src/ltc/pk/asn1/der/object_identifier/der_decode_object_identifier.c
x CryptX-0.076/src/ltc/pk/asn1/der/object_identifier/der_encode_object_identifier.c
x CryptX-0.076/src/ltc/pk/asn1/der/object_identifier/der_length_object_identifier.c
x CryptX-0.076/src/ltc/pk/asn1/der/octet/
x CryptX-0.076/src/ltc/pk/asn1/der/octet/der_decode_octet_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/octet/der_encode_octet_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/octet/der_length_octet_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/printable_string/
x CryptX-0.076/src/ltc/pk/asn1/der/printable_string/der_decode_printable_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/printable_string/der_encode_printable_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/printable_string/der_length_printable_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_decode_sequence_ex.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_decode_sequence_flexi.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_decode_sequence_multi.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_encode_sequence_ex.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_encode_sequence_multi.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_length_sequence.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_sequence_free.c
x CryptX-0.076/src/ltc/pk/asn1/der/sequence/der_sequence_shrink.c
x CryptX-0.076/src/ltc/pk/asn1/der/set/
x CryptX-0.076/src/ltc/pk/asn1/der/set/der_encode_set.c
x CryptX-0.076/src/ltc/pk/asn1/der/set/der_encode_setof.c
x CryptX-0.076/src/ltc/pk/asn1/der/short_integer/
x CryptX-0.076/src/ltc/pk/asn1/der/short_integer/der_decode_short_integer.c
x CryptX-0.076/src/ltc/pk/asn1/der/short_integer/der_encode_short_integer.c
x CryptX-0.076/src/ltc/pk/asn1/der/short_integer/der_length_short_integer.c
x CryptX-0.076/src/ltc/pk/asn1/der/teletex_string/
x CryptX-0.076/src/ltc/pk/asn1/der/teletex_string/der_decode_teletex_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/teletex_string/der_length_teletex_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/utctime/
x CryptX-0.076/src/ltc/pk/asn1/der/utctime/der_decode_utctime.c
x CryptX-0.076/src/ltc/pk/asn1/der/utctime/der_encode_utctime.c
x CryptX-0.076/src/ltc/pk/asn1/der/utctime/der_length_utctime.c
x CryptX-0.076/src/ltc/pk/asn1/der/utf8/
x CryptX-0.076/src/ltc/pk/asn1/der/utf8/der_decode_utf8_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/utf8/der_encode_utf8_string.c
x CryptX-0.076/src/ltc/pk/asn1/der/utf8/der_length_utf8_string.c
x CryptX-0.076/src/ltc/pk/asn1/oid/
x CryptX-0.076/src/ltc/pk/asn1/oid/pk_get_oid.c
x CryptX-0.076/src/ltc/pk/asn1/oid/pk_oid_cmp.c
x CryptX-0.076/src/ltc/pk/asn1/oid/pk_oid_str.c
x CryptX-0.076/src/ltc/pk/asn1/pkcs8/
x CryptX-0.076/src/ltc/pk/asn1/pkcs8/pkcs8_decode_flexi.c
x CryptX-0.076/src/ltc/pk/asn1/x509/
x CryptX-0.076/src/ltc/pk/asn1/x509/x509_decode_public_key_from_certificate.c
x CryptX-0.076/src/ltc/pk/asn1/x509/x509_decode_subject_public_key_info.c
x CryptX-0.076/src/ltc/pk/asn1/x509/x509_encode_subject_public_key_info.c
x CryptX-0.076/src/ltc/pk/dh/
x CryptX-0.076/src/ltc/pk/dh/dh.c
x CryptX-0.076/src/ltc/pk/dh/dh_check_pubkey.c
x CryptX-0.076/src/ltc/pk/dh/dh_export.c
x CryptX-0.076/src/ltc/pk/dh/dh_export_key.c
x CryptX-0.076/src/ltc/pk/dh/dh_free.c
x CryptX-0.076/src/ltc/pk/dh/dh_generate_key.c
x CryptX-0.076/src/ltc/pk/dh/dh_import.c
x CryptX-0.076/src/ltc/pk/dh/dh_set.c
x CryptX-0.076/src/ltc/pk/dh/dh_set_pg_dhparam.c
x CryptX-0.076/src/ltc/pk/dh/dh_shared_secret.c
x CryptX-0.076/src/ltc/pk/dsa/
x CryptX-0.076/src/ltc/pk/dsa/dsa_decrypt_key.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_encrypt_key.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_export.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_free.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_generate_key.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_generate_pqg.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_import.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_make_key.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_set.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_set_pqg_dsaparam.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_shared_secret.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_sign_hash.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_verify_hash.c
x CryptX-0.076/src/ltc/pk/dsa/dsa_verify_key.c
x CryptX-0.076/src/ltc/pk/ec25519/
x CryptX-0.076/src/ltc/pk/ec25519/ec25519_export.c
x CryptX-0.076/src/ltc/pk/ec25519/ec25519_import_pkcs8.c
x CryptX-0.076/src/ltc/pk/ec25519/tweetnacl.c
x CryptX-0.076/src/ltc/pk/ecc/
x CryptX-0.076/src/ltc/pk/ecc/ecc.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_ansi_x963_export.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_ansi_x963_import.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_decrypt_key.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_encrypt_key.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_export.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_export_openssl.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_find_curve.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_free.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_get_key.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_get_oid_str.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_get_size.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_import.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_import_openssl.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_import_pkcs8.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_import_x509.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_make_key.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_recover_key.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_set_curve.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_set_curve_internal.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_set_key.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_shared_secret.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_sign_hash.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_sizes.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_ssh_ecdsa_encode_name.c
x CryptX-0.076/src/ltc/pk/ecc/ecc_verify_hash.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_export_point.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_import_point.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_is_point.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_is_point_at_infinity.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_map.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_mul2add.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_mulmod.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_mulmod_timing.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_points.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_projective_add_point.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_projective_dbl_point.c
x CryptX-0.076/src/ltc/pk/ecc/ltc_ecc_verify_key.c
x CryptX-0.076/src/ltc/pk/ed25519/
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_export.c
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_import.c
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_import_pkcs8.c
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_import_raw.c
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_import_x509.c
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_make_key.c
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_sign.c
x CryptX-0.076/src/ltc/pk/ed25519/ed25519_verify.c
x CryptX-0.076/src/ltc/pk/pkcs1/
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_i2osp.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_mgf1.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_oaep_decode.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_oaep_encode.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_os2ip.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_pss_decode.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_pss_encode.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_v1_5_decode.c
x CryptX-0.076/src/ltc/pk/pkcs1/pkcs_1_v1_5_encode.c
x CryptX-0.076/src/ltc/pk/rsa/
x CryptX-0.076/src/ltc/pk/rsa/rsa_decrypt_key.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_encrypt_key.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_export.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_exptmod.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_get_size.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_import.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_import_pkcs8.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_import_x509.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_key.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_make_key.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_set.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_sign_hash.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_sign_saltlen_get.c
x CryptX-0.076/src/ltc/pk/rsa/rsa_verify_hash.c
x CryptX-0.076/src/ltc/pk/x25519/
x CryptX-0.076/src/ltc/pk/x25519/x25519_export.c
x CryptX-0.076/src/ltc/pk/x25519/x25519_import.c
x CryptX-0.076/src/ltc/pk/x25519/x25519_import_pkcs8.c
x CryptX-0.076/src/ltc/pk/x25519/x25519_import_raw.c
x CryptX-0.076/src/ltc/pk/x25519/x25519_import_x509.c
x CryptX-0.076/src/ltc/pk/x25519/x25519_make_key.c
x CryptX-0.076/src/ltc/pk/x25519/x25519_shared_secret.c
x CryptX-0.076/src/ltc/prngs/
x CryptX-0.076/src/ltc/prngs/chacha20.c
x CryptX-0.076/src/ltc/prngs/fortuna.c
x CryptX-0.076/src/ltc/prngs/rc4.c
x CryptX-0.076/src/ltc/prngs/rng_get_bytes.c
x CryptX-0.076/src/ltc/prngs/rng_make_prng.c
x CryptX-0.076/src/ltc/prngs/sober128.c
x CryptX-0.076/src/ltc/prngs/sprng.c
x CryptX-0.076/src/ltc/prngs/yarrow.c
x CryptX-0.076/src/ltc/stream/
x CryptX-0.076/src/ltc/stream/chacha/
x CryptX-0.076/src/ltc/stream/chacha/chacha_crypt.c
x CryptX-0.076/src/ltc/stream/chacha/chacha_done.c
x CryptX-0.076/src/ltc/stream/chacha/chacha_ivctr32.c
x CryptX-0.076/src/ltc/stream/chacha/chacha_ivctr64.c
x CryptX-0.076/src/ltc/stream/chacha/chacha_keystream.c
x CryptX-0.076/src/ltc/stream/chacha/chacha_memory.c
x CryptX-0.076/src/ltc/stream/chacha/chacha_setup.c
x CryptX-0.076/src/ltc/stream/rabbit/
x CryptX-0.076/src/ltc/stream/rabbit/rabbit.c
x CryptX-0.076/src/ltc/stream/rabbit/rabbit_memory.c
x CryptX-0.076/src/ltc/stream/rc4/
x CryptX-0.076/src/ltc/stream/rc4/rc4_stream.c
x CryptX-0.076/src/ltc/stream/rc4/rc4_stream_memory.c
x CryptX-0.076/src/ltc/stream/salsa20/
x CryptX-0.076/src/ltc/stream/salsa20/salsa20_crypt.c
x CryptX-0.076/src/ltc/stream/salsa20/salsa20_done.c
x CryptX-0.076/src/ltc/stream/salsa20/salsa20_ivctr64.c
x CryptX-0.076/src/ltc/stream/salsa20/salsa20_keystream.c
x CryptX-0.076/src/ltc/stream/salsa20/salsa20_memory.c
x CryptX-0.076/src/ltc/stream/salsa20/salsa20_setup.c
x CryptX-0.076/src/ltc/stream/salsa20/xsalsa20_memory.c
x CryptX-0.076/src/ltc/stream/salsa20/xsalsa20_setup.c
x CryptX-0.076/src/ltc/stream/sober128/
x CryptX-0.076/src/ltc/stream/sober128/sober128tab.c
x CryptX-0.076/src/ltc/stream/sober128/sober128_stream.c
x CryptX-0.076/src/ltc/stream/sober128/sober128_stream_memory.c
x CryptX-0.076/src/ltc/stream/sosemanuk/
x CryptX-0.076/src/ltc/stream/sosemanuk/sosemanuk.c
x CryptX-0.076/src/ltc/stream/sosemanuk/sosemanuk_memory.c
x CryptX-0.076/src/ltm/
x CryptX-0.076/src/ltm/bncore.c
x CryptX-0.076/src/ltm/bn_error.c
x CryptX-0.076/src/ltm/bn_fast_mp_invmod.c
x CryptX-0.076/src/ltm/bn_fast_mp_montgomery_reduce.c
x CryptX-0.076/src/ltm/bn_fast_s_mp_mul_digs.c
x CryptX-0.076/src/ltm/bn_fast_s_mp_mul_high_digs.c
x CryptX-0.076/src/ltm/bn_fast_s_mp_sqr.c
x CryptX-0.076/src/ltm/bn_mp_2expt.c
x CryptX-0.076/src/ltm/bn_mp_abs.c
x CryptX-0.076/src/ltm/bn_mp_add.c
x CryptX-0.076/src/ltm/bn_mp_addmod.c
x CryptX-0.076/src/ltm/bn_mp_add_d.c
x CryptX-0.076/src/ltm/bn_mp_and.c
x CryptX-0.076/src/ltm/bn_mp_clamp.c
x CryptX-0.076/src/ltm/bn_mp_clear.c
x CryptX-0.076/src/ltm/bn_mp_clear_multi.c
x CryptX-0.076/src/ltm/bn_mp_cmp.c
x CryptX-0.076/src/ltm/bn_mp_cmp_d.c
x CryptX-0.076/src/ltm/bn_mp_cmp_mag.c
x CryptX-0.076/src/ltm/bn_mp_cnt_lsb.c
x CryptX-0.076/src/ltm/bn_mp_complement.c
x CryptX-0.076/src/ltm/bn_mp_copy.c
x CryptX-0.076/src/ltm/bn_mp_count_bits.c
x CryptX-0.076/src/ltm/bn_mp_div.c
x CryptX-0.076/src/ltm/bn_mp_div_2.c
x CryptX-0.076/src/ltm/bn_mp_div_2d.c
x CryptX-0.076/src/ltm/bn_mp_div_3.c
x CryptX-0.076/src/ltm/bn_mp_div_d.c
x CryptX-0.076/src/ltm/bn_mp_dr_is_modulus.c
x CryptX-0.076/src/ltm/bn_mp_dr_reduce.c
x CryptX-0.076/src/ltm/bn_mp_dr_setup.c
x CryptX-0.076/src/ltm/bn_mp_exch.c
x CryptX-0.076/src/ltm/bn_mp_export.c
x CryptX-0.076/src/ltm/bn_mp_exptmod.c
x CryptX-0.076/src/ltm/bn_mp_exptmod_fast.c
x CryptX-0.076/src/ltm/bn_mp_expt_d.c
x CryptX-0.076/src/ltm/bn_mp_expt_d_ex.c
x CryptX-0.076/src/ltm/bn_mp_exteuclid.c
x CryptX-0.076/src/ltm/bn_mp_fread.c
x CryptX-0.076/src/ltm/bn_mp_fwrite.c
x CryptX-0.076/src/ltm/bn_mp_gcd.c
x CryptX-0.076/src/ltm/bn_mp_get_bit.c
x CryptX-0.076/src/ltm/bn_mp_get_int.c
x CryptX-0.076/src/ltm/bn_mp_get_long.c
x CryptX-0.076/src/ltm/bn_mp_grow.c
x CryptX-0.076/src/ltm/bn_mp_import.c
x CryptX-0.076/src/ltm/bn_mp_init.c
x CryptX-0.076/src/ltm/bn_mp_init_copy.c
x CryptX-0.076/src/ltm/bn_mp_init_multi.c
x CryptX-0.076/src/ltm/bn_mp_init_set.c
x CryptX-0.076/src/ltm/bn_mp_init_set_int.c
x CryptX-0.076/src/ltm/bn_mp_init_size.c
x CryptX-0.076/src/ltm/bn_mp_invmod.c
x CryptX-0.076/src/ltm/bn_mp_invmod_slow.c
x CryptX-0.076/src/ltm/bn_mp_is_square.c
x CryptX-0.076/src/ltm/bn_mp_jacobi.c
x CryptX-0.076/src/ltm/bn_mp_karatsuba_mul.c
x CryptX-0.076/src/ltm/bn_mp_karatsuba_sqr.c
x CryptX-0.076/src/ltm/bn_mp_kronecker.c
x CryptX-0.076/src/ltm/bn_mp_lcm.c
x CryptX-0.076/src/ltm/bn_mp_lshd.c
x CryptX-0.076/src/ltm/bn_mp_mod.c
x CryptX-0.076/src/ltm/bn_mp_mod_2d.c
x CryptX-0.076/src/ltm/bn_mp_mod_d.c
x CryptX-0.076/src/ltm/bn_mp_montgomery_calc_normalization.c
x CryptX-0.076/src/ltm/bn_mp_montgomery_reduce.c
x CryptX-0.076/src/ltm/bn_mp_montgomery_setup.c
x CryptX-0.076/src/ltm/bn_mp_mul.c
x CryptX-0.076/src/ltm/bn_mp_mulmod.c
x CryptX-0.076/src/ltm/bn_mp_mul_2.c
x CryptX-0.076/src/ltm/bn_mp_mul_2d.c
x CryptX-0.076/src/ltm/bn_mp_mul_d.c
x CryptX-0.076/src/ltm/bn_mp_neg.c
x CryptX-0.076/src/ltm/bn_mp_n_root.c
x CryptX-0.076/src/ltm/bn_mp_n_root_ex.c
x CryptX-0.076/src/ltm/bn_mp_or.c
x CryptX-0.076/src/ltm/bn_mp_prime_fermat.c
x CryptX-0.076/src/ltm/bn_mp_prime_frobenius_underwood.c
x CryptX-0.076/src/ltm/bn_mp_prime_is_divisible.c
x CryptX-0.076/src/ltm/bn_mp_prime_is_prime.c
x CryptX-0.076/src/ltm/bn_mp_prime_miller_rabin.c
x CryptX-0.076/src/ltm/bn_mp_prime_next_prime.c
x CryptX-0.076/src/ltm/bn_mp_prime_rabin_miller_trials.c
x CryptX-0.076/src/ltm/bn_mp_prime_random_ex.c
x CryptX-0.076/src/ltm/bn_mp_prime_strong_lucas_selfridge.c
x CryptX-0.076/src/ltm/bn_mp_radix_size.c
x CryptX-0.076/src/ltm/bn_mp_radix_smap.c
x CryptX-0.076/src/ltm/bn_mp_rand.c
x CryptX-0.076/src/ltm/bn_mp_read_radix.c
x CryptX-0.076/src/ltm/bn_mp_read_signed_bin.c
x CryptX-0.076/src/ltm/bn_mp_read_unsigned_bin.c
x CryptX-0.076/src/ltm/bn_mp_reduce.c
x CryptX-0.076/src/ltm/bn_mp_reduce_2k.c
x CryptX-0.076/src/ltm/bn_mp_reduce_2k_l.c
x CryptX-0.076/src/ltm/bn_mp_reduce_2k_setup.c
x CryptX-0.076/src/ltm/bn_mp_reduce_2k_setup_l.c
x CryptX-0.076/src/ltm/bn_mp_reduce_is_2k.c
x CryptX-0.076/src/ltm/bn_mp_reduce_is_2k_l.c
x CryptX-0.076/src/ltm/bn_mp_reduce_setup.c
x CryptX-0.076/src/ltm/bn_mp_rshd.c
x CryptX-0.076/src/ltm/bn_mp_set.c
x CryptX-0.076/src/ltm/bn_mp_set_int.c
x CryptX-0.076/src/ltm/bn_mp_set_long.c
x CryptX-0.076/src/ltm/bn_mp_shrink.c
x CryptX-0.076/src/ltm/bn_mp_signed_bin_size.c
x CryptX-0.076/src/ltm/bn_mp_sqr.c
x CryptX-0.076/src/ltm/bn_mp_sqrmod.c
x CryptX-0.076/src/ltm/bn_mp_sqrt.c
x CryptX-0.076/src/ltm/bn_mp_sqrtmod_prime.c
x CryptX-0.076/src/ltm/bn_mp_sub.c
x CryptX-0.076/src/ltm/bn_mp_submod.c
x CryptX-0.076/src/ltm/bn_mp_sub_d.c
x CryptX-0.076/src/ltm/bn_mp_tc_and.c
x CryptX-0.076/src/ltm/bn_mp_tc_div_2d.c
x CryptX-0.076/src/ltm/bn_mp_tc_or.c
x CryptX-0.076/src/ltm/bn_mp_tc_xor.c
x CryptX-0.076/src/ltm/bn_mp_toom_mul.c
x CryptX-0.076/src/ltm/bn_mp_toom_sqr.c
x CryptX-0.076/src/ltm/bn_mp_toradix.c
x CryptX-0.076/src/ltm/bn_mp_toradix_n.c
x CryptX-0.076/src/ltm/bn_mp_to_signed_bin.c
x CryptX-0.076/src/ltm/bn_mp_to_signed_bin_n.c
x CryptX-0.076/src/ltm/bn_mp_to_unsigned_bin.c
x CryptX-0.076/src/ltm/bn_mp_to_unsigned_bin_n.c
x CryptX-0.076/src/ltm/bn_mp_unsigned_bin_size.c
x CryptX-0.076/src/ltm/bn_mp_xor.c
x CryptX-0.076/src/ltm/bn_mp_zero.c
x CryptX-0.076/src/ltm/bn_prime_tab.c
x CryptX-0.076/src/ltm/bn_reverse.c
x CryptX-0.076/src/ltm/bn_s_mp_add.c
x CryptX-0.076/src/ltm/bn_s_mp_exptmod.c
x CryptX-0.076/src/ltm/bn_s_mp_mul_digs.c
x CryptX-0.076/src/ltm/bn_s_mp_mul_high_digs.c
x CryptX-0.076/src/ltm/bn_s_mp_sqr.c
x CryptX-0.076/src/ltm/bn_s_mp_sub.c
x CryptX-0.076/src/ltm/LICENSE
x CryptX-0.076/src/ltm/tommath.h
x CryptX-0.076/src/ltm/tommath_class.h
x CryptX-0.076/src/ltm/tommath_private.h
x CryptX-0.076/src/ltm/tommath_superclass.h
x CryptX-0.076/src/Makefile
x CryptX-0.076/src/Makefile.nmake
x CryptX-0.076/src/README.txt
x CryptX-0.076/t/
x CryptX-0.076/t/001_compile.t
x CryptX-0.076/t/002_all_pm.t
x CryptX-0.076/t/003_all_pm_pod.t
x CryptX-0.076/t/004_all_pm_pod_spelling.t
x CryptX-0.076/t/005_all_pm_pod_coverage.t
x CryptX-0.076/t/auth_enc_ccm.t
x CryptX-0.076/t/auth_enc_ccm_test_vector_ltc.t
x CryptX-0.076/t/auth_enc_chacha20poly1305.t
x CryptX-0.076/t/auth_enc_eax.t
x CryptX-0.076/t/auth_enc_eax_test_vector_ltc.t
x CryptX-0.076/t/auth_enc_gcm.t
x CryptX-0.076/t/auth_enc_gcm_test_vector_ltc.t
x CryptX-0.076/t/auth_enc_ocb.t
x CryptX-0.076/t/auth_enc_ocb_test_vectors_ietf.t
x CryptX-0.076/t/checksum.t
x CryptX-0.076/t/cipher_aes.t
x CryptX-0.076/t/cipher_aes_test_vectors_bc.t
x CryptX-0.076/t/cipher_anubis.t
x CryptX-0.076/t/cipher_blowfish.t
x CryptX-0.076/t/cipher_camellia.t
x CryptX-0.076/t/cipher_cast5.t
x CryptX-0.076/t/cipher_des.t
x CryptX-0.076/t/cipher_des_ede.t
x CryptX-0.076/t/cipher_idea.t
x CryptX-0.076/t/cipher_idea_compat.t
x CryptX-0.076/t/cipher_kasumi.t
x CryptX-0.076/t/cipher_khazad.t
x CryptX-0.076/t/cipher_multi2.t
x CryptX-0.076/t/cipher_multi2_rounds.t
x CryptX-0.076/t/cipher_noekeon.t
x CryptX-0.076/t/cipher_rc2.t
x CryptX-0.076/t/cipher_rc5.t
x CryptX-0.076/t/cipher_rc6.t
x CryptX-0.076/t/cipher_saferp.t
x CryptX-0.076/t/cipher_safer_k128.t
x CryptX-0.076/t/cipher_safer_k64.t
x CryptX-0.076/t/cipher_safer_sk128.t
x CryptX-0.076/t/cipher_safer_sk64.t
x CryptX-0.076/t/cipher_seed.t
x CryptX-0.076/t/cipher_seed_test_vectors_bc.t
x CryptX-0.076/t/cipher_serpent.t
x CryptX-0.076/t/cipher_serpent_compat.t
x CryptX-0.076/t/cipher_skipjack.t
x CryptX-0.076/t/cipher_stream.t
x CryptX-0.076/t/cipher_stream_rabbit.t
x CryptX-0.076/t/cipher_stream_salsa20.t
x CryptX-0.076/t/cipher_test_vectors_ltc.t
x CryptX-0.076/t/cipher_test_vectors_openssl.t
x CryptX-0.076/t/cipher_twofish.t
x CryptX-0.076/t/cipher_twofish_test_vectors_bc.t
x CryptX-0.076/t/cipher_xtea.t
x CryptX-0.076/t/cipher_xtea_test_vectors_bc.t
x CryptX-0.076/t/crypt-misc.t
x CryptX-0.076/t/data/
x CryptX-0.076/t/data/binary-test.file
x CryptX-0.076/t/data/cryptx_priv_dh1.bin
x CryptX-0.076/t/data/cryptx_priv_dh2.bin
x CryptX-0.076/t/data/cryptx_priv_dh_pg1.bin
x CryptX-0.076/t/data/cryptx_priv_dh_pg2.bin
x CryptX-0.076/t/data/cryptx_priv_dsa1.der
x CryptX-0.076/t/data/cryptx_priv_dsa1.pem
x CryptX-0.076/t/data/cryptx_priv_dsa2.der
x CryptX-0.076/t/data/cryptx_priv_dsa2.pem
x CryptX-0.076/t/data/cryptx_priv_ecc1.der
x CryptX-0.076/t/data/cryptx_priv_ecc1.pem
x CryptX-0.076/t/data/cryptx_priv_ecc1_OLD.der
x CryptX-0.076/t/data/cryptx_priv_ecc1_OLD.pem
x CryptX-0.076/t/data/cryptx_priv_ecc2.der
x CryptX-0.076/t/data/cryptx_priv_ecc2.pem
x CryptX-0.076/t/data/cryptx_priv_ecc2_OLD.der
x CryptX-0.076/t/data/cryptx_priv_ecc2_OLD.pem
x CryptX-0.076/t/data/cryptx_priv_rsa1.der
x CryptX-0.076/t/data/cryptx_priv_rsa1.pem
x CryptX-0.076/t/data/cryptx_priv_rsa2.der
x CryptX-0.076/t/data/cryptx_priv_rsa2.pem
x CryptX-0.076/t/data/cryptx_pub_dh1.bin
x CryptX-0.076/t/data/cryptx_pub_dh2.bin
x CryptX-0.076/t/data/cryptx_pub_dh_pg1.bin
x CryptX-0.076/t/data/cryptx_pub_dh_pg2.bin
x CryptX-0.076/t/data/cryptx_pub_dsa1.der
x CryptX-0.076/t/data/cryptx_pub_dsa1.pem
x CryptX-0.076/t/data/cryptx_pub_dsa2.der
x CryptX-0.076/t/data/cryptx_pub_dsa2.pem
x CryptX-0.076/t/data/cryptx_pub_ecc1.der
x CryptX-0.076/t/data/cryptx_pub_ecc1.pem
x CryptX-0.076/t/data/cryptx_pub_ecc1_OLD.der
x CryptX-0.076/t/data/cryptx_pub_ecc1_OLD.pem
x CryptX-0.076/t/data/cryptx_pub_ecc2.der
x CryptX-0.076/t/data/cryptx_pub_ecc2.pem
x CryptX-0.076/t/data/cryptx_pub_ecc2_OLD.der
x CryptX-0.076/t/data/cryptx_pub_ecc2_OLD.pem
x CryptX-0.076/t/data/cryptx_pub_rsa1.der
x CryptX-0.076/t/data/cryptx_pub_rsa1.pem
x CryptX-0.076/t/data/cryptx_pub_rsa2.der
x CryptX-0.076/t/data/cryptx_pub_rsa2.pem
x CryptX-0.076/t/data/dsa-aes128.pem
x CryptX-0.076/t/data/dsa-aes192.pem
x CryptX-0.076/t/data/dsa-aes256.pem
x CryptX-0.076/t/data/dsa-camellia128.pem
x CryptX-0.076/t/data/dsa-camellia192.pem
x CryptX-0.076/t/data/dsa-camellia256.pem
x CryptX-0.076/t/data/dsa-des.pem
x CryptX-0.076/t/data/dsa-des3.pem
x CryptX-0.076/t/data/dsa-param.pem
x CryptX-0.076/t/data/dsa-seed.pem
x CryptX-0.076/t/data/ec-aes128.pem
x CryptX-0.076/t/data/ec-aes192.pem
x CryptX-0.076/t/data/ec-aes256.pem
x CryptX-0.076/t/data/ec-camellia128.pem
x CryptX-0.076/t/data/ec-camellia192.pem
x CryptX-0.076/t/data/ec-camellia256.pem
x CryptX-0.076/t/data/ec-des.pem
x CryptX-0.076/t/data/ec-des3.pem
x CryptX-0.076/t/data/ec-seed.pem
x CryptX-0.076/t/data/info.txt
x CryptX-0.076/t/data/jwk_ec-priv1.json
x CryptX-0.076/t/data/jwk_ec-pub.json
x CryptX-0.076/t/data/jwk_ec-pub1.json
x CryptX-0.076/t/data/jwk_ed25519-priv1.json
x CryptX-0.076/t/data/jwk_ed25519-pub1.json
x CryptX-0.076/t/data/jwk_rsa-priv.json
x CryptX-0.076/t/data/jwk_rsa-priv1.json
x CryptX-0.076/t/data/jwk_rsa-pub1.json
x CryptX-0.076/t/data/jwk_x25519-priv1.json
x CryptX-0.076/t/data/jwk_x25519-pub1.json
x CryptX-0.076/t/data/openssl_dsa1.der
x CryptX-0.076/t/data/openssl_dsa1.pem
x CryptX-0.076/t/data/openssl_dsa2.der
x CryptX-0.076/t/data/openssl_dsa2.pem
x CryptX-0.076/t/data/openssl_ec-short.der
x CryptX-0.076/t/data/openssl_ec-short.pem
x CryptX-0.076/t/data/openssl_ec-short.pub.der
x CryptX-0.076/t/data/openssl_ec-short.pub.pem
x CryptX-0.076/t/data/openssl_ec1.key.pem
x CryptX-0.076/t/data/openssl_ec1.pri.der
x CryptX-0.076/t/data/openssl_ec1.pri.pem
x CryptX-0.076/t/data/openssl_ec1.pric.der
x CryptX-0.076/t/data/openssl_ec1.pric.pem
x CryptX-0.076/t/data/openssl_ec1.pub.der
x CryptX-0.076/t/data/openssl_ec1.pub.pem
x CryptX-0.076/t/data/openssl_ec1.pubc.der
x CryptX-0.076/t/data/openssl_ec1.pubc.pem
x CryptX-0.076/t/data/openssl_ed25519_pk.der
x CryptX-0.076/t/data/openssl_ed25519_pk.pem
x CryptX-0.076/t/data/openssl_ed25519_sk.der
x CryptX-0.076/t/data/openssl_ed25519_sk.pem
x CryptX-0.076/t/data/openssl_ed25519_sk.pkcs8
x CryptX-0.076/t/data/openssl_ed25519_sk_pbes1.pkcs8
x CryptX-0.076/t/data/openssl_ed25519_sk_pbes2.pkcs8
x CryptX-0.076/t/data/openssl_ed25519_sk_pw.pem
x CryptX-0.076/t/data/openssl_ed25519_sk_pw_t.pem
x CryptX-0.076/t/data/openssl_ed25519_sk_t.pem
x CryptX-0.076/t/data/openssl_ed25519_x509.der
x CryptX-0.076/t/data/openssl_ed25519_x509.pem
x CryptX-0.076/t/data/openssl_rsa-x509.der
x CryptX-0.076/t/data/openssl_rsa-x509.pem
x CryptX-0.076/t/data/openssl_rsa1.der
x CryptX-0.076/t/data/openssl_rsa1.pem
x CryptX-0.076/t/data/openssl_rsa1.pubonly.der
x CryptX-0.076/t/data/openssl_rsa1.pubonly.pem
x CryptX-0.076/t/data/openssl_rsa2.der
x CryptX-0.076/t/data/openssl_rsa2.pem
x CryptX-0.076/t/data/openssl_rsa2.pubonly.der
x CryptX-0.076/t/data/openssl_rsa2.pubonly.pem
x CryptX-0.076/t/data/openssl_x25519_pk.der
x CryptX-0.076/t/data/openssl_x25519_pk.pem
x CryptX-0.076/t/data/openssl_x25519_sk.der
x CryptX-0.076/t/data/openssl_x25519_sk.pem
x CryptX-0.076/t/data/openssl_x25519_sk.pkcs8
x CryptX-0.076/t/data/openssl_x25519_sk_pbes1.pkcs8
x CryptX-0.076/t/data/openssl_x25519_sk_pbes2.pkcs8
x CryptX-0.076/t/data/openssl_x25519_sk_pw.pem
x CryptX-0.076/t/data/openssl_x25519_sk_pw_t.pem
x CryptX-0.076/t/data/openssl_x25519_sk_t.pem
x CryptX-0.076/t/data/pkcs8.ec-priv-nopass.der
x CryptX-0.076/t/data/pkcs8.ec-priv-nopass.pem
x CryptX-0.076/t/data/pkcs8.ec-priv-pass.der
x CryptX-0.076/t/data/pkcs8.ec-priv-pass.pem
x CryptX-0.076/t/data/pkcs8.ec-short-priv-nopass.der
x CryptX-0.076/t/data/pkcs8.ec-short-priv-nopass.pem
x CryptX-0.076/t/data/pkcs8.ec-short-priv-pass.der
x CryptX-0.076/t/data/pkcs8.ec-short-priv-pass.pem
x CryptX-0.076/t/data/pkcs8.rsa-priv-nopass.der
x CryptX-0.076/t/data/pkcs8.rsa-priv-nopass.pem
x CryptX-0.076/t/data/pkcs8.rsa-priv-pass.der
x CryptX-0.076/t/data/pkcs8.rsa-priv-pass.pem
x CryptX-0.076/t/data/rsa-aes128.pem
x CryptX-0.076/t/data/rsa-aes192.pem
x CryptX-0.076/t/data/rsa-aes256.pem
x CryptX-0.076/t/data/rsa-camellia128.pem
x CryptX-0.076/t/data/rsa-camellia192.pem
x CryptX-0.076/t/data/rsa-camellia256.pem
x CryptX-0.076/t/data/rsa-des.pem
x CryptX-0.076/t/data/rsa-des3.pem
x CryptX-0.076/t/data/rsa-seed.pem
x CryptX-0.076/t/data/ssh/
x CryptX-0.076/t/data/ssh/ssh_dsa_1024
x CryptX-0.076/t/data/ssh/ssh_dsa_1024.pub
x CryptX-0.076/t/data/ssh/ssh_dsa_1024.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_dsa_1024.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_ecdsa_256
x CryptX-0.076/t/data/ssh/ssh_ecdsa_256.pub
x CryptX-0.076/t/data/ssh/ssh_ecdsa_256.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_ecdsa_256.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_ecdsa_384
x CryptX-0.076/t/data/ssh/ssh_ecdsa_384.pub
x CryptX-0.076/t/data/ssh/ssh_ecdsa_384.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_ecdsa_384.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_ecdsa_521
x CryptX-0.076/t/data/ssh/ssh_ecdsa_521.pub
x CryptX-0.076/t/data/ssh/ssh_ecdsa_521.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_ecdsa_521.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_ed25519.priv
x CryptX-0.076/t/data/ssh/ssh_ed25519.pub
x CryptX-0.076/t/data/ssh/ssh_ed25519.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_ed25519_pw.priv
x CryptX-0.076/t/data/ssh/ssh_rsa_1024
x CryptX-0.076/t/data/ssh/ssh_rsa_1024.pub
x CryptX-0.076/t/data/ssh/ssh_rsa_1024.pub.pem
x CryptX-0.076/t/data/ssh/ssh_rsa_1024.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_rsa_1024.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_rsa_1024_passwd
x CryptX-0.076/t/data/ssh/ssh_rsa_1536
x CryptX-0.076/t/data/ssh/ssh_rsa_1536.pub
x CryptX-0.076/t/data/ssh/ssh_rsa_1536.pub.pem
x CryptX-0.076/t/data/ssh/ssh_rsa_1536.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_rsa_1536.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_rsa_1536_passwd
x CryptX-0.076/t/data/ssh/ssh_rsa_2048
x CryptX-0.076/t/data/ssh/ssh_rsa_2048.pub
x CryptX-0.076/t/data/ssh/ssh_rsa_2048.pub.pem
x CryptX-0.076/t/data/ssh/ssh_rsa_2048.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_rsa_2048.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_rsa_2048_passwd
x CryptX-0.076/t/data/ssh/ssh_rsa_4096
x CryptX-0.076/t/data/ssh/ssh_rsa_4096.pub
x CryptX-0.076/t/data/ssh/ssh_rsa_4096.pub.pem
x CryptX-0.076/t/data/ssh/ssh_rsa_4096.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_rsa_4096.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_rsa_4096_passwd
x CryptX-0.076/t/data/ssh/ssh_rsa_768
x CryptX-0.076/t/data/ssh/ssh_rsa_768.pub
x CryptX-0.076/t/data/ssh/ssh_rsa_768.pub.pem
x CryptX-0.076/t/data/ssh/ssh_rsa_768.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_rsa_768.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_rsa_768_passwd
x CryptX-0.076/t/data/ssh/ssh_rsa_8192
x CryptX-0.076/t/data/ssh/ssh_rsa_8192.pub
x CryptX-0.076/t/data/ssh/ssh_rsa_8192.pub.pem
x CryptX-0.076/t/data/ssh/ssh_rsa_8192.pub.pkcs8
x CryptX-0.076/t/data/ssh/ssh_rsa_8192.pub.rfc4716
x CryptX-0.076/t/data/ssh/ssh_rsa_8192_passwd
x CryptX-0.076/t/data/text-CR.file
x CryptX-0.076/t/data/text-CRLF.file
x CryptX-0.076/t/data/text-LF.file
x CryptX-0.076/t/digest_blake2b_160.t
x CryptX-0.076/t/digest_blake2b_256.t
x CryptX-0.076/t/digest_blake2b_384.t
x CryptX-0.076/t/digest_blake2b_512.t
x CryptX-0.076/t/digest_blake2s_128.t
x CryptX-0.076/t/digest_blake2s_160.t
x CryptX-0.076/t/digest_blake2s_224.t
x CryptX-0.076/t/digest_blake2s_256.t
x CryptX-0.076/t/digest_chaes.t
x CryptX-0.076/t/digest_keccak224.t
x CryptX-0.076/t/digest_keccak256.t
x CryptX-0.076/t/digest_keccak384.t
x CryptX-0.076/t/digest_keccak512.t
x CryptX-0.076/t/digest_md2.t
x CryptX-0.076/t/digest_md4.t
x CryptX-0.076/t/digest_md5.t
x CryptX-0.076/t/digest_ripemd128.t
x CryptX-0.076/t/digest_ripemd160.t
x CryptX-0.076/t/digest_ripemd256.t
x CryptX-0.076/t/digest_ripemd320.t
x CryptX-0.076/t/digest_sha1.t
x CryptX-0.076/t/digest_sha224.t
x CryptX-0.076/t/digest_sha256.t
x CryptX-0.076/t/digest_sha384.t
x CryptX-0.076/t/digest_sha3_224.t
x CryptX-0.076/t/digest_sha3_256.t
x CryptX-0.076/t/digest_sha3_384.t
x CryptX-0.076/t/digest_sha3_512.t
x CryptX-0.076/t/digest_sha512.t
x CryptX-0.076/t/digest_sha512_224.t
x CryptX-0.076/t/digest_sha512_256.t
x CryptX-0.076/t/digest_shake.t
x CryptX-0.076/t/digest_test_vectors_ltc.t
x CryptX-0.076/t/digest_tiger192.t
x CryptX-0.076/t/digest_whirlpool.t
x CryptX-0.076/t/jwk.t
x CryptX-0.076/t/key_derivation.t
x CryptX-0.076/t/mac_blake2b.t
x CryptX-0.076/t/mac_blake2s.t
x CryptX-0.076/t/mac_f9.t
x CryptX-0.076/t/mac_hmac.t
x CryptX-0.076/t/mac_hmac_nist.t
x CryptX-0.076/t/mac_hmac_test_vectors_ltc.t
x CryptX-0.076/t/mac_omac.t
x CryptX-0.076/t/mac_omac_test_vectors_ltc.t
x CryptX-0.076/t/mac_pelican.t
x CryptX-0.076/t/mac_pmac.t
x CryptX-0.076/t/mac_pmac_test_vectors_ltc.t
x CryptX-0.076/t/mac_poly1305.t
x CryptX-0.076/t/mac_xcbc.t
x CryptX-0.076/t/mbi_ltm/
x CryptX-0.076/t/mbi_ltm/bigfltpm.inc
x CryptX-0.076/t/mbi_ltm/bigintpm.inc
x CryptX-0.076/t/mbi_ltm_01load.t
x CryptX-0.076/t/mbi_ltm_bigfltpm.t
x CryptX-0.076/t/mbi_ltm_bigintg.t
x CryptX-0.076/t/mbi_ltm_bigintpm.t
x CryptX-0.076/t/mbi_ltm_biglog.t
x CryptX-0.076/t/mbi_ltm_bigroot.t
x CryptX-0.076/t/mbi_ltm_bugs.t
x CryptX-0.076/t/mbi_ltm_mbi-from-big-scalar.t
x CryptX-0.076/t/mbi_ltm_storable.t
x CryptX-0.076/t/mode_cbc.t
x CryptX-0.076/t/mode_cfb.t
x CryptX-0.076/t/mode_ctr.t
x CryptX-0.076/t/mode_ecb.t
x CryptX-0.076/t/mode_ofb.t
x CryptX-0.076/t/pkcs8.t
x CryptX-0.076/t/pk_dh.t
x CryptX-0.076/t/pk_dsa.t
x CryptX-0.076/t/pk_dsa_test_vectors_openssl.t
x CryptX-0.076/t/pk_ecc.t
x CryptX-0.076/t/pk_ecc_test_vectors_openssl.t
x CryptX-0.076/t/pk_ed25519.t
x CryptX-0.076/t/pk_enc_pem.t
x CryptX-0.076/t/pk_rsa.t
x CryptX-0.076/t/pk_rsa_test_vectors_openssl.t
x CryptX-0.076/t/pk_x25519.t
x CryptX-0.076/t/prng.t
x CryptX-0.076/t/prng_chacha20.t
x CryptX-0.076/t/prng_fortuna.t
x CryptX-0.076/t/prng_rc4.t
x CryptX-0.076/t/prng_sober128.t
x CryptX-0.076/t/prng_yarrow.t
x CryptX-0.076/t/sshkey.t
x CryptX-0.076/typemap
Entering CryptX-0.076
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Running Makefile.PL
Configuring CryptX-0.076 ... Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for CryptX
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have Math::BigInt 0 ... Yes (1.999818)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Building and testing CryptX-0.076 ... cp lib/CryptX.pm blib/lib/CryptX.pm
cp lib/Crypt/Digest/SHA512.pm blib/lib/Crypt/Digest/SHA512.pm
cp lib/Crypt/Digest/MD4.pm blib/lib/Crypt/Digest/MD4.pm
cp lib/Crypt/Cipher/RC2.pm blib/lib/Crypt/Cipher/RC2.pm
cp lib/Crypt/Cipher.pm blib/lib/Crypt/Cipher.pm
cp lib/Crypt/Checksum.pm blib/lib/Crypt/Checksum.pm
cp lib/Crypt/Cipher/XTEA.pm blib/lib/Crypt/Cipher/XTEA.pm
cp lib/Crypt/Cipher/SAFERP.pm blib/lib/Crypt/Cipher/SAFERP.pm
cp lib/Crypt/Cipher/RC5.pm blib/lib/Crypt/Cipher/RC5.pm
cp lib/Crypt/Digest/BLAKE2s_256.pm blib/lib/Crypt/Digest/BLAKE2s_256.pm
cp lib/Crypt/Digest/Keccak384.pm blib/lib/Crypt/Digest/Keccak384.pm
cp lib/Crypt/Cipher/SAFER_K64.pm blib/lib/Crypt/Cipher/SAFER_K64.pm
cp lib/Crypt/Digest/CHAES.pm blib/lib/Crypt/Digest/CHAES.pm
cp lib/Crypt/Digest/SHA1.pm blib/lib/Crypt/Digest/SHA1.pm
cp lib/Crypt/Cipher/SAFER_K128.pm blib/lib/Crypt/Cipher/SAFER_K128.pm
cp lib/Crypt/Checksum/CRC32.pm blib/lib/Crypt/Checksum/CRC32.pm
cp lib/Crypt/Digest/BLAKE2s_224.pm blib/lib/Crypt/Digest/BLAKE2s_224.pm
cp lib/Crypt/AuthEnc/CCM.pm blib/lib/Crypt/AuthEnc/CCM.pm
cp lib/Crypt/Mode/CTR.pm blib/lib/Crypt/Mode/CTR.pm
cp lib/Crypt/AuthEnc/EAX.pm blib/lib/Crypt/AuthEnc/EAX.pm
cp lib/Crypt/Cipher/Blowfish.pm blib/lib/Crypt/Cipher/Blowfish.pm
cp lib/Crypt/Cipher/SEED.pm blib/lib/Crypt/Cipher/SEED.pm
cp lib/Crypt/Digest/SHA3_224.pm blib/lib/Crypt/Digest/SHA3_224.pm
cp lib/Crypt/Mac/F9.pm blib/lib/Crypt/Mac/F9.pm
cp lib/Crypt/Digest/Keccak224.pm blib/lib/Crypt/Digest/Keccak224.pm
cp lib/Crypt/Cipher/DES.pm blib/lib/Crypt/Cipher/DES.pm
cp lib/Crypt/Stream/Sober128.pm blib/lib/Crypt/Stream/Sober128.pm
cp lib/Crypt/Digest/RIPEMD320.pm blib/lib/Crypt/Digest/RIPEMD320.pm
cp lib/Crypt/Cipher/Serpent.pm blib/lib/Crypt/Cipher/Serpent.pm
cp lib/Crypt/Digest/RIPEMD256.pm blib/lib/Crypt/Digest/RIPEMD256.pm
cp lib/Crypt/Digest/RIPEMD160.pm blib/lib/Crypt/Digest/RIPEMD160.pm
cp lib/Crypt/Digest/SHA512_256.pm blib/lib/Crypt/Digest/SHA512_256.pm
cp lib/Crypt/Digest/BLAKE2s_160.pm blib/lib/Crypt/Digest/BLAKE2s_160.pm
cp lib/Crypt/PRNG/Fortuna.pm blib/lib/Crypt/PRNG/Fortuna.pm
cp lib/Crypt/Cipher/MULTI2.pm blib/lib/Crypt/Cipher/MULTI2.pm
cp lib/Crypt/Mode/ECB.pm blib/lib/Crypt/Mode/ECB.pm
cp lib/Crypt/Mode/CFB.pm blib/lib/Crypt/Mode/CFB.pm
cp lib/Crypt/Cipher/SAFER_SK64.pm blib/lib/Crypt/Cipher/SAFER_SK64.pm
cp lib/Crypt/PK/Ed25519.pm blib/lib/Crypt/PK/Ed25519.pm
cp lib/Crypt/PRNG.pm blib/lib/Crypt/PRNG.pm
cp lib/Crypt/Digest.pm blib/lib/Crypt/Digest.pm
cp lib/Crypt/Mode/CBC.pm blib/lib/Crypt/Mode/CBC.pm
cp lib/Crypt/AuthEnc/ChaCha20Poly1305.pm blib/lib/Crypt/AuthEnc/ChaCha20Poly1305.pm
cp lib/Crypt/Stream/ChaCha.pm blib/lib/Crypt/Stream/ChaCha.pm
cp lib/Crypt/Digest/SHA512_224.pm blib/lib/Crypt/Digest/SHA512_224.pm
cp lib/Crypt/Mac/BLAKE2s.pm blib/lib/Crypt/Mac/BLAKE2s.pm
cp lib/Crypt/Mac/OMAC.pm blib/lib/Crypt/Mac/OMAC.pm
cp lib/Crypt/Mode/OFB.pm blib/lib/Crypt/Mode/OFB.pm
cp lib/Crypt/Cipher/SAFER_SK128.pm blib/lib/Crypt/Cipher/SAFER_SK128.pm
cp lib/Crypt/Stream/Rabbit.pm blib/lib/Crypt/Stream/Rabbit.pm
cp lib/Crypt/Mac/Pelican.pm blib/lib/Crypt/Mac/Pelican.pm
cp lib/Crypt/Cipher/RC6.pm blib/lib/Crypt/Cipher/RC6.pm
cp lib/Crypt/PK/DSA.pm blib/lib/Crypt/PK/DSA.pm
cp lib/Crypt/PRNG/RC4.pm blib/lib/Crypt/PRNG/RC4.pm
cp lib/Crypt/Mode.pm blib/lib/Crypt/Mode.pm
cp lib/Crypt/Cipher/AES.pm blib/lib/Crypt/Cipher/AES.pm
cp lib/Crypt/PK/DH.pm blib/lib/Crypt/PK/DH.pm
cp lib/Crypt/Checksum/Adler32.pm blib/lib/Crypt/Checksum/Adler32.pm
cp lib/Crypt/Cipher/Noekeon.pm blib/lib/Crypt/Cipher/Noekeon.pm
cp lib/Crypt/Cipher/DES_EDE.pm blib/lib/Crypt/Cipher/DES_EDE.pm
cp lib/Crypt/PRNG/ChaCha20.pm blib/lib/Crypt/PRNG/ChaCha20.pm
cp lib/Crypt/Mac/Poly1305.pm blib/lib/Crypt/Mac/Poly1305.pm
cp lib/Crypt/Cipher/Skipjack.pm blib/lib/Crypt/Cipher/Skipjack.pm
cp lib/Crypt/Stream/Salsa20.pm blib/lib/Crypt/Stream/Salsa20.pm
cp lib/Crypt/AuthEnc/GCM.pm blib/lib/Crypt/AuthEnc/GCM.pm
cp lib/Crypt/Mac/HMAC.pm blib/lib/Crypt/Mac/HMAC.pm
cp lib/Crypt/Cipher/Anubis.pm blib/lib/Crypt/Cipher/Anubis.pm
cp lib/Math/BigInt/LTM.pm blib/lib/Math/BigInt/LTM.pm
cp lib/Crypt/AuthEnc/OCB.pm blib/lib/Crypt/AuthEnc/OCB.pm
cp lib/Crypt/Digest/SHA256.pm blib/lib/Crypt/Digest/SHA256.pm
cp lib/Crypt/Mac/BLAKE2b.pm blib/lib/Crypt/Mac/BLAKE2b.pm
cp lib/Crypt/Digest/Tiger192.pm blib/lib/Crypt/Digest/Tiger192.pm
cp lib/Crypt/Digest/BLAKE2b_384.pm blib/lib/Crypt/Digest/BLAKE2b_384.pm
cp lib/Crypt/PK.pm blib/lib/Crypt/PK.pm
cp lib/Crypt/PK/RSA.pm blib/lib/Crypt/PK/RSA.pm
cp lib/Crypt/Digest/SHA3_384.pm blib/lib/Crypt/Digest/SHA3_384.pm
cp lib/Crypt/Cipher/Khazad.pm blib/lib/Crypt/Cipher/Khazad.pm
cp lib/Crypt/KeyDerivation.pm blib/lib/Crypt/KeyDerivation.pm
cp lib/Crypt/PK/ECC.pm blib/lib/Crypt/PK/ECC.pm
cp lib/Crypt/PK/X25519.pm blib/lib/Crypt/PK/X25519.pm
cp lib/Crypt/Cipher/KASUMI.pm blib/lib/Crypt/Cipher/KASUMI.pm
cp lib/Crypt/Misc.pm blib/lib/Crypt/Misc.pm
cp lib/Crypt/Digest/SHA3_256.pm blib/lib/Crypt/Digest/SHA3_256.pm
cp lib/Crypt/Mac/XCBC.pm blib/lib/Crypt/Mac/XCBC.pm
cp lib/Crypt/PRNG/Yarrow.pm blib/lib/Crypt/PRNG/Yarrow.pm
cp lib/Crypt/Cipher/Camellia.pm blib/lib/Crypt/Cipher/Camellia.pm
cp lib/Crypt/Mac.pm blib/lib/Crypt/Mac.pm
cp lib/Crypt/Cipher/IDEA.pm blib/lib/Crypt/Cipher/IDEA.pm
cp lib/Crypt/Cipher/Twofish.pm blib/lib/Crypt/Cipher/Twofish.pm
cp lib/Crypt/Digest/BLAKE2b_160.pm blib/lib/Crypt/Digest/BLAKE2b_160.pm
cp lib/Crypt/Stream/RC4.pm blib/lib/Crypt/Stream/RC4.pm
cp lib/Crypt/Digest/BLAKE2s_128.pm blib/lib/Crypt/Digest/BLAKE2s_128.pm
cp lib/Crypt/Digest/SHA224.pm blib/lib/Crypt/Digest/SHA224.pm
cp lib/Crypt/Digest/Keccak256.pm blib/lib/Crypt/Digest/Keccak256.pm
cp lib/Crypt/PRNG/Sober128.pm blib/lib/Crypt/PRNG/Sober128.pm
cp lib/Crypt/Digest/MD5.pm blib/lib/Crypt/Digest/MD5.pm
cp lib/Crypt/Digest/SHA384.pm blib/lib/Crypt/Digest/SHA384.pm
cp lib/Crypt/Digest/MD2.pm blib/lib/Crypt/Digest/MD2.pm
cp lib/Crypt/Digest/SHAKE.pm blib/lib/Crypt/Digest/SHAKE.pm
cp lib/Crypt/Digest/Keccak512.pm blib/lib/Crypt/Digest/Keccak512.pm
cp lib/Crypt/Mac/PMAC.pm blib/lib/Crypt/Mac/PMAC.pm
cp lib/Crypt/Digest/RIPEMD128.pm blib/lib/Crypt/Digest/RIPEMD128.pm
cp lib/Crypt/Digest/Whirlpool.pm blib/lib/Crypt/Digest/Whirlpool.pm
cp lib/Crypt/Digest/SHA3_512.pm blib/lib/Crypt/Digest/SHA3_512.pm
cp lib/Crypt/Digest/BLAKE2b_512.pm blib/lib/Crypt/Digest/BLAKE2b_512.pm
cp lib/Crypt/AuthEnc.pm blib/lib/Crypt/AuthEnc.pm
cp lib/Crypt/Stream/Sosemanuk.pm blib/lib/Crypt/Stream/Sosemanuk.pm
cp lib/Crypt/Digest/BLAKE2b_256.pm blib/lib/Crypt/Digest/BLAKE2b_256.pm
cp lib/Crypt/Cipher/CAST5.pm blib/lib/Crypt/Cipher/CAST5.pm
cd src && make ARFLAGS="cr" RANLIB="ranlib" AR="ar" CC="cc" LIB_EXT=.a OBJ_EXT=.o CFLAGS=" -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include "
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/aes/aes.c -o ltc/ciphers/aes/aes.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/anubis.c -o ltc/ciphers/anubis.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/blowfish.c -o ltc/ciphers/blowfish.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/camellia.c -o ltc/ciphers/camellia.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/cast5.c -o ltc/ciphers/cast5.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/des.c -o ltc/ciphers/des.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/idea.c -o ltc/ciphers/idea.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/kasumi.c -o ltc/ciphers/kasumi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/khazad.c -o ltc/ciphers/khazad.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/kseed.c -o ltc/ciphers/kseed.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/multi2.c -o ltc/ciphers/multi2.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/noekeon.c -o ltc/ciphers/noekeon.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/rc2.c -o ltc/ciphers/rc2.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/rc5.c -o ltc/ciphers/rc5.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/rc6.c -o ltc/ciphers/rc6.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/safer/safer.c -o ltc/ciphers/safer/safer.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/safer/saferp.c -o ltc/ciphers/safer/saferp.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/serpent.c -o ltc/ciphers/serpent.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/skipjack.c -o ltc/ciphers/skipjack.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/tea.c -o ltc/ciphers/tea.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/twofish/twofish.c -o ltc/ciphers/twofish/twofish.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/ciphers/xtea.c -o ltc/ciphers/xtea.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ccm/ccm_add_aad.c -o ltc/encauth/ccm/ccm_add_aad.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ccm/ccm_add_nonce.c -o ltc/encauth/ccm/ccm_add_nonce.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ccm/ccm_done.c -o ltc/encauth/ccm/ccm_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ccm/ccm_init.c -o ltc/encauth/ccm/ccm_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ccm/ccm_memory.c -o ltc/encauth/ccm/ccm_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ccm/ccm_process.c -o ltc/encauth/ccm/ccm_process.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ccm/ccm_reset.c -o ltc/encauth/ccm/ccm_reset.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_add_aad.c -o ltc/encauth/chachapoly/chacha20poly1305_add_aad.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_decrypt.c -o ltc/encauth/chachapoly/chacha20poly1305_decrypt.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_done.c -o ltc/encauth/chachapoly/chacha20poly1305_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_encrypt.c -o ltc/encauth/chachapoly/chacha20poly1305_encrypt.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_init.c -o ltc/encauth/chachapoly/chacha20poly1305_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_memory.c -o ltc/encauth/chachapoly/chacha20poly1305_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_setiv.c -o ltc/encauth/chachapoly/chacha20poly1305_setiv.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/chachapoly/chacha20poly1305_setiv_rfc7905.c -o ltc/encauth/chachapoly/chacha20poly1305_setiv_rfc7905.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/eax/eax_addheader.c -o ltc/encauth/eax/eax_addheader.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/eax/eax_decrypt.c -o ltc/encauth/eax/eax_decrypt.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/eax/eax_decrypt_verify_memory.c -o ltc/encauth/eax/eax_decrypt_verify_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/eax/eax_done.c -o ltc/encauth/eax/eax_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/eax/eax_encrypt.c -o ltc/encauth/eax/eax_encrypt.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/eax/eax_encrypt_authenticate_memory.c -o ltc/encauth/eax/eax_encrypt_authenticate_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/eax/eax_init.c -o ltc/encauth/eax/eax_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_add_aad.c -o ltc/encauth/gcm/gcm_add_aad.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_add_iv.c -o ltc/encauth/gcm/gcm_add_iv.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_done.c -o ltc/encauth/gcm/gcm_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_gf_mult.c -o ltc/encauth/gcm/gcm_gf_mult.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_init.c -o ltc/encauth/gcm/gcm_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_memory.c -o ltc/encauth/gcm/gcm_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_mult_h.c -o ltc/encauth/gcm/gcm_mult_h.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_process.c -o ltc/encauth/gcm/gcm_process.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/gcm/gcm_reset.c -o ltc/encauth/gcm/gcm_reset.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_add_aad.c -o ltc/encauth/ocb3/ocb3_add_aad.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_decrypt.c -o ltc/encauth/ocb3/ocb3_decrypt.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_decrypt_last.c -o ltc/encauth/ocb3/ocb3_decrypt_last.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_decrypt_verify_memory.c -o ltc/encauth/ocb3/ocb3_decrypt_verify_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_done.c -o ltc/encauth/ocb3/ocb3_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_encrypt.c -o ltc/encauth/ocb3/ocb3_encrypt.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_encrypt_authenticate_memory.c -o ltc/encauth/ocb3/ocb3_encrypt_authenticate_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_encrypt_last.c -o ltc/encauth/ocb3/ocb3_encrypt_last.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_init.c -o ltc/encauth/ocb3/ocb3_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_int_ntz.c -o ltc/encauth/ocb3/ocb3_int_ntz.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/encauth/ocb3/ocb3_int_xor_blocks.c -o ltc/encauth/ocb3/ocb3_int_xor_blocks.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/blake2b.c -o ltc/hashes/blake2b.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/blake2s.c -o ltc/hashes/blake2s.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/chc/chc.c -o ltc/hashes/chc/chc.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/helper/hash_file.c -o ltc/hashes/helper/hash_file.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/helper/hash_filehandle.c -o ltc/hashes/helper/hash_filehandle.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/helper/hash_memory.c -o ltc/hashes/helper/hash_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/helper/hash_memory_multi.c -o ltc/hashes/helper/hash_memory_multi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/md2.c -o ltc/hashes/md2.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/md4.c -o ltc/hashes/md4.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/md5.c -o ltc/hashes/md5.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/rmd128.c -o ltc/hashes/rmd128.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/rmd160.c -o ltc/hashes/rmd160.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/rmd256.c -o ltc/hashes/rmd256.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/rmd320.c -o ltc/hashes/rmd320.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha1.c -o ltc/hashes/sha1.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha2/sha224.c -o ltc/hashes/sha2/sha224.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha2/sha256.c -o ltc/hashes/sha2/sha256.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha2/sha384.c -o ltc/hashes/sha2/sha384.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha2/sha512.c -o ltc/hashes/sha2/sha512.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha2/sha512_224.c -o ltc/hashes/sha2/sha512_224.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha2/sha512_256.c -o ltc/hashes/sha2/sha512_256.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha3.c -o ltc/hashes/sha3.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/sha3_test.c -o ltc/hashes/sha3_test.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/tiger.c -o ltc/hashes/tiger.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/hashes/whirl/whirl.c -o ltc/hashes/whirl/whirl.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2bmac.c -o ltc/mac/blake2/blake2bmac.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2bmac_file.c -o ltc/mac/blake2/blake2bmac_file.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2bmac_memory.c -o ltc/mac/blake2/blake2bmac_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2bmac_memory_multi.c -o ltc/mac/blake2/blake2bmac_memory_multi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2smac.c -o ltc/mac/blake2/blake2smac.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2smac_file.c -o ltc/mac/blake2/blake2smac_file.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2smac_memory.c -o ltc/mac/blake2/blake2smac_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/blake2/blake2smac_memory_multi.c -o ltc/mac/blake2/blake2smac_memory_multi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/f9/f9_done.c -o ltc/mac/f9/f9_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/f9/f9_file.c -o ltc/mac/f9/f9_file.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/f9/f9_init.c -o ltc/mac/f9/f9_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/f9/f9_memory.c -o ltc/mac/f9/f9_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/f9/f9_memory_multi.c -o ltc/mac/f9/f9_memory_multi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/f9/f9_process.c -o ltc/mac/f9/f9_process.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/hmac/hmac_done.c -o ltc/mac/hmac/hmac_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/hmac/hmac_file.c -o ltc/mac/hmac/hmac_file.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/hmac/hmac_init.c -o ltc/mac/hmac/hmac_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/hmac/hmac_memory.c -o ltc/mac/hmac/hmac_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/hmac/hmac_memory_multi.c -o ltc/mac/hmac/hmac_memory_multi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/hmac/hmac_process.c -o ltc/mac/hmac/hmac_process.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/omac/omac_done.c -o ltc/mac/omac/omac_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/omac/omac_file.c -o ltc/mac/omac/omac_file.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/omac/omac_init.c -o ltc/mac/omac/omac_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/omac/omac_memory.c -o ltc/mac/omac/omac_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/omac/omac_memory_multi.c -o ltc/mac/omac/omac_memory_multi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/omac/omac_process.c -o ltc/mac/omac/omac_process.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pelican/pelican.c -o ltc/mac/pelican/pelican.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pelican/pelican_memory.c -o ltc/mac/pelican/pelican_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pmac/pmac_done.c -o ltc/mac/pmac/pmac_done.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pmac/pmac_file.c -o ltc/mac/pmac/pmac_file.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pmac/pmac_init.c -o ltc/mac/pmac/pmac_init.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pmac/pmac_memory.c -o ltc/mac/pmac/pmac_memory.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pmac/pmac_memory_multi.c -o ltc/mac/pmac/pmac_memory_multi.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pmac/pmac_ntz.c -o ltc/mac/pmac/pmac_ntz.o
cc -Iltm -Iltc/headers -DLTC_SOURCE -DLTC_NO_TEST -DLTC_NO_PROTOTYPES -DLTM_DESC -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV   -O3  -I/usr/local/opt/openjdk/include  -DARGTYPE=4 -c ltc/mac/pmac/pmac_process.c -o ltc/mac/pmac/pmac_process.o
c
　　　・
　　　・
　　　・
cp lib/Date/Language/Spanish.pm blib/lib/Date/Language/Spanish.pm
cp lib/Date/Language/Oromo.pm blib/lib/Date/Language/Oromo.pm
cp lib/Date/Language/Finnish.pm blib/lib/Date/Language/Finnish.pm
cp lib/Date/Language/Russian_koi8r.pm blib/lib/Date/Language/Russian_koi8r.pm
cp lib/Date/Language/Turkish.pm blib/lib/Date/Language/Turkish.pm
cp lib/Date/Language/German.pm blib/lib/Date/Language/German.pm
cp lib/Date/Language/Russian.pm blib/lib/Date/Language/Russian.pm
cp lib/Date/Language/Greek.pm blib/lib/Date/Language/Greek.pm
cp lib/Date/Language/Brazilian.pm blib/lib/Date/Language/Brazilian.pm
cp lib/TimeDate.pm blib/lib/TimeDate.pm
cp lib/Date/Language/Czech.pm blib/lib/Date/Language/Czech.pm
cp lib/Date/Language/Austrian.pm blib/lib/Date/Language/Austrian.pm
cp lib/Date/Language/Icelandic.pm blib/lib/Date/Language/Icelandic.pm
cp lib/Date/Parse.pm blib/lib/Date/Parse.pm
cp lib/Date/Language/Amharic.pm blib/lib/Date/Language/Amharic.pm
cp lib/Time/Zone.pm blib/lib/Time/Zone.pm
cp lib/Date/Language/Sidama.pm blib/lib/Date/Language/Sidama.pm
cp lib/Date/Language/Somali.pm blib/lib/Date/Language/Somali.pm
cp lib/Date/Language/Swedish.pm blib/lib/Date/Language/Swedish.pm
cp lib/Date/Language/Romanian.pm blib/lib/Date/Language/Romanian.pm
cp lib/Date/Language/Hungarian.pm blib/lib/Date/Language/Hungarian.pm
cp lib/Date/Language.pm blib/lib/Date/Language.pm
cp lib/Date/Language/Gedeo.pm blib/lib/Date/Language/Gedeo.pm
cp lib/Date/Language/Bulgarian.pm blib/lib/Date/Language/Bulgarian.pm
Manifying 7 pod documents
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/cpanrt.t ... ok
t/date.t ..... ok
t/format.t ... ok
t/getdate.t .. ok
t/lang.t ..... ok
All tests successful.
Files=5, Tests=509,  1 wallclock secs ( 0.06 usr  0.02 sys +  0.23 cusr  0.05 csys =  0.36 CPU)
Result: PASS
Manifying 7 pod documents
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/TimeDate.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Format.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Parse.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Icelandic.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Occitan.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Spanish.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Hungarian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Turkish.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Greek.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/TigrinyaEritrean.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Russian_koi8r.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Swedish.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Czech.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/TigrinyaEthiopian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Chinese_GB.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Amharic.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Russian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Finnish.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/French.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Somali.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Afar.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Norwegian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Romanian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Dutch.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/English.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/German.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Brazilian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Austrian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Tigrinya.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Italian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Oromo.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Sidama.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Danish.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Bulgarian.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Chinese.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Russian_cp1251.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Date/Language/Gedeo.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Time/Zone.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Date::Language.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Date::Format.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Time::Zone.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Date::Language::Hungarian.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Date::Parse.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Date::Language::Bulgarian.3
Installing perlbrew/perls/perl-5.34.0/man/man3/TimeDate.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed TimeDate-2.33
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/TimeDate-2.33/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/TimeDate-2.33/install.json
Building and testing HTTP-Date-6.05 ... cp lib/HTTP/Date.pm blib/lib/HTTP/Date.pm
t/00-compile.t ......... ok
t/00-report-prereqs.t .. #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Test Requires ===
#
#     Module              Want     Have
#     ------------------- ---- --------
#     ExtUtils::MakeMaker  any     7.64
#     File::Spec           any     3.80
#     IO::Handle           any     1.48
#     IPC::Open3           any     1.21
#     Test                 any     1.31
#     Test::More           any 1.302188
#     warnings             any     1.51
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module      Want Have
#     ----------- ---- ----
#     Exporter     any 5.76
#     Time::Local 1.28 1.30
#     Time::Zone   any 2.24
#     strict       any 1.12
#
t/00-report-prereqs.t .. ok
t/date.t ............... ok
All tests successful.
Files=3, Tests=138,  1 wallclock secs ( 0.04 usr  0.02 sys +  0.36 cusr  0.07 csys =  0.49 CPU)
Result: PASS
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Date.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Date.3
OK
Successfully installed HTTP-Date-6.05
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Date-6.05/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Date-6.05/install.json
Building and testing File-Listing-6.14 ... Distribution opts in x_use_unsafe_inc: 0
cp lib/File/Listing.pm blib/lib/File/Listing.pm
Manifying 1 pod document
Distribution opts in x_use_unsafe_inc: 0
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00_diag.t ....... 1/1 #
#
#
# HARNESS_ACTIVE=1
# HARNESS_VERSION=3.43
# LANG=ja_JP.UTF-8
# PERL5LIB=.cpanm/work/1649771298.37054/File-Listing-6.14/blib/lib:.cpanm/work/1649771298.37054/File-Listing-6.14/blib/arch
# PERLBREW_HOME=.perlbrew
# PERLBREW_MANPATH=perlbrew/perls/perl-5.34.0/man
# PERLBREW_PATH=perlbrew/bin:perlbrew/perls/perl-5.34.0/bin
# PERLBREW_PERL=perl-5.34.0
# PERLBREW_ROOT=perlbrew
# PERLBREW_SHELLRC_VERSION=0.94
# PERLBREW_VERSION=0.94
# PERL_DL_NONLAZY=1
# PERL_MM_USE_DEFAULT=1
# PERL_USE_UNSAFE_INC=0
# SHELL=/bin/bash
#
#
#
# PERL5LIB path
# .cpanm/work/1649771298.37054/File-Listing-6.14/blib/lib
# .cpanm/work/1649771298.37054/File-Listing-6.14/blib/arch
#
#
#
# perl                5.034000 darwin darwin-2level
# Carp                1.52
# Data::Dumper        2.183
# Exporter            5.76
# ExtUtils::MakeMaker 7.64
# HTTP::Date          6.05
# Test::More          1.302188
# Time::Local         1.30
#
#
#
t/00_diag.t ....... ok
t/file_listing.t .. ok
All tests successful.
Files=2, Tests=6,  6 wallclock secs ( 1.21 usr  0.20 sys +  4.80 cusr  0.22 csys =  6.43 CPU)
Result: PASS
Distribution opts in x_use_unsafe_inc: 0
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/File/Listing.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/File::Listing.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed File-Listing-6.14
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/File-Listing-6.14/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/File-Listing-6.14/install.json
Searching HTML::HeadParser (0) on cpanmetadb ...
--> Working on HTML::HeadParser
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/HTML-Parser-3.78.tar.gz ... OK
Unpacking HTML-Parser-3.78.tar.gz
x HTML-Parser-3.78/
x HTML-Parser-3.78/Parser.xs
x HTML-Parser-3.78/README
x HTML-Parser-3.78/util.c
x HTML-Parser-3.78/hparser.c
x HTML-Parser-3.78/cpanfile
x HTML-Parser-3.78/tokenpos.h
x HTML-Parser-3.78/Changes
x HTML-Parser-3.78/TODO
x HTML-Parser-3.78/MANIFEST
x HTML-Parser-3.78/LICENSE
x HTML-Parser-3.78/t/
x HTML-Parser-3.78/entities.html
x HTML-Parser-3.78/xt/
x HTML-Parser-3.78/META.yml
x HTML-Parser-3.78/META.json
x HTML-Parser-3.78/typemap
x HTML-Parser-3.78/hctype.h
x HTML-Parser-3.78/pfunc.h
x HTML-Parser-3.78/mkpfunc
x HTML-Parser-3.78/hparser.h
x HTML-Parser-3.78/lib/
x HTML-Parser-3.78/eg/
x HTML-Parser-3.78/mkhctype
x HTML-Parser-3.78/hints/
x HTML-Parser-3.78/Makefile.PL
x HTML-Parser-3.78/dist.ini
x HTML-Parser-3.78/hints/solaris.pl
x HTML-Parser-3.78/eg/hbody
x HTML-Parser-3.78/eg/hdisable
x HTML-Parser-3.78/eg/hlc
x HTML-Parser-3.78/eg/hform
x HTML-Parser-3.78/eg/hrefsub
x HTML-Parser-3.78/eg/hstrip
x HTML-Parser-3.78/eg/hdump
x HTML-Parser-3.78/eg/htitle
x HTML-Parser-3.78/eg/htextsub
x HTML-Parser-3.78/eg/htext
x HTML-Parser-3.78/eg/hanchors
x HTML-Parser-3.78/lib/HTML/
x HTML-Parser-3.78/lib/HTML/LinkExtor.pm
x HTML-Parser-3.78/lib/HTML/Entities.pm
x HTML-Parser-3.78/lib/HTML/Filter.pm
x HTML-Parser-3.78/lib/HTML/Parser.pm
x HTML-Parser-3.78/lib/HTML/PullParser.pm
x HTML-Parser-3.78/lib/HTML/TokeParser.pm
x HTML-Parser-3.78/lib/HTML/HeadParser.pm
x HTML-Parser-3.78/xt/author/
x HTML-Parser-3.78/xt/release/
x HTML-Parser-3.78/xt/release/kwalitee.t
x HTML-Parser-3.78/xt/release/changes_has_content.t
x HTML-Parser-3.78/xt/author/test-version.t
x HTML-Parser-3.78/xt/author/00-compile.t
x HTML-Parser-3.78/xt/author/pod-syntax.t
x HTML-Parser-3.78/xt/author/pod-spell.t
x HTML-Parser-3.78/xt/author/pod-coverage.t
x HTML-Parser-3.78/t/pullparser.t
x HTML-Parser-3.78/t/ignore.t
x HTML-Parser-3.78/t/unicode-bom.t
x HTML-Parser-3.78/t/free.t
x HTML-Parser-3.78/t/unbroken-text.t
x HTML-Parser-3.78/t/filter-methods.t
x HTML-Parser-3.78/t/argspec2.t
x HTML-Parser-3.78/t/script.t
x HTML-Parser-3.78/t/magic.t
x HTML-Parser-3.78/t/uentities.t
x HTML-Parser-3.78/t/declaration.t
x HTML-Parser-3.78/t/handler-eof.t
x HTML-Parser-3.78/t/parser.t
x HTML-Parser-3.78/t/crashme.t
x HTML-Parser-3.78/t/argspec-bad.t
x HTML-Parser-3.78/t/offset.t
x HTML-Parser-3.78/t/linkextor-rel.t
x HTML-Parser-3.78/t/comment.t
x HTML-Parser-3.78/t/case-sensitive.t
x HTML-Parser-3.78/t/threads.t
x HTML-Parser-3.78/t/xml-mode.t
x HTML-Parser-3.78/t/headparser.t
x HTML-Parser-3.78/t/tokeparser.t
x HTML-Parser-3.78/t/options.t
x HTML-Parser-3.78/t/unicode.t
x HTML-Parser-3.78/t/marked-sect.t
x HTML-Parser-3.78/t/largetags.t
x HTML-Parser-3.78/t/entities.t
x HTML-Parser-3.78/t/linkextor-base.t
x HTML-Parser-3.78/t/skipped-text.t
x HTML-Parser-3.78/t/document.t
x HTML-Parser-3.78/t/api_version.t
x HTML-Parser-3.78/t/msie-compat.t
x HTML-Parser-3.78/t/headparser-http.t
x HTML-Parser-3.78/t/process.t
x HTML-Parser-3.78/t/00-report-prereqs.t
x HTML-Parser-3.78/t/plaintext.t
x HTML-Parser-3.78/t/handler.t
x HTML-Parser-3.78/t/00-report-prereqs.dd
x HTML-Parser-3.78/t/parsefile.t
x HTML-Parser-3.78/t/entities2.t
x HTML-Parser-3.78/t/stack-realloc.t
x HTML-Parser-3.78/t/stack-realloc-eof.t
x HTML-Parser-3.78/t/filter.t
x HTML-Parser-3.78/t/attr-encoded.t
x HTML-Parser-3.78/t/callback.t
x HTML-Parser-3.78/t/textarea.t
x HTML-Parser-3.78/t/dtext.t
x HTML-Parser-3.78/t/argspec.t
x HTML-Parser-3.78/t/default.t
x HTML-Parser-3.78/t/cases.t
Entering HTML-Parser-3.78
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring HTML-Parser-3.78 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Warning: prerequisite HTML::Tagset 0 not found.
Warning: prerequisite HTTP::Headers 0 not found.
Generating a Unix-style Makefile
Writing Makefile for HTML::Parser
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have SelectSaver 0 ... Yes (1.02)
Checking if you have FileHandle 0 ... Yes (2.03)
Checking if you have Test 0 ... Yes (1.31)
Checking if you have URI 0 ... Yes (5.10)
Checking if you have XSLoader 0 ... Yes (0.30)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have HTTP::Headers 0 ... No
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have Exporter 0 ... Yes (5.76)
Checking if you have Config 0 ... Yes (5.034000)
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have IO::File 0 ... Yes (1.48)
Checking if you have URI::URL 0 ... Yes (5.10)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have HTML::Tagset 0 ... No
==> Found dependencies: HTTP::Headers, HTML::Tagset
Searching HTTP::Headers (0) on cpanmetadb ...
--> Working on HTTP::Headers
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/HTTP-Message-6.36.tar.gz ... OK
Unpacking HTTP-Message-6.36.tar.gz
x HTTP-Message-6.36/
x HTTP-Message-6.36/perltidyrc
x HTTP-Message-6.36/perlcriticrc
x HTTP-Message-6.36/cpanfile
x HTTP-Message-6.36/Changes
x HTTP-Message-6.36/INSTALL
x HTTP-Message-6.36/MANIFEST
x HTTP-Message-6.36/LICENSE
x HTTP-Message-6.36/t/
x HTTP-Message-6.36/xt/
x HTTP-Message-6.36/META.yml
x HTTP-Message-6.36/CONTRIBUTORS
x HTTP-Message-6.36/META.json
x HTTP-Message-6.36/CONTRIBUTING.md
x HTTP-Message-6.36/README.md
x HTTP-Message-6.36/tidyall.ini
x HTTP-Message-6.36/lib/
x HTTP-Message-6.36/Makefile.PL
x HTTP-Message-6.36/dist.ini
x HTTP-Message-6.36/lib/HTTP/
x HTTP-Message-6.36/lib/HTTP/Status.pm
x HTTP-Message-6.36/lib/HTTP/Request.pm
x HTTP-Message-6.36/lib/HTTP/Message.pm
x HTTP-Message-6.36/lib/HTTP/Headers/
x HTTP-Message-6.36/lib/HTTP/Headers.pm
x HTTP-Message-6.36/lib/HTTP/Request/
x HTTP-Message-6.36/lib/HTTP/Response.pm
x HTTP-Message-6.36/lib/HTTP/Config.pm
x HTTP-Message-6.36/lib/HTTP/Request/Common.pm
x HTTP-Message-6.36/lib/HTTP/Headers/Auth.pm
x HTTP-Message-6.36/lib/HTTP/Headers/Util.pm
x HTTP-Message-6.36/lib/HTTP/Headers/ETag.pm
x HTTP-Message-6.36/xt/author/
x HTTP-Message-6.36/xt/release/
x HTTP-Message-6.36/xt/release/changes_has_content.t
x HTTP-Message-6.36/xt/release/cpan-changes.t
x HTTP-Message-6.36/xt/author/mojibake.t
x HTTP-Message-6.36/xt/author/test-version.t
x HTTP-Message-6.36/xt/author/00-compile.t
x HTTP-Message-6.36/xt/author/pod-syntax.t
x HTTP-Message-6.36/xt/author/portability.t
x HTTP-Message-6.36/t/common-req.t
x HTTP-Message-6.36/t/message-old.t
x HTTP-Message-6.36/t/response.t
x HTTP-Message-6.36/t/status.t
x HTTP-Message-6.36/t/headers-etag.t
x HTTP-Message-6.36/t/message-decode-xml.t
x HTTP-Message-6.36/t/message.t
x HTTP-Message-6.36/t/headers.t
x HTTP-Message-6.36/t/message-charset.t
x HTTP-Message-6.36/t/status-old.t
x HTTP-Message-6.36/t/00-report-prereqs.t
x HTTP-Message-6.36/t/headers-auth.t
x HTTP-Message-6.36/t/lib/
x HTTP-Message-6.36/t/request.t
x HTTP-Message-6.36/t/headers-util.t
x HTTP-Message-6.36/t/http-config.t
x HTTP-Message-6.36/t/00-report-prereqs.dd
x HTTP-Message-6.36/t/message-parts.t
x HTTP-Message-6.36/t/request_type_with_data.t
x HTTP-Message-6.36/t/lib/Secret.pm
Entering HTTP-Message-6.36
Checking configure dependencies from META.json
Configuring HTTP-Message-6.36 ... Distribution opts in x_static_install: 1
OK
Checking dependencies from MYMETA.json ...
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have URI::URL 0 ... Yes (5.10)
Checking if you have Try::Tiny 0 ... No
Checking if you have Test::More 0.88 ... Yes (1.302188)
Checking if you have Time::Local 0 ... Yes (1.30)
Checking if you have MIME::QuotedPrint 0 ... Yes (3.16)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have Encode::Locale 1 ... No
Checking if you have overload 0 ... Yes (1.33)
Checking if you have lib 0 ... Yes (0.65)
Checking if you have PerlIO::encoding 0 ... Yes (0.30)
Checking if you have IO::Compress::Deflate 0 ... Yes (2.102)
Checking if you have LWP::MediaTypes 6 ... No
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have IO::Uncompress::Inflate 0 ... Yes (2.102)
Checking if you have IO::Compress::Gzip 0 ... Yes (2.102)
Checking if you have Exporter 5.57 ... Yes (5.76)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have IO::Uncompress::Bunzip2 2.021 ... Yes (2.102)
Checking if you have TAP::Harness::Env 0 ... Yes (3.43)
Checking if you have IO::Uncompress::RawInflate 0 ... Yes (2.102)
Checking if you have HTTP::Date 6 ... Yes (6.05)
Checking if you have URI 1.10 ... Yes (5.10)
Checking if you have MIME::Base64 2.1 ... Yes (3.16)
Checking if you have IO::HTML 0 ... No
Checking if you have File::Temp 0 ... Yes (0.2311)
Checking if you have Compress::Raw::Zlib 0 ... Yes (2.101)
Checking if you have IO::Compress::Bzip2 2.021 ... Yes (2.102)
Checking if you have base 0 ... Yes (2.27)
Checking if you have Encode 3.01 ... Yes (3.08)
Checking if you have IO::Uncompress::Gunzip 0 ... Yes (2.102)
==> Found dependencies: Try::Tiny, Encode::Locale, LWP::MediaTypes, IO::HTML
Searching Try::Tiny (0) on cpanmetadb ...
--> Working on Try::Tiny
Fetching http://www.cpan.org/authors/id/E/ET/ETHER/Try-Tiny-0.31.tar.gz ... OK
Unpacking Try-Tiny-0.31.tar.gz
x Try-Tiny-0.31/
x Try-Tiny-0.31/INSTALL
x Try-Tiny-0.31/CONTRIBUTING
x Try-Tiny-0.31/Changes
x Try-Tiny-0.31/MANIFEST
x Try-Tiny-0.31/t/
x Try-Tiny-0.31/xt/
x Try-Tiny-0.31/README
x Try-Tiny-0.31/META.yml
x Try-Tiny-0.31/lib/
x Try-Tiny-0.31/Makefile.PL
x Try-Tiny-0.31/maint/
x Try-Tiny-0.31/LICENCE
x Try-Tiny-0.31/META.json
x Try-Tiny-0.31/dist.ini
x Try-Tiny-0.31/maint/bench.pl
x Try-Tiny-0.31/lib/Try/
x Try-Tiny-0.31/lib/Try/Tiny.pm
x Try-Tiny-0.31/xt/author/
x Try-Tiny-0.31/xt/release/
x Try-Tiny-0.31/xt/release/changes_has_content.t
x Try-Tiny-0.31/xt/release/cpan-changes.t
x Try-Tiny-0.31/xt/author/mojibake.t
x Try-Tiny-0.31/xt/author/kwalitee.t
x Try-Tiny-0.31/xt/author/no-tabs.t
x Try-Tiny-0.31/xt/author/minimum-version.t
x Try-Tiny-0.31/xt/author/00-compile.t
x Try-Tiny-0.31/xt/author/eol.t
x Try-Tiny-0.31/xt/author/pod-syntax.t
x Try-Tiny-0.31/xt/author/portability.t
x Try-Tiny-0.31/xt/author/distmeta.t
x Try-Tiny-0.31/xt/author/pod-spell.t
x Try-Tiny-0.31/xt/author/pod-no404s.t
x Try-Tiny-0.31/xt/author/pod-coverage.t
x Try-Tiny-0.31/t/context.t
x Try-Tiny-0.31/t/global_destruction_load.t
x Try-Tiny-0.31/t/named.t
x Try-Tiny-0.31/t/given_when.t
x Try-Tiny-0.31/t/basic.t
x Try-Tiny-0.31/t/when.t
x Try-Tiny-0.31/t/global_destruction_forked.t
x Try-Tiny-0.31/t/00-report-prereqs.t
x Try-Tiny-0.31/t/lib/
x Try-Tiny-0.31/t/00-report-prereqs.dd
x Try-Tiny-0.31/t/zzz-check-breaks.t
x Try-Tiny-0.31/t/finally.t
x Try-Tiny-0.31/t/erroneous_usage.t
x Try-Tiny-0.31/t/lib/TryUser.pm
Entering Try-Tiny-0.31
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring Try-Tiny-0.31 ... Running Makefile.PL
Distribution opts in x_use_unsafe_inc: 0
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Try::Tiny
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Exporter 5.57 ... Yes (5.76)
Checking if you have if 0 ... Yes (0.0609)
Checking if you have constant 0 ... Yes (1.33)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have Carp 0 ... Yes (1.52)
Building and testing Try-Tiny-0.31 ... Distribution opts in x_use_unsafe_inc: 0
cp lib/Try/Tiny.pm blib/lib/Try/Tiny.pm
Manifying 1 pod document
Distribution opts in x_use_unsafe_inc: 0
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-report-prereqs.t .......... #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Configure Suggests ===
#
#     Module      Want Have
#     -------- ------- ----
#     JSON::PP 2.27300 4.06
#
# === Build Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Test Requires ===
#
#     Module              Want     Have
#     ------------------- ---- --------
#     ExtUtils::MakeMaker  any     7.64
#     File::Spec           any     3.80
#     Test::More           any 1.302188
#     if                   any   0.0609
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Test Suggests ===
#
#     Module                    Want    Have
#     ------------------------ ----- -------
#     CPAN::Meta::Check        0.011 missing
#     CPAN::Meta::Requirements   any   2.140
#     Capture::Tiny             0.12    0.48
#
# === Runtime Requires ===
#
#     Module   Want Have
#     -------- ---- ----
#     Carp      any 1.52
#     Exporter 5.57 5.76
#     constant  any 1.33
#     strict    any 1.12
#     warnings  any 1.51
#
# === Runtime Suggests ===
#
#     Module    Want    Have
#     --------- ---- -------
#     Sub::Name 0.08 missing
#     Sub::Util  any    1.55
#
# === Other Modules ===
#
#     Module             Have
#     --------------- -------
#     Encode             3.08
#     File::Temp       0.2311
#     JSON::PP           4.06
#     Module::Runtime missing
#     Pod::Coverage   missing
#     Sub::Name       missing
#     YAML               1.30
#     autodie            2.34
#
t/00-report-prereqs.t .......... ok
t/basic.t ...................... ok
t/context.t .................... ok
t/erroneous_usage.t ............ ok
t/finally.t .................... ok
t/given_when.t ................. ok
t/global_destruction_forked.t .. ok
t/global_destruction_load.t .... ok
t/named.t ...................... ok
t/when.t ....................... ok
t/zzz-check-breaks.t ........... ok
All tests successful.
Files=11, Tests=107,  4 wallclock secs ( 0.06 usr  0.03 sys +  1.01 cusr  0.22 csys =  1.32 CPU)
Result: PASS
Distribution opts in x_use_unsafe_inc: 0
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Try/Tiny.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Try::Tiny.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed Try-Tiny-0.31
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Try-Tiny-0.31/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Try-Tiny-0.31/install.json
Searching Encode::Locale (1) on cpanmetadb ...
--> Working on Encode::Locale
Fetching http://www.cpan.org/authors/id/G/GA/GAAS/Encode-Locale-1.05.tar.gz ... OK
Unpacking Encode-Locale-1.05.tar.gz
x Encode-Locale-1.05/
x Encode-Locale-1.05/Changes
x Encode-Locale-1.05/lib/
x Encode-Locale-1.05/Makefile.PL
x Encode-Locale-1.05/MANIFEST
x Encode-Locale-1.05/META.json
x Encode-Locale-1.05/META.yml
x Encode-Locale-1.05/README
x Encode-Locale-1.05/t/
x Encode-Locale-1.05/t/alias.t
x Encode-Locale-1.05/t/arg.t
x Encode-Locale-1.05/t/env.t
x Encode-Locale-1.05/t/tain.t
x Encode-Locale-1.05/t/warn_once.t
x Encode-Locale-1.05/lib/Encode/
x Encode-Locale-1.05/lib/Encode/Locale.pm
Entering Encode-Locale-1.05
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring Encode-Locale-1.05 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Encode::Locale
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Encode::Alias 0 ... Yes (2.24)
Checking if you have Encode 2 ... Yes (3.08)
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Building and testing Encode-Locale-1.05 ... cp lib/Encode/Locale.pm blib/lib/Encode/Locale.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/alias.t ...... ok
t/arg.t ........ # ENCODING_LOCALE is UTF-8
t/arg.t ........ ok
t/env.t ........ ok
t/tain.t ....... ok
t/warn_once.t .. ok
All tests successful.
Test Summary Report
-------------------
t/arg.t      (Wstat: 0 Tests: 4 Failed: 0)
  TODO passed:   1-4
Files=5, Tests=28,  2 wallclock secs ( 0.04 usr  0.02 sys +  0.39 cusr  0.09 csys =  0.54 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Encode/Locale.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Encode::Locale.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed Encode-Locale-1.05
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Encode-Locale-1.05/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Encode-Locale-1.05/install.json
Searching LWP::MediaTypes (6) on cpanmetadb ...
--> Working on LWP::MediaTypes
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/LWP-MediaTypes-6.04.tar.gz ... OK
Unpacking LWP-MediaTypes-6.04.tar.gz
x LWP-MediaTypes-6.04/
x LWP-MediaTypes-6.04/README
x LWP-MediaTypes-6.04/cpanfile
x LWP-MediaTypes-6.04/Changes
x LWP-MediaTypes-6.04/INSTALL
x LWP-MediaTypes-6.04/MANIFEST
x LWP-MediaTypes-6.04/LICENSE
x LWP-MediaTypes-6.04/t/
x LWP-MediaTypes-6.04/xt/
x LWP-MediaTypes-6.04/META.yml
x LWP-MediaTypes-6.04/META.json
x LWP-MediaTypes-6.04/lib/
x LWP-MediaTypes-6.04/Makefile.PL
x LWP-MediaTypes-6.04/dist.ini
x LWP-MediaTypes-6.04/lib/LWP/
x LWP-MediaTypes-6.04/lib/LWP/media.types
x LWP-MediaTypes-6.04/lib/LWP/MediaTypes.pm
x LWP-MediaTypes-6.04/xt/author/
x LWP-MediaTypes-6.04/xt/release/
x LWP-MediaTypes-6.04/xt/release/changes_has_content.t
x LWP-MediaTypes-6.04/xt/author/mojibake.t
x LWP-MediaTypes-6.04/xt/author/minimum-version.t
x LWP-MediaTypes-6.04/xt/author/test-version.t
x LWP-MediaTypes-6.04/xt/author/00-compile.t
x LWP-MediaTypes-6.04/xt/author/eol.t
x LWP-MediaTypes-6.04/xt/author/pod-syntax.t
x LWP-MediaTypes-6.04/xt/author/portability.t
x LWP-MediaTypes-6.04/xt/author/pod-spell.t
x LWP-MediaTypes-6.04/xt/author/pod-coverage.t
x LWP-MediaTypes-6.04/t/00-report-prereqs.t
x LWP-MediaTypes-6.04/t/00-report-prereqs.dd
x LWP-MediaTypes-6.04/t/mediatypes.t
Entering LWP-MediaTypes-6.04
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring LWP-MediaTypes-6.04 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Warning: prerequisite Test::Fatal 0 not found.
Generating a Unix-style Makefile
Writing Makefile for LWP::MediaTypes
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have Test::Fatal 0 ... No
Checking if you have overload 0 ... Yes (1.33)
Checking if you have File::Basename 0 ... Yes (2.85)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have Exporter 0 ... Yes (5.76)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Scalar::Util 0 ... Yes (1.55)
==> Found dependencies: Test::Fatal
Searching Test::Fatal (0) on cpanmetadb ...
--> Working on Test::Fatal
Fetching http://www.cpan.org/authors/id/R/RJ/RJBS/Test-Fatal-0.016.tar.gz ... OK
Unpacking Test-Fatal-0.016.tar.gz
x Test-Fatal-0.016
x Test-Fatal-0.016/README
x Test-Fatal-0.016/Changes
x Test-Fatal-0.016/LICENSE
x Test-Fatal-0.016/dist.ini
x Test-Fatal-0.016/t
x Test-Fatal-0.016/t/todo.t
x Test-Fatal-0.016/META.yml
x Test-Fatal-0.016/MANIFEST
x Test-Fatal-0.016/t/basic.t
x Test-Fatal-0.016/META.json
x Test-Fatal-0.016/Makefile.PL
x Test-Fatal-0.016/lib/Test
x Test-Fatal-0.016/lib/Test/Fatal.pm
x Test-Fatal-0.016/t/like-exception.t
x Test-Fatal-0.016/t/00-report-prereqs.t
x Test-Fatal-0.016/xt/author
x Test-Fatal-0.016/xt/author/pod-syntax.t
x Test-Fatal-0.016/t/00-report-prereqs.dd
x Test-Fatal-0.016/examples
x Test-Fatal-0.016/examples/exception_like.t
x Test-Fatal-0.016/examples/convert-to-test-fatal
x Test-Fatal-0.016/xt/release
x Test-Fatal-0.016/xt/release/changes_has_content.t
Entering Test-Fatal-0.016
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring Test-Fatal-0.016 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Test::Fatal
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have Test::Builder::Tester 0 ... Yes (1.302188)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have overload 0 ... Yes (1.33)
Checking if you have Test::Builder 0 ... Yes (1.302188)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have Exporter 5.57 ... Yes (5.76)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Try::Tiny 0.07 ... Yes (0.31)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have Test::More 0.65 ... Yes (1.302188)
Building and testing Test-Fatal-0.016 ... cp lib/Test/Fatal.pm blib/lib/Test/Fatal.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-report-prereqs.t .. #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Build Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Test Requires ===
#
#     Module                Want     Have
#     --------------------- ---- --------
#     ExtUtils::MakeMaker    any     7.64
#     File::Spec             any     3.80
#     Test::Builder::Tester  any 1.302188
#     Test::More            0.65 1.302188
#     overload               any     1.33
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module        Want     Have
#     ------------- ---- --------
#     Carp           any     1.52
#     Exporter      5.57     5.76
#     Test::Builder  any 1.302188
#     Try::Tiny     0.07     0.31
#     strict         any     1.12
#     warnings       any     1.51
#
t/00-report-prereqs.t .. ok
t/basic.t .............. ok
t/like-exception.t ..... ok
t/todo.t ............... ok
All tests successful.
Files=4, Tests=18,  2 wallclock secs ( 0.03 usr  0.01 sys +  0.42 cusr  0.07 csys =  0.53 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Test/Fatal.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Test::Fatal.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed Test-Fatal-0.016
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Test-Fatal-0.016/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Test-Fatal-0.016/install.json
Building and testing LWP-MediaTypes-6.04 ... cp lib/LWP/media.types blib/lib/LWP/media.types
cp lib/LWP/MediaTypes.pm blib/lib/LWP/MediaTypes.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-report-prereqs.t .. #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Build Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Test Requires ===
#
#     Module              Want     Have
#     ------------------- ---- --------
#     ExtUtils::MakeMaker  any     7.64
#     File::Spec           any     3.80
#     Test::Fatal          any    0.016
#     Test::More           any 1.302188
#     overload             any     1.33
#     warnings             any     1.51
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module         Want Have
#     -------------- ---- ----
#     Carp            any 1.52
#     Exporter        any 5.76
#     File::Basename  any 2.85
#     Scalar::Util    any 1.55
#     strict          any 1.12
#
t/00-report-prereqs.t .. ok
t/mediatypes.t ......... ok
All tests successful.
Files=2, Tests=47,  1 wallclock secs ( 0.03 usr  0.01 sys +  0.30 cusr  0.05 csys =  0.39 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/media.types
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/MediaTypes.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::MediaTypes.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed LWP-MediaTypes-6.04
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/LWP-MediaTypes-6.04/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/LWP-MediaTypes-6.04/install.json
Searching IO::HTML (0) on cpanmetadb ...
--> Working on IO::HTML
Fetching http://www.cpan.org/authors/id/C/CJ/CJM/IO-HTML-1.004.tar.gz ... OK
Unpacking IO-HTML-1.004.tar.gz
x IO-HTML-1.004/
x IO-HTML-1.004/examples/
x IO-HTML-1.004/examples/detect-encoding.pl
x IO-HTML-1.004/xt/
x IO-HTML-1.004/xt/author/
x IO-HTML-1.004/xt/author/pod-coverage.t
x IO-HTML-1.004/xt/author/pod-syntax.t
x IO-HTML-1.004/lib/
x IO-HTML-1.004/lib/IO/
x IO-HTML-1.004/lib/IO/HTML.pm
x IO-HTML-1.004/Makefile.PL
x IO-HTML-1.004/t/
x IO-HTML-1.004/t/00-all_prereqs.t
x IO-HTML-1.004/t/30-outfile.t
x IO-HTML-1.004/t/10-find.t
x IO-HTML-1.004/t/00-load.t
x IO-HTML-1.004/t/20-open.t
x IO-HTML-1.004/META.json
x IO-HTML-1.004/META.yml
x IO-HTML-1.004/MANIFEST
x IO-HTML-1.004/LICENSE
x IO-HTML-1.004/Changes
x IO-HTML-1.004/README
Entering IO-HTML-1.004
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring IO-HTML-1.004 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for IO::HTML
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Encode 2.10 ... Yes (3.08)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have Exporter 5.57 ... Yes (5.76)
Checking if you have Scalar::Util 0 ... Yes (1.55)
Checking if you have File::Temp 0 ... Yes (0.2311)
Checking if you have Test::More 0.88 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Building and testing IO-HTML-1.004 ... cp lib/IO/HTML.pm blib/lib/IO/HTML.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-all_prereqs.t .. ok
t/00-load.t ......... 1/1 # Testing IO::HTML 1.004
t/00-load.t ......... ok
t/10-find.t ......... ok
t/20-open.t ......... ok
t/30-outfile.t ...... ok
All tests successful.
Files=5, Tests=165,  2 wallclock secs ( 0.05 usr  0.02 sys +  0.42 cusr  0.10 csys =  0.59 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/IO/HTML.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/IO::HTML.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed IO-HTML-1.004
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/IO-HTML-1.004/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/IO-HTML-1.004/install.json
Building and testing HTTP-Message-6.36 ... cp lib/HTTP/Headers/Util.pm blib/lib/HTTP/Headers/Util.pm
cp lib/HTTP/Request.pm blib/lib/HTTP/Request.pm
cp lib/HTTP/Request/Common.pm blib/lib/HTTP/Request/Common.pm
cp lib/HTTP/Message.pm blib/lib/HTTP/Message.pm
cp lib/HTTP/Status.pm blib/lib/HTTP/Status.pm
cp lib/HTTP/Headers/Auth.pm blib/lib/HTTP/Headers/Auth.pm
cp lib/HTTP/Config.pm blib/lib/HTTP/Config.pm
cp lib/HTTP/Headers/ETag.pm blib/lib/HTTP/Headers/ETag.pm
cp lib/HTTP/Response.pm blib/lib/HTTP/Response.pm
cp lib/HTTP/Headers.pm blib/lib/HTTP/Headers.pm
t/00-report-prereqs.t ....... #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Configure Suggests ===
#
#     Module      Want Have
#     -------- ------- ----
#     JSON::PP 2.27300 4.06
#
# === Test Requires ===
#
#     Module              Want     Have
#     ------------------- ---- --------
#     ExtUtils::MakeMaker  any     7.64
#     File::Spec           any     3.80
#     File::Temp           any   0.2311
#     PerlIO::encoding     any     0.30
#     Test::More          0.88 1.302188
#     Time::Local          any     1.30
#     Try::Tiny            any     0.31
#     URI::URL             any     5.10
#     lib                  any     0.65
#     overload             any     1.33
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module                      Want  Have
#     -------------------------- ----- -----
#     Carp                         any  1.52
#     Compress::Raw::Zlib          any 2.101
#     Encode                      3.01  3.08
#     Encode::Locale                 1  1.05
#     Exporter                    5.57  5.76
#     File::Spec                   any  3.80
#     HTTP::Date                     6  6.05
#     IO::Compress::Bzip2        2.021 2.102
#     IO::Compress::Deflate        any 2.102
#     IO::Compress::Gzip           any 2.102
#     IO::HTML                     any 1.004
#     IO::Uncompress::Bunzip2    2.021 2.102
#     IO::Uncompress::Gunzip       any 2.102
#     IO::Uncompress::Inflate      any 2.102
#     IO::Uncompress::RawInflate   any 2.102
#     LWP::MediaTypes                6  6.04
#     MIME::Base64                 2.1  3.16
#     MIME::QuotedPrint            any  3.16
#     URI                         1.10  5.10
#     base                         any  2.27
#     strict                       any  1.12
#     warnings                     any  1.51
#
# === Runtime Suggests ===
#
#     Module Want    Have
#     ------ ---- -------
#     Clone   any missing
#
t/00-report-prereqs.t ....... ok
t/common-req.t .............. ok
t/headers-auth.t ............ ok
t/headers-etag.t ............ ok
t/headers-util.t ............ ok
t/headers.t ................. ok
t/http-config.t ............. ok
t/message-charset.t ......... ok
t/message-decode-xml.t ...... ok
t/message-old.t ............. ok
t/message-parts.t ........... ok
t/message.t ................. ok
t/request.t ................. ok
t/request_type_with_data.t .. ok
t/response.t ................ ok
t/status-old.t .............. ok
t/status.t .................. ok
All tests successful.
Files=17, Tests=814,  6 wallclock secs ( 0.13 usr  0.10 sys +  1.83 cusr  0.37 csys =  2.43 CPU)
Result: PASS
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Config.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Message.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Response.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Request.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Headers.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Status.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Headers/Auth.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Headers/Util.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Headers/ETag.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Request/Common.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Request::Common.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Headers::Auth.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Headers::Util.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Request.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Response.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Message.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Headers.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Headers::ETag.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Config.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Status.3
OK
Successfully installed HTTP-Message-6.36
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Message-6.36/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Message-6.36/install.json
Searching HTML::Tagset (0) on cpanmetadb ...
--> Working on HTML::Tagset
Fetching http://www.cpan.org/authors/id/P/PE/PETDANCE/HTML-Tagset-3.20.tar.gz ... OK
Unpacking HTML-Tagset-3.20.tar.gz
x HTML-Tagset-3.20/
x HTML-Tagset-3.20/Tagset.pm
x HTML-Tagset-3.20/Makefile.PL
x HTML-Tagset-3.20/META.yml
x HTML-Tagset-3.20/MANIFEST.SKIP
x HTML-Tagset-3.20/MANIFEST
x HTML-Tagset-3.20/README
x HTML-Tagset-3.20/t/
x HTML-Tagset-3.20/t/01_old_junk.t
x HTML-Tagset-3.20/t/pod.t
x HTML-Tagset-3.20/t/00_about_verbose.t
x HTML-Tagset-3.20/Changes
Entering HTML-Tagset-3.20
Checking configure dependencies from META.yml
Configuring HTML-Tagset-3.20 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for HTML::Tagset
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Building and testing HTML-Tagset-3.20 ... cp Tagset.pm blib/lib/HTML/Tagset.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00_about_verbose.t .. ok
t/01_old_junk.t ....... ok
t/pod.t ............... skipped: Test::Pod 1.14 required for testing POD
All tests successful.
Files=3, Tests=3,  1 wallclock secs ( 0.03 usr  0.01 sys +  0.09 cusr  0.03 csys =  0.16 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTML/Tagset.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::Tagset.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed HTML-Tagset-3.20
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTML-Tagset-3.20/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTML-Tagset-3.20/install.json
Building and testing HTML-Parser-3.78 ... cp lib/HTML/PullParser.pm blib/lib/HTML/PullParser.pm
cp lib/HTML/LinkExtor.pm blib/lib/HTML/LinkExtor.pm
cp lib/HTML/Filter.pm blib/lib/HTML/Filter.pm
cp lib/HTML/Entities.pm blib/lib/HTML/Entities.pm
cp lib/HTML/TokeParser.pm blib/lib/HTML/TokeParser.pm
cp lib/HTML/HeadParser.pm blib/lib/HTML/HeadParser.pm
cp lib/HTML/Parser.pm blib/lib/HTML/Parser.pm
Running Mkbootstrap for Parser ()
chmod 644 "Parser.bs"
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Parser.bs blib/arch/auto/HTML/Parser/Parser.bs 644
"perlbrew/perls/perl-5.34.0/bin/perl" "perlbrew/perls/perl-5.34.0/lib/5.34.0/ExtUtils/xsubpp"  -typemap 'perlbrew/perls/perl-5.34.0/lib/5.34.0/ExtUtils/typemap' -typemap '.cpanm/work/1649771298.37054/HTML-Parser-3.78/typemap'  Parser.xs > Parser.xsc
mv Parser.xsc Parser.c
cc -c   -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV -Wno-error=implicit-function-declaration -O3   -DVERSION=\"3.78\" -DXS_VERSION=\"3.78\"  "-Iperlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/CORE"  -DMARKED_SECTION Parser.c
rm -f blib/arch/auto/HTML/Parser/Parser.bundle
cc  -mmacosx-version-min=10.14 -bundle -undefined dynamic_lookup -L/usr/local/lib -fstack-protector-strong  Parser.o  -o blib/arch/auto/HTML/Parser/Parser.bundle  \
	      \
chmod 755 blib/arch/auto/HTML/Parser/Parser.bundle
Manifying 7 pod documents
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Parser.bs blib/arch/auto/HTML/Parser/Parser.bs 644
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-report-prereqs.t .. #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker 6.52 7.64
#
# === Configure Suggests ===
#
#     Module      Want Have
#     -------- ------- ----
#     JSON::PP 2.27300 4.06
#
# === Build Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Test Requires ===
#
#     Module              Want     Have
#     ------------------- ---- --------
#     Config               any 5.034000
#     ExtUtils::MakeMaker  any     7.64
#     File::Spec           any     3.80
#     FileHandle           any     2.03
#     IO::File             any     1.48
#     SelectSaver          any     1.02
#     Test                 any     1.31
#     Test::More           any 1.302188
#     URI                  any     5.10
#     strict               any     1.12
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module        Want Have
#     ------------- ---- ----
#     Carp           any 1.52
#     Exporter       any 5.76
#     HTML::Tagset   any 3.20
#     HTTP::Headers  any 6.36
#     IO::File       any 1.48
#     URI            any 5.10
#     URI::URL       any 5.10
#     XSLoader       any 0.30
#     strict         any 1.12
#
t/00-report-prereqs.t .. ok
t/api_version.t ........ ok
t/argspec-bad.t ........ ok
t/argspec.t ............ ok
t/argspec2.t ........... ok
t/attr-encoded.t ....... ok
t/callback.t ........... ok
t/case-sensitive.t ..... ok
t/cases.t .............. ok
t/comment.t ............ ok
t/crashme.t ............ ok
t/declaration.t ........ ok
t/default.t ............ ok
t/document.t ........... ok
t/dtext.t .............. ok
t/entities.t ........... ok
t/entities2.t .......... ok
t/filter-methods.t ..... ok
t/filter.t ............. ok
t/free.t ............... ok
t/handler-eof.t ........ ok
t/handler.t ............ ok
t/headparser-http.t .... ok
t/headparser.t ......... ok
t/ignore.t ............. ok
t/largetags.t .......... ok
t/linkextor-base.t ..... ok
t/linkextor-rel.t ...... ok
t/magic.t .............. ok
t/marked-sect.t ........ ok
t/msie-compat.t ........ ok
t/offset.t ............. ok
t/options.t ............ ok
t/parsefile.t .......... ok
t/parser.t ............. ok
t/plaintext.t .......... ok
t/process.t ............ ok
t/pullparser.t ......... ok
t/script.t ............. ok
t/skipped-text.t ....... ok
t/stack-realloc-eof.t .. ok
t/stack-realloc.t ...... ok
t/textarea.t ........... ok
t/threads.t ............ skipped: Not configured for threads
t/tokeparser.t ......... ok
t/uentities.t .......... ok
t/unbroken-text.t ...... ok
t/unicode-bom.t ........ ok
t/unicode.t ............ ok
t/xml-mode.t ........... ok
All tests successful.
Files=50, Tests=454, 15 wallclock secs ( 0.18 usr  0.11 sys +  3.80 cusr  0.80 csys =  4.89 CPU)
Result: PASS
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Parser.bs blib/arch/auto/HTML/Parser/Parser.bs 644
Manifying 7 pod documents
Files found in blib/arch: installing files in blib/lib into architecture dependent library tree
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/auto/HTML/Parser/Parser.bundle
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/HTML/LinkExtor.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/HTML/PullParser.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/HTML/HeadParser.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/HTML/Parser.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/HTML/Filter.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/HTML/Entities.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/HTML/TokeParser.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::HeadParser.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::LinkExtor.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::TokeParser.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::PullParser.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::Parser.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::Entities.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTML::Filter.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed HTML-Parser-3.78
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTML-Parser-3.78/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTML-Parser-3.78/install.json
Searching HTTP::Request::Common (6) on cpanmetadb ...
Already tried HTTP-Message-6.36. Skipping.
Searching HTTP::Response (6) on cpanmetadb ...
Already tried HTTP-Message-6.36. Skipping.
Searching HTTP::Request (6) on cpanmetadb ...
Already tried HTTP-Message-6.36. Skipping.
Searching WWW::RobotRules (6) on cpanmetadb ...
--> Working on WWW::RobotRules
Fetching http://www.cpan.org/authors/id/G/GA/GAAS/WWW-RobotRules-6.02.tar.gz ... OK
Unpacking WWW-RobotRules-6.02.tar.gz
x WWW-RobotRules-6.02/
x WWW-RobotRules-6.02/Changes
x WWW-RobotRules-6.02/lib/
x WWW-RobotRules-6.02/Makefile.PL
x WWW-RobotRules-6.02/MANIFEST
x WWW-RobotRules-6.02/META.yml
x WWW-RobotRules-6.02/README
x WWW-RobotRules-6.02/t/
x WWW-RobotRules-6.02/t/misc/
x WWW-RobotRules-6.02/t/rules-dbm.t
x WWW-RobotRules-6.02/t/rules.t
x WWW-RobotRules-6.02/t/misc/dbmrobot
x WWW-RobotRules-6.02/lib/WWW/
x WWW-RobotRules-6.02/lib/WWW/RobotRules/
x WWW-RobotRules-6.02/lib/WWW/RobotRules.pm
x WWW-RobotRules-6.02/lib/WWW/RobotRules/AnyDBM_File.pm
Entering WWW-RobotRules-6.02
Checking configure dependencies from META.yml
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring WWW-RobotRules-6.02 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for WWW::RobotRules
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have URI 1.10 ... Yes (5.10)
Checking if you have Fcntl 0 ... Yes (1.14)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have AnyDBM_File 0 ... Yes (1.01)
Building and testing WWW-RobotRules-6.02 ... cp lib/WWW/RobotRules/AnyDBM_File.pm blib/lib/WWW/RobotRules/AnyDBM_File.pm
cp lib/WWW/RobotRules.pm blib/lib/WWW/RobotRules.pm
Manifying 2 pod documents
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/rules-dbm.t .. ok
t/rules.t ...... ok
All tests successful.
Files=2, Tests=63,  5 wallclock secs ( 0.03 usr  0.01 sys +  0.05 cusr  0.02 csys =  0.11 CPU)
Result: PASS
Manifying 2 pod documents
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/WWW/RobotRules.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/WWW/RobotRules/AnyDBM_File.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/WWW::RobotRules.3
Installing perlbrew/perls/perl-5.34.0/man/man3/WWW::RobotRules::AnyDBM_File.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed WWW-RobotRules-6.02
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/WWW-RobotRules-6.02/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/WWW-RobotRules-6.02/install.json
Searching HTTP::Daemon (6.12) on cpanmetadb ...
--> Working on HTTP::Daemon
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/HTTP-Daemon-6.14.tar.gz ... OK
Unpacking HTTP-Daemon-6.14.tar.gz
x HTTP-Daemon-6.14/
x HTTP-Daemon-6.14/README
x HTTP-Daemon-6.14/cpanfile
x HTTP-Daemon-6.14/CONTRIBUTING
x HTTP-Daemon-6.14/Changes
x HTTP-Daemon-6.14/INSTALL
x HTTP-Daemon-6.14/MANIFEST
x HTTP-Daemon-6.14/t/
x HTTP-Daemon-6.14/xt/
x HTTP-Daemon-6.14/META.yml
x HTTP-Daemon-6.14/META.json
x HTTP-Daemon-6.14/LICENCE
x HTTP-Daemon-6.14/lib/
x HTTP-Daemon-6.14/Build.PL
x HTTP-Daemon-6.14/Makefile.PL
x HTTP-Daemon-6.14/dist.ini
x HTTP-Daemon-6.14/lib/HTTP/
x HTTP-Daemon-6.14/lib/HTTP/Daemon.pm
x HTTP-Daemon-6.14/xt/author/
x HTTP-Daemon-6.14/xt/release/
x HTTP-Daemon-6.14/xt/release/changes_has_content.t
x HTTP-Daemon-6.14/xt/release/cpan-changes.t
x HTTP-Daemon-6.14/xt/author/mojibake.t
x HTTP-Daemon-6.14/xt/author/kwalitee.t
x HTTP-Daemon-6.14/xt/author/no-tabs.t
x HTTP-Daemon-6.14/xt/author/minimum-version.t
x HTTP-Daemon-6.14/xt/author/00-compile.t
x HTTP-Daemon-6.14/xt/author/eol.t
x HTTP-Daemon-6.14/xt/author/pod-syntax.t
x HTTP-Daemon-6.14/xt/author/portability.t
x HTTP-Daemon-6.14/xt/author/distmeta.t
x HTTP-Daemon-6.14/xt/author/pod-no404s.t
x HTTP-Daemon-6.14/xt/author/pod-coverage.t
x HTTP-Daemon-6.14/t/misc/
x HTTP-Daemon-6.14/t/chunked.t
x HTTP-Daemon-6.14/t/encoding.t
x HTTP-Daemon-6.14/t/robot/
x HTTP-Daemon-6.14/t/local/
x HTTP-Daemon-6.14/t/url.t
x HTTP-Daemon-6.14/t/00-report-prereqs.t
x HTTP-Daemon-6.14/t/00-report-prereqs.dd
x HTTP-Daemon-6.14/t/local/http.t
x HTTP-Daemon-6.14/t/robot/ua-get.t
x HTTP-Daemon-6.14/t/robot/ua.t
x HTTP-Daemon-6.14/t/misc/httpd
x HTTP-Daemon-6.14/t/misc/httpd_term.pl
Entering HTTP-Daemon-6.14
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Checking if you have Module::Build::Tiny 0.034 ... No
==> Found dependencies: Module::Build::Tiny
Searching Module::Build::Tiny (0.034) on cpanmetadb ...
--> Working on Module::Build::Tiny
Fetching http://www.cpan.org/authors/id/L/LE/LEONT/Module-Build-Tiny-0.039.tar.gz ... OK
Unpacking Module-Build-Tiny-0.039.tar.gz
x Module-Build-Tiny-0.039/
x Module-Build-Tiny-0.039/INSTALL
x Module-Build-Tiny-0.039/t/
x Module-Build-Tiny-0.039/t/release-pod-syntax.t
x Module-Build-Tiny-0.039/t/lib/
x Module-Build-Tiny-0.039/t/lib/DistGen.pm
x Module-Build-Tiny-0.039/t/simple.t
x Module-Build-Tiny-0.039/t/00-compile.t
x Module-Build-Tiny-0.039/Build.PL
x Module-Build-Tiny-0.039/lib/
x Module-Build-Tiny-0.039/lib/Module/
x Module-Build-Tiny-0.039/lib/Module/Build/
x Module-Build-Tiny-0.039/lib/Module/Build/Tiny.pm
x Module-Build-Tiny-0.039/dist.ini
x Module-Build-Tiny-0.039/LICENSE
x Module-Build-Tiny-0.039/Todo
x Module-Build-Tiny-0.039/META.json
x Module-Build-Tiny-0.039/Changes
x Module-Build-Tiny-0.039/MANIFEST
x Module-Build-Tiny-0.039/META.yml
x Module-Build-Tiny-0.039/README
Entering Module-Build-Tiny-0.039
Checking configure dependencies from META.json
Checking if you have ExtUtils::InstallPaths 0.002 ... No
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Exporter 5.57 ... Yes (5.76)
Checking if you have File::Spec::Functions 0 ... Yes (3.80)
Checking if you have ExtUtils::Install 0 ... Yes (2.20)
Checking if you have TAP::Harness::Env 0 ... Yes (3.43)
Checking if you have ExtUtils::CBuilder 0 ... Yes (0.280236)
Checking if you have ExtUtils::Config 0.003 ... No
Checking if you have Getopt::Long 2.36 ... Yes (2.52)
Checking if you have File::Find 0 ... Yes (1.39)
Checking if you have File::Path 0 ... Yes (2.18)
Checking if you have CPAN::Meta 0 ... Yes (2.150010)
Checking if you have File::Basename 0 ... Yes (2.85)
Checking if you have Pod::Man 0 ... Yes (4.14)
Checking if you have ExtUtils::Helpers 0.020 ... No
Checking if you have DynaLoader 0 ... Yes (1.50)
Checking if you have JSON::PP 2 ... Yes (4.06)
Checking if you have ExtUtils::ParseXS 0 ... Yes (3.43)
Checking if you have strict 0 ... Yes (1.12)
==> Found dependencies: ExtUtils::InstallPaths, ExtUtils::Config, ExtUtils::Helpers
Searching ExtUtils::InstallPaths (0.002) on cpanmetadb ...
--> Working on ExtUtils::InstallPaths
Fetching http://www.cpan.org/authors/id/L/LE/LEONT/ExtUtils-InstallPaths-0.012.tar.gz ... OK
Unpacking ExtUtils-InstallPaths-0.012.tar.gz
x ExtUtils-InstallPaths-0.012/
x ExtUtils-InstallPaths-0.012/lib/
x ExtUtils-InstallPaths-0.012/lib/ExtUtils/
x ExtUtils-InstallPaths-0.012/lib/ExtUtils/InstallPaths.pm
x ExtUtils-InstallPaths-0.012/xt/
x ExtUtils-InstallPaths-0.012/xt/author/
x ExtUtils-InstallPaths-0.012/xt/author/pod-coverage.t
x ExtUtils-InstallPaths-0.012/xt/author/pod-syntax.t
x ExtUtils-InstallPaths-0.012/t/
x ExtUtils-InstallPaths-0.012/t/destinations.t
x ExtUtils-InstallPaths-0.012/Makefile.PL
x ExtUtils-InstallPaths-0.012/META.json
x ExtUtils-InstallPaths-0.012/MANIFEST
x ExtUtils-InstallPaths-0.012/META.yml
x ExtUtils-InstallPaths-0.012/dist.ini
x ExtUtils-InstallPaths-0.012/INSTALL
x ExtUtils-InstallPaths-0.012/LICENSE
x ExtUtils-InstallPaths-0.012/Changes
Entering ExtUtils-InstallPaths-0.012
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring ExtUtils-InstallPaths-0.012 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Warning: prerequisite ExtUtils::Config 0.002 not found.
Generating a Unix-style Makefile
Writing Makefile for ExtUtils::InstallPaths
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have ExtUtils::Config 0.002 ... No
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have File::Temp 0 ... Yes (0.2311)
Checking if you have File::Spec::Functions 0.83 ... Yes (3.80)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have strict 0 ... Yes (1.12)
==> Found dependencies: ExtUtils::Config
Searching ExtUtils::Config (0.002) on cpanmetadb ...
--> Working on ExtUtils::Config
Fetching http://www.cpan.org/authors/id/L/LE/LEONT/ExtUtils-Config-0.008.tar.gz ... OK
Unpacking ExtUtils-Config-0.008.tar.gz
x ExtUtils-Config-0.008/
x ExtUtils-Config-0.008/INSTALL
x ExtUtils-Config-0.008/t/
x ExtUtils-Config-0.008/t/release-pod-syntax.t
x ExtUtils-Config-0.008/t/basics.t
x ExtUtils-Config-0.008/t/release-pod-coverage.t
x ExtUtils-Config-0.008/t/00-compile.t
x ExtUtils-Config-0.008/Makefile.PL
x ExtUtils-Config-0.008/lib/
x ExtUtils-Config-0.008/lib/ExtUtils/
x ExtUtils-Config-0.008/lib/ExtUtils/Config.pm
x ExtUtils-Config-0.008/dist.ini
x ExtUtils-Config-0.008/LICENSE
x ExtUtils-Config-0.008/META.json
x ExtUtils-Config-0.008/Changes
x ExtUtils-Config-0.008/MANIFEST
x ExtUtils-Config-0.008/META.yml
x ExtUtils-Config-0.008/README
Entering ExtUtils-Config-0.008
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring ExtUtils-Config-0.008 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for ExtUtils::Config
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have IO::Handle 0 ... Yes (1.48)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have IPC::Open3 0 ... Yes (1.21)
Checking if you have Test::More 0.88 ... Yes (1.302188)
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have Data::Dumper 0 ... Yes (2.183)
Building and testing ExtUtils-Config-0.008 ... cp lib/ExtUtils/Config.pm blib/lib/ExtUtils/Config.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-compile.t ............ ok
t/basics.t ................ ok
t/release-pod-coverage.t .. skipped: these tests are for release candidate testing
t/release-pod-syntax.t .... skipped: these tests are for release candidate testing
All tests successful.
Files=4, Tests=9,  2 wallclock secs ( 0.03 usr  0.01 sys +  0.31 cusr  0.07 csys =  0.42 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/ExtUtils/Config.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/ExtUtils::Config.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed ExtUtils-Config-0.008
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/ExtUtils-Config-0.008/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/ExtUtils-Config-0.008/install.json
Building and testing ExtUtils-InstallPaths-0.012 ... cp lib/ExtUtils/InstallPaths.pm blib/lib/ExtUtils/InstallPaths.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/destinations.t .. ok
All tests successful.
Files=1, Tests=111,  1 wallclock secs ( 0.03 usr  0.00 sys +  0.11 cusr  0.02 csys =  0.16 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/ExtUtils/InstallPaths.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/ExtUtils::InstallPaths.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed ExtUtils-InstallPaths-0.012
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/ExtUtils-InstallPaths-0.012/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/ExtUtils-InstallPaths-0.012/install.json
Already tried ExtUtils::Config. Skipping.
Searching ExtUtils::Helpers (0.020) on cpanmetadb ...
--> Working on ExtUtils::Helpers
Fetching http://www.cpan.org/authors/id/L/LE/LEONT/ExtUtils-Helpers-0.026.tar.gz ... OK
Unpacking ExtUtils-Helpers-0.026.tar.gz
x ExtUtils-Helpers-0.026/
x ExtUtils-Helpers-0.026/lib/
x ExtUtils-Helpers-0.026/lib/ExtUtils/
x ExtUtils-Helpers-0.026/lib/ExtUtils/Helpers/
x ExtUtils-Helpers-0.026/lib/ExtUtils/Helpers/Windows.pm
x ExtUtils-Helpers-0.026/lib/ExtUtils/Helpers/Unix.pm
x ExtUtils-Helpers-0.026/lib/ExtUtils/Helpers/VMS.pm
x ExtUtils-Helpers-0.026/lib/ExtUtils/Helpers.pm
x ExtUtils-Helpers-0.026/xt/
x ExtUtils-Helpers-0.026/xt/author/
x ExtUtils-Helpers-0.026/xt/author/pod-coverage.t
x ExtUtils-Helpers-0.026/xt/author/00-compile.t
x ExtUtils-Helpers-0.026/xt/author/pod-syntax.t
x ExtUtils-Helpers-0.026/Makefile.PL
x ExtUtils-Helpers-0.026/META.json
x ExtUtils-Helpers-0.026/t/
x ExtUtils-Helpers-0.026/t/split_like_shell.t
x ExtUtils-Helpers-0.026/t/make_executable.t
x ExtUtils-Helpers-0.026/t/man_pagename.t
x ExtUtils-Helpers-0.026/t/tilde.t
x ExtUtils-Helpers-0.026/MANIFEST
x ExtUtils-Helpers-0.026/META.yml
x ExtUtils-Helpers-0.026/dist.ini
x ExtUtils-Helpers-0.026/INSTALL
x ExtUtils-Helpers-0.026/LICENSE
x ExtUtils-Helpers-0.026/Changes
x ExtUtils-Helpers-0.026/README
Entering ExtUtils-Helpers-0.026
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring ExtUtils-Helpers-0.026 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for ExtUtils::Helpers
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have strict 0 ... Yes (1.12)
Checking if you have File::Basename 0 ... Yes (2.85)
Checking if you have File::Copy 0 ... Yes (2.35)
Checking if you have lib 0 ... Yes (0.65)
Checking if you have Cwd 0 ... Yes (3.80)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have File::Spec::Functions 0 ... Yes (3.80)
Checking if you have Exporter 5.57 ... Yes (5.76)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Text::ParseWords 3.24 ... Yes (3.30)
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Building and testing ExtUtils-Helpers-0.026 ... cp lib/ExtUtils/Helpers.pm blib/lib/ExtUtils/Helpers.pm
cp lib/ExtUtils/Helpers/VMS.pm blib/lib/ExtUtils/Helpers/VMS.pm
cp lib/ExtUtils/Helpers/Windows.pm blib/lib/ExtUtils/Helpers/Windows.pm
cp lib/ExtUtils/Helpers/Unix.pm blib/lib/ExtUtils/Helpers/Unix.pm
Manifying 4 pod documents
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/make_executable.t ... ok
t/man_pagename.t ...... ok
t/split_like_shell.t .. ok
t/tilde.t ............. ok
All tests successful.
Files=4, Tests=30,  2 wallclock secs ( 0.03 usr  0.01 sys +  0.30 cusr  0.08 csys =  0.42 CPU)
Result: PASS
Manifying 4 pod documents
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/ExtUtils/Helpers.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/ExtUtils/Helpers/Unix.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/ExtUtils/Helpers/VMS.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/ExtUtils/Helpers/Windows.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/ExtUtils::Helpers::VMS.3
Installing perlbrew/perls/perl-5.34.0/man/man3/ExtUtils::Helpers::Unix.3
Installing perlbrew/perls/perl-5.34.0/man/man3/ExtUtils::Helpers::Windows.3
Installing perlbrew/perls/perl-5.34.0/man/man3/ExtUtils::Helpers.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed ExtUtils-Helpers-0.026
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/ExtUtils-Helpers-0.026/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/ExtUtils-Helpers-0.026/install.json
Configuring Module-Build-Tiny-0.039 ... Running Build.PL
Creating new 'Build' script for 'Module-Build-Tiny' version '0.039'
OK
Checking dependencies from MYMETA.json ...
Checking if you have File::Spec::Functions 0 ... Yes (3.80)
Checking if you have TAP::Harness::Env 0 ... Yes (3.43)
Checking if you have IPC::Open2 0 ... Yes (1.05)
Checking if you have Cwd 0 ... Yes (3.80)
Checking if you have ExtUtils::CBuilder 0 ... Yes (0.280236)
Checking if you have ExtUtils::InstallPaths 0.002 ... Yes (0.012)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Exporter 5.57 ... Yes (5.76)
Checking if you have DynaLoader 0 ... Yes (1.50)
Checking if you have Pod::Man 0 ... Yes (4.14)
Checking if you have blib 0 ... Yes (1.07)
Checking if you have ExtUtils::ParseXS 0 ... Yes (3.43)
Checking if you have JSON::PP 2 ... Yes (4.06)
Checking if you have Getopt::Long 2.36 ... Yes (2.52)
Checking if you have XSLoader 0 ... Yes (0.30)
Checking if you have File::Temp 0 ... Yes (0.2311)
Checking if you have ExtUtils::Install 0 ... Yes (2.20)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have Test::More 0.88 ... Yes (1.302188)
Checking if you have IO::File 0 ... Yes (1.48)
Checking if you have IO::Handle 0 ... Yes (1.48)
Checking if you have ExtUtils::Helpers 0.020 ... Yes (0.026)
Checking if you have Data::Dumper 0 ... Yes (2.183)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have File::Find 0 ... Yes (1.39)
Checking if you have ExtUtils::Config 0.003 ... Yes (0.008)
Checking if you have CPAN::Meta 0 ... Yes (2.150010)
Checking if you have File::Path 0 ... Yes (2.18)
Checking if you have IPC::Open3 0 ... Yes (1.21)
Checking if you have File::Basename 0 ... Yes (2.85)
Checking if you have lib 0 ... Yes (0.65)
Building and testing Module-Build-Tiny-0.039 ... cp lib/Module/Build/Tiny.pm blib/lib/Module/Build/Tiny.pm
t/00-compile.t .......... ok
t/release-pod-syntax.t .. skipped: these tests are for release candidate testing
t/simple.t .............. ok
All tests successful.
Files=3, Tests=26,  5 wallclock secs ( 0.04 usr  0.01 sys +  1.17 cusr  0.38 csys =  1.60 CPU)
Result: PASS
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Module/Build/Tiny.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Module::Build::Tiny.3
OK
Successfully installed Module-Build-Tiny-0.039
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Module-Build-Tiny-0.039/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Module-Build-Tiny-0.039/install.json
Configuring HTTP-Daemon-6.14 ... Running Build.PL
Distribution opts in x_use_unsafe_inc: 0
Creating new 'Build' script for 'HTTP-Daemon' version '6.14'
OK
Checking dependencies from MYMETA.json ...
Checking if you have URI 0 ... Yes (5.10)
Checking if you have HTTP::Date 6 ... Yes (6.05)
Checking if you have Test 0 ... Yes (1.31)
Checking if you have Module::Metadata 0 ... Yes (1.000037)
Checking if you have Test::Needs 0 ... Yes (0.002009)
Checking if you have HTTP::Tiny 0.042 ... Yes (0.076)
Checking if you have LWP::MediaTypes 6 ... Yes (6.04)
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have Test::More 0.98 ... Yes (1.302188)
Checking if you have Socket 0 ... Yes (2.031)
Checking if you have HTTP::Status 6 ... Yes (6.36)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have IO::Socket::IP 0.32 ... Yes (0.41)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have HTTP::Response 6 ... Yes (6.36)
Checking if you have HTTP::Request 6 ... Yes (6.36)
Building and testing HTTP-Daemon-6.14 ... Distribution opts in x_use_unsafe_inc: 0
cp lib/HTTP/Daemon.pm blib/lib/HTTP/Daemon.pm
Distribution opts in x_use_unsafe_inc: 0
t/00-report-prereqs.t .. #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module               Want  Have
#     ------------------- ----- -----
#     ExtUtils::MakeMaker   any  7.64
#     Module::Build::Tiny 0.034 0.039
#
# === Configure Suggests ===
#
#     Module      Want Have
#     -------- ------- ----
#     JSON::PP 2.27300 4.06
#
# === Test Requires ===
#
#     Module            Want     Have
#     ---------------- ----- --------
#     File::Spec         any     3.80
#     HTTP::Tiny       0.042    0.076
#     IO::Socket::IP    0.32     0.41
#     Module::Metadata   any 1.000037
#     Test               any     1.31
#     Test::More        0.98 1.302188
#     Test::Needs        any 0.002009
#     URI                any     5.10
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module          Want  Have
#     --------------- ---- -----
#     Carp             any  1.52
#     HTTP::Date         6  6.05
#     HTTP::Request      6  6.36
#     HTTP::Response     6  6.36
#     HTTP::Status       6  6.36
#     IO::Socket::IP  0.32  0.41
#     LWP::MediaTypes    6  6.04
#     Socket           any 2.031
#     strict           any  1.12
#     warnings         any  1.51
#
# === Other Modules ===
#
#     Module             Have
#     --------------- -------
#     Encode             3.08
#     File::Temp       0.2311
#     JSON::PP           4.06
#     Module::Runtime missing
#     Pod::Coverage   missing
#     Sub::Name       missing
#     YAML               1.30
#     autodie            2.34
#
t/00-report-prereqs.t .. ok
t/chunked.t ............ ok
t/encoding.t ........... ok
t/local/http.t ......... skipped: Need LWP::UserAgent
t/robot/ua-get.t ....... skipped: Need LWP::RobotUA
t/robot/ua.t ........... skipped: Need LWP::RobotUA
t/url.t ................ ok
All tests successful.
Files=7, Tests=10,  7 wallclock secs ( 0.04 usr  0.03 sys +  0.57 cusr  0.13 csys =  0.77 CPU)
Result: PASS
Distribution opts in x_use_unsafe_inc: 0
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Daemon.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Daemon.3
OK
Successfully installed HTTP-Daemon-6.14
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Daemon-6.14/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Daemon-6.14/install.json
Already tried HTTP::Date. Skipping.
Searching Net::HTTP (6.18) on cpanmetadb ...
--> Working on Net::HTTP
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/Net-HTTP-6.22.tar.gz ... OK
Unpacking Net-HTTP-6.22.tar.gz
x Net-HTTP-6.22/
x Net-HTTP-6.22/perltidyrc
x Net-HTTP-6.22/perlcriticrc
x Net-HTTP-6.22/cpanfile
x Net-HTTP-6.22/Changes
x Net-HTTP-6.22/INSTALL
x Net-HTTP-6.22/MANIFEST
x Net-HTTP-6.22/LICENSE
x Net-HTTP-6.22/t/
x Net-HTTP-6.22/xt/
x Net-HTTP-6.22/META.yml
x Net-HTTP-6.22/CONTRIBUTORS
x Net-HTTP-6.22/META.json
x Net-HTTP-6.22/README.md
x Net-HTTP-6.22/tidyall.ini
x Net-HTTP-6.22/lib/
x Net-HTTP-6.22/Makefile.PL
x Net-HTTP-6.22/dist.ini
x Net-HTTP-6.22/lib/Net/
x Net-HTTP-6.22/lib/Net/HTTP.pm
x Net-HTTP-6.22/lib/Net/HTTP/
x Net-HTTP-6.22/lib/Net/HTTPS.pm
x Net-HTTP-6.22/lib/Net/HTTP/Methods.pm
x Net-HTTP-6.22/lib/Net/HTTP/NB.pm
x Net-HTTP-6.22/xt/author/
x Net-HTTP-6.22/xt/rt-112313.t
x Net-HTTP-6.22/xt/author/mojibake.t
x Net-HTTP-6.22/xt/author/test-version.t
x Net-HTTP-6.22/xt/author/eol.t
x Net-HTTP-6.22/xt/author/pod-syntax.t
x Net-HTTP-6.22/xt/author/portability.t
x Net-HTTP-6.22/xt/author/pod-coverage.t
x Net-HTTP-6.22/t/socket-class.t
x Net-HTTP-6.22/t/live-https.t
x Net-HTTP-6.22/t/http.t
x Net-HTTP-6.22/t/00-report-prereqs.t
x Net-HTTP-6.22/t/live.t
x Net-HTTP-6.22/t/00-report-prereqs.dd
x Net-HTTP-6.22/t/http-nb.t
Entering Net-HTTP-6.22
Checking configure dependencies from META.json
Configuring Net-HTTP-6.22 ... Distribution opts in x_static_install: 1
OK
Checking dependencies from MYMETA.json ...
Checking if you have strict 0 ... Yes (1.12)
Checking if you have IO::Socket::INET 0 ... Yes (1.48)
Checking if you have IO::Uncompress::Gunzip 0 ... Yes (2.102)
Checking if you have File::Spec 0 ... Yes (3.80)
Checking if you have base 0 ... Yes (2.27)
Checking if you have Compress::Raw::Zlib 0 ... Yes (2.101)
Checking if you have Data::Dumper 0 ... Yes (2.183)
Checking if you have URI 0 ... Yes (5.10)
Checking if you have IO::Select 0 ... Yes (1.48)
Checking if you have TAP::Harness::Env 0 ... Yes (3.43)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have Socket 0 ... Yes (2.031)
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Building and testing Net-HTTP-6.22 ... cp lib/Net/HTTP.pm blib/lib/Net/HTTP.pm
cp lib/Net/HTTP/NB.pm blib/lib/Net/HTTP/NB.pm
cp lib/Net/HTTP/Methods.pm blib/lib/Net/HTTP/Methods.pm
cp lib/Net/HTTPS.pm blib/lib/Net/HTTPS.pm
t/00-report-prereqs.t .. #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Configure Suggests ===
#
#     Module      Want Have
#     -------- ------- ----
#     JSON::PP 2.27300 4.06
#
# === Test Requires ===
#
#     Module              Want     Have
#     ------------------- ---- --------
#     Data::Dumper         any    2.183
#     ExtUtils::MakeMaker  any     7.64
#     File::Spec           any     3.80
#     IO::Select           any     1.48
#     Socket               any    2.031
#     Test::More           any 1.302188
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module                 Want  Have
#     ---------------------- ---- -----
#     Carp                    any  1.52
#     Compress::Raw::Zlib     any 2.101
#     IO::Socket::INET        any  1.48
#     IO::Uncompress::Gunzip  any 2.102
#     URI                     any  5.10
#     base                    any  2.27
#     strict                  any  1.12
#     warnings                any  1.51
#
# === Runtime Suggests ===
#
#     Module             Want    Have
#     ----------------- ----- -------
#     IO::Socket          any    1.48
#     IO::Socket::INET6   any missing
#     IO::Socket::IP      any    0.41
#     IO::Socket::SSL   2.012 missing
#     Symbol              any    1.09
#
t/00-report-prereqs.t .. ok
t/http-nb.t ............ ok
t/http.t ............... ok
t/live-https.t ......... skipped: IO::Socket::SSL or Net::SSL not available
t/live.t ............... ok
t/socket-class.t ....... ok
All tests successful.
Files=6, Tests=63,  3 wallclock secs ( 0.03 usr  0.04 sys +  0.57 cusr  0.13 csys =  0.77 CPU)
Result: PASS
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Net/HTTPS.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Net/HTTP.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Net/HTTP/Methods.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Net/HTTP/NB.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Net::HTTPS.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Net::HTTP::Methods.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Net::HTTP.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Net::HTTP::NB.3
OK
Successfully installed Net-HTTP-6.22
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Net-HTTP-6.22/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Net-HTTP-6.22/install.json
Searching HTTP::Negotiate (6) on cpanmetadb ...
--> Working on HTTP::Negotiate
Fetching http://www.cpan.org/authors/id/G/GA/GAAS/HTTP-Negotiate-6.01.tar.gz ... OK
Unpacking HTTP-Negotiate-6.01.tar.gz
x HTTP-Negotiate-6.01/
x HTTP-Negotiate-6.01/Changes
x HTTP-Negotiate-6.01/lib/
x HTTP-Negotiate-6.01/Makefile.PL
x HTTP-Negotiate-6.01/MANIFEST
x HTTP-Negotiate-6.01/META.yml
x HTTP-Negotiate-6.01/README
x HTTP-Negotiate-6.01/t/
x HTTP-Negotiate-6.01/t/negotiate.t
x HTTP-Negotiate-6.01/lib/HTTP/
x HTTP-Negotiate-6.01/lib/HTTP/Negotiate.pm
Entering HTTP-Negotiate-6.01
Checking configure dependencies from META.yml
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring HTTP-Negotiate-6.01 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for HTTP::Negotiate
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have HTTP::Headers 6 ... Yes (6.36)
Building and testing HTTP-Negotiate-6.01 ... cp lib/HTTP/Negotiate.pm blib/lib/HTTP/Negotiate.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/negotiate.t .. 1/5 Redundant argument in printf at t/negotiate.t line 109.
Redundant argument in printf at t/negotiate.t line 109.
Redundant argument in printf at t/negotiate.t line 109.
Redundant argument in printf at t/negotiate.t line 109.
Redundant argument in printf at t/negotiate.t line 109.
Redundant argument in printf at t/negotiate.t line 109.
t/negotiate.t .. ok
All tests successful.
Files=1, Tests=5,  0 wallclock secs ( 0.03 usr  0.00 sys +  0.03 cusr  0.01 csys =  0.07 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Negotiate.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Negotiate.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed HTTP-Negotiate-6.01
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Negotiate-6.01/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Negotiate-6.01/install.json
Searching HTML::Entities (0) on cpanmetadb ...
Already tried HTML-Parser-3.78. Skipping.
Searching HTTP::Status (6.07) on cpanmetadb ...
Already tried HTTP-Message-6.36. Skipping.
Already tried Try::Tiny. Skipping.
Searching HTTP::Cookies (6) on cpanmetadb ...
--> Working on HTTP::Cookies
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/HTTP-Cookies-6.10.tar.gz ... OK
Unpacking HTTP-Cookies-6.10.tar.gz
x HTTP-Cookies-6.10/
x HTTP-Cookies-6.10/perltidyrc
x HTTP-Cookies-6.10/perlcriticrc
x HTTP-Cookies-6.10/cpanfile
x HTTP-Cookies-6.10/Changes
x HTTP-Cookies-6.10/INSTALL
x HTTP-Cookies-6.10/MANIFEST
x HTTP-Cookies-6.10/LICENSE
x HTTP-Cookies-6.10/t/
x HTTP-Cookies-6.10/xt/
x HTTP-Cookies-6.10/META.yml
x HTTP-Cookies-6.10/CONTRIBUTORS
x HTTP-Cookies-6.10/META.json
x HTTP-Cookies-6.10/README.md
x HTTP-Cookies-6.10/lib/
x HTTP-Cookies-6.10/Makefile.PL
x HTTP-Cookies-6.10/dist.ini
x HTTP-Cookies-6.10/lib/HTTP/
x HTTP-Cookies-6.10/lib/HTTP/Cookies.pm
x HTTP-Cookies-6.10/lib/HTTP/Cookies/
x HTTP-Cookies-6.10/lib/HTTP/Cookies/Netscape.pm
x HTTP-Cookies-6.10/lib/HTTP/Cookies/Microsoft.pm
x HTTP-Cookies-6.10/xt/author/
x HTTP-Cookies-6.10/xt/release/
x HTTP-Cookies-6.10/xt/release/cpan-changes.t
x HTTP-Cookies-6.10/xt/author/mojibake.t
x HTTP-Cookies-6.10/xt/author/test-version.t
x HTTP-Cookies-6.10/xt/author/eol.t
x HTTP-Cookies-6.10/xt/author/pod-syntax.t
x HTTP-Cookies-6.10/xt/author/portability.t
x HTTP-Cookies-6.10/xt/author/pod-coverage.t
x HTTP-Cookies-6.10/t/issue26.t
x HTTP-Cookies-6.10/t/issue32.t
x HTTP-Cookies-6.10/t/00-report-prereqs.t
x HTTP-Cookies-6.10/t/cookies.t
x HTTP-Cookies-6.10/t/10-original_spec.t
x HTTP-Cookies-6.10/t/00-report-prereqs.dd
x HTTP-Cookies-6.10/t/data/
x HTTP-Cookies-6.10/t/publicsuffix.t
x HTTP-Cookies-6.10/t/11-rfc_2965.t
x HTTP-Cookies-6.10/t/data/netscape-httponly.txt
Entering HTTP-Cookies-6.10
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring HTTP-Cookies-6.10 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for HTTP::Cookies
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have HTTP::Headers::Util 6 ... Yes (6.36)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have locale 0 ... Yes (1.10)
Checking if you have HTTP::Request 0 ... Yes (6.36)
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have HTTP::Response 0 ... Yes (6.36)
Checking if you have HTTP::Date 6 ... Yes (6.05)
Checking if you have Test 0 ... Yes (1.31)
Checking if you have URI 0 ... Yes (5.10)
Checking if you have strict 0 ... Yes (1.12)
Checking if you have File::Spec 0 ... Yes (3.80)
Building and testing HTTP-Cookies-6.10 ... cp lib/HTTP/Cookies/Netscape.pm blib/lib/HTTP/Cookies/Netscape.pm
cp lib/HTTP/Cookies.pm blib/lib/HTTP/Cookies.pm
cp lib/HTTP/Cookies/Microsoft.pm blib/lib/HTTP/Cookies/Microsoft.pm
Manifying 3 pod documents
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-report-prereqs.t .. #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Build Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Test Requires ===
#
#     Module              Want     Have
#     ------------------- ---- --------
#     ExtUtils::MakeMaker  any     7.64
#     File::Spec           any     3.80
#     HTTP::Response       any     6.36
#     Test                 any     1.31
#     Test::More           any 1.302188
#     URI                  any     5.10
#     warnings             any     1.51
#
# === Test Recommends ===
#
#     Module         Want     Have
#     ---------- -------- --------
#     CPAN::Meta 2.120900 2.150010
#
# === Runtime Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     Carp                 any 1.52
#     HTTP::Date             6 6.05
#     HTTP::Headers::Util    6 6.36
#     HTTP::Request        any 6.36
#     locale               any 1.10
#     strict               any 1.12
#
t/00-report-prereqs.t .. ok
t/10-original_spec.t ... ok
t/11-rfc_2965.t ........ ok
t/cookies.t ............ ok
t/issue26.t ............ ok
t/issue32.t ............ ok
t/publicsuffix.t ....... ok
All tests successful.
Files=7, Tests=124,  3 wallclock secs ( 0.06 usr  0.02 sys +  0.75 cusr  0.14 csys =  0.97 CPU)
Result: PASS
Manifying 3 pod documents
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Cookies.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Cookies/Microsoft.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/HTTP/Cookies/Netscape.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Cookies.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Cookies::Netscape.3
Installing perlbrew/perls/perl-5.34.0/man/man3/HTTP::Cookies::Microsoft.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed HTTP-Cookies-6.10
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Cookies-6.10/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/HTTP-Cookies-6.10/install.json
Searching Test::RequiresInternet (0) on cpanmetadb ...
--> Working on Test::RequiresInternet
Fetching http://www.cpan.org/authors/id/M/MA/MALLEN/Test-RequiresInternet-0.05.tar.gz ... OK
Unpacking Test-RequiresInternet-0.05.tar.gz
x Test-RequiresInternet-0.05
x Test-RequiresInternet-0.05/README
x Test-RequiresInternet-0.05/Changes
x Test-RequiresInternet-0.05/LICENSE
x Test-RequiresInternet-0.05/dist.ini
x Test-RequiresInternet-0.05/META.yml
x Test-RequiresInternet-0.05/MANIFEST
x Test-RequiresInternet-0.05/META.json
x Test-RequiresInternet-0.05/weaver.ini
x Test-RequiresInternet-0.05/t
x Test-RequiresInternet-0.05/t/04_env.t
x Test-RequiresInternet-0.05/t/00_load.t
x Test-RequiresInternet-0.05/Makefile.PL
x Test-RequiresInternet-0.05/t/05_badarg.t
x Test-RequiresInternet-0.05/t/01_getserv.t
x Test-RequiresInternet-0.05/t/03_badhost.t
x Test-RequiresInternet-0.05/t/06_badport.t
x Test-RequiresInternet-0.05/t/02_multiple_hosts.t
x Test-RequiresInternet-0.05/lib/Test
x Test-RequiresInternet-0.05/lib/Test/RequiresInternet.pm
Entering Test-RequiresInternet-0.05
Checking configure dependencies from META.json
Checking if you have ExtUtils::MakeMaker 6.58 ... Yes (7.64)
Configuring Test-RequiresInternet-0.05 ... Running Makefile.PL
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Test::RequiresInternet
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Socket 0 ... Yes (2.031)
Checking if you have Test::More 0 ... Yes (1.302188)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Checking if you have warnings 0 ... Yes (1.51)
Checking if you have strict 0 ... Yes (1.12)
Building and testing Test-RequiresInternet-0.05 ... cp lib/Test/RequiresInternet.pm blib/lib/Test/RequiresInternet.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00_load.t ............ 1/1 # Testing Test::RequiresInternet 0.05, Perl 5.034000, perlbrew/perls/perl-5.34.0/bin/perl
t/00_load.t ............ ok
t/01_getserv.t ......... ok
t/02_multiple_hosts.t .. ok
t/03_badhost.t ......... skipped: no host: foobar
t/04_env.t ............. skipped: NO_NETWORK_TESTING
t/05_badarg.t .......... ok
t/06_badport.t ......... skipped: Could not find a port number for foobar
All tests successful.
Files=7, Tests=4,  3 wallclock secs ( 0.04 usr  0.02 sys +  0.53 cusr  0.14 csys =  0.73 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Test/RequiresInternet.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Test::RequiresInternet.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed Test-RequiresInternet-0.05
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Test-RequiresInternet-0.05/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Test-RequiresInternet-0.05/install.json
Already tried Encode::Locale. Skipping.
Already tried Test::Fatal. Skipping.
Already tried LWP::MediaTypes. Skipping.
Building and testing libwww-perl-6.62 ... cp lib/LWP/Authen/Digest.pm blib/lib/LWP/Authen/Digest.pm
cp lib/LWP/Protocol/nntp.pm blib/lib/LWP/Protocol/nntp.pm
cp lib/LWP/Simple.pm blib/lib/LWP/Simple.pm
cp lib/LWP/Authen/Basic.pm blib/lib/LWP/Authen/Basic.pm
cp lib/LWP/Protocol/data.pm blib/lib/LWP/Protocol/data.pm
cp lib/LWP/Debug/TraceHTTP.pm blib/lib/LWP/Debug/TraceHTTP.pm
cp lib/LWP/Protocol/http.pm blib/lib/LWP/Protocol/http.pm
cp lib/LWP/Protocol/nogo.pm blib/lib/LWP/Protocol/nogo.pm
cp lib/LWP/Protocol/file.pm blib/lib/LWP/Protocol/file.pm
cp lwpcook.pod blib/lib/libwww/lwpcook.pod
cp lib/LWP/Protocol.pm blib/lib/LWP/Protocol.pm
cp lib/LWP/Protocol/cpan.pm blib/lib/LWP/Protocol/cpan.pm
cp lib/LWP/Protocol/loopback.pm blib/lib/LWP/Protocol/loopback.pm
cp lib/LWP/DebugFile.pm blib/lib/LWP/DebugFile.pm
cp lib/LWP/RobotUA.pm blib/lib/LWP/RobotUA.pm
cp lwptut.pod blib/lib/libwww/lwptut.pod
cp lib/LWP/Authen/Ntlm.pm blib/lib/LWP/Authen/Ntlm.pm
cp lib/LWP/ConnCache.pm blib/lib/LWP/ConnCache.pm
cp lib/LWP/Protocol/mailto.pm blib/lib/LWP/Protocol/mailto.pm
cp lib/LWP/Protocol/gopher.pm blib/lib/LWP/Protocol/gopher.pm
cp lib/LWP/Protocol/ftp.pm blib/lib/LWP/Protocol/ftp.pm
cp lib/LWP/UserAgent.pm blib/lib/LWP/UserAgent.pm
cp lib/LWP/Debug.pm blib/lib/LWP/Debug.pm
cp lib/LWP/MemberMixin.pm blib/lib/LWP/MemberMixin.pm
cp lib/LWP.pm blib/lib/LWP.pm
cp bin/lwp-download blib/script/lwp-download
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/lwp-download
cp bin/lwp-dump blib/script/lwp-dump
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/lwp-dump
cp bin/lwp-mirror blib/script/lwp-mirror
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/lwp-mirror
cp bin/lwp-request blib/script/lwp-request
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/lwp-request
Manifying 4 pod documents
Manifying 11 pod documents
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t t/base/*.t t/base/protocols/*.t t/leak/*.t t/local/*.t t/robot/*.t
t/00-report-prereqs.t .......... #
# Versions for all modules listed in MYMETA.json (including optional ones):
#
# === Configure Requires ===
#
#     Module                       Want     Have
#     ------------------------ -------- --------
#     CPAN::Meta::Requirements 2.120620    2.140
#     ExtUtils::MakeMaker           any     7.64
#     File::Copy                    any     2.35
#     Getopt::Long                  any     2.52
#     Module::Metadata              any 1.000037
#
# === Build Requires ===
#
#     Module              Want Have
#     ------------------- ---- ----
#     ExtUtils::MakeMaker  any 7.64
#
# === Test Requires ===
#
#     Module                 Want     Have
#     ---------------------- ---- --------
#     ExtUtils::MakeMaker     any     7.64
#     File::Spec              any     3.80
#     FindBin                 any     1.52
#     HTTP::Daemon           6.12     6.14
#     Test::Fatal             any    0.016
#     Test::More             0.96 1.302188
#     Test::Needs             any 0.002009
#     Test::RequiresInternet  any     0.05
#
# === Test Recommends ===
#
#     Module              Want     Have
#     --------------- -------- --------
#     CPAN::Meta      2.120900 2.150010
#     Test::LeakTrace      any  missing
#
# === Runtime Requires ===
#
#     Module                 Want   Have
#     --------------------- ----- ------
#     Digest::MD5             any   2.58
#     Encode                 2.12   3.08
#     Encode::Locale          any   1.05
#     File::Copy              any   2.35
#     File::Listing             6   6.14
#     File::Temp              any 0.2311
#     Getopt::Long            any   2.52
#     HTML::Entities          any   3.78
#     HTML::HeadParser        any   3.78
#     HTTP::Cookies             6   6.10
#     HTTP::Date                6   6.05
#     HTTP::Negotiate           6   6.01
#     HTTP::Request             6   6.36
#     HTTP::Request::Common     6   6.36
#     HTTP::Response            6   6.36
#     HTTP::Status           6.07   6.36
#     IO::Select              any   1.48
#     IO::Socket              any   1.48
#     LWP::MediaTypes           6   6.04
#     MIME::Base64            2.1   3.16
#     Net::FTP               2.58   3.13
#     Net::HTTP              6.18   6.22
#     Scalar::Util            any   1.55
#     Try::Tiny               any   0.31
#     URI                    1.10   5.10
#     URI::Escape             any   5.10
#     WWW::RobotRules           6   6.02
#     parent                0.217  0.238
#     strict                  any   1.12
#     warnings                any   1.51
#
# === Runtime Suggests ===
#
#     Module               Want    Have
#     -------------------- ---- -------
#     Authen::NTLM         1.02 missing
#     Data::Dump           1.13 missing
#     IO::Socket::INET      any    1.48
#     LWP::Protocol::https 6.02 missing
#
t/00-report-prereqs.t .......... ok
t/10-attrs.t ................... ok
t/base/default_content_type.t .. # Some tests for the PUT/PATCH methods can only be run on
# HTTP::Request version 6.07/6.12 or higher.
# If your version isn't good enough, we'll skip those.
# Your version is 6.36 and that's good enough
t/base/default_content_type.t .. ok
t/base/protocols.t ............. ok
t/base/protocols/nntp.t ........ skipped: nntp.perl.org is unstable and Test::RequiresInternet is not catching it
t/base/proxy.t ................. ok
t/base/simple.t ................ ok
t/base/ua.t .................... ok
t/base/ua_handlers.t ........... ok
t/leak/no_leak.t ............... skipped: Need Test::LeakTrace
t/local/autoload-get.t ......... ok
t/local/autoload.t ............. ok
t/local/download_to_fh.t ....... ok
t/local/get.t .................. ok
t/local/http.t ................. ok
t/local/httpsub.t .............. ok
t/local/protosub.t ............. ok
t/redirect.t ................... ok
t/robot/ua-get.t ............... ok
t/robot/ua.t ................... ok
All tests successful.
Files=20, Tests=293, 28 wallclock secs ( 0.11 usr  0.05 sys +  3.49 cusr  0.84 csys =  4.49 CPU)
Result: PASS
Manifying 4 pod documents
Manifying 11 pod documents
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/UserAgent.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/ConnCache.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/RobotUA.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Debug.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/MemberMixin.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Simple.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/DebugFile.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Authen/Digest.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Authen/Ntlm.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Authen/Basic.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/gopher.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/cpan.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/loopback.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/nntp.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/nogo.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/file.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/http.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/data.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/ftp.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Protocol/mailto.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/LWP/Debug/TraceHTTP.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/libwww/lwpcook.pod
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/libwww/lwptut.pod
Installing perlbrew/perls/perl-5.34.0/man/man1/lwp-dump.1
Installing perlbrew/perls/perl-5.34.0/man/man1/lwp-download.1
Installing perlbrew/perls/perl-5.34.0/man/man1/lwp-request.1
Installing perlbrew/perls/perl-5.34.0/man/man1/lwp-mirror.1
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::Debug.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::UserAgent.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::MemberMixin.3
Installing perlbrew/perls/perl-5.34.0/man/man3/libwww::lwpcook.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::Authen::Ntlm.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::Protocol.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::Simple.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::ConnCache.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP.3
Installing perlbrew/perls/perl-5.34.0/man/man3/libwww::lwptut.3
Installing perlbrew/perls/perl-5.34.0/man/man3/LWP::RobotUA.3
Installing perlbrew/perls/perl-5.34.0/bin/lwp-download
Installing perlbrew/perls/perl-5.34.0/bin/lwp-dump
Installing perlbrew/perls/perl-5.34.0/bin/lwp-request
Installing perlbrew/perls/perl-5.34.0/bin/lwp-mirror
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed libwww-perl-6.62
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/libwww-perl-6.62/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/libwww-perl-6.62/install.json
Building and testing XML-Parser-2.46 ... cp Parser/Encodings/windows-1252.enc blib/lib/XML/Parser/Encodings/windows-1252.enc
cp Parser/Encodings/Japanese_Encodings.msg blib/lib/XML/Parser/Encodings/Japanese_Encodings.msg
cp Parser/Encodings/x-sjis-cp932.enc blib/lib/XML/Parser/Encodings/x-sjis-cp932.enc
cp Parser/Encodings/ibm866.enc blib/lib/XML/Parser/Encodings/ibm866.enc
cp Parser/Encodings/windows-1250.enc blib/lib/XML/Parser/Encodings/windows-1250.enc
cp Parser/Encodings/iso-8859-3.enc blib/lib/XML/Parser/Encodings/iso-8859-3.enc
cp Parser/Style/Subs.pm blib/lib/XML/Parser/Style/Subs.pm
cp Parser/LWPExternEnt.pl blib/lib/XML/Parser/LWPExternEnt.pl
cp Parser/Encodings/koi8-r.enc blib/lib/XML/Parser/Encodings/koi8-r.enc
cp Parser/Encodings/x-euc-jp-jisx0221.enc blib/lib/XML/Parser/Encodings/x-euc-jp-jisx0221.enc
cp Parser/Style/Objects.pm blib/lib/XML/Parser/Style/Objects.pm
cp Parser.pm blib/lib/XML/Parser.pm
cp Parser/Encodings/iso-8859-5.enc blib/lib/XML/Parser/Encodings/iso-8859-5.enc
cp Parser/Encodings/x-sjis-unicode.enc blib/lib/XML/Parser/Encodings/x-sjis-unicode.enc
cp Parser/Encodings/iso-8859-15.enc blib/lib/XML/Parser/Encodings/iso-8859-15.enc
cp Parser/Encodings/x-sjis-jisx0221.enc blib/lib/XML/Parser/Encodings/x-sjis-jisx0221.enc
cp Parser/Encodings/big5.enc blib/lib/XML/Parser/Encodings/big5.enc
cp Parser/Encodings/euc-kr.enc blib/lib/XML/Parser/Encodings/euc-kr.enc
cp Parser/Encodings/x-euc-jp-unicode.enc blib/lib/XML/Parser/Encodings/x-euc-jp-unicode.enc
cp Parser/Style/Stream.pm blib/lib/XML/Parser/Style/Stream.pm
cp Parser/Style/Debug.pm blib/lib/XML/Parser/Style/Debug.pm
cp Parser/Encodings/x-sjis-jdk117.enc blib/lib/XML/Parser/Encodings/x-sjis-jdk117.enc
cp Parser/Encodings/README blib/lib/XML/Parser/Encodings/README
cp Parser/Encodings/iso-8859-4.enc blib/lib/XML/Parser/Encodings/iso-8859-4.enc
cp Parser/Encodings/iso-8859-7.enc blib/lib/XML/Parser/Encodings/iso-8859-7.enc
cp Parser/Encodings/iso-8859-8.enc blib/lib/XML/Parser/Encodings/iso-8859-8.enc
cp Parser/Encodings/iso-8859-2.enc blib/lib/XML/Parser/Encodings/iso-8859-2.enc
cp Parser/Encodings/windows-1251.enc blib/lib/XML/Parser/Encodings/windows-1251.enc
cp Parser/Encodings/windows-1255.enc blib/lib/XML/Parser/Encodings/windows-1255.enc
cp Parser/Encodings/iso-8859-9.enc blib/lib/XML/Parser/Encodings/iso-8859-9.enc
cp Parser/Style/Tree.pm blib/lib/XML/Parser/Style/Tree.pm
cp Expat.pm ../blib/lib/XML/Parser/Expat.pm
Running Mkbootstrap for Expat ()
chmod 644 "Expat.bs"
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Expat.bs ../blib/arch/auto/XML/Parser/Expat/Expat.bs 644
"perlbrew/perls/perl-5.34.0/bin/perl" "perlbrew/perls/perl-5.34.0/lib/5.34.0/ExtUtils/xsubpp" -noprototypes -typemap 'perlbrew/perls/perl-5.34.0/lib/5.34.0/ExtUtils/typemap' -typemap '.cpanm/work/1649771298.37054/XML-Parser-2.46/Expat/typemap'  Expat.xs > Expat.xsc
mv Expat.xsc Expat.c
cc -c   -fno-common -DPERL_DARWIN -mmacosx-version-min=10.14 -fno-strict-aliasing -pipe -fstack-protector-strong -I/usr/local/include -DPERL_USE_SAFE_PUTENV -Wno-error=implicit-function-declaration -O3   -DVERSION=\"2.46\" -DXS_VERSION=\"2.46\"  "-Iperlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/CORE"   Expat.c
Expat.xs:262:10: warning: enumeration values 'XML_CTYPE_EMPTY' and 'XML_CTYPE_ANY' not handled in switch [-Wswitch]
  switch(model->type) {
         ^
Expat.xs:262:10: note: add missing switch cases
  switch(model->type) {
         ^
1 warning generated.
rm -f ../blib/arch/auto/XML/Parser/Expat/Expat.bundle
LD_RUN_PATH="/usr/lib" cc -Wl,-rpath,"/usr/lib" -mmacosx-version-min=10.14 -bundle -undefined dynamic_lookup -L/usr/local/lib -fstack-protector-strong  Expat.o  -o ../blib/arch/auto/XML/Parser/Expat/Expat.bundle  \
	   -lexpat   \
chmod 755 ../blib/arch/auto/XML/Parser/Expat/Expat.bundle
Manifying 1 pod document
Manifying 6 pod documents
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Expat.bs ../blib/arch/auto/XML/Parser/Expat/Expat.bs 644
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/astress.t ........... ok
t/cdata.t ............. ok
t/decl.t .............. ok
t/defaulted.t ......... ok
t/encoding.t .......... ok
t/external_ent.t ...... ok
t/file.t .............. ok
t/file_open_scalar.t .. ok
t/finish.t ............ ok
t/namespaces.t ........ ok
t/parament.t .......... ok
t/partial.t ........... ok
t/skip.t .............. ok
t/stream.t ............ ok
t/styles.t ............ ok
All tests successful.
Files=15, Tests=140,  5 wallclock secs ( 0.06 usr  0.04 sys +  0.75 cusr  0.21 csys =  1.06 CPU)
Result: PASS
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Expat.bs ../blib/arch/auto/XML/Parser/Expat/Expat.bs 644
Manifying 1 pod document
Manifying 6 pod documents
Files found in blib/arch: installing files in blib/lib into architecture dependent library tree
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/auto/XML/Parser/Expat/Expat.bundle
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Expat.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/LWPExternEnt.pl
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/windows-1252.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/ibm866.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/windows-1250.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/windows-1251.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/windows-1255.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/x-euc-jp-unicode.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-3.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/x-sjis-cp932.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-2.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/x-sjis-unicode.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-7.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-5.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-4.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/README
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-9.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-8.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/big5.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/x-sjis-jisx0221.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/Japanese_Encodings.msg
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/euc-kr.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/iso-8859-15.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/x-euc-jp-jisx0221.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/koi8-r.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Encodings/x-sjis-jdk117.enc
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Style/Tree.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Style/Subs.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Style/Stream.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Style/Debug.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/XML/Parser/Style/Objects.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Parser.3
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Parser::Style::Objects.3
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Parser::Style::Subs.3
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Parser::Expat.3
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Parser::Style::Debug.3
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Parser::Style::Tree.3
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Parser::Style::Stream.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed XML-Parser-2.46
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/XML-Parser-2.46/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/XML-Parser-2.46/install.json
Building and testing XML-Twig-3.52 ... "perlbrew/perls/perl-5.34.0/bin/perl" speedup Twig_pm.slow > Twig.pm
perl version is 5.034000
"perlbrew/perls/perl-5.34.0/bin/perl" -i_bak -p filter_for_5.005 Twig.pm Twig/XPath.pm
"perlbrew/perls/perl-5.34.0/bin/perl" check_optional_modules
cp Twig/XPath.pm blib/lib/XML/Twig/XPath.pm
cp Twig.pm blib/lib/XML/Twig.pm
cp tools/xml_grep/xml_grep blib/script/xml_grep
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/xml_grep
cp tools/xml_merge/xml_merge blib/script/xml_merge
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/xml_merge
cp tools/xml_pp/xml_pp blib/script/xml_pp
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/xml_pp
cp tools/xml_spellcheck/xml_spellcheck blib/script/xml_spellcheck
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/xml_spellcheck
cp tools/xml_split/xml_split blib/script/xml_split
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/xml_split
Manifying 5 pod documents
Manifying 1 pod document
"perlbrew/perls/perl-5.34.0/bin/perl" speedup Twig_pm.slow > Twig.pm
perl version is 5.034000
"perlbrew/perls/perl-5.34.0/bin/perl" -i_bak -p filter_for_5.005 Twig.pm Twig/XPath.pm
"perlbrew/perls/perl-5.34.0/bin/perl" check_optional_modules
Skip blib/lib/XML/Twig/XPath.pm (unchanged)
Skip blib/lib/XML/Twig.pm (unchanged)
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/is_field.t ........................ ok
t/pod.t ............................. 1/1 Author test. Set $ENV{TEST_AUTHOR} to a true value to run.
t/pod.t ............................. ok
t/pod_coverage.t .................... 1/1 Author test. Set $ENV{TEST_AUTHOR} to a true value to run.
t/pod_coverage.t .................... ok
t/test1.t ........................... ok
t/test2.t ........................... ok
t/test3.t ........................... ok
t/test4.t ........................... ok
t/test5.t ........................... ok
t/test_3_24.t ....................... ok
t/test_3_26.t ....................... 1/18
need HTML::TreeBuilder 3.13+ to use set_inner_html method: skipping 4 tests
t/test_3_26.t ....................... 8/18
HTML::TreeBuilder not available: skipping 5 tests
t/test_3_26.t ....................... ok
t/test_3_27.t ....................... 1/82
need HTML::TreeBuilder > 4.00 to test error display with HTML data: skipping 4 tests
t/test_3_27.t ....................... ok
t/test_3_30.t ....................... 1/87
Tie::IxHash not available, cannot test the cvs pretty_print option: skipping 1 tests
HTML::TreeBuilder not available, cannot test safe_parse.*_html methods: skipping 3 tests
t/test_3_30.t ....................... ok
t/test_3_32.t ....................... ok
t/test_3_35.t ....................... ok
t/test_3_36.t ....................... 1/67
need HTML::Tidy to use the use_tidy method method: skipping 4 tests
HTML::Tidy not available: skipping 5 tests
HTML::Tidy not available, cannot test safe_parse.*_html methods with the use_tidy option: skipping 3 tests
need HTML::Tidy and LWP to test parse_html with the use_tidy option: skipping 3 tests
need HTML::TreeBuilder for additional HTML tests: skipping 3 tests
: skipping 1 tests
t/test_3_36.t ....................... ok
t/test_3_38.t ....................... 1/21
LWP and/or HTML::TreeBuilder not available, cannot test safe_parseurl_html: skipping 1 tests
t/test_3_38.t ....................... ok
t/test_3_39.t ....................... 1/12
: skipping 3 tests
t/test_3_39.t ....................... ok
t/test_3_40.t ....................... ok
t/test_3_41.t ....................... ok
t/test_3_42.t ....................... ok
t/test_3_44.t ....................... ok
t/test_3_45.t ....................... ok
t/test_3_47.t ....................... ok
t/test_3_48.t ....................... ok
t/test_3_50.t ....................... ok
t/test_additional.t ................. 1/663
Tie::IxHash not available: skipping 7 tests
t/test_additional.t ................. 237/663
need Text::Iconv for those tests: skipping 3 tests
need Unicode::Map8 and Unicode::String for those tests: skipping 3 tests
require XML::Handler::YAWriter: skipping 3 tests
XML::SAX::Writer not available: skipping 5 tests
t/test_additional.t ................. ok
t/test_attregexp_cond.t ............. ok
t/test_autoencoding_conversion.t .... ok
t/test_bugs_3_15.t ..................
Text::Iconv not available: skipping 1 tests
option do_not_escape_amp_in_atts not available (it's only available in an old version of expat), no worries: skipping 1 tests
t/test_bugs_3_15.t .................. ok
t/test_bugs_3_18.t .................. ok
t/test_bugs_3_19.t .................. ok
t/test_bugs_3_21.t .................. ok
t/test_bugs_3_22.t .................. 1/181
need HTML::TreeBuilder 3.13+ and HTML::Entities::Numbered for this test: skipping 1 tests
t/test_bugs_3_22.t .................. ok
t/test_cdata.t ...................... ok
t/test_changes.t .................... skipped: Test::CPAN::Changes required for this test
t/test_class_methods.t .............. ok
t/test_class_selector.t ............. ok
t/test_comment_handler.t ............ ok
t/test_drop_comments.t .............. ok
t/test_entities.t ................... ok
t/test_erase.t ...................... ok
t/test_errors.t ..................... ok
t/test_even_more_coverage.t ......... ok
t/test_expand_external_entities.t ... ok
t/test_ignore_elts.t ................ ok
t/test_keep_atts_order.t ............ 1/1 Tie::IxHash not available, option keep_atts_order not allowed
t/test_keep_atts_order.t ............ ok
t/test_kwalitee.t ................... 1/1 Author test. Set $ENV{TEST_AUTHOR} to a true value to run.
t/test_kwalitee.t ................... ok
t/test_mark.t ....................... ok
t/test_memory.t ..................... 1/1 skipping: memory size not available
t/test_memory.t ..................... ok
t/test_meta_json.t .................. skipped: Test::CPAN::Meta::JSON required for testing META.json
t/test_nav.t ........................ ok
t/test_need_3_args_open.t ........... ok
t/test_need_io_scalar.t ............. skipping, need IO::String
t/test_need_io_scalar.t ............. ok
t/test_need_use_bytes.t ............. ok
t/test_new_features_3_15.t .......... ok
t/test_new_features_3_16.t .......... ok
t/test_new_features_3_18.t .......... ok
t/test_new_features_3_22.t ..........
need  HTML::TreeBuilder 3.13+ and LWP to test parse_html: skipping 3 tests
need HTML::TreeBuilder 3.13+: skipping 3 tests
cannot test html url parsing without LWP::Simple and HTML::TreeBuilder 3.13+: skipping 1 tests
t/test_new_features_3_22.t .......... ok
t/test_pi_handler.t ................. ok
t/test_pos.t ........................ ok
t/test_safe_encode.t ................ ok
t/test_simplify.t ................... 1/1 skipping: XML::Simple is not installed
t/test_simplify.t ................... ok
t/test_spaces.t ..................... ok
t/test_twig_roots.t ................. ok
t/test_unique_xpath.t ............... ok
t/test_variables.t .................. ok
t/test_with_lwp.t ................... 2/13
### warning is normal here ###
file:test_with_lwp_no_file.xml File `test_with_lwp_no_file.xml' does not exist at t/test_with_lwp.t line 54.
t/test_with_lwp.t ................... ok
t/test_wrapped.t .................... ok
t/test_xml_split.t .................. 43/59
need IO::CaptureOutput to test tool options: skipping 15 tests
t/test_xml_split.t .................. ok
t/test_xml_split_g.t ................ ok
t/test_xpath_cond.t ................. ok
t/tests_3_23.t ......................
: skipping 3 tests
t/tests_3_23.t ...................... ok
t/xmlxpath_01basic.t ................ 1/1 cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_01basic.t ................ ok
t/xmlxpath_02descendant.t ........... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_02descendant.t ........... ok
t/xmlxpath_03star.t ................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_03star.t ................. ok
t/xmlxpath_04pos.t .................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_04pos.t .................. ok
t/xmlxpath_05attrib.t ............... 1/1 cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_05attrib.t ............... ok
t/xmlxpath_06attrib_val.t ........... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_06attrib_val.t ........... ok
t/xmlxpath_07count.t ................ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_07count.t ................ ok
t/xmlxpath_08name.t ................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_08name.t ................. ok
t/xmlxpath_09a_string_length.t ...... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_09a_string_length.t ...... ok
t/xmlxpath_09string_length.t ........ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_09string_length.t ........ ok
t/xmlxpath_10pipe.t ................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_10pipe.t ................. ok
t/xmlxpath_12axisdescendant.t ....... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_12axisdescendant.t ....... ok
t/xmlxpath_13axisparent.t ........... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_13axisparent.t ........... ok
t/xmlxpath_14axisancestor.t ......... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_14axisancestor.t ......... ok
t/xmlxpath_15axisfol_sib.t .......... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_15axisfol_sib.t .......... ok
t/xmlxpath_16axisprec_sib.t ......... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_16axisprec_sib.t ......... ok
t/xmlxpath_17axisfollowing.t ........ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_17axisfollowing.t ........ ok
t/xmlxpath_18axispreceding.t ........ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_18axispreceding.t ........ ok
t/xmlxpath_19axisd_or_s.t ........... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_19axisd_or_s.t ........... ok
t/xmlxpath_20axisa_or_s.t ........... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_20axisa_or_s.t ........... ok
t/xmlxpath_21allnodes.t ............. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_21allnodes.t ............. ok
t/xmlxpath_22name_select.t .......... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_22name_select.t .......... ok
t/xmlxpath_23func.t ................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_23func.t ................. ok
t/xmlxpath_24namespaces.t ........... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_24namespaces.t ........... ok
t/xmlxpath_25scope.t ................ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_25scope.t ................ ok
t/xmlxpath_26predicate.t ............ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_26predicate.t ............ ok
t/xmlxpath_28ancestor2.t ............ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_28ancestor2.t ............ ok
t/xmlxpath_29desc_with_predicate.t .. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_29desc_with_predicate.t .. ok
t/xmlxpath_30lang.t ................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_30lang.t ................. ok
t/xmlxpath_31vars.t ................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_31vars.t ................. ok
t/xmlxpath_additional.t ............. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_additional.t ............. ok
t/xmlxpath_nav.t .................... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_nav.t .................... ok
t/xmlxpath_test1.t .................. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_test1.t .................. ok
t/xmlxpath_test_twig_roots.t ........ cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_test_twig_roots.t ........ ok
t/xmlxpath_test_with_handlers.t ..... cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_test_with_handlers.t ..... ok
t/xmlxpath_xpath_cond.t ............. cannot use XML::Twig::XPath: neither XML::XPathEngine 0.09+ nor XML::XPath are available
t/xmlxpath_xpath_cond.t ............. ok
t/zz_dump_config.t ..................
Configuration:
perl: 5.034000
OS: darwin - i386-darwin
required
  XML::Parser              :             2.46
  expat                    : <no version information found>
Strongly Recommended
  Scalar::Util             :             1.55 (for improved memory management)
  Encode                   :             3.08 (for encoding conversions)
Modules providing additional features
  XML::XPathEngine         :  <not available> (to use XML::Twig::XPath)
  XML::XPath               :  <not available> (to use XML::Twig::XPath if Tree::XPathEngine not available)
  LWP                      :             6.62 (for the parseurl method)
  HTML::TreeBuilder        :  <not available> (to use parse_html and parsefile_html)
  HTML::Entities::Numbered :  <not available> (to allow parsing of HTML containing named entities)
  HTML::Tidy               :  <not available> (to use parse_html and parsefile_html with the use_tidy option)
  HTML::Entities           :             3.78 (for the html_encode filter)
  Tie::IxHash              :  <not available> (for the keep_atts_order option)
  Text::Wrap               :        2013.0523 (to use the "wrapped" option for pretty_print)
Modules used only by the auto tests
  Test                     :             1.31
  Test::Pod                :  <not available>
  XML::Simple              :  <not available>
  XML::Handler::YAWriter   :  <not available>
  XML::SAX::Writer         :  <not available>
  XML::Filter::BufferText  :  <not available>
  IO::Scalar               :            2.113
t/zz_dump_config.t .................. 1/1   IO::CaptureOutput        :  <not available>
Please add this information to bug reports (you can run t/zz_dump_config.t to get it)
if you are upgrading the module from a previous version, make sure you read the
Changes file for bug fixes, new features and the occasional COMPATIBILITY WARNING
t/zz_dump_config.t .................. ok
All tests successful.
Files=109, Tests=2699, 66 wallclock secs ( 0.49 usr  0.30 sys + 19.44 cusr  3.42 csys = 23.65 CPU)
Result: PASS
"perlbrew/perls/perl-5.34.0/bin/perl" speedup Twig_pm.slow > Twig.pm
perl version is 5.034000
"perlbrew/perls/perl-5.34.0/bin/perl" -i_bak -p filter_for_5.005 Twig.pm Twig/XPath.pm
"perlbrew/perls/perl-5.34.0/bin/perl" check_optional_modules
Skip blib/lib/XML/Twig/XPath.pm (unchanged)
Skip blib/lib/XML/Twig.pm (unchanged)
Manifying 5 pod documents
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/XML/Twig.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/XML/Twig/XPath.pm
Installing perlbrew/perls/perl-5.34.0/man/man1/xml_grep.1
Installing perlbrew/perls/perl-5.34.0/man/man1/xml_pp.1
Installing perlbrew/perls/perl-5.34.0/man/man1/xml_split.1
Installing perlbrew/perls/perl-5.34.0/man/man1/xml_merge.1
Installing perlbrew/perls/perl-5.34.0/man/man1/xml_spellcheck.1
Installing perlbrew/perls/perl-5.34.0/man/man3/XML::Twig.3
Installing perlbrew/perls/perl-5.34.0/bin/xml_merge
Installing perlbrew/perls/perl-5.34.0/bin/xml_grep
Installing perlbrew/perls/perl-5.34.0/bin/xml_spellcheck
Installing perlbrew/perls/perl-5.34.0/bin/xml_split
Installing perlbrew/perls/perl-5.34.0/bin/xml_pp
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed XML-Twig-3.52
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/XML-Twig-3.52/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/XML-Twig-3.52/install.json
Searching Graphics::ColorUtils (0) on cpanmetadb ...
--> Working on Graphics::ColorUtils
Fetching http://www.cpan.org/authors/id/J/JA/JANERT/Graphics-ColorUtils-0.17.tar.gz ... OK
Unpacking Graphics-ColorUtils-0.17.tar.gz
x Graphics-ColorUtils-0.17/
x Graphics-ColorUtils-0.17/t/
x Graphics-ColorUtils-0.17/t/01sanity.t
x Graphics-ColorUtils-0.17/t/04gradients.t
x Graphics-ColorUtils-0.17/t/03names.t
x Graphics-ColorUtils-0.17/t/02conversions.t
x Graphics-ColorUtils-0.17/lib/
x Graphics-ColorUtils-0.17/lib/Graphics/
x Graphics-ColorUtils-0.17/lib/Graphics/ColorUtils.pm
x Graphics-ColorUtils-0.17/README
x Graphics-ColorUtils-0.17/Changes
x Graphics-ColorUtils-0.17/Makefile.PL
x Graphics-ColorUtils-0.17/META.yml
x Graphics-ColorUtils-0.17/MANIFEST
Entering Graphics-ColorUtils-0.17
Checking configure dependencies from META.yml
Configuring Graphics-ColorUtils-0.17 ... Running Makefile.PL
Undefined requirement for Carp treated as '0' at perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/ExtUtils/MakeMaker.pm line 474.
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Graphics::ColorUtils
Writing MYMETA.yml and MYMETA.json
OK
Checking dependencies from MYMETA.json ...
Checking if you have Carp 0 ... Yes (1.52)
Checking if you have ExtUtils::MakeMaker 0 ... Yes (7.64)
Building and testing Graphics-ColorUtils-0.17 ... cp lib/Graphics/ColorUtils.pm blib/lib/Graphics/ColorUtils.pm
Manifying 1 pod document
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/01sanity.t ....... ok
t/02conversions.t .. ok
t/03names.t ........ ok
t/04gradients.t .... ok
All tests successful.
Files=4, Tests=3708,  2 wallclock secs ( 0.30 usr  0.03 sys +  0.62 cusr  0.07 csys =  1.02 CPU)
Result: PASS
Manifying 1 pod document
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Graphics/ColorUtils.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Graphics::ColorUtils.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed Graphics-ColorUtils-0.17
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Graphics-ColorUtils-0.17/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Graphics-ColorUtils-0.17/install.json
Searching Crypt::Mode::CBC (0) on cpanmetadb ...
Already tried CryptX-0.076. Skipping.
Building and testing Spreadsheet-ParseXLSX-0.27 ... cp lib/Spreadsheet/ParseXLSX/Decryptor/Standard.pm blib/lib/Spreadsheet/ParseXLSX/Decryptor/Standard.pm
cp lib/Spreadsheet/ParseXLSX.pm blib/lib/Spreadsheet/ParseXLSX.pm
cp lib/Spreadsheet/ParseXLSX/Decryptor/Agile.pm blib/lib/Spreadsheet/ParseXLSX/Decryptor/Agile.pm
cp lib/Spreadsheet/ParseXLSX/Decryptor.pm blib/lib/Spreadsheet/ParseXLSX/Decryptor.pm
Manifying 4 pod documents
PERL_DL_NONLAZY=1 "perlbrew/perls/perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-compile.t ............. ok
t/basic.t .................. ok
t/bug-10.t ................. ok
t/bug-11.t ................. ok
t/bug-12.t ................. ok
t/bug-13.t ................. ok
t/bug-14.t ................. ok
t/bug-15.t ................. ok
t/bug-16.t ................. ok
t/bug-17.t ................. ok
t/bug-2.t .................. ok
t/bug-29.t ................. ok
t/bug-3.t .................. ok
t/bug-32.t ................. ok
t/bug-38.t ................. ok
t/bug-4.t .................. ok
t/bug-41.t ................. ok
t/bug-5.t .................. ok
t/bug-57.t ................. ok
t/bug-6-2.t ................ ok
t/bug-6.t .................. ok
t/bug-61.t ................. ok
t/bug-7.t .................. ok
t/bug-8.t .................. ok
t/cell-to-row-col.t ........ ok
t/column-formats.t ......... ok
t/encryption.t ............. ok
t/hidden-row-and-column.t .. ok
t/hidden-sheet.t ........... ok
t/page-Setup.t ............. ok
t/rich.t ................... ok
t/tab-color.t .............. ok
t/target-abspath.t ......... ok
All tests successful.
Files=33, Tests=1211, 77 wallclock secs ( 0.20 usr  0.10 sys + 64.07 cusr  1.90 csys = 66.27 CPU)
Result: PASS
Manifying 4 pod documents
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Spreadsheet/ParseXLSX.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Spreadsheet/ParseXLSX/Decryptor.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Spreadsheet/ParseXLSX/Decryptor/Agile.pm
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/Spreadsheet/ParseXLSX/Decryptor/Standard.pm
Installing perlbrew/perls/perl-5.34.0/man/man3/Spreadsheet::ParseXLSX::Decryptor::Agile.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Spreadsheet::ParseXLSX::Decryptor.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Spreadsheet::ParseXLSX.3
Installing perlbrew/perls/perl-5.34.0/man/man3/Spreadsheet::ParseXLSX::Decryptor::Standard.3
Appending installation info to perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level/perllocal.pod
OK
Successfully installed Spreadsheet-ParseXLSX-0.27
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Spreadsheet-ParseXLSX-0.27/MYMETA.json
Installing perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/.meta/Spreadsheet-ParseXLSX-0.27/install.json
Expiring 1 work directories.
cannot unlink file for .cpanm/work/1645789912.89736/build.log: Permission denied at /usr/local/bin/cpanm line 549.
cannot restore permissions to 0100644 for .cpanm/work/1645789912.89736/build.log: Permission denied at /usr/local/bin/cpanm line 549.
cannot remove directory for .cpanm/work/1645789912.89736: Directory not empty at /usr/local/bin/cpanm line 549.
27 distributions installed
$ perl -e 'use Spreadsheet::ParseXLSX;'	←☆エラーが出ないため、インストールに成功したと見なす。
$
```

<details><summary>モジュールのインストール失敗。</summary>

```terminal
$ perl -e 'use Spreadsheet::ParseXLSX;'Can't locate Spreadsheet/ParseXLSX.pm in @INC (you may need to install the Spreadsheet::ParseXLSX module) (@INC contains: perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0 perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level perlbrew/perls/perl-5.34.0/lib/5.34.0) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
$ perl -MCPAN -e shell

cpan shell -- CPAN exploration and modules installation (v2.29)
Enter 'h' for help.

cpan[1]> install Spreadsheet::ParseXLSX
Reading '.cpan/Metadata'
  Database was generated on Sat, 15 Jan 2022 03:55:46 GMT
Fetching with HTTP::Tiny:
https://cpan.org/authors/01mailrc.txt.gz
HTTP::Tiny failed with an internal error: IO::Socket::SSL 1.42 must be installed for https support
Net::SSLeay 1.49 must be installed for https support

Fetching with HTTP::Tiny:
https://cpan.org/modules/02packages.details.txt.gz
HTTP::Tiny failed with an internal error: IO::Socket::SSL 1.42 must be installed for https support
Net::SSLeay 1.49 must be installed for https support

Fetching with HTTP::Tiny:
https://cpan.org/modules/03modlist.data.gz
HTTP::Tiny failed with an internal error: IO::Socket::SSL 1.42 must be installed for https support
Net::SSLeay 1.49 must be installed for https support

Writing .cpan/Metadata
Running install for module 'Spreadsheet::ParseXLSX'
Fetching with HTTP::Tiny:
https://cpan.org/authors/id/D/DO/DOY/Spreadsheet-ParseXLSX-0.27.tar.gz
HTTP::Tiny failed with an internal error: IO::Socket::SSL 1.42 must be installed for https support
Net::SSLeay 1.49 must be installed for https support

Giving up on '.cpan/sources/authors/id/D/DO/DOY/Spreadsheet-ParseXLSX-0.27.tar.gz'
Note: Current database in memory was generated on Sat, 15 Jan 2022 03:55:46 GMT

cpan[2]> q
Lockfile removed.
$ perl -e 'use Spreadsheet::ParseXLSX;'
Can't locate Spreadsheet/ParseXLSX.pm in @INC (you may need to install the Spreadsheet::ParseXLSX module) (@INC contains: perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0 perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level perlbrew/perls/perl-5.34.0/lib/5.34.0) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
$
```

</details>

</details>

<details><summary>Windows側へのモジュールのインストール失敗。</summary>

以下、インストール失敗。
```terminal
$ perl -v

This is perl 5, version 22, subversion 1 (v5.22.1) built for x86_64-linux-gnu-thread-multi
(with 58 registered patches, see perl -V for more detail)

Copyright 1987-2015, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at http://www.perl.org/, the Perl Home Page.

$ cpanm Spreadsheet::ParseXLSX
!
! Can't write to /usr/local/share/perl/5.22.1 and /usr/local/bin: Installing modules to perl5
! To turn off this warning, you have to do one of the following:
　　　・
　　　・
　　　・
! Bailing out the installation for Spreadsheet-ParseXLSX-0.27.
7 distributions installed
$ echo $?
1
$
```
なぜに失敗する？  

</details>

<details><summary>Windows側へのモジュールのインストール成功(ActivePerl限定方法？)。</summary>

時代後れながらコマンドプロンプトから実行した。  

以下、インストール。
```terminal
> perl -e 'use Spreadsheet::ParseXLSX;'
Can't find string terminator "'" anywhere before EOF at -e line 1.
> perl -e "use Spreadsheet::ParseXLSX;"	←☆モジュール未導入確認。
Can't locate Spreadsheet/ParseXLSX.pm in @INC (you may need to install the Spreadsheet::ParseXLSX module) (@INC contains: C:/Perl64/site/lib C:/Perl64/lib .) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
> ppm-shell	←☆PerlPackageManager起動。
ppm 4.21 (ActivePerl 2404)
Copyright (C) 2013 ActiveState Software Inc.  All rights reserved.
ppm> install Spreadsheet::ParseXLSX	←☆モジュールインストール。
Downloading Spreadsheet-ParseXLSX-0.27...redirect
Downloading Spreadsheet-ParseXLSX-0.27...done
Downloading CryptX-0.059...redirect
Downloading CryptX-0.059...done
Downloading XML-Twig-3.52...redirect
Downloading XML-Twig-3.52...done
Downloading OLE-Storage_Lite-0.19...redirect
Downloading OLE-Storage_Lite-0.19...done
Downloading Graphics-ColorUtils-0.17...redirect
Downloading Graphics-ColorUtils-0.17...done
Downloading Spreadsheet-ParseExcel-0.65...redirect
Downloading Spreadsheet-ParseExcel-0.65...done
Downloading Tie-IxHash-1.23...redirect
Downloading Tie-IxHash-1.23...done
Downloading XML-XPathEngine-0.14...redirect
Downloading XML-XPathEngine-0.14...done
Downloading HTML-Entities-Numbered-0.04...redirect
Downloading HTML-Entities-Numbered-0.04...done
Downloading IO-stringy-2.111...redirect
Downloading IO-stringy-2.111...done
Downloading Digest-Perl-MD5-1.9...redirect
Downloading Digest-Perl-MD5-1.9...done
Downloading Crypt-RC4-2.02...redirect
Downloading Crypt-RC4-2.02...done
Unpacking Spreadsheet-ParseXLSX-0.27...done
Unpacking CryptX-0.059...done
Unpacking XML-Twig-3.52...done
Unpacking OLE-Storage_Lite-0.19...done
Unpacking Graphics-ColorUtils-0.17...done
Unpacking Spreadsheet-ParseExcel-0.65...done
Unpacking Tie-IxHash-1.23...done
Unpacking XML-XPathEngine-0.14...done
Unpacking HTML-Entities-Numbered-0.04...done
Unpacking IO-stringy-2.111...done
Unpacking Digest-Perl-MD5-1.9...done
Unpacking Crypt-RC4-2.02...done
Generating HTML for Spreadsheet-ParseXLSX-0.27...done
Generating HTML for CryptX-0.059...done
Generating HTML for XML-Twig-3.52...done
Generating HTML for OLE-Storage_Lite-0.19...done
Generating HTML for Graphics-ColorUtils-0.17...done
Generating HTML for Spreadsheet-ParseExcel-0.65...done
Generating HTML for Tie-IxHash-1.23...done
Generating HTML for XML-XPathEngine-0.14...done
Generating HTML for HTML-Entities-Numbered-0.04...done
Generating HTML for IO-stringy-2.111...done
Generating HTML for Digest-Perl-MD5-1.9...done
Generating HTML for Crypt-RC4-2.02...done
Updating files in site area...done
 317 files installed
ppm> quit
> perl -e "use Spreadsheet::ParseXLSX;"	←☆エラーが出ないため、インストールに成功したと見なす。
>
```
※空行削除。  

今回、ActiveState社の[Perl](https://www.activestate.com/products/perl/)による**Perl Package Manage**を使っているため、それ以外のPerlディストリビューションでは同じ方法でインストールできないだろう。  

</details>

[Spreadsheet::ParseExcel](#practicalusemsExcelparseExcel)をXMLに拡張したようだ。  
これぞ、オブジェクト指向プログラミングって感じか？  

* 小さい目次。  
  * [メソッド](#practicalusemsExcelparseXLSXMethod)  


<a name="practicalusemsExcelparseXLSXsampleprogram"></a>
##### サンプルプログラム

以下、既存のエクセルファイル内容の読み込みのみ。
```perl
use v5.24;
use strict;
use Spreadsheet::ParseXLSX;
use Encode qw(encode decode);
use Cwd;
use utf8;

sub main() {
	my $currentDir = Cwd::getcwd();

	my $fileName = 'メモYYYYMMDD.xlsx';
	my $dirFilename = "$currentDir/dotfiles/$fileName";
	unless( -f encode('cp932', $dirFilename) ) {
		say "ファイルが存在しない(" . decode('cp932', $dirFilename ) . ")。";
		return;
	}
	my $excelObj = Spreadsheet::ParseXLSX->new();	# ParseXLSX用のインスタンス生成

	my $workBook = $excelObj->parse(encode('cp932', $dirFilename));	# xlsxファイル読み込み
	say encode('utf8', "ファイル名：") . encode('utf8', decode('cp932', $workBook->get_filename()) );

	for my $sheet ( $workBook->worksheets() ) {	# worksheetオブジェクト取得
		if( $sheet->get_name eq decode('utf-8', "5W1H") ) {
			# 指定シートに限り、そのシートの指定セル値を読み込む。
			&getExcelCellDATA($sheet);	# セル内のデータ表示。
		}
		next;
	}
}

sub getExcelCellDATA() {
	# 指定のセルデータを読み込み、表示する。
	my $sheet = shift;

	say encode('utf8', "シート名：") . encode('utf-8', $sheet->get_name());	# 5W1H	←☆シート名

	my $cell = $sheet->get_cell(1, 2);
	say encode('utf-8', $cell->value());	# 意味イミ	←☆末尾に振り仮名がついている。
}
&main(@ARGV);
```
私には使いこなせない。  
エンコードとデコードの組み合わせとか無理。  


<a name="practicalusemsExcelparseXLSXMethod"></a>
##### メソッド

数年前に、日本語が入力されているセル内容は、振り仮名が末尾に付くようだった。  
それは、今でも変わらない(5年以上も前からある問題なのに解決されていない)。  

* 一覧  
  * new( %opts )  
    * Password  
      どうやらインスタンス生成時にオプションとして使うようだ。  
  * parse( $file, $formatter )  




</details>

<a name="practicaluseGUIPerlTk"></a>
<details><summary>応用知識-Perl/Tk(GUI)</summary>

唐突に何の脈略もなく、本当に突然GUI開発がしたくなったため、手に取った。  
CPANでの[Perl/Qt](https://metacpan.org/release/AWIN/PerlQt-1.05)と言うのも存在する(Tkより新しい)。  

当たり前だが、GUI開発はちょっとした衝動に駆られただけなので、上っ面のみ調べる。  
深掘りすることはない。  

* 目次  
  * [Perl/Tkの概要](#practicaluseTksummary)  
  * [HelloWorld](#practicaluseTkHelloWorld)  
  * [ジオメトリ管理](#practicaluseTkgeometrymanagement)  
    かなり重要な存在。  
    現在packのみ調べた。  
    ゆくゆくは、gridとplaceも調べる。  
  * 基本的なボタン  
  * チェックボタン  
  * ラジオボタン  
  * ラベル  
  * エントリ  
  * スクロールバー  
  * リストボックスウィジェット  
  * テキストウィジェット  
  * キャンバスウィジェット  
  * スケールウィジェット  
  * メニュー  
  * フレームウィジェット  
    目に見えないが、多数のウィジェットを区切るために用いる(配置に使う)。  
  * 特別なウィジェット  
    以下2種類は、他のウィジェットを内包する。  
    * メインウィンドウウィジェット  
      他のどのウィジェットよりも先に作られる。  
    * トップレベルウィジェット  
  * イベントのバインディング  
  * 複合ウィジェット  
  * 全てのウィジェットに共通するメソッド  


<a name="practicalTkuseprestageinstall"></a>
### Perl/TkによるGUI開発するための前段階。
Perlを用いたTk開発のために、Tkをインストールするのは当然だが、それ以前にXサーバとやらを導入済みであることが大前提になる。  
もし、Xサーバを起動せずにTkプログラムを動かす場合、失敗する。  
以下、エラーメッセージ。
```terminal
couldn't connect to display ":0" at MainWindow.pm line 53.
MainWindow->new() at xxxx.pl line 12.
```
そのため、まず初めに、Xサーバの準備をする。  

一昔前は、[Macにも導入済み](https://support.apple.com/ja-jp/HT201341)だったようだが、今は個別に入れる必要がある。  
そのため、MacのXサーバ(X11？)である[XQuartz](https://www.xquartz.org)を入手し、インストールする。  
また、インストール後は、端末のログアウトが必要になるため、事前にありとあらゆるソフトウェアでの編集作業を保存しておいた方が良い。  
現時点のバージョンは**2.8.1**のリリース日**2021-04-25**になっている。  


<a name="practicaluseTkinstall"></a>
### Perl/TkによるGUI開発。
当たり前だが、Perlには、GUI開発するための道具がない。  
そのため、外部から入手する必要がある。  
そして、[Tcl/Tk](https://www.tcl.tk)から派生した[Perl/Tk](https://metacpan.org/dist/Tk/view/Tk.pod)を使うことにする。  
※Tkのリンク先が合っているのか不明(数が多いが、とりあえず1つ選んだ)。  

以下、Tkモジュール導入済みか確認する。
```terminal
$ perl -e 'use Tk'
Can't locate Tk.pm in @INC (you may need to install the Tk module) (@INC contains: darwin-2level 5.34.0 ) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
$
```
エラーが発生したため、インストールされていないと言うこと・・・。  
数年前に、試しに入れたはずなのだが・・・他の端末だったかもな。  
インストールされていない状況が記録に残せるので由としよう。  

<details><summary>CPAN経由のインストール。</summary>

せっかくcpanに入れるのに、なぜかインストールが行われない。  

インストール方法はいくつかあるようだが、せっかくなので[CPAN](#practicalusecpan)を利用したい。  
以下、簡易[インストール記録](./環境構築(インストール).md)。
```terminal
$ sudo perl -MCPAN -e shell	←☆sudo権限が必要なのか不明。
cpan[1]> install Tk
Appending installation info to darwin-2level/perllocal.pod
  SREZIC/Tk-804.036.tar.gz
  /usr/bin/make install  -- OK
cpan[2]> q
$
```
指定した**Tk**は間違えた？  
大量にインストールされてしまった。  
関係ないのまで入ってしまったのだろうか？  

以下、別のインストール方法。
```terminal
$ cpan	←☆このログイン方法が異なるだけで、あとは同じ。
Loading internal logger. Log::Log4perl recommended for better logging
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.28)
Enter 'h' for help.

cpan[1]> install Tk	←☆Tkのインストール。
Reading '/Users/asakunotomohiro/.cpan/Metadata'
  Database was generated on Sat, 15 Jan 2022 03:55:46 GMT
Tk is up to date (804.036).

cpan[2]> q
Terminal does not support GetHistory.
Lockfile removed.
$
```

</details>

<details><summary>手動のインストール。</summary>

以下、手動インストール。
```terminal
$ perl Makefile.PL	←☆Makefileの作成。
perlbrew/perls/perl-5.34.0/bin/perl is installed in perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level okay
PPM for perl5.034000
Test Compiling config/perlrx.c
　　　・
　　　・
　　　・
$ make	←☆コンパイル。
cp Tk/Bitmap.pm blib/lib/Tk/Bitmap.pm
cp Tk/MakeDepend.pm blib/lib/Tk/MakeDepend.pm
cp Tk/Panedwindow.pm blib/lib/Tk/Panedwindow.pm
cp Tk/ColorEditor.pm blib/lib/Tk/ColorEditor.pm
cp Tk/ColorDialog.pm blib/lib/Tk/ColorDialog.pm
cp ppport.h blib/arch/Tk/ppport.h
　　　・
　　　・
　　　・
$ make test	←☆テスト実行。
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Tk.bs blib/arch/auto/Tk/Tk.bs 644
cd pTk && make DEFINE="" LIBPERL_A="libperl.a" LINKTYPE="dynamic" OPTIMIZE="-O3" PREFIX="perlbrew/perls/perl-5.34.0" PASTHRU_DEFINE=' ' PASTHRU_INC='-I/usr/X11R6/include -I/usr/local/include/freetype2 '
Manifying 103 pod documents
Manifying 1 pod document
　　　・
　　　・
　　　・
$ make install	←☆インストール実施。
cd pTk && make DEFINE="" LIBPERL_A="libperl.a" LINKTYPE="dynamic" OPTIMIZE="-O3" PREFIX="perlbrew/perls/perl-5.34.0" PASTHRU_DEFINE=' ' PASTHRU_INC='-I/usr/X11R6/include -I/usr/local/include/freetype2 '
Manifying 103 pod documents
Manifying 1 pod document
Manifying 2 pod documents
"perlbrew/perls/perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- X.bs ../../blib/arch/auto/Tk/X/X.bs 644
　　　・
　　　・
　　　・
$
```

</details>

以下、Tkモジュール導入済みか確認する。
```terminal
$ perl -e 'use Tk'
$ echo $?
0
$
```
エラーは発生せず(インストールされており、Pathも通っていると言うことだろう)。  


<a name="practicaluseTksummary"></a>
### Perl/Tkの概要

<a name="practicaluseTksummaryWidgetgeneration"></a>
* ウィジェット生成  
  親子関係として、1つの親に複数の子ウィジェットが付く。  
  しかし、複数の親に1つの子ウィジェットは付かない。  
  * オプション  
    オプションはハイフン記号から始まり、その次から文字列が続く。  
    文字列はただの文字列であり、特別な意味は持たない。  
    そして、オプション文字列であることが判明しているため、ダブルクォーテーションで括る必要も無い(例外あり)。  
    `$mw->Button( -text => "Done", -command => sub { exit })->pack;`  
    **-** がオプション開始の合図であり、その次の**text**がオプションそのものになる。  

<a name="practicaluseTksummaryWidgetdisplay"></a>
* ウィジェット表示  
  2つの手順が必要。  
  1. ウィジェット生成。  
     例）`my $button = $mw->Button();`  
  1. ウィジェット表示。  
     例）`$button->pack;`  
     ※**pack**は、ジオメトリマネージャのひとつであり、他にもある。  

  上記をひとつにまとめるのが一般的。  
  例）`$mw->Button()->pack;`  

<a name="practicaluseTksummaryInfiniteeventexecution"></a>
* イベントループ`MainLoop;`  
  キーボードだけでなく、マウス操作も検知する。  
  そのため、ユーザがウィンドウを終了させない限り、起動していることになる。  
  また、この記述以前の処理は、ユーザインタフェイス(UI)の初期化処理である。  
  そして、この記述以降の処理は、[`$mw->destroy`](#practicaluseTksummaryWidgetexitdestroy)により、GUIが閉じられた後に実行される。  
  当然、この**MainLoop**を付け忘れた場合は、GUI画面が表示されずにプログラムが終了する(素通りする)。  

<a name="practicaluseTksummaryWidgetexit"></a>
* ウィジェット終了。  
  2種類の終了方法がある。  
  <a name="practicaluseTksummaryWidgetexitexit"></a>
  * `sub { exit }`  
    Tk終了に必要な処理が走り、終了する。  
    ユーザ(開発者)はどうすることも出来ない。  
    ※`use Tk;`宣言が必須。  
  <a name="practicaluseTksummaryWidgetexitdestroy"></a>
  * `$mw->destroy`  
    上記**MainLoop**以降の終了説明通り、GUI終了後の処理をユーザが定義する。  
    ユーザ側で制御可能ということ。  

<a name="practicaluseTksummaryNamingconvention"></a>
* 命名規則  
  各個人が事前に決めること(プログラム開発前に)。  
  そして、一度決めた場合、覆さない方が良い。  
  例）`my $mw = MainWindow->new;`  
  のように、**$mw**は、メインウィンドウを表す。  
  違うプログラムを作るにしても、開発者側で一貫した方が良い。  
  検索のしやすさなどを考えれば分かることだろう。  

<a name="practicaluseTksummary"></a>
* デバッグ  
  GUIによる実行時に**print**などによる出力をする場合、ターミナル側に出力される。  
  しかし、改行を含めない場合の出力は、GUI画面を終了するまでバッファにためられる。  
  そのため、実行都度出したい場合は、`\n`を**print**末尾に付けておくこと。  
  ※個人的に、どこの話をしているのか分からないが・・・。  


<a name="practicaluseTkgeometrymanagement"></a>
### ジオメトリ管理
画面にウィジェットを表示する場合、そのウィジェットをジオメトリマネージャに渡す必要がある。  
そのジオメトリマネージャがウィンドウ上でのウィジェットの位置・大きさ・を制御する。  

* ジオメトリマネージャ  
  * [`Tk::pack`](#practicaluseTkgeometrymanagementpack)  
    一般用途に使うのに向いている。  
  * [`Tk::grid`](#practicaluseTkgeometrymanagementgrid)  
    表形式の配置が必要な場合に向いている。  
  * [`Tk::place`](#practicaluseTkgeometrymanagementplace)  
    親ウィジェットから相対位置及び大きさを決める場合に向いている。  
  * `Tk::Adjuster`  
  * `Tk::form`  
  * `Tk::Table`  
  * `Tk::Tiler`  
  * `Tk::Wm`  

先頭3種類は、ウィジェットに対するメソッドとして呼び出される(他のジオメトリマネージャは全く分からない)。  
そして、1ウィンドウに1ジオメトリマネージャとしてウィンドウを構築するのが望ましい。  
しかし、入れ子にすることは問題ないようだ。  
例えば、packで構築したウィジェットにフレームを配置し、そのフレーム内にplaceを使うなど。  

ジオメトリマネージャのオプション名とウィジェットのオプション名が同じ場合がある。  
機能も似ているのだが、全く同じではなく、微妙に違う部分があるため、気をつけること。  


<a name="practicaluseTkgeometrymanagementpack"></a>
#### ジオメトリ管理-pack
ジグソーパズルのように、決められた枠に決められた構成部品を当てはめていく。  
このように、きれいに納める必要があるのがpackジオメトリマネージャである。  

* [packオプション](#practicaluseTkgeometrymanagementpackoption)  
  * [ウィジェットの位置決め。](#practicaluseTkgeometrymanagementpackoptionside)  
    ウィンドウまたはフレーム枠からの相対指定が可能になる。  
  * [ウィジェットの大きさ決め。](#practicaluseTkgeometrymanagementpackoptionfill)  
    他ウィジェットとの相対指定や絶対指定が可能になる。  
  * [ウィジェット間の余白決め。](#practicaluseTkgeometrymanagementpackoptionexpand)  
  * ウィンドウまたはフレームの持つウィジェットリストにおける位置決め。  

* 注意事項  
  * ウィジェットの重ね置きはできない。  
  * ウィジェットのパック順は意味がある。  
    フレームウィジェットやトップレベルウィジェットは、各々のウィジェット一覧を保持しており、優先順位を付けている(それがパック順である)。  
    配置を気にしない場合は、引数なしの`pack()`を使う。  
    配置を変更する場合は、オプションを用いて任意の場所に配置すること。  

以下、サンプルプログラム。
```perl
use v5.24;
use Tk;

sub gui() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	$mw->Label(
				-text => "Label",
			)->pack;	←☆ラベル。
	$mw->Checkbutton(
				-text => "check1",
			)->pack;	←☆チェックボタン1つ目。
	$mw->Checkbutton(
				-text => "check2",
			)->pack;	←☆チェックボタン2つ目。
	$mw->Button(
				-text => "exit",
				-command => sub { exit },
			)->pack;	←☆ボタン。
	MainLoop;
}
&gui();
```
表示結果はGUIなので、貼り付けることが出来ない。  

そのため、以下、目視した姿を書き写す。
```text
Label	←☆ラベル。
check1	←☆チェックボタン1つ目。
check2	←☆チェックボタン2つ目。
exit	←☆ボタン。
```
packの引数に何も指定せずに動かした結果。  

以下、packの引数に配置場所を指定したプログラム。
```perl
use v5.24;
use Tk;

sub guipack() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Label(
				-text => "Label"
			)->pack(
					-side => 'bottom',
					-expand => 1,
					-fill => 'x'
				);		# ラベル。
	$mw->Checkbutton(
				-text => "check 1",
			)->pack(
					-side => 'left',
					-expand => 1,
				);		# チェックボタン1つ目。
	$mw->Checkbutton(
				-text => "check 2",
			)->pack(
					-side => 'left',
					-expand => 1,
				);		# チェックボタン2つ目。
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-side => 'top',
					-expand => 1,
					-fill => 'x'
				);
	MainLoop;
}
&guipack();
```

以下、その表示姿
```text
check1 check2 exit
     Label
```
意図していない結果になった。  
exitボタンが一番上に来ると思ったのに・・・そもそも引数への値の意味を理解していないのが原因だが・・・。  


<a name="practicaluseTkgeometrymanagementpackoption"></a>
##### ジオメトリマネージャPackのオプション

* オプションの種類。  
  * [`-side`](#practicaluseTkgeometrymanagementpackoptionside)  
    ウィジェットの位置決め。  
  * [`-fill`](#practicaluseTkgeometrymanagementpackoptionfill)  
    指定方向にウィジェットを広げる。  
  * [`-expand`](#practicaluseTkgeometrymanagementpackoptionexpand)  
    ウィンドウ内の余白を埋める(ウィジェットを広げる)。  
  * [`-anchor`](#practicaluseTkgeometrymanagementpackoptionanchor)  
    ウィジェットのアンカー位置決め。  
  * [`-after`](#practicaluseTkgeometrymanagementpackoptionafter)  
    ウィジェット生成時の順序に割り込む(指定ウィジェットの後ろに配置)。  
  * [`-before`](#practicaluseTkgeometrymanagementpackoptionbefore)  
    ウィジェット生成時の順序に割り込む(指定ウィジェットの前に配置)。  
  * [`-ipadx`・`-ipady`](#practicaluseTkgeometrymanagementpackoptionin)  
    ウィジェットの大きさを変更する(ウィジェット自体)。  
  * [`-padx`・`-pady`](#practicaluseTkgeometrymanagementpackoptionin)  
    ウィジェットの大きさを変更する(ウィジェットの周り)。  
  * [`-in`](#practicaluseTkgeometrymanagementpackprint)  
    指定ウィジェットに乗せることができる。  
  * [packジオメトリマネージャのメソッド](#practicaluseTkgeometrymanagementpackmethod)  
    ウィンドウからウィジェットを非表示にする。  


<a name="practicaluseTkgeometrymanagementpackoptionside"></a>
###### Packオプション-ウィジェットの位置決め。
ウィンドウまたはフレーム指定した辺に向かってウィジェットを配置する。  
```perl
-side =>
        'left'|
        'right'|
        'top'|	←☆デフォルト値。
        'bottom'
```
各ウィンドウには、上下左右の4つの辺があり、この辺に対してウィジェットが配置される。  
指定しない場合は、デフォルト値に従い、上辺に向かって突き上げていく。  

以下、'top'を指定したプログラム。
```perl
use v5.24;
use Tk;

sub guipackSide() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Label(
				-text => "Label"
			)->pack(
					-side => 'top',
					-expand => 1,
					-fill => 'x'
				);		# ラベル。
	$mw->Checkbutton(
				-text => "check1",
			)->pack(
					-side => 'top',
					-expand => 1,
				);		# チェックボタン1つ目。
	$mw->Checkbutton(
				-text => "check2",
			)->pack(
					-side => 'top',
					-expand => 1,
				);		# チェックボタン2つ目。
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-side => 'top',
					-expand => 1,
					-fill => 'x'
				);
	MainLoop;
}
&guipackSide();
```

以下、その表示姿。
```text
Label
check1
check2
exit
```
パック順に、上に突き上げていく。  
風船を順番に飛ばしていく姿を想像して欲しい(最初の風船が天井に当たり、2番目がその下につき、3番目が2番目の下につき・・・)。  

今後、プログラムを省略するが、'left'を指定する。  
以下、その表示姿。
```text
Label check1 check2 exit
```

以下、sideオプションに'right'を指定した表示姿。
```text
exit check2 check z Label
```

以下、sideオプションに'bottom'を指定した表示姿。
```text
exit
check2
check1
Label
```

以下、sideオプションを指定しない(デフォルト値)表示姿。
```text
Label
check1
check2
exit
```


<a name="practicaluseTkgeometrymanagementpackoptionfill"></a>
###### Packオプション-ウィジェットの大きさ決め。
割り当て領域内の指定した方向に向かってウィジェットを広げる(大きさを決める)。  
```perl
-fill =>
        'none'|	←☆デフォルト値。
        'x'|	←☆x方向に広げる。
        'y'|	←☆y方向に広げる。
        'both'	←☆x方向とy方向に広げる。
```
通常のウィジェットは、デフォルトの大きさが割り当てられる。  
また、デフォルトの大きさは、割り当て領域よりも小さいことが多い。  
今回のオプション利用により、辺に沿わせることができる(要は、広げること)。  
※実際に画面見栄を確認しなければ、どのような状態か判断できないだろう。  
また、ちょっとした小さいプログラムでの確認でも判断できないと思う。  

以下、fillオプションを指定したプログラム。
```perl
use v5.24;
use Tk;

sub guipackFillnone() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "first",
			)->pack(
					-side => 'bottom',
					-fill => 'none',
				);		# ラベル。
	$mw->Button(
				-text => "second",
			)->pack(
					-side => 'left',
					-fill => 'none',
				);		# チェックボタン1つ目。
	$mw->Button(
				-text => "third",
			)->pack(
					-side => 'top',
					-fill => 'none',
				);		# チェックボタン2つ目。
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-side => 'right',
					-fill => 'none',
				);
	MainLoop;
}
&guipackFillnone();
```
基本的に、これらの実行結果は、実際に目で見た方が良い。  
テキストで表現できない。  

以下、その表示姿。
```text
        third
second   exit
     first
```

以下、fillオプションに'x'を指定した表示姿。
```text
        third
second   exit
     first
```
none値と変わらないように見える。  

以下、fillオプションに'y'を指定した表示姿。
```text
        third
second   exit
     first
```
xと異なる表示になる。  
実際に確かめた方が良い。  

以下、fillオプションに'both'を指定した表示姿。
```text
        third
second   exit
     first
```
xと異なる表示になる。  
実際に確かめた方が良い。  
しかし、y値と変わりないように思う。  

基本的に、fillオプションを用いる場所は、スクロールバーを付けるときに用いるようだ。  


<a name="practicaluseTkgeometrymanagementpackoptionexpand"></a>
###### Packオプション-ウィジェット間の余白決め。
ウィンドウまたはフレームの空き領域に対して割り当て領域を広げる(要は、余白埋め作業)。  
```perl
-expand =>
        1|	←☆ウィジェット広げる。
        0	←☆デフォルト値(広げない)。
```
左右のどちらかに押しつける指示([`fill-x`](#practicaluseTkgeometrymanagementpackoptionfill)？)がある場合、水平方向に広がる(余白が許す限り)。  
上下のどちらかに押しつける指示([`fill-y`](#practicaluseTkgeometrymanagementpackoptionfill)？)がある場合、垂直方向に広がる(余白が許す限り)。  

<details><summary>指定無意味</summary>

以下、0指定は、最小の大きさのウィジェットが配置されるだけ。
```perl
use v5.24;
use Tk;

sub expandzero() {
	my $mw = MainWindow->new;

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack(
					-fill => 'none',
					-expand => 0,	←☆0指定あり。
				);
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-fill => 'y',
					-expand => 0,	←☆0指定あり。
				);
	MainLoop;
}
&expandzero();
```
恩恵が全くない。  

以下、expandオプションに'0'を指定した表示姿(fillオプションも併用)。
```text
none
exit
```


以下、オプション値に1を指定したプログラム。
```perl
use v5.24;
use Tk;

sub expandone() {
	my $mw = MainWindow->new;

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack(
					-fill => 'none',
					-expand => 1,	←☆1指定あり。
				);
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-fill => 'y',
					-expand => 1,	←☆1指定あり。
				);
	MainLoop;
}
&expandone();
```
0との違いは、ウィジェットの配置場所が変わったぐらいしか違いが分からない。  
ウィジェットが広がっているから中心に来るのだろうが、ウィジェットそのものの広がりはない。  

以下、expandオプションに'1'を指定した表示姿(fillオプションも併用)。
```text
none
exit	←☆0と比べれば上下に広がった。
```
noneの場合は、何も変化がない(1を指定しているのに、、、)。  

</details>

以下、オプション値に1を指定したプログラム(かつ、fillに**both**を指定)。
```perl
use v5.24;
use Tk;

sub expandone() {
	my $mw = MainWindow->new;

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack(
					-fill => 'none',	←☆none指定あり。
					-expand => 1,	←☆1指定あり。
				);
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-fill => 'both',	←☆both指定あり。
					-expand => 1,	←☆1指定あり(広がる条件が揃った)。
				);
	MainLoop;
}
&expandone();
```

以下、expandオプションに'1'を指定した表示姿(fillオプション**both**)。
```text
none
exit	←☆上下左右に広がった。
```
この変化は目で見た方が良い。  
むしろ、見なくても想像できるほどギチギチに広がる。  
ただし、noneボタンは、一切変化がない(上部の中央に位置する)。  

なぜ、**1**指定するだけで、ウィジェットが中央に来るのか。  
その答えは、他のオプションに[**anchor**](#practicaluseTkgeometrymanagementpackoptionanchor)と言うのがあり、そのデフォルト値が中央配置になっているためである。  

[sideオプション](#practicaluseTkgeometrymanagementpackoptionside)は、指定に関係なく、ウィジェットの変化なし。  

結局のところ、求めるUIを先に考え、資料作成後、その資料を見ながらプログラミングをしなければ、想像力が追いつかずに挫折することだろう。  


<a name="practicaluseTkgeometrymanagementpackoptionanchor"></a>
###### Packオプション-ウィンドウまたはフレームの持つウィジェットリストにおける位置決め。
割り当て領域内でのウィジェットのアンカー位置を決める。  
要は、碇(or錨)をどの辺に降ろすかを決める作業。  
```perl
-anchor =>
        'n'|
        's'|
        'w'|
        'e'|
        'center'|	←☆デフォルト値。
        'nw'|
        'ne'|
        'sw'|
        'se'|
```

以下、辺の大まかな位置。
```text
nw      n       ne

w     center    e

sw      s       se
```
※錨を下ろすだけでは不十分ではある(このオプションだけでは意味が無い)。  

<details><summary>最小限オプション設定の動作確認。</summary>

以下、他オプションをデフォルトで動かす。
```perl
use v5.24;
use Tk;

sub guipackAnchor() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-anchor => 'e',
				);
	MainLoop;
}
&guipackAnchor();
```

本来**e**を指定しているため、右真ん中に位置するはずだが、実際は**ne**に固定されて表示された。
```text
--    --    ne	←☆ここに表示される。

--    --    e	←☆ここを指定。

--    --    --
```
ウィンドウを広げた場合も関係なく、**ne**に固定されてしまう。  
Tkが流行らないのはこういうところでは？  

上記のオプションを全て削除した場合は、以下の結果になる。
```text
--    n     --	←☆ここに表示される。

--    --    --

--    --    --
```

</details>

<details><summary>意図していない結果が出てくるプログラム。</summary>

以下、[**side**](#practicaluseTkgeometrymanagementpackoptionside)オプション付きのプログラム。
```perl
use v5.24;
use Tk;

sub guipackAnchor() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-side => 'bottom',
					-anchor => 'e',
				);
	MainLoop;
}
&guipackAnchor();
```

以下、その表示場所。
```text
--    --    --

--    --    --

--    --    se	←☆e指定だが、ここに表示される。
```
アンカー指定が無駄になる結果が出てきた。  

</details>

基本的に、anchorは、複数のウィジェットを1列に並べる場合に用いられる。  
```perl
use v5.24;
use Tk;

sub guipackAnchorTop() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack(
					-side => 'top',
					-anchor => 'se',
				);
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-side => 'top',
					-anchor => 'se',
				);
	MainLoop;
}
&guipackAnchorTop();
```

以下、表示場所。
```text
--    --    Top	←☆右上にへばりついている。
            exit	←☆よく分かっていないが、Topボタンの真下にひっついている感じだった。

--    --    --

--    --    --	←☆右下に配置される指定をした。
```
張り付き方が可笑しい。  
**se**は、右下なのに、右上に張り付いてしまう。  
FPSゲーム内には、ユーザから見えない壁があるのと同じで、見えない領域があるようだ。  


<a name="practicaluseTkgeometrymanagementpackoptionafter"></a>
###### Packオプション-パック順序を後に配置。
パック順序における`$widget`の位置を`$otherwidget`の後ろにする。  
```perl
-after =>
        ウィジェット名
```

以下、具体例
```perl
$widget->pack(
            -after =>
                    $otherwidget,
            );
```

以下、表示例。
```text
$otherwidget	←☆既存ウィジェット(この前に追加指定)。
$widget	←☆今回の追加ウィジェット。
```

<details><summary>オプション設定なし用GUIプログラム</summary>

以下、何もオプションを付けない場合、普通の順番で表示される。
```perl
use v5.24;
use Tk;

sub guiPure() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack();
	MainLoop;
}
&guiPure();
```

以下、表示姿。
```text
top
none
exit
```
埋め込んだ順に詰め込まれる。  

</details>

以下、最初に詰め込んだウィジェット直後に配置するプログラム。
```perl
use v5.24;
use Tk;

sub guiAfter() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	my $top = $mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack(
				);
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack(
				);
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-after => $top,
				);
	MainLoop;
}
&guiAfter();
```
最後に追加した**exit**ボタンを**top**ボタン直後に配置している。  

以下、表示姿。
```text
top
exit
none
```
見事順番を変えることが出来た。  


<a name="practicaluseTkgeometrymanagementpackoptionbefore"></a>
###### Packオプション-パック順序を前に配置。
パック順序における`$widget`の位置を`$otherwidget`の前にする。  
```perl
-before =>
        ウィジェット名
```

以下、具体例
```perl
$widget->pack(
            -before =>
                    $otherwidget
            );
```

以下、表示例。
```text
$widget	←☆今回の追加ウィジェット。
$otherwidget	←☆既存ウィジェット(この前に追加指定)。
```

<details><summary>オプション設定なし用GUIプログラム</summary>

以下、何もオプションを付けない場合、普通の順番で表示される。
```perl
use v5.24;
use Tk;

sub guiPure() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack();
	MainLoop;
}
&guiPure();
```

以下、表示姿。
```text
top
none
exit
```
埋め込んだ順に詰め込まれる。  

</details>

以下、最初に詰め込んだウィジェット直前に配置するプログラム。
```perl
use v5.24;
use Tk;

sub guiBefore() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	my $top = $mw->Button(	←☆これの前に追加予定。
				-text => "top",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-before => $top,	←☆先頭に追加予定。
				);
	MainLoop;
}
&guiBefore();
```
最後に追加した**exit**ボタンを**top**ボタン直前に配置している。  

以下、表示姿。
```text
exit
top
none
```
見事順番を変えることが出来た。  


<a name="practicaluseTkgeometrymanagementpackoptionin"></a>
###### Packオプション-ウィジェットの大きさを変更する。
ウィジェット自体の大きさを変えることができる。  
x方向・y方向に対して指定できる。  

* 方向指定  
  **i**付きが、ウィジェットそのもの(内部(**i**nside)にあるPadだからという意味)。  
  付いていないのが、ウィジェットの周りに枠を付ける。  
  * x方向  
    [`-ipadx => 大きさ指定値`](#practicaluseTkgeometrymanagementpackoptionipadx)  
    [`-padx  => 大きさ指定値`](#practicaluseTkgeometrymanagementpackoptionpadx)  
  * y方向  
    [`-ipady => 大きさ指定値`](#practicaluseTkgeometrymanagementpackoptionipady)  
    [`-pady  => 大きさ指定値`](#practicaluseTkgeometrymanagementpackoptionpady)  

※基本は、`$widget`を`$otherwindow`の中にパックする。  
そして、通常では、`$widget`の親ウィンドウの中にパックする。  

* 単位指定  
  画面上の距離(スクリーンユニット)用の値は、指定することができる。  
  ※指定が無い場合、ピクセルを単位として計算される。  
  例）`$button->pack(-ipadx => '1m'); # 1ミリ`  
  * 無指定  
    ピクセル(デフォルト)  
    例）`20・30・"20"・"30"`  
    基本は、ピクセルを使うのが望ましい(他のでは、ディスプレイによって見た目の大きさが変わる)。  
  * `c`  
    センチ  
    例）`'3c'`・`'4c'`・`"3c"`  
  * `i`  
    インチ  
    例）`'2i'`・`"3i"`  
  * `m`  
    ミリ  
    例）`'4m'`・`"4m"`  
  * `p`  
    プリンタポイント(72分の1インチ)  
    例）`'40p'`・`"72p"`  
    ※pを付けた場合、ピクセルにならないため、気をつけること(説明通り)。  


<a name="practicaluseTkgeometrymanagementpackoptionipadx"></a>
* Packオプション-ウィジェットの幅を増やす。
  ウィジェットの幅を指定分2倍にする(左右同時に増えるため、指定の2倍になる)。  
  様式：`-ipadx => 指定値`  

<details><summary>ipadx用x方向プログラム</summary>

以下、x方向に対するプログラム。
```perl
use v5.24;
use Tk;

sub guiipadx() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "sec",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-ipadx => 6,	←☆これ。
				);
	MainLoop;
}
&guiipadx();
```
大きさの変化に気づきにくい。  
6から10にした場合は、それなりに変化はあるが、4から6にした場合の変化はほぼ分からない。  

</details>


<a name="practicaluseTkgeometrymanagementpackoptionipady"></a>
* Packオプション-ウィジェットの高さを増やす。
  ウィジェットの高さを指定分2倍にする(上下同時に増えるため、指定の2倍になる)。  
  様式：`-ipady => 指定値`  

<details><summary>ipady用y方向プログラム</summary>

以下、y方向に対するプログラム。
```perl
use v5.24;
use Tk;

sub guiipady() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "sec",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-ipady => 6,	←☆これ。
				);
	MainLoop;
}
&guiipady();
```
大きさの変化に気づきにくいため、値は大きめに取った方が良い？  

</details>


<a name="practicaluseTkgeometrymanagementpackoptionpadx"></a>
* Packオプション-ウィジェットの左右に余白を設ける。
  ウィジェットの大きさを変えず、左右にパッド(枠・余白)を作り、その枠の大きさを変えることもできる。  
  様式：`-padx => 指定値`  

<details><summary>padx用x方向プログラム</summary>

以下、x方向に対するプログラム。
```perl
use v5.24;
use Tk;

sub guiipadx() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack(
					-side => 'left',
				);
	$mw->Button(
				-text => "sec",
				-command => sub { exit }
			)->pack(
					-side => 'left',
					-padx => 10,	←☆見えない枠が作られるのが確認できる。
				);
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
					-side => 'left',
				);
	$mw->Button(
				-text => "end",
				-command => sub { exit }
			)->pack(
					-side => 'left',
				);
	MainLoop;
}
&guiipadx();
```
水平方向の並びにした場合、変化に気づく。  

</details>


<a name="practicaluseTkgeometrymanagementpackoptionpady"></a>
* Packオプション-ウィジェットの上下に余白を設ける。
  ウィジェットの大きさを変えず、上下にパッド(枠・余白)を作り、その枠の大きさを変えることもできる。  
  様式：`-pady => 指定値`  

<details><summary>pady用y方向プログラム</summary>

以下、y方向に対するプログラム。
```perl
use v5.24;
use Tk;

sub guiipady() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack(
				);
	$mw->Button(
				-text => "sec",
				-command => sub { exit }
			)->pack(
					-pady => 6,	←☆見えない枠が作られるのが確認できる。
				);
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack(
				);
	$mw->Button(
				-text => "end",
				-command => sub { exit }
			)->pack(
				);
	MainLoop;
}
&guiipady();
```
垂直方向への配置で変化に気づく。  

</details>


<a name="practicaluseTkgeometrymanagementpackprint"></a>
###### Packオプション-ウィジェットを指定ウィンドウに表示。
親以外のウィジェット上への表示をするには、`-in`オプションを用いる。  
※通常は、ウィジェットをパックした場合、そのウィジェットを生成した領域内に配置される。  
決して、親ウィンドウ以外に表示するのでは無いため、気をつけること。  
```perl
-in =>
        ウィジェット名
```

以下、具体例
```perl
$widget->pack(
            -in =>
                    $otherwidget,
            );
```

<details><summary>オプション設定なし用GUIプログラム</summary>

以下、何もオプションを付けない場合、デフォルト表示になる。
```perl
use v5.24;
use Tk;

sub guiPure() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack();
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack();
	MainLoop;
}
&guiPure();
```

以下、表示姿。
```text
top
none
exit
```
何も手を加えていない表示。  

</details>

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiInwidget() {
	my $mainwin = MainWindow->new;	←☆このウィンドウに"bottom"ボタンが付くと思っていた。
	$mainwin->title("mainウィンドウ");	←☆このウィンドウ単体で表示される。

	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");	←☆このウィンドウに、以下で生成されるウィジェットが付く。

	# 以下、ウィジェット生成。
	my $top = $mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack();
	my $none = $mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack();
	my $exit = $mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack();
	my $bottom = $mw->Button(
				-text => "bottom",
				-command => sub { exit }
			)->pack(
					-in =>
						#$mainwin,	←☆変化なし(このウィンドウに表示すると思っていた)。
						$top,
				);
	MainLoop;
}
&guiInwidget();
```

以下、表示姿。
```text
bottom	←☆この下にTopボタンがある(カーソルを合わせた場合、表示しようと頑張る)。
none
exit
```
違うウィンドウに表示すると思っていたが、違うウィジェットに乗るだけだった。  
それが大事なのだろうが・・・。  


<a name="practicaluseTkgeometrymanagementpackmethod"></a>
###### Packオプション-packジオメトリマネージャのメソッド
ウィジェットに関する情報が取得・変更できる。  

* 目次  
  * [ウィジェットの非表示](#practicaluseTkgeometrymanagementpackmethodhide)  
  * [ウィジェットの情報取得](#practicaluseTkgeometrymanagementpackmethodintelligence)  
  * [ウィジェットの自動リサイズ停止設定](#practicaluseTkgeometrymanagementpackmethodresize)  
  * [ウィジェットの一覧取得](#practicaluseTkgeometrymanagementpackmethodcatalog)  


<a name="practicaluseTkgeometrymanagementpackmethodhide"></a>
ウィジェットのアンパックというのが正式らしいが、要は非表示にするメソッド。  
様式：
`$widget->packForget();`  

<details><summary>展開：プログラム構築例。</summary>

以下プログラム。
```perl
use v5.24;
use Tk;

sub method() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	my $top = $mw->Button(
				-text => "top",
				-command => sub { exit }
			)->pack();
	my $none = $mw->Button(
				-text => "none",
				-command => sub { exit }
			)->pack();	# このボタンが非表示になる。
	my $exit = $mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->pack();
	my $bottom = $mw->Button(
				-text => "bottom",
				-command => sub { exit }
			)->pack();

	$none->packForget();	# アンパック(非表示)メソッド。
	MainLoop;
}
&method();
```

以下、表示姿。
```text
top
exit	←☆topボタンの下かつexitボタンの上にnoneボタンがあった。
bottom
```

</details>

今回非表示にしたことで、次回表示させた場合、後ろに追加されることになる。  
要は、bottomボタンの下にnoneボタンがくる。  

<a name="practicaluseTkgeometrymanagementpackmethodintelligence"></a>
ウィジェットに関する設定情報リストを取得するメソッド。  
様式：
`$widget->packInfo();`  

<details><summary>展開：プログラム構築例。</summary>

以下プログラム。
```perl
use v5.24;
use Tk;

sub method() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	my $top = $mw->Button(
				-text => "top",
				-command => \&buttoninfo,
			)->pack();
	my $exit = $mw->Button(
				-text => "exit",
				-command => sub { $mw->destroy; &buttoninfo; },	←☆この関数の中に外で宣言した変数を持ち込めないようだ。
			)->pack();
	my %topButtonList = $top->packInfo();		# Topボタンに関する情報を取得する。
	my $buttoninfo = 'null';
	my $text = $mw->Label(
				-textvariable => \$buttoninfo,
			)->pack();

	sub buttoninfo() {
		$buttoninfo = "Top Button Info\n" . "-" x 30 . "\n";
		for my $key (keys(%topButtonList)) {
			my $value = $topButtonList{$key};
			$buttoninfo .= "$key -> $value\n";
		}
		$buttoninfo .= "-" x 30;
		say $buttoninfo;	←☆ターミナル上に出力する用。
	}

	MainLoop;
}
&method();
```

以下、出力結果。
```text
Top Button Info
------------------------------
-fill -> none
-expand -> 0
-anchor -> center
-ipady -> 0
-side -> top
-pady -> 0
-in -> MainWindow=HASH(0x7f873804ff98)
-padx -> 0
-ipadx -> 0
------------------------------
```

</details>

今回取得した情報をどこかに保持しておき、それを使い回すというのは、別途考える必要がある。  
今までのような(いわゆる)構造化プログラミングでは対応できないだろう。  


<a name="practicaluseTkgeometrymanagementpackmethodresize"></a>
ウィジェットの大きさを自動調整停止する設定メソッド。  
様式：
`$widget->packPropagate(0);`  
or  
`$widget->packPropagate('off');`  
これを使わない場合、自動リサイズが有効になっているとのこと。  
※デフォルト有効。  

<details><summary>展開：プログラム構築例。</summary>

以下プログラム。
```perl
use v5.24;
use Tk;

sub method() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	my $top = $mw->Button(
				-text => "top",
				-command => sub { exit },
			)->pack();
	my $none = $mw->Button(
				-text => "none",
				-command => sub { exit },
			)->pack();
	my $exit = $mw->Button(
				-text => "exit",
				-command => sub { $mw->destroy },
			)->pack(
					-ipadx => 60,
					-ipady => 60,
				);
	#$exit->packPropagate(0);	# ウィンドウの自動リサイズ停止できず。	←☆こっちでできると思うのだが・・・。
	$mw->packPropagate(0);		# ウィンドウの自動リサイズ停止。
	my $bottom = $mw->Button(
				-text => "bottom",
				-command => sub { exit }
			)->pack();
	MainLoop;
}
&method();
```

</details>

想像していた止め方と異なるため、私の検証方法がズレている可能性がある。  


<a name="practicaluseTkgeometrymanagementpackmethodcatalog"></a>
ウィジェットの一覧を取得するメソッド。  
様式：
`$widget->packSlaves();`  
※ウィジェットがない場合、空文字列が返る。  

<details><summary>展開：プログラム構築例。</summary>

以下プログラム。
```perl
use v5.24;
use Tk;

sub method() {
	my $mw = MainWindow->new;
	$mw->title("pack Geometry Manager");

	# 以下、ウィジェット生成。
	my $exit = $mw->Button(
				-text => "exit",
				-command => sub { $mw->destroy }
			)->pack(
					-ipadx => 60,
					-ipady => 60,
				);
	my $bottom = $mw->Button(
				-text => "bottom",
				-command => \&widgetinfo,
			)->pack();
	#my @slaveList = $bottom->packSlaves();	←☆これは取得できない(このウィジェットに属したウィジェットがないのだから当たり前)。
	my @slaveList = $mw->packSlaves();
	my $buttoninfo = 'null';
	my $text = $mw->Label(
				-textvariable => \$buttoninfo,
			)->pack();

	sub widgetinfo() {
		$buttoninfo = "Buttonボタン情報\n" . "-" x 30 . "\n";
		foreach my $value ( @slaveList ) {
			$buttoninfo .= "$value\n";
		}
		$buttoninfo .= "-" x 30;
		say "$buttoninfo";
	}
	MainLoop;
}
&method();
```

以下、表示結果。
```text
Tk::Button=HASH(0x7fd223268f18)
Tk::Button=HASH(0x7fd2232693f8)
Tk::Button=HASH(0x7fd2232696c8)
```

</details>

これもいまいちな取得情報になってしまった。  
これを極める場合、このハッシュ情報を紐解き、ここから各ウィジェットの設定を変更できる。  

todo:
各ウィジェットの設定を変更できるようにすること。  

<a name="practicaluseTkgeometrymanagementgrid"></a>
#### ジオメトリ管理-grid
左上の角を **(0, 0)** とする列と行で構成されるグリッドにウィンドウを分割する。  

以下、表示姿。
```text
0列,0行 | 1列,0行 | 2列,0行 |
0列,1行 | 1列,1行 | 2列,1行 |
0列,2行 | 1列,2行 | 2列,2行 |
0列,3行 | 1列,3行 | 2列,3行 |
```
ウィジェットは、**grid()** のオプション指定により、グリッドのセルに割り当てる。  
**grid()** メソッドは、ウィジェットのリストを引数として受け取り、1度の実行でまとめて表示する。  

* 目次。  
  * [gridオプション](#practicaluseTkgeometrymanagementgridoption)  
    * 特殊文字  
    * オプション  
  * [行と列の連結](#practicaluseTkgeometrymanagementgridprocession)  
  * [行と列の数](#practicaluseTkgeometrymanagementgridcountrocession)  
  * [ウィジェットのフィル](#practicaluseTkgeometrymanagementgridWidgetfill)  
  * [ウィジェットのパッド](#practicaluseTkgeometrymanagementgridWidgetpad)  
  * [ウィジェットの親変更](#practicaluseTkgeometrymanagementgridWidgetin)  
  * [ウィジェットの非表示](#practicaluseTkgeometrymanagementgridWidgetdel)  
  * [ウィジェットの位置](#practicaluseTkgeometrymanagementgridWidgetposition)  
  * [ウィジェットの伝播](#practicaluseTkgeometrymanagementgridMasterspread)  
  * [スレーブ](#practicaluseTkgeometrymanagementgridservant)  


<details><summary>プログラム例。</summary>

以下、表示姿。
```text
Button1 | Button1-Button1 | Button1-Button2 |
Button2 |                 | Button2-Button2 |	←☆空きがある。
Button3 | Button3-Button1 | Button3-Button2 |
                   exit                     |	←☆端から端までexitボタンが締めている。
```
gridは、packよりも奥が深く、プログラミング前の設計に頭を使う必要がある。  


以下、プログラム例。
```perl
use v5.24;
use Tk;

sub guiGrid() {
	my $mw = MainWindow->new;
	$mw->title("Grid Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
				-text => "Button1",
				-command => sub { exit },
			)->grid(
				$mw->Button(
					-text => "Button1-Button1",
					-command => sub { exit },
				),
				$mw->Button(
					-text => "Button1-Button2",
					-command => sub { exit },
				),
			);
	$mw->Button(
				-text => "Button2",
				-command => sub { exit },
			)->grid(
				"x",	# グリッドのセルを空ける。
				$mw->Button(
					-text => "Button2-Button2",
					-command => sub { exit },
				),
			);
	$mw->Button(
				-text => "Button3",
				-command => sub { exit },
			)->grid(
				$mw->Button(
					-text => "Button3-Button1",
					-command => sub { exit },
				),
				$mw->Button(
					-text => "Button3-Button2",
					-command => sub { exit },
				),
			);
	$mw->Button(
				-text => "exit",
				-command => sub { exit },
			)->grid(
				"-",
				"-",
				-sticky => "nsew",	# 余白をボタンで埋める。
			);
	MainLoop;
}
&guiGrid();
```
まだ、全く分かっていない状態。  

</details>


<a name="practicaluseTkgeometrymanagementgridoption"></a>
##### ジオメトリマネージャGridのオプション


<a name="practicaluseTkgeometrymanagementgridoption"></a>
###### Gridオプション-特殊文字


<a name="practicaluseTkgeometrymanagementgridoption"></a>
###### Gridオプション-オプション


<a name="practicaluseTkgeometrymanagementgridprocession"></a>
##### Gridの行と列の連結。


<a name="practicaluseTkgeometrymanagementgridWidgetfill"></a>
##### Gridのウィジェットのフィル
セルにおけるウィジェットのフィルについて。  


<a name="practicaluseTkgeometrymanagementgridWidgetpad"></a>
##### Gridのウィジェットのパッド


<a name="practicaluseTkgeometrymanagementgridWidgetin"></a>
##### Gridの異なる親ウィジェット指定


<a name="practicaluseTkgeometrymanagementgridWidgetdel"></a>
##### Gridのウィジェット非表示


<a name="practicaluseTkgeometrymanagementgridWidgetposition"></a>
##### Gridのウィジェットの位置


<a name="practicaluseTkgeometrymanagementgridMasterspread"></a>
##### Gridの伝播


<a name="practicaluseTkgeometrymanagementgridcountrocession"></a>
##### Gridの行と列の数。


<a name="practicaluseTkgeometrymanagementgridservant"></a>
##### Gridのスレーブ


<a name="practicaluseTkgeometrymanagementplace"></a>
#### ジオメトリ管理-place
今回のジオメトリマネージャは、相対的なx座標及びy座標を用いてウィジェットの位置を指定する。  
その座標指定により配置するため、ウィジェットを重ねることができる(PackとGridには不可能)。  

<details><summary>プログラム例。</summary>

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Label(
				-text => "Label",
			)->place(
				-x => 25,
				-y => 30,
			);	# ラベル。
	$mw->Checkbutton(
				-text => "check1",
			)->place(
				-x => 45,
				-y => 45,
				-height => 30,
				-width => 30,
			);		# チェックボタン1つ目。
	$mw->Checkbutton(
				-text => "check2",
			)->place(
				-x => 65,
				-y => 60,
				-height => 30,
				-width => 30,
			);		# チェックボタン2つ目。
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->place(
				-x => 85,
				-y => 75,
			);		# 終了ボタン。
	MainLoop;
}
&guiPlace();
```
これは扱いづらい。  
重ねる必要があるときに使うのだろうが、どんな場面でそんな状況が発生するのだろうか。  

</details>

* 目次。  
  * [placeオプション](#practicaluseTkgeometrymanagementplaceoption)  
    以下のオプションは、Packのオプションとちょっとズレた意味合いがあるはず。  
    * [アンカー](#practicaluseTkgeometrymanagementplaceoptionanchor)  
    * [幅と高さ](#practicaluseTkgeometrymanagementplaceoptionpadxy)  
    * [枠](#practicaluseTkgeometrymanagementplaceoptionipadxy)  
  * [place絶対座標](#practicaluseTkgeometrymanagementplaceabsolutecoordinates)  
  * [place相対座標](#practicaluseTkgeometrymanagementplacerelativecoordinates)  
  * [placeメソッド](#practicaluseTkgeometrymanagementplacemethod)  


<a name="practicaluseTkgeometrymanagementplaceoption"></a>
##### ジオメトリマネージャPlaceのオプション


<a name="practicaluseTkgeometrymanagementplaceoptionanchor"></a>
###### Placeオプション-アンカー


<a name="practicaluseTkgeometrymanagementplaceoptionpadxy"></a>
###### Placeオプション-幅と高さ


<a name="practicaluseTkgeometrymanagementplaceoptionipadxy"></a>
###### Placeオプション-枠


<a name="practicaluseTkgeometrymanagementplaceabsolutecoordinates"></a>
##### ジオメトリマネージャPlaceの絶対座標


<a name="practicaluseTkgeometrymanagementplaceabsolutecoordinates"></a>
##### ジオメトリマネージャPlaceの絶対座標


<a name="practicaluseTkgeometrymanagementplacerelativecoordinates"></a>
##### ジオメトリマネージャPlaceの相対座標


<a name="practicaluseTkgeometrymanagementplacemethod"></a>
##### ジオメトリマネージャPlaceのメソッド


[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseevalexceptionhandling"></a>
<details><summary>応用知識-eval(例外処理)</summary>

エラーをトラップする処理として、evalブロックを使う。  
エラーをトラップするのであり、文法エラーを検出するわけではないことに注意すること。  
故に、囲み方が可笑しい・処理の末尾にセミコロンが抜けている・オペランド無し・正規表現の間違いなどは、コンパイルエラーになる。  

以下、プログラム例）
```perl
use v5.24;

sub funcEval() {
	#say 5/0;	Illegal division by zero at eval.pl line 4.
	my $hoge = eval{
		say 20220228/0;	# 何も出力されない。
	};
	say "<$hoge>";	# <>	←☆例外発生により、空文字列(undef)になっている(正常の場合は1)。
}
&funcEval();
```

また、defined-or演算子を使うことで、エラーメッセージなどを代入できる。  
以下、そのプログラム。
```perl
use v5.24;

sub funcEval() {
	my $hoge = eval{
		say 20220228/0;	# 何も出力されない。
	} // 'エラー発生';
	say "<$hoge>";	# <エラー発生>	←☆代替値表示。
}
&funcEval();
```

エラー内容を取得したい場合は、特殊変数(`$@`)を利用する必要がある。
```perl
use v5.24;

sub funcEval() {
	my $hoge = eval{
		say 20220228/0;	# 何も出力されない。
	} // 'エラー発生';
	say "<$hoge>$@";	# <エラー発生>Illegal division by zero at eval.pl line 5.
}
&funcEval();
```
また、例外が発生しない場合、undefになるため、if文で$@を判断することもできる。  
`print "例外発生 $@" if $@;`  

以下、evalブロックを入れ子にしたプログラム。
```perl
use v5.24;

sub funcEval() {
	my $hoge = eval{
		#say 20220228/0;	# ここで例外を発生させた場合、ブロックを抜け出るため、コメントアウトしている。
		my $boo = eval{
			say 20220228/0;	←☆ここ。
		} // 'ネスト内でエラー発生。';
		say "$boo" if $@;	# ネスト内でエラー発生。
		unless( eval{ 20220228/0; 1 } ){	←☆ここ。
			say 'if文内での文字列出力。' if $@;	# if文内での文字列出力。
		}
		20220228/0;
		say '以上。';
	} // 'エラー発生';
	say "<$hoge>$@";	# <エラー発生>Illegal division by zero at eval.pl line 13.
}
&funcEval();
```

以下、本格エラートラップ。
```perl
use v5.24;

sub funcEval() {
	my $hoge = eval{
		my $boo = '20220228';
		die '本日は快晴なり。' if $boo == 20220228;	←☆ここでdieする。
		say '以上。';	←☆ここは出力されない(ここまで処理が走らない)。
	} // 'エラー発生';
	if( $@ =~ /快晴/ ) {
		print "$@";	# 本日は快晴なり。 at dieとの組み合わせ.pl line 6.
	}
}
&funcEval();
```

</details>


<a name="gitflow"></a>
## ※Gitのマージルール
study2programmingに取り込むときのマージは、3方向マージ(`--no-ff`)を使う。  

* [ ] "study2programming"にマージする時のルール。  
  * [ ] 誤字脱字程度のコミットはスカッシュしたい。  
  * [ ] マージ後"study2programming"をPushする。  
    ※masterにマージすることはない。  
  * [ ] マージごとにタグ付けをする(そしてPush実施)。  

* 例外としてmasterに取り込む場合は、チェリーピッキングでピンポイントに必要最小限のコミットのみを取り込む(しつこいが、masterに取り込むことはしたくない)。  
  言いたいことは、履歴を複数にしたくないと言うこと。  


以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
