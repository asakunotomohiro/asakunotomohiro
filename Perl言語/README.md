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
    [x] [wantarray関数での戻り値判定(スカラー・リスト)](#practicaluseFunctionReturnScalarList)  
    [x] [ライブラリ作成(`require`)](#practicaluseFunctionLibrequire)  
    [x] [モジュール作成(`use`)](#practicaluseFunctionLibuse)  
    **todo**あり。  
  * [x] [モジュール利用](#practicalusecpanm)  
    インストールなど。  


<a name="rangeOtherThanBasicKnowledge"></a>
### 基礎知識5種類の勉強以外の項目
基礎知識5種類に納められない範囲の勉強に手を広げる。  

* [応用知識](#appliedknowledge)  
  * [ ] [Pod(ドキュメント作成用マークアップ言語)](#practicalusepodmarkup)  
  * [ ] [整形・フォーマッタ](#practicalusefmtTidy)  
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
        todo: やり残しあり。  
        * [オブジェクト指向入門(1章)](#objectorientedPerl4894713004one)を読み直す。  
    [x] Perl入門(todoあり)  
        todo: やり残しあり。  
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
  * [ ] [bless演算子](#practicaluseblessoperator)  
    todo: 理解していないため、調べ直す。  
  * [ ] [tie演算子(タイ変数)](#practicalusetiemagically)  
    todo: 理解していないため、調べ直す。  
    * [x] スカラーのタイ変数  
    * [x] 配列のタイ変数  
      ある程度調査終了(todoあり)。  
    * [ ] ハッシュのタイ変数  
    * [ ] ファイルハンドルのタイ変数  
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
  * [ ] [GUI/Prima](#practicaluseGUIPerlPrima)  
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
#### Tkハローワールドプログラム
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


<a name="practicalusePrimaHelloWorld"></a>
#### Primaハローワールドプログラム
定番だが、今回は[GUI画面](#practicaluseGUIPerlPrima)だ。  

以下、プログラム。
```perl
use v5.24;
use Prima qw(Application Buttons MsgBox);

sub gui() {
	my $window = Prima::MainWindow-> new(
		text     => 'Hello world!',	←☆タイトルバーに表示する文字列。
		size     => [ 200, 200],	←☆ウィンドウの大きさ。
	);

	$window-> insert( Button =>
		text     => 'Click me',	←☆ボタンに表示する文字列。
		growMode => gm::Center,	←☆ボタンの配置場所。
		onClick  => sub {	←☆ボタン押下後の挙動。
			message("Hello!")
		}
	);

	Prima->run;
}
&gui();
```
小さいウィンドウが開き、その中にボタンがある。  
今回は、そのボタンをクリックすることでメッセージを出すようにしてある。

当たり前だが、プログラムを動かす場合、XQuartzが起動する(そのため、実際にプログラムが動くまでに時間が掛かる)。  
※もとはLinuxで動かす前提のモジュールなのだろう。XQuartz不要で動かすGUI環境が欲しい。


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
変数を指定する場所で変数が指定されていない場合、[`$_`](https://perldoc.jp/docs/perl/5.20.1/perlvar.pod)が自動的に使われる(ユーザからの目には見えないが、あえてそれを指定することもできる)。  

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
  * [x] [bless演算子](#practicaluseblessoperator)  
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

基本のPerlは、0が偽になる。  

以下、**undef**の取扱い。
```perl
use v5.24;

my @boo = (20211205, 20211206, );

if ( 0 == undef ) {
	say 'undefと0の比較, $boo[1]';	←☆別物なのに"真"扱い。
}
	# 出力結果：undefと0の比較, $boo[1]	←☆出力されたため失敗。

if ( defined 0 ) {
	say 'undefと0の比較, 出力されたら成功';	←☆本来0は偽だが、今回は真になる(変数に0を代入しても同じ結果になる)。
}
	# 出力結果：undefと0の比較, 出力されたら成功

if ( $boo[1] == undef ) {
	say 'undefとの比較成功, $boo[1]';	←☆中身がある状態の比較になるため、偽になる。
}
	# 出力結果：	←☆出力されない(undefではないため、当然のこと)。

if ( $boo[2] == undef ) {
	say 'undefとの比較成功, $boo[2]';	←☆中身がない状態の比較になるため、真になる。
}
	# 出力結果：undefとの比較成功, $boo[2]	←☆文字列ではないが、気にせずundef

if ( "$boo[2]" == undef ) {
	say 'undefとの比較成功, $boo[2]';	←☆中身がない状態の比較になるため、真になる。
}
	# 出力結果：undefとの比較成功, $boo[2]	←☆文字列だが、気にせずundef

if ( defined "$boo[2]" ) {	←☆変数に値は入っていない。
	say "ここが出力されたら失敗";
}
	# 出力結果：ここが出力されたら失敗	←☆文字列として定義されている認識をされたのだろう。
	# 	いわば、この比較方法は失敗。

if ( defined $boo[2] ) {	←☆変数に値は入っていない(空は偽)。
	say "出力されないため、成功。";
}
	# 出力結果：	←☆出力されない。

unless ( defined $boo[2] ) {	←☆変数に値は入っていない。
	say "出力されるため、成功($boo[2])。";
}
	# 出力結果：出力されるため、成功()。	←☆出力される。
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
[オブジェクト指向プログラミング](#practicaluseObjectorientation)では、[メソッド](#objectorientedPerl4894713004oneMethod)とも言う。  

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
  **関数名 パッケージ名();**の形式で呼び出す場合は、勝手が異なってくるため、気をつけること。  
  * [x] クラスの定義  
  * [ ] フィールド  
  * [x] メソッド  
  * [x] コンストラクタ  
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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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

<details><summary>展開。</summary>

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
  * [Pod(ドキュメント作成用マークアップ言語)](#practicalusepodmarkup)  
  * [整形・フォーマッタ](#practicalusefmtTidy)  
  * [リファレンス](#practicalusePointer)  
  * [ハッシュ(連想配列)](#practicaluseHash)  
  * [クロージャ](#practicaluseClosure)  
  <a name="practicaluseSystemfunc"></a>
  * プロセス管理。  
    ※現在大まかな説明に留まり、何よりまだ調査が残っている。  
    ※[ハッシュ](#practicaluseHash)の[環境変数](#practicaluseHashenv)も関係ある。  
    * [プロセスをファイルハンドル化](#practicaluseFileoperation)
    * [system関数(外部コマンド実行)](#practicalusesystem)  
      OS搭載のコマンドを実行する(実行後は制御が戻り、実行結果も取得する)。
      出力結果を標準出力などに送る。  
    * [exec関数(外部コマンド実行)](#practicaluseexec)  
      外部コマンドに全権限を譲渡する(実行後は制御が戻らない)。  
      出力結果を標準出力などに送る。  
    * [fork(外部コマンド実行)](#practicalusefork)  
    * [バッククォート(外部コマンド実行)](#practicalusebackquote)  
      結果を受け取る。  
    * [シグナルの送受信](#practicalusesignal)  
  * [bless演算子](#practicaluseblessoperator)  
  * [タイ変数](#practicalusetiemagically)  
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
  * [モジュール利用(cpanm)](#practicalusecpanm)  
  * [Microsoft-Excel](#practicalusemsExcel)  
  * 今後も機会があれば増やしていく。  

<a name="practicaluseArrangement配列"></a>
<details><summary>応用知識-配列(splice含む)</summary>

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
    my %bar = @_;	←☆引数のハッシュをコピーとして受け取る。
}
&hoge(%boo);	←☆ハッシュを引数に指定する。
```
大変無駄な処理になっている。  

以下、効率を考慮した関数への渡し方(第2引数部分)。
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
<a name="practicaluseFunctionReturnScalarList"></a>
<details><summary>応用知識-関数からの戻り値の挙動確認(wantarray関数)</summary>

この関数の命名は[失敗](https://perldoc.jp/func/wantarray)だったそうだ。  

呼び出し側による戻り値の期待に沿った型で戻せる。  

以下、簡易的なプログラム。
```perl
use v5.24;

sub func() {
	my $scalar = 'スカラー変数';
	my @array = qw(配列1 配列2);
	if( wantarray ) {	←☆ここの記述方法を間違えた場合、間違った結果を返す(当たり前)。
		say '配列で返す必要がある。';
		return @array;
	}
	else{
		say 'スカラーで返す必要がある。';
		return $scalar;
	}
}
&func();				# スカラーで返す必要がある。
my @array = &func();	# 配列で返す必要がある。
my $scalar = &func();	# スカラーで返す必要がある。
my %hash = &func();		# 配列で返す必要がある。

say "配列：@array";		# 配列：配列1 配列2
say "変数：$scalar";	# 変数：スカラー変数
say "ハッシュ：" . %hash;	# 1
```

以下、上記を短くした書き方。
```perl
use v5.24;

sub func() {
	my $scalar = 'スカラー変数';
	my @array = qw(配列1 配列2);

	return @array  if wantarray();
	return $scalar if defined(wantarray());
}
my @array = &func();	# 配列で返ってくることを期待する。
my $scalar = &func();	# スカラーで返ってくることを期待する。
my ($one, $two) = &func();	# リストで返ってくることを期待する。

say "配列：@array";		# 配列：配列1 配列2
say "変数：$scalar";	# 変数：スカラー変数
say "変数：$one, $two";	# 変数：配列1, 配列2
say "ハッシュ：" . %hash;			# 1
say "ハッシュ：" . values %hash;	# 1
say "ハッシュ：" . keys %hash;		# 1
```

<details><summary>通常の変数での受け取り。</summary>

```perl
use v5.24;

sub func() {
	my $scalar = 'スカラー変数';
}
my $scalar = &func();	# スカラーで受ける。
my @array = &func();	# スカラーで受けるべき結果を配列で受け取ってしまう。
my ($one, $two) = &func();	# スカラーで受けるべき結果をリストで受け取ってしまう。
my %hash = &func();	# スカラーで受けるべき結果をハッシュで受け取ってしまう。

say "変数：$scalar";	# 変数：スカラー変数
say "配列：@array";		# 配列：スカラー変数	←☆問題なさそうに見えるだけだが・・・(これが本来の挙動だからな)。
say "変数：$one,$two";	# 変数：スカラー変数,
say "ハッシュ：" . %hash;	# 1
```

</details>

<details><summary>通常の配列での受け取り。</summary>

```perl
use v5.24;

sub func() {
	my @array = qw(配列1 配列2);
}
my $scalar = &func();	# 配列で受けるべき結果をスカラーで受け取ってしまう。
my @array = &func();	# 配列で受け取る。
my ($one, $two) = &func();	# 配列で受けるべき結果をリストで受け取ってしまう。
my %hash = &func();	# 配列で受けるべき結果をハッシュで受け取ってしまう。

say "変数：$scalar";	# 変数：2	←☆この結果は結構恐ろしいが、これが本来の挙動。
say "配列：@array";		# 配列：配列1 配列2
say "変数：$one, $two";	# 変数：配列1, 配列2
say "ハッシュ：" . %hash;	# 1
```

</details>

以下、上記のプログラムを詳細に説明したプログラム。  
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

以下、関数呼び出し後の結果を受け取るかどうか判定するプログラム。
```perl
use v5.24;

sub func() {
	my $scalar = 'スカラー変数';
	my @array = qw(配列1 配列2);

	#if( wantarray ) {	←☆これの場合は、リストで受け取る場合は真になり、スカラーで受け取る場合は偽になる。
	if( defined wantarray ) {	←☆defined関数により、引数にundefが渡された場合偽を返す。
		say '受取手がいる。';	←☆受取手がいる場合、defined関数により、真を返す。
	}
	else{
		say '受取手がいない。';	←☆受取手がいない場合、defined関数により、偽を返す。
	}
}
&func();					# 受取手がいない。
my $scalar = &func();		# 受取手がいる。
my @array = &func();		# 受取手がいる。
my ($one, $two) = &func();	# 受取手がいる。
my %hash = &func();			# 受取手がいる。
```

</details>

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

* 簡易目次  
  * [ヘルプ利用方法](#practicaluseFunctionLibusehelp)  
  * [Perlのプログラム実行順序](#practicaluseFunctionLibuseexecutionorder)  
  * [OSごとにPathの読み替え](#practicaluseFunctionLibuseoscolonpath)  
  * [モジュールの作成手順](#practicaluseFunctionLibusemodulecreation)  
  * [グローバル配列変数](#practicaluseFunctionLibuseglobalarray)  
  * [モジュール内のバージョン制御](#practicaluseFunctionLibuseversioninmodule)  


<a name="practicaluseFunctionLibusehelp"></a>
* モジュール  
  利用のためのヘルプ利用例）`perldoc File::Basename`  

<a name="practicaluseFunctionLibuseexecutionorder"></a>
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

<a name="practicaluseFunctionLibuseoscolonpath"></a>
* OSごとに、**::** を適切なPathに置き換える。  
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

<a name="practicaluseFunctionLibusemodulecreation"></a>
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

<a name="practicaluseFunctionLibuseglobalarray"></a>
* グローバル配列変数  
  * **@INC**  
    以下を変更もしくは、追加できる。  
    標準ライブラリ  
    ユーザ定義ライブラリのディレクトリ  
  * import文  
    **import**と言うサブルーチンから探し出し、使う。  

<a name="practicaluseFunctionLibuseversioninmodule"></a>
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

作成例）  
abc.pm  
　　package def::ghi;  
　　sub jkl() {};  

呼び出し例）  
main.pl  
　　use abc;	←☆ファイル名を指定する。  
　　def::ghi->jkl();	←☆パッケージ名及び関数名の組み合わせで使う。  

※通常は、上記のように、ファイル名・パッケージ名を分けない。  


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

* [目次](#practicalusePointerreference)  
  * [配列リファレンス](#practicalusePointerArrayreference)  
  * [ハッシュリファレンス](#practicalusePointerHashreference)  
  * [無名変数リファレンス](#practicalusePointerAnonymousscalarreference)  
  * [無名配列リファレンス](#practicalusePointerAnonymousarrayreference)  
  * [無名ハッシュリファレンス](#practicalusePointerAnonymoushashreference)  
  * [無名関数リファレンス](#practicalusePointerAnonymousfuncreference)  
  * [シンボリックリファレンス](#practicalusePointerAnonymoussymbolicreference)  
  * [デリファレンス](#practicalusePointerdereference)  
  * [入れ子](#practicalusePointernesting)  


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

<a name="practicalusePointerArrayreference"></a>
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

<a name="practicalusePointerHashreference"></a>
ハッシュリファレンス例）
```perl
use v5.24;

my %hoge = (20211216=>"Perlのハッシュリファレンス", 20211217=>"本日は晴天なり。");

sub hashReference() {
	my $refHash   = shift;	# ハッシュのアドレスを取得している。

	say "以下、ハッシュリファレンス";
	say "%$refHash";	# %HASH(0x7f9fc5805328)
	say %$refHash;		# 20211216Perlのハッシュリファレンス20211217本日は晴天なり。
	say "-" x 10;
	say "$$refHash{20211216}";	# Perlのハッシュリファレンス
	say "$$refHash{20211217}";	# 本日は晴天なり。
	say "-" x 10;
	my @boo = sort keys %$refHash;
	say "@boo";	# 20211216 20211217
	foreach my $value (@boo) {
		say "$$refHash{$value}";	←☆見にくい書き方。
		# Perlのハッシュリファレンス
		# 本日は晴天なり。
	}
	# 以下、上記と同じ事。
	foreach my $value (@boo) {
		say "$refHash->{$value}";	←☆見やすい書き方。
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

以下、プログラム。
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

以下、プログラム。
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

そもそもサブルーチンへのリファレンスは、別名コードレフ(coderef)と言うそうだ(基本的に、その使い方はオブジェクト指向プログラミング的に問題があるようだが、作り方によるのかもしれない)。  


以下、無名の関数例）
```perl
use v5.24;

my $boo = "本日は晴天なり。";
my @boo = ("本日は", "晴天なり。");

my $subfunc = sub {
			$boo = "boo";
			say "引数：" . $_[0];	# 引数：関数内から関数外の無名関数を呼ぶ。

			return $boo;
	};	←☆最後の;記号を付け忘れないこと。

sub funcReference() {
	my $bar = $subfunc->("関数内から関数外の無名関数を呼ぶ。");
	say $bar;	# boo
	$bar = sub {
			$boo . "関数内の無名サブルーチンからの表記" . $boo[0];
		};	←☆最後の;記号を付け忘れないこと。
	say $bar->();	# boo関数内の無名サブルーチンからの表記本日は
}
my $hoge = \&funcReference;
$hoge->($boo, \@boo);
say "-" x 30;
&$hoge;	←☆通常呼び出し？しかし、見にくい。
	# 引数：関数内から関数外の無名関数を呼ぶ。
	# boo
	# boo関数内の無名サブルーチンからの表記本日は
```

※**クロージャ**によるオブジェクト指向の概念で説明が行われる。  
また、第5章と11章にも今回の無名サブルーチンを使う。  


<a name="practicalusePointerAnonymoussymbolicreference"></a>
#### シンボリックリファレンス
リファレンスとして使われた値が既に定義されていたときには、それはシンボリックリファレンスとして扱われるようだが、何を言っている？  

以下、プログラム。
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
	while( my ($key, $value) = each %hoge ) {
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
※[ハッシュとは](#practicaluseHash)  

当然関数用など他にもデリファレンスが必要なリファレンスもある。  


<a name="practicalusePointernesting"></a>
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

また、以下は、無名ハッシュリファレンスを無名配列に代入している(主体は配列？)。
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

そして、以下は、無名ハッシュに無名配列を代入している(主体はハッシュ？)。
```perl
use v5.24;

sub hashReference() {
	my $hashRef = {
				20220201=>[
						'ブラック企業',
						'避けたい',
					],
				44016164327=>[
						'本日は晴天なり。',
						'就職活動日和',
					],
			};
	say $hashRef;						# HASH(0x7ffd79814278)
	say $hashRef->{20220201};			# ARRAY(0x7ffd79803448)
	say $hashRef->{20220201}[0];		# ブラック企業
	say $hashRef->{20220201}[1];		# 避けたい
	say $hashRef->{20220201}[2];		# 空文字列(undef)
	#say $hashRef->[0];	#	Not an ARRAY reference at XXX.pl line 19.
	#say $hashRef->[0]{20220201};	#	Not an ARRAY reference at XXX.pl line 20.
	say $hashRef->{44016164327};		# ARRAY(0x7ffd798141a0)
	say $hashRef->{44016164327}[0];		# 本日は晴天なり。
	say $hashRef->{44016164327}[1];		# 就職活動日和
	say $hashRef->{44016164327}[2];		# 空文字列(undef)
}
&hashReference();
```

上記の組み合わせで悩んだことがあり、入れ替えて試したのが以下になる。
```perl
use v5.24;

sub hashReference() {
	my $hashRef = {
				20220201=>[
						99,
					],
				'本日は晴天なり。'=>[
						'就職活動日和',
					],
			};
	say $hashRef->{20220201}[0];			# 99
	say $hashRef->{'本日は晴天なり。'}[0];	# 就職活動日和

	say $hashRef->{'本日は晴天なり。'}[2];	# 空文字列(undef)	←☆代入前。
	$hashRef->{'本日は晴天なり。'}[2]       = '求人に応募';		←☆代入。
	say $hashRef->{'本日は晴天なり。'}[2];	# 求人に応募		←☆代入後の結果。
}
&hashReference();
```


#### 応用利用

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseHash"></a>
<details><summary>応用知識-ハッシュ(連想配列)</summary>

### [ハッシュ(連想配列)](https://perldoc.jp/func/values)
> リストコンテキストでは、指定したハッシュのすべての値を返します。  

[キー/値のハッシュスライス](https://perldoc.jp/docs/perl/5.34.0/perldata.pod#Key47Value32Hash32Slices)  
※[リファレンス](#practicalusePointer)のハッシュもある(例：`%hash = (abc=>'Perl'); $hashref   = \%hash; say $hashref->{key1};`)。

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


以下、プログラム。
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

以下、プログラム。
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

以下、プログラム。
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

以下、プログラム。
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

以下、プログラム。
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

以下、プログラム。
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

以下、プログラム。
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

以下、プログラム。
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


<a name="practicalusepodmarkup"></a>
<details><summary>応用知識-Pod(ドキュメント作成用マークアップ言語)</summary>

### Pod(ドキュメント作成用マークアップ言語)
[Pod](https://perldoc.jp/docs/perl/5.38.0/perlpod.pod)とは、Perl・Perlプログラム・Perlモジュールのためのドキュメントを簡単に作成するためのマークアップ言語。  

~~マークダウンに似た感じだろうか~~。  

以下、コマンド段落だが、その右側にマークダウン記法を載せ・・・たい。
```perl
=pod	←☆POD記法が始まることを示す。
=head1 [Heading Text]	←☆#のこと(マークダウン記法)。
=head2 [Heading Text]	←☆##のこと(マークダウン記法)。
=head3 [Heading Text]	←☆###のこと(マークダウン記法)。
=head4 [Heading Text]	←☆####のこと(マークダウン記法)。
=head5 [Heading Text]	←☆#####のこと(マークダウン記法)。
=head6 [Heading Text]	←☆######のこと(マークダウン記法)。
=over [indentlevel]	←☆*や1.のこと(マークダウン記法)の開始(引数に以下のitemで使うフォーマッタを指定する)。
=item [stuff]	←☆フォーマッティングコードの指定。
=back	←☆*や1.(上記over)の終了。
=begin [format]	←☆```のこと(マークダウン記法)開始。そして、roff・man・latex・tex・text・htmlのみ指定ができる(前後に空行必須)。
=end [format]	←☆```のこと(マークダウン記法)終了(前後に空行必須)。
=for [format text...]	←☆1行で```perl```を完結する(マークダウン記法)。
=encoding [type]	←☆文字コード指定(ファイル全域に影響する)。
=cut	←☆POD記法が終わることを示す(前後に空行が必要)。
```
題名(`=head`)に日本語を使う場合、`=encoding`に**utf-8**を指定する必要がある。  
over(インデント開始)とback(インデント終了)は対で使う(インデント個数を指定する必要がある)。
また、itemは、overの直後に宣言するのが一般であり、最初のitemで宣言したことを一貫すること。  
beginとendは対のように使うこと(制限があるとはいえ、フォーマット変換切り替え)。
そのため、フォーマットによっては、表や画像を配置することが可能になる。  
また、その1行版がfor(`=for フォーマット テキスト`)にあたる。  

実際に変換させるコマンド：`perldoc sample.pl`  
ただし、標準出力するだけであり、ファイル出力は別途必要。  
また、HTMLへの変換も別コマンド(`pod2html`)を使う必要がある。  

* 題名  
  * `=head??`の前後には空行が必須。  
  * **??**には、1から4を指定することで、見出しとして扱われる。  
  * 5と6は？  
    古いバージョンでは未対応なようだ。  

* 箇条書き  
  * `=over [インデントサイズ]`箇条書き開始。  
  * `=item [印]`箇条書きの先頭につける印(数字を付けた場合は順序有りの箇条書きになる)。  
    ただし、順序有無は統一すべきであり、混在は**不可**。  
  * `Z<>`空行。  
  * `=bacck`箇条書き終了。  

* 文字装飾  
  * `B<[太字にする文字列]>`括弧内の文字を太字にする。  
  * `I<[斜体にする文字列]>`括弧内の文字を斜体にする。  
  * `C<[コードにする文字列]>`括弧内の文字をコードにする(関数名などのソースコードの一部を説明するために使う)。  
  * `L<[PODへのリンク]>`括弧内のPODをリンク扱いする。  
  * `L<[文字列]|[URL]>`括弧内の左側にリンク表記の文字列を表し、右側にURLを記載する。  

* 見出しレベル1の項目。  
  基本は、以下の順番(使用例の次にレベル2の見出しを付けてプログラムへの説明を加え、他リンク以降はファイル末尾に記載する)。  
  1. NAME  
     * プログラム・ライブラリ・その他などの名前。  
  1. SYNOPSIS  
     * 使い方の簡易説明。  
  1. DESCRIPTION  
     * 使い方の詳細説明。  
  1. EXAMPLES  
     * 使用例。  
  1. SEE ALSO  
     * 参考文献？  
  1. BUGS  
     * 残作業。  
  1. AUTHOR  
     * 著者名<連絡先>。  
  1. LICENSE  
     * 本ファイルの使用許可証。  

<details><summary>実際のPOD生成</summary>

```terminal
$ perldoc sample.pl | cat
NAME
    # "=head1 NAME"題名(このファイルについての説明)

    sample.pl - PODの利用勉強プログラム。

SYNOPSIS
    # "=head1 SYNOPSIS"簡易説明。

PODを利用するための簡易プログラム(テキスト表記)。
DESCRIPTION
    # "=head1 DESCRIPTION"詳細説明。

    本ファイル(簡易プログラム)にPODを埋め込み、どのような使い方をするのが一般的なのかを示すためのプログラムとして作成した。
    ※プログラムそのものは無意味なものになっている。

EXAMPLES
    # "=head1 EXAMPLES"使用例。

    本ファイルが例であり、PODで変換して確認するよりは、プログラムファイルとして開くのがいいだろう。

  asakunoPod()
            asakunoPod($arg1)

    この関数は、引数$arg1に<>記号を挟んで出力する。

    1. $arg1 - <>で挟むための引数。

  asakunoNotPod()
            asakunoNotPod($arg1, $arg2)

    この関数は、引数に{}記号を挟んで出力する。

    1. $arg1 - {}で挟むための引数1つ目。
    2. $arg2 - {}で挟むための引数2つ目。

SEE ALSO
    # "=head1 SEE ALSO"他リンク。

    公式PerlPOD解説ページ <https://perldoc.jp/docs/perl/5.38.0/perlpod.pod>

BUGS
    # "=head1 BUGS"残作業。

    残作業としては詳細な説明をすることだが、、、未定なまま。

AUTHOR
    # "=head1 AUTHOR"著者名。

    asakunotomohiro

COPYRIGHT AND LICENSE
    # "=head1 COPYRIGHT AND LICENSE"使用許可証。

    copyright (c) 2024 asakunotomohiro

    ライセンス内容：自由に使うのはかまわないが、改変後も必ずコピーライトを付けて公開すること。

$
```

</details>

PODを記述するときに、記述間違いがないかを確認するのが望ましい。  
そのためのコマンドが`podchecker`として用意されている。  

```terminal
$ podchecker sample.pl
sample.pl pod syntax OK.
$
```

また、変換にHTML化・MANページ化・LaTeX化などが選べる。  

</details>


<a name="practicalusefmtTidy"></a>
<details><summary>応用知識-整形・フォーマッタ</summary>

### フォーマッタ(ソースファイルの整形)
ソースファイルを整形するには、手作業ではナンセンスだ。  
そのため、[Perl::Tidy](https://metacpan.org/pod/Perl::Tidy)を使うそうだ。  
`use Perl::Tidy;`  
だそうだが、ソースファイルに記述するのは可笑しいよね。  
コマンドプロンプト`perltidy xxxx.pl`での実行により、整形されるはず。  

<details><summary>インストール失敗作業。</summary>

以下、インストール失敗。
```terminal
$ perltidy helloWorld.pl	←☆インストールされていないため、実行失敗。
-bash: perltidy: command not found
$ cpan -i Perl::Tidy	←☆インストール失敗(インストール方法が古い)。
Loading internal logger. Log::Log4perl recommended for better logging
Reading '.cpan/Metadata'
  Database was generated on Sat, 15 Jan 2022 03:55:46 GMT
CPAN: HTTP::Tiny loaded ok (v0.076)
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
Running install for module 'Perl::Tidy'
Fetching with HTTP::Tiny:
https://cpan.org/authors/id/S/SH/SHANCOCK/Perl-Tidy-20211029.tar.gz
HTTP::Tiny failed with an internal error: IO::Socket::SSL 1.42 must be installed for https support
Net::SSLeay 1.49 must be installed for https support

Giving up on '.cpan/sources/authors/id/S/SH/SHANCOCK/Perl-Tidy-20211029.tar.gz'
Note: Current database in memory was generated on Sat, 15 Jan 2022 03:55:46 GMT

$ perl -MCPAN -e shell	←☆シェル起動。

cpan shell -- CPAN exploration and modules installation (v2.29)
Enter 'h' for help.

cpan[1]> install Perl::Tidy	←☆インストール失敗。
Reading '.cpan/Metadata'
  Database was generated on Sat, 15 Jan 2022 03:55:46 GMT
Running install for module 'Perl::Tidy'
Fetching with HTTP::Tiny:
https://cpan.org/authors/id/S/SH/SHANCOCK/Perl-Tidy-20211029.tar.gz
HTTP::Tiny failed with an internal error: IO::Socket::SSL 1.42 must be installed for https support
Net::SSLeay 1.49 must be installed for https support

Giving up on '.cpan/sources/authors/id/S/SH/SHANCOCK/Perl-Tidy-20211029.tar.gz'
Note: Current database in memory was generated on Sat, 15 Jan 2022 03:55:46 GMT

cpan[2]> q
Lockfile removed.
$ perltidy helloWorld.pl	←☆実行失敗(インストールされていない)。
-bash: perltidy: command not found
$
```

</details>

以下、インストール作業。
```terminal
$ cpanm Perl::Tidy	←☆インストール作業。
--> Working on Perl::Tidy
Fetching http://www.cpan.org/authors/id/S/SH/SHANCOCK/Perl-Tidy-20220217.tar.gz ... OK
Configuring Perl-Tidy-20220217 ... OK
Building and testing Perl-Tidy-20220217 ... OK
Successfully installed Perl-Tidy-20220217
cannot unlink file for .cpanm/work/1645789912.89736/build.log: Permission denied at /usr/local/bin/cpanm line 549.
cannot restore permissions to 0100644 for .cpanm/work/1645789912.89736/build.log: Permission denied at /usr/local/bin/cpanm line 549.
cannot remove directory for .cpanm/work/1645789912.89736: Directory not empty at /usr/local/bin/cpanm line 549.
1 distribution installed
$ perltidy helloWorld.pl	←☆実行。
$ ll
total 16
-rwxr-xr-x  1 asakunotomohiro  staff  172  5 31 00:03 helloWorld.pl.tdy*	←☆整形後。
-rwxr-xr-x  1 asakunotomohiro  staff  160  5 30 23:11 helloWorld.pl*	←☆こっちが大本。
$ diff helloWorld.pl helloWorld.pl.tdy	←☆整形前後の比較。
3,4c3,4
< print "Hello World.\n";	# Hello World.
< print $^V . "\n";	# v5.18.4
---
> print "Hello World.\n";    # Hello World.
> print $^V . "\n";          # v5.18.4
$ diff ../../helloWorld.pl helloWorld.pl
$
```
デフォルトのままでは使い物にならない。  
私の好みに整形してくれなければ役に立たない。  

**整形するときの注意事項**。  
ソースファイルを書き換えるため、プログラムに影響が発生し、動かない可能性が出てくる。  
そのため、整形後は、必ず動作確認をすべし。  

以下、設定ファイルの書き出し。
```terminal
$ perltidy -dump-options > tidy_init	←☆設定の書き出し。
$ tail tidy_init	←☆今回は、このファイルに設定が出力される。
--nostatic-side-comments
--notabs
--timestamp
--trim-qw
--nouse-unicode-gcstring
--valign-block-comments
--valign-code
--valign-side-comments
--nowarning-output
--noweld-nested-containers
$
```
[マニュアル](http://perltidy.sourceforge.net/perltidy.html)は全て英語だ。  
そもそもこれが[今回](https://metacpan.org/pod/perltidy)の[マニュアル](http://perltidy.sourceforge.net/stylekey.html)かどうか分からないが・・・。  

ベストプラクティスに整形してくれるオプション`pbp`
コマンド例）
`perltidy -pbp helloWorld.pl`  


[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>


<a name="practicalusesystem"></a>
<details><summary>応用知識-system関数(外部コマンド実行)</summary>

OSコマンドをPerlで叩く(要は、OS依存するプログラムができあがると言うこと)。  
~~Perlプログラムは、どのようなシステムでも同じ処理を行い、同じ結果を残す~~。  
~~そして、system関数で起動されたコマンドは、子プロセスとして動くため、Perlプログラムの動きを邪魔しない~~。  
~~しかし、外部コマンドは、外部にあるか分からないのもあるが、同じ結果を返すかどうかも分からない~~。  
動作確認は入念に行う必要がある。  
また、出力結果は標準出力に送られるため、結果が欲しい場合は、[バッククォート](#practicalusebackquote)を使う必要がある。  

[CPANM](#practicalusecpanm)から入手することを厭わないのならば、[IPC::System::Simple](https://metacpan.org/pod/IPC::System::Simple)というモジュールを使うことにより、堅牢なsystem実行が可能になる。  
※今回使わないが、可能ならばこのモジュールを用いたsystem関数を利用すべきとのこと(書籍のP272に誤字あり)。  

~~正確に表現するならば、Perlプログラムが親プロセスを生成し、そこから子プロセスの複製を作成して処理を任せる~~。  
~~そして、その子プロセスが、親Perlプログラムプロセスの標準入力・標準出力・標準エラー出力を共有する~~。  
~~孫プロセスを生成する場合(バックグラウンド実行)は、完全にPerlプログラムから手が離れるそうだ~~。  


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

正確に表現するならば、exec関数により、外部コマンドを呼んだ時点で既存のPerlプログラムが外部コマンドに置き換わるため、Perlプログラムに戻る術がなくなる(呼び出し側が呼び出し先のプログラムで上書きされる)。  
そのため、余り使われない関数だそうだ。  
素直に、~~[system関数](#practicalusesystem)~~を使おう。  
もしくは、[fork](#practicalusefork)と組み合わせて使おう。  


<a name="practicaluseexecfunc"></a>
### exec関数
ほぼ[system関数](#practicalusesystem)と同じ。  
Perlプログラムに置き換わって外部コマンドが動くこと。  
そのため、外部コマンドが動く時点で、すでに起動していたPerlプログラムは存在せず、その代わりに外部コマンドが動いている。  

Perlプログラムからdateコマンドを使う例）
`exec 'date';`  
この処理以降の処理は一切走らない。  
そのため、基本的には、exec関数を使う場合、forkと組み合わせる。  
そうしなければ、処理を完全に委ねることになり、Perlプログラムを組む意味がない。  
そして、forkとの組み合わせ方法が分からない場合は、[system関数](#practicalusesystem)を使うこと(セキュリティを考えることが必須になる)。  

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

※バックティックというのが正解なのか？  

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
また、[オブジェクト指向プログラミング](#practicaluseObjectorientation)では、[クラス](#objectorientedPerl4894713004oneClass)とも言う。  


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
		my $arg = shift;
		$hoge = $arg if $arg;
		say "$hoge";
	}
}
    #say "$hoge";
    #	出力結果：Global symbol "$hoge" requires explicit package name (did you forget to declare "my $hoge"?) at クロージャの基本.pl line 13.
    #			Execution of クロージャの基本.pl aborted due to compilation errors.

&sample();			# borhogebar
&sample('hogeArg');	# hogeArg
&sample();			# hogeArg	←☆前回の引き数値を保持しているのが分かる。
```

要は、関数外での変数利用は、関数内からのみにすることがクロージャの役割と言うこと。  
それをするためには、ブロックで囲む必要があると言うこと。  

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
	my $hoge = 1 + $_[0];	# 本来は1度のみ実行される処理。
	return sub {
		$hoge += $_[0];	# 変数への加算(絶えず呼び出される処理)
	};
}
my $func = &closure(1);	# リファレンス関数の取得。
say &closure();
	# 出力結果：CODE(0x12b027960)

say &closure->();	# 1
	# 出力結果：1

say &closure->(0);	# 1+0	←☆普通に関数を呼び出した場合、クロージャの意味がない(引数を保存しない)。
	# 出力結果：1	←☆2になると思ったが、ならず(単発呼び出しであるため、$hogeには1のみが入っている。それを今回受け取る)。

say &closure->(100);	# 1+100
	# 出力結果：101

say &closure->(1);	# 1+1
	# 出力結果：2

say "上記は、全て単発呼び出しになっている。以下は、変数を使い回している(変数への加算が行われている)。";

say $func->(111);	# 1+1+111
	# 出力結果：113	←☆223になると思っていた。しかし、リファレンス関数を作成したときの引数を1度保存しただけで、それ以降は、$hoge変数の宣言がなく、無名関数内の計算結果のみが返ってくるだけだ。

say $func->(5);	# (1+1+111)+5
	# 出力結果：118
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

<a name="practicalusecpanm"></a>
<details><summary>応用知識-CPANM(モジュール利用)</summary>

※[cpan](#practicalusecpan)は古いため、使わないようにすること。  
ただし、cpanで導入済みのモジュールがあるため、それらは[アップグレード](#practicalusecpan_cpanupgrade)する必要がある。  
※cpanを使わない理由は、アンインストール方法が分からないため(コマンドを駆使すれば可能だが、めんどくさい)。  

* 目次  
  * [CPANMでのモジュールインストール](#practicalusecpanm_install)  
  * [CPANMそのもののアップグレード](#practicalusecpanm_cpanupgrade)  
  * [CPANM経由モジュールのアップデート](#practicalusecpanm_update)  
  * [CPANMでのモジュールアンインストール](#practicalusecpanm_uninstall)  

<a name="practicalusecpanm_install"></a>
#### CPANからモジュールのインストール方法。

以下、実際のインストール作業。
```terminal
$ cpanm LWP::UserAgent
--> Working on LWP::UserAgent
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/libwww-perl-6.77.tar.gz ... OK
Configuring libwww-perl-6.77 ... OK
　　　略
--> Working on Test::RequiresInternet
Fetching http://www.cpan.org/authors/id/M/MA/MALLEN/Test-RequiresInternet-0.05.tar.gz ... OK
Configuring Test-RequiresInternet-0.05 ... OK
Building and testing Test-RequiresInternet-0.05 ... OK
Successfully installed Test-RequiresInternet-0.05
Building and testing libwww-perl-6.77 ... OK
Successfully installed libwww-perl-6.77
18 distributions installed
$
```
インストールができない場合、30分間接続を試みるが、それでも失敗するようならばタイムアウトとして終了する。  
`! Timed out (> 1800s). Use --verbose to retry.`  


<details><summary>手動インストール</summary>

    $ wget2 http://www.cpan.org/authors/id/O/OA/OALDERS/LWP-Protocol-https-6.14.tar.gz	←☆取得。
    LWP-Protocol-https-6 100% [=============>]   32.92K    --.-KB/s
                              [Files: 1  Bytes: 32.92K [272.09KB/s] Redirects: 0  Todo: 0  Errors: 0                                                                         ]
    $ ll LWP-Protocol-https-6.14.tar.gz
    -rw-r--r--  1 asakunotomohiro  staff  33714  3 11 10:09 LWP-Protocol-https-6.14.tar.gz
    $ tar -xvf LWP-Protocol-https-6.14.tar.gz	←☆解凍。
    x LWP-Protocol-https-6.14/
    x LWP-Protocol-https-6.14/perlcriticrc
    x LWP-Protocol-https-6.14/tidyall.ini
    x LWP-Protocol-https-6.14/t/
    x LWP-Protocol-https-6.14/lib/LWP/Protocol/
        略。
    x LWP-Protocol-https-6.14/lib/LWP/Protocol/https.pm
    x LWP-Protocol-https-6.14/Changes
    $ cd LWP-Protocol-https-6.14
    $ perl Makefile.PL	←☆これは何？
    Checking if your kit is complete...
    Looks good
    Warning: prerequisite IO::Socket::SSL 1.970 not found.
    Warning: prerequisite IO::Socket::SSL::Utils 0 not found.
    Generating a Unix-style Makefile
    Writing Makefile for LWP::Protocol::https
    Writing MYMETA.yml and MYMETA.json
    $ make	←☆準備？
    cp lib/LWP/Protocol/https.pm blib/lib/LWP/Protocol/https.pm
    Manifying 1 pod document
    $ make test	←☆何のテスト？
    PERL_DL_NONLAZY=1 "/opt/homebrew/Cellar/perl/5.38.2_1/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
    t/00-report-prereqs.t .. #
    # Versions for all modules listed in MYMETA.json (including optional ones):
    #
    # === Configure Requires ===
    #
    #     Module                  Want     Have
    #     ------------------- -------- --------
    #     ExtUtils::MakeMaker      any     7.70
    #     perl                5.008001 5.038002
    #
    # === Configure Suggests ===
    #
    #     Module      Want Have
    #     -------- ------- ----
    #     JSON::PP 2.27300 4.16
    #
    # === Build Requires ===
    #
    #     Module              Want Have
    #     ------------------- ---- ----
    #     ExtUtils::MakeMaker  any 7.70
    #
    # === Test Requires ===
    #
    #     Module                     Want     Have
    #     ---------------------- -------- --------
    #     ExtUtils::MakeMaker         any     7.70
    #     File::Spec                  any     3.88
    #     File::Temp                  any   0.2311
    #     IO::Select                  any     1.55
    #     IO::Socket::INET            any     1.55
    #     IO::Socket::SSL           1.970  missing
    #     IO::Socket::SSL::Utils      any  missing
    #     LWP::UserAgent             6.06     6.77
    #     Socket                      any    2.038
    #     Test::More                 0.96 1.302199
    #     Test::Needs            0.002010 0.002010
    #     Test::RequiresInternet      any     0.05
    #     perl                   5.008001 5.038002
    #     warnings                    any     1.65
    #
    # === Test Recommends ===
    #
    #     Module         Want     Have
    #     ---------- -------- --------
    #     CPAN::Meta 2.120900 2.150010
    #
    # === Runtime Requires ===
    #
    #     Module                  Want     Have
    #     ------------------- -------- --------
    #     IO::Socket::SSL        1.970  missing
    #     LWP::Protocol::http      any     6.77
    #     LWP::UserAgent          6.06     6.77
    #     Net::HTTPS                 6     6.23
    #     base                     any     2.27
    #     perl                5.008001 5.038002
    #     strict                   any     1.12
    #
    # === Other Modules ===
    #
    #     Module      Have
    #     ----------- ----
    #     Net::SSLeay 1.94
    #
    t/00-report-prereqs.t .. 1/1 #
    # *** WARNING WARNING WARNING WARNING WARNING WARNING WARNING WARNING ***	←☆インストール前提モジュールだったのか？
    #
    # The following REQUIRED prerequisites were not satisfied:
    #
    # IO::Socket::SSL is not installed (version '1.970' required)
    # IO::Socket::SSL::Utils is not installed (any version required)
    # IO::Socket::SSL is not installed (version '1.970' required)
    #
    t/00-report-prereqs.t .. ok
        略。
    Result: FAIL
    Failed 3/4 test programs. 2/3 subtests failed.
    make: *** [test_dynamic] Error 2
    $ make install	←☆インストール。
    Manifying 1 pod document
    Installing /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/https.pm
    Installing /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Protocol::https.3
    Appending installation info to /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/5.38/darwin-thread-multi-2level/perllocal.pod
    $ echo $?
    0
    $

成功しているのに、~~認識してくれていないぞ？~~  
何度かインストールを重ねたら認識してくれた。  
どういうこと？  

</details>

[応用知識の目次に戻る](#appliedknowledgeContents)  


<a name="practicalusecpanm_cpanupgrade"></a>
#### CPANMそのもののアップグレード

以下、アップグレード実施。
```terminal
$ cpanm --self-upgrade
It appears your cpanm executable was installed via `perlbrew install-cpanm`.
cpanm --self-upgrade won't upgrade the version of cpanm you're running.

Run the following command to get it upgraded.

  perlbrew install-cpanm

$ perlbrew install-cpanm	←☆実施。

/Users/asakunotomohiro/perl5/perlbrew/bin/cpanm already exists, are you sure to override ? [y/N] [N] y

cpanm is installed to

    /Users/asakunotomohiro/perl5/perlbrew/bin/cpanm

$
```
私の場合は、**perlbrew**からインストールしたことにより、インストールし直すことで最新化するようだ。  
わざわざインストール手段を教えてくれるとは思わなかった。  

[応用知識の目次に戻る](#appliedknowledgeContents)  


<a name="practicalusecpan_update"></a>
#### CPANからのモジュールをアップデート。

以下、アップデート方法。
```terminal
$ cpanm LWP::UserAgent	←☆何も考えずにモジュール名を指定することで、最新版を取得するようだ。
LWP::UserAgent is up to date. (6.77)
$
```

<details><summary>ちなみに、インストールし直し。</summary>

アップデートをするはずが、何を勘違いしたのか、アンインストールを先にしてしまった。  
そのため、アップデートを試すためにインストールしたのだが、1回目のインストールより、2回目のインストールの方がログの出方が少ないため、まだ何かしら残骸が端末に残ったままなのを予想している。  

以下、インストール実施(2回目)。
```terminal
$ cpanm LWP::UserAgent
--> Working on LWP::UserAgent
Fetching http://www.cpan.org/authors/id/O/OA/OALDERS/libwww-perl-6.77.tar.gz ... OK
Configuring libwww-perl-6.77 ... OK
Building and testing libwww-perl-6.77 ... OK
Successfully installed libwww-perl-6.77
1 distribution installed
$
```

</details>

<a name="practicalusecpanm_uninstall"></a>
#### CPANMからモジュールのアンインストール方法。

以下、アンインストール方法。
```terminal
$ cpanm --uninstall LWP::UserAgent
LWP::UserAgent contains the following files:

  /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-download
  /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-dump
  /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-mirror
  /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-request
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Authen/Basic.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Authen/Digest.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Authen/Ntlm.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/ConnCache.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Debug.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Debug/TraceHTTP.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/DebugFile.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/MemberMixin.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/cpan.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/data.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/file.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/ftp.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/gopher.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/http.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/loopback.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/mailto.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/nntp.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/nogo.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/RobotUA.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Simple.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/UserAgent.pm
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/lwpcook.pod
  /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/lwptut.pod
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-download.1
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-dump.1
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-mirror.1
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-request.1
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Authen::Ntlm.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::ConnCache.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Debug.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::MemberMixin.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Protocol.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::RobotUA.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Simple.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::UserAgent.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/lwpcook.3
  /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/lwptut.3

Are you sure you want to uninstall LWP::UserAgent? [y] y

Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-download
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-dump
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-mirror
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/bin/lwp-request
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Authen/Basic.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Authen/Digest.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Authen/Ntlm.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/ConnCache.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Debug.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Debug/TraceHTTP.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/DebugFile.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/MemberMixin.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/cpan.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/data.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/file.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/ftp.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/gopher.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/http.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/loopback.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/mailto.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/nntp.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Protocol/nogo.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/RobotUA.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/Simple.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/LWP/UserAgent.pm
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/lwpcook.pod
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/lwptut.pod
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-download.1
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-dump.1
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-mirror.1
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man1/lwp-request.1
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Authen::Ntlm.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::ConnCache.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Debug.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::MemberMixin.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Protocol.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::RobotUA.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::Simple.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/LWP::UserAgent.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/lwpcook.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/share/man/man3/lwptut.3
Unlink: /opt/homebrew/Cellar/perl/5.38.2_1/lib/perl5/site_perl/5.38/darwin-thread-multi-2level/auto/LWP/.packlist

Successfully uninstalled LWP::UserAgent
$
```
よく分からないが、関係ない(指定していない)モジュールまで消していないか？  
依存関係を巻き込んでの削除なのか・・・ありがた迷惑になるかな。  
そんなことはないのか、もし、消さないモジュールが必要としている場合は消さないはず・・・検証方法思いつかないが(思いつくがめんどくさいので後回し)。  
todo: 検証。  

[応用知識の目次に戻る](#appliedknowledgeContents)  


</details>

<a name="practicalusecpan"></a>
<details><summary>応用知識-CPAN(モジュール利用)</summary>

**cpan**コマンドより、[**cpanm**](#practicalusecpanm)の方がよかった。  
ただし、cpanで導入済みのモジュールがあるため、それらは[アップグレード](#practicalusecpan_cpanupgrade)する必要がある。  

[CPAN](https://www.cpan.org)から欲しいモジュールを探す。  
[meta-CPAN](https://metacpan.org)というのもある。  
また、サンプルスクリプトなどもあるようだ。  

* 目次  
  * [CPANでのモジュールインストール](#practicalusecpan_install)  
  * [CPANそのもののアップグレード](#practicalusecpan_cpanupgrade)  
  * [CPAN経由モジュールのアップデート](#practicalusecpan_update)  
  * [CPANでのモジュールアンインストール](#practicalusecpan_uninstall)  

<a name="practicalusecpan_install"></a>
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
Terminal does not support AddHistory.	←☆これは何？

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
簡単に終わった~~が、インストールしたことをどのように検証すればいいのだろう~~。  
~~インストール失敗~~。  

<a name="practicalusecpan_verification"></a>
<details><summary>モジュール導入済みの確認方法</summary>

以下、検証用のPerlプログラム。
```perl
#err	use LWP::UserAgent;

# モジュールが導入されているか確認する。
my $module_name = "Text::Balanced";

# 指定されたモジュールをロードしてエラーが発生した場合には、モジュールが存在しないと判断します
eval "use $module_name qw(extract_bracketed)";
if ($@) {
	print "モジュール('$module_name')未導入。\n";
} else {
	print "モジュール('$module_name')導入済み。\n";
}
```
出力結果：`モジュール('Text::Balanced')導入済み。`  

以下、未導入モジュール時のプログラム。
```perl
# モジュールが導入されているか確認する。
my $module_name = "Term::ReadLine::Perl";

# 指定されたモジュールをロードしてエラーが発生した場合には、モジュールが存在しないと判断します
eval "use $module_name";
if ($@) {
	print "モジュール('$module_name')未導入。\n";
} else {
	print "モジュール('$module_name')導入済み。\n";
}
```
出力結果：`モジュール('Term::ReadLine::Perl')未導入。`  

</details>

[応用知識の目次に戻る](#appliedknowledgeContents)  

<a name="practicalusecpan_cpanupgrade"></a>
#### CPANそのもののアップグレード
モジュールの管理ツール(CPAN)のアップグレード方法について。  

以下、アップグレード実施。
```terminal
$ perlbrew install-cpanm

cpanm is installed to

    /Users/asakunotomohiro/perl5/perlbrew/bin/cpanm

$ ll /Users/asakunotomohiro/perl5/perlbrew/bin/cpanm
-rwxr-xr-x  1 asakunotomohiro  staff  302419  5 11 23:27 /Users/asakunotomohiro/perl5/perlbrew/bin/cpanm*
$ date
2024年 5月11日 土曜日 23時27分29秒 JST
$
```
本当にアップグレードできたのか？  
この表記は新規インストールじゃないのか？  


[応用知識の目次に戻る](#appliedknowledgeContents)  

<a name="practicalusecpan_update"></a>
#### CPANからのモジュールをアップデート。

以下、アップデート方法。
```terminal
$ perl -MCPAN -e shell
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.36)
Enter 'h' for help.

cpan[1]> upgrade Text::Balanced
Reading '/Users/asakunotomohiro/.cpan/Metadata'
  Database was generated on Sat, 11 May 2024 12:52:42 GMT
All modules are up to date for Text::Balanced

cpan[2]> q
Terminal does not support GetHistory.
Lockfile removed.
$ date
2024年 5月11日 土曜日 23時47分03秒 JST
$
```

[応用知識の目次に戻る](#appliedknowledgeContents)  


<a name="practicalusecpan_uninstall"></a>
#### CPANからモジュールのアンインストール方法。

<details><summary>cpanでのアンインストール失敗</summary>

```terminal
$ perl -MCPAN -e shell
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.36)
Enter 'h' for help.

cpan[1]> uninstall Text::Balanced
Unknown shell command 'uninstall'. Type ? for help.

cpan[2]> q
Terminal does not support GetHistory.
Lockfile removed.
$
```
そんなコマンドないと言われてしまった。  

</details>

<details><summary>cpanmでのアンインストール失敗</summary>

```terminal
$ cpan
Loading internal logger. Log::Log4perl recommended for better logging
Terminal does not support AddHistory.

To fix that, maybe try>  install Term::ReadLine::Perl


cpan shell -- CPAN exploration and modules installation (v2.36)
Enter 'h' for help.

cpan[1]> i Text::Balanced
Reading '/Users/asakunotomohiro/.cpan/Metadata'
  Database was generated on Sat, 11 May 2024 12:52:42 GMT
Module id = Text::Balanced
    CPAN_USERID  SHAY (Steve Hay <shay@cpan.org>)
    CPAN_VERSION 2.06
    CPAN_FILE    S/SH/SHAY/Text-Balanced-2.06.tar.gz
    UPLOAD_DATE  2022-06-05
    MANPAGE      Text::Balanced - Extract delimited text sequences from strings.
    INST_FILE    /opt/homebrew/opt/perl/lib/perl5/5.38/Text/Balanced.pm
    INST_VERSION 2.06


cpan[2]> q
Terminal does not support GetHistory.
Lockfile removed.
$ cpanm -L local -U Text::Balanced
! Text::Balanced is not found in the following directories and can't be uninstalled.

  /Users/asakunotomohiro/local/lib/perl5/darwin-thread-multi-2level  	←☆なぜ上記とPathが異なる？
  /Users/asakunotomohiro/local/lib/perl5

$
```
cpanとcpanmは互換性がない？  
[cpanm](#practicalusecpanm)を使う方がいいようだな。  

</details>

[応用知識の目次に戻る](#appliedknowledgeContents)  

</details>

<a name="practicaluseblessoperator"></a>
<details><summary>応用知識-Bless演算子</summary>

todo:
いずれ、演算子を1つにまとめる。  

オブジェクトはリファレンスであるが、リファレンスはオブジェクトとは限らない。  
実体(リファレント)が所属するパッケージに紐付けることにより、リファレンスはオブジェクトとして動作する。  
これをブレスと呼ぶ。  
紐付けは、パッケージに実体を記載することではなく、そのままブレス演算子を使うことを指す。  

様式：
[`bless(リファレンス)`](https://perldoc.jp/func/bless)  
`bless(リファレンス, リファレントに紐付くパッケージ)`  
※第2引数を省略した場合、カレントパッケージがブレスされる。  
第1引数には、変数・配列・関数・ハッシュ・型グロブなどありとあらゆるものを指定できる。  

以下、参考プログラム。
```perl
package blessTest;
use v5.24;

sub respiration() {
	my $breath = ['本日は', '晴天なり。'];	# 無名配列リファレンス。
	bless $breath, "blessTest";
	#bless $breath;	#	上記と同じ結果(オブジェクト指向プログラミングでは、異なる結果になることだろう)。

	return $breath;
}

package blessTest::main;
my $scalar = blessTest->respiration();
say $scalar->[0];	# 本日は
say $scalar->[1];	# 晴天なり。
say $scalar;	# blessTest=ARRAY(0x7f9f7f803448)
say ref $scalar;	# blessTest	←☆パッケージ名が得られる(オブジェクト指向をするからには、得てはならない)。
```
blessされるのはリファレンスが指しているデータである。  

ブレスが何かを知りたいのに、ブレスという言葉を使って解説しているという・・・。  

<details><summary>継承として使っている？</summary>

bless全く使っておらず、無関係だと思っていたが、使っているようだ。  
再調査が必要。  

以下、応用例）
```perl
use v5.24;

package boo;
sub respiration() {
	my $breath = ['本日は', '晴天なり。', ];	# 無名配列リファレンス

	return $breath;
}

package bar;
sub respiration() {
	my $breath = ['today', '20220127', ];	# 無名配列リファレンス

	return $breath;
}

package main;
sub respiration() {
	my $class = shift;
	my $breath = [];	# 無名配列リファレンス
	bless $breath, $class;	# 指定パッケージに$breath変数を紐付けている(逆か？)。$breath変数を指定パッケージに紐付けている？

	return $breath;
}
my $scalar = &respiration('boo');	←☆この処理が、mainクラス内の関数を呼び出し、そこで外部のクラスに紐付けているのだろう。
                # そのため、この呼び出し方の場合は、必ずmainクラス内に関数を作成する必要が出てくる。
                # 逆に言えば、この呼び出し方をするからこそ、blessが役に立つ。
say $scalar->respiration->[0];	# 本日は
say $scalar->respiration->[1];	# 晴天なり。
my $scalar = respiration boo;	# 上記の別の記述方法。
say $$scalar[0];	# 本日は
say $scalar->[1];	# 晴天なり。

my $scalar = &respiration('bar');
say $scalar->respiration->[0];	# today
say $scalar->respiration->[1];	# 20220127
```
mainパッケージ内の関数を呼び出すときに、パッケージ(クラス)名を渡し、その結果からパッケージに紐付いた関数を呼び出している。  
これこそが、blessを利用した醍醐味なのだろう。  
そして、ここからオブジェクト指向プログラミングに発展していく・・・はず。  

</details>

<details><summary>パッケージ名の指定間違いによるエラー。</summary>

以下、存在しないパッケージ名を指定した場合の結果。
```perl
use v5.24;

package test;
sub respiration() {
	my $breath = ['test', 'テスト', ];
}

package main;
sub respiration() {
	my $class = shift;
	my $breath = [];	# 無名配列リファレンス
	bless $breath, $class;

	return $breath;
}
my $scalar = &respiration('hoge');	←☆この時点ではエラーにならない。
say $scalar->respiration->[0];	# Can't locate object method "respiration" via package "hoge" at 複数のパッケージを跨ぐ場合のbless利用.pl line 17.

my $scalar = &respiration('test');	←☆今回の使い方として、この呼び出し方が正解。
say $scalar->respiration->[0];	# test
say $scalar->respiration->[1];	# テスト

my $scalar = respiration test;	←☆この呼び出し方では、blessが無関係になってくる。
say $scalar->[0];	# test
say $scalar->[1];	# テスト
```
当たり前だが、エラーになる。  
しかし、宣言時ではなく、呼び出し時にエラーになる。  

</details>

</details>

<a name="practicalusetiemagically"></a>
<details><summary>応用知識-tie演算子(タイ変数・タイ関数)</summary>

todo:
いずれ、演算子を1つにまとめる。  

そもそも、検索に掛けるための単語ではない。  
**タイム**や**ネクタイ**って・・・。  
そんなの求めていない。  
しかし、ネクタイを付けることで、紳士に見せかけることができるように、今回のタイ変数を使うことで、変数を欺くことができるのも事実だ。  


<a name="practicalusetiemagicallytiefuncparlance"></a>
### 用語-[タイ関数](https://perldoc.jp/func/tie#tie32VARIABLE44CLASSNAME44LIST)
tie関数を利用し、変数(スカラー)・配列・ハッシュ・ファイルハンドルを適切な名前の関数(メソッド)があるパッケージ(クラス)に結びつけることにより、これら(変数・配列・ハッシュ・ファイルハンドルをまとめて変数と呼ぶ)に対する通常利用を横取りし、エミュレートすることができる・・・とのこと。  
エミュレートって何？  
横取りした変数のことをタイ変数(**tied variable**)と言う。  

* 種類  
  * [スカラー(変数)](#practicalusetiemagicallytievariableparlance)  
    **$!** のようなマジック変数を自作できる。  
  * [配列](#practicalusetiemagicallytiearrangementTie)  
  * [ハッシュ](#practicalusetiemagicallytiemishmash)  
  * [ファイルハンドル](#practicalusetiemagicallytienamegivenconnection)  

様式：
`$newオブジェクト = tie 変数名, パッケージ名, リスト;`
により、変数をパッケージに紐付けることができる。  
変数を呼び出すことで、パッケージ内の関数を呼び出すことができる。  
そして、以下を用いて破棄できる(使い方を間違えた場合破棄に[失敗](#practicalusetiemagicallytieuntiepitfall)する)。  
`untie $変数名;`  

それは、[bless演算子](#practicaluseblessoperator)のようだが、違うのは、今回変数をブレスすると言うこと。  
Blessの場合は、オブジェクトリファレンスを取る。  
また、tieブレスできない関数がある。  

そして、tieブレスでは、引数を渡せる。  
これは、コンストラクタ(**new**生成が一般)と同じ扱いをしているためでもある。  
リスト部分に引数を与えるのだが、このリストは、、、（調査中）。  
変数の型(スカラー・配列・ハッシュ・ファイルハンドル)に応じて、**TIESCALAR**・**TIEARRAY**・**TIEHASH**・**TIEHANDLE**のいずれかが決まる。  

tie変数にあらかじめ組み込まれている変数は、大文字で定義されている(**FETCH**・**STORE**など)。  
ちなみに、組み込み演算子やプラグマの場合は、すべて小文字で定義されている。  


<a name="practicalusetiemagicallytieuntiepitfall"></a>
### untieの落とし穴。
todo:
要調査。  


<a name="practicalusetiemagicallytievariableparlance"></a>
### スカラーのタイ変数
スカラーのタイ変数実装には、**TIESCALAR**・**FETCH**・**STORE**を定義する必要がある。  

* 挙動  
  1. スカラー変数をtieで結びつける。  
  1. その時に、TIESCALARが呼び出される。  

  1. タイ変数の値を取得する場合、FETCHが呼び出される(この関数定義は必須のようだ)。  
  1. タイ変数に値を代入する場合、STOREが呼び出される(この関数定義は必須のようだ)。  
  1. tie関数が最初に返したオブジェクトを持っている場合への取得・代入では、FETCH・STOREが呼び出されない。  
     [`$これ = tie $変数名, パッケージ名, リスト`](#practicalusetiemagicallytievariableparlancecopy)  

  1. タイされているオブジェクトの消滅時に、DESTROYメソッドが呼ばれる。  
     もしくは、untie関数で消滅させるときにもDESTROYメソッドが呼び出されるが、untie関数で消滅させることができるのは、指定したオブジェクトだけになるため、他に生き残っている場合は、DESTROYメソッドの呼び出しは発生しない。  

  1. **Tie::Scalar**モジュールには、**Tie::Scalar**及び**Tie::StdScalar**が含まれている。  
     手の込んだことをしない場合は、このモジュールを使うのがいい。  
     しかし、冒頭の3種類のメソッド定義は必須であり、省略できない。  


<a name="practicalusetiemagicallytievariableparlancetiescalar"></a>
以下、スカラーのタイ変数用プログラム。
```perl
use v5.24;

package tieClass;
sub TIESCALAR() {
	my $pkg = shift;	# 第1引数：パッケージ名
	my $self;

	bless \$self, $pkg;
}

sub STORE() {
	${$_[0]} = $_[1];	# 何も変更せずに代入する(この代入方法は何？)。
						# 解：スカラー変数のリファレンス扱い。
	${$_[0]} = "[${$_[0]}]";	# 改造。
}

sub FETCH() {
	my $self = shift;
	sprintf "<%s>", ${$self};	# ここでもリファレンス変数として扱う必要がある。
}

package main;
sub main() {
	tie my $tieVariable , "tieClass";
	$tieVariable = '本日は';
	$tieVariable .= '晴天なり。';	# ここで変数への代入だけでなく、取り出しも発生しているようだ。
	say $tieVariable;	# <[<[本日は]>晴天なり。]>
}
main();
```

<a name="practicalusetiemagicallytievariableparlancecopy"></a>
以下、スカラーのタイ変数をコピーするプログラム。
```perl
use v5.24;

package tieClass;
sub TIESCALAR() {
	bless \my $self, shift;
}

sub output() {
	return 'output関数';
}

sub STORE() {
	my $store = $_[1];
	${$_[0]} = "[$store]";
}

sub FETCH() {
	sprintf "<%s>", ${ my $self = shift};
}

package main;
sub main() {
	my $tieCopy = tie my $tieVariable , "tieClass";
	$tieVariable = '本日は';
	$tieVariable .= '晴天なり。';
	say $tieVariable;	# <[<[本日は]>晴天なり。]>
	my $copy = $tieVariable;	# 変数から値を取り出す。
	say $copy;			# <[<[本日は]>晴天なり。]>
	my $copy = $tieCopy;		# オブジェクト自体をコピー。
	say $copy;			# tieClass=SCALAR(0x7fc4e5006298)
	say $copy->FETCH();	# <[<[本日は]>晴天なり。]>
	say $copy->output();	# output関数	←☆$tieVariable変数からの呼び出し方法が分からない。

	say "クラス内の関数を直接呼び出す：" . tieClass::output;	# クラス内の関数を直接呼び出す：output関数
}
main();
```

<a name="practicalusetiemagicallytievariableparlancesimplecount"></a>
以下、簡易カウンタ。
```perl
use v5.24;

package tieClass;
sub TIESCALAR() {
	my ($pkg, $self) = @_;
	$self = 0 unless defined $self;
	bless \$self=>$pkg;
}

sub STORE() {
	${$_[0]} = $_[1];
}

sub FETCH() {
	++${ $_[0] };
}

package main;
sub main() {
	my $tieCopy = tie my $tieVariable , "tieClass", 44016164327;
	foreach my $value ( qw(本日は 晴天なり。 就職活動 頑張るなり。) ) {
		say "$tieVariable\t$value";
	}
}
main();
```

以下、出力結果。
```terminal
44016164328	本日は
44016164329	晴天なり。
44016164330	就職活動
44016164331	頑張るなり。
```
賃金未払いで頑張れるわけないだろうに・・・。  
どうせぇと・・・(辞めたから問題ないが、、、問題はあるが、、、あぁ)。  

<a name="practicalusetiemagicallytievariableparlancedefault"></a>
[デフォルト変数(`$_`)](#variable変数)を消し去るには、`no Underscore;`を実行する必要がある。  
しかし、私の環境ではエラーが発生した。  
どうすればいい？  
**Can't locate Underscore.pm in @INC (you may need to install the Underscore module) (@INC contains: darwin-2level 5.34.0) at XXXX.pl line xx.**  
明らかに使えないよね。  
どういうこと？  


<a name="practicalusetiemagicallytiearrangementTie"></a>
### 配列のタイ変数
配列のタイ変数実装には、[**TIEARRAY**](#practicalusetiemagicallytiearrangementTiemethodtiearray)・[**FETCH**](#practicalusetiemagicallytiearrangementTiemethodfetch)・[**STORE**](#practicalusetiemagicallytiearrangementTiemethodstore)を定義する必要がある。  
また、汎用性を高めるにためにも **$#array** ・**scalar(@array)** が使えるような下地作りが必要になる。  
そのためには、[**STORESIZE**](#practicalusetiemagicallytiearrangementTiemethodstoresize)・[**FETCHSIZE**](#practicalusetiemagicallytiearrangementTiemethodfetchsize)を定義する。  
そして、配列内の削除には[**CLEAR**](#practicalusetiemagicallytiearrangementTiemethodclear)、さらに配列拡張に[**EXTEND**](#practicalusetiemagicallytiearrangementTiemethodextend)を起動できるようにする。  
それらは、[メソッド](#practicalusetiemagicallytiearrangementTiemethod)にて対応する。  

タイ配列に対応するには、[**POP**](#practicalusetiemagicallytiearrangementTiemethodpop)・[**PUSH**](#practicalusetiemagicallytiearrangementTiemethodpush)・[**SHIFT**](#practicalusetiemagicallytiearrangementTiemethodshift)・[**UNSHIFT**](#practicalusetiemagicallytiearrangementTiemethodunshift)・[**SPLICE**](#practicalusetiemagicallytiearrangementTiemethodsplice)・[**DELETE**](#practicalusetiemagicallytiearrangementTiemethoddelete)・[**EXISTS**](#practicalusetiemagicallytiearrangementTiemethodexists)らの定義も必要になる。
前半五つは、**Tie::Array**クラスを用いることで**FETCH**・**STORE**が補う。  
それらは、[メソッド](#practicalusetiemagicallytiearrangementTiemethod)にて対応する。  

もうひとつの**Tie::StdArray**クラスは、通常配列を含むことを前提とした作りになっている。  
そのため、独自に作りたい関数(メソッド)のみを作れば良いことになる。  

<a name="practicalusetiemagicallytiearrangementTiesample"></a>
以下、参考プログラム）
```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub STORE() {
	# 配列への初期化は、一度に代入するのではなく、個数分ループして1つづつ入れている？
	my $pkg = shift;	# パッケージ(要素値？)。	ref $pkg == sample
	my $self = shift;	# 配列(添え字？)。
	my $value = shift;	# 引数(要素値)。
	if( $value =~ /[a-zA-Z]+/ ) {
		$pkg->[ $self ] = "\U$value";	# 大文字化
	}
	else{
		# ここの処理をコメントアウトした場合、配列内に代入しない部分がundefになってしまう(なぜ？)。
		$pkg->[ $self ] = "$value";	# アルファベット以外の場合は、そのまま代入。
	}
}

sub FETCH() {
	my $pkg = shift;
	my $self = shift;
	$pkg->[ $self ];
}

package main;
sub main() {
	tie my @word, "sample";
	@word = qw( today 20220131 本日は晴天なり。 hello world . );
	say "@word";	# TODAY 20220131 本日は晴天なり。 HELLO WORLD .
	push @word, 'we are';	# この追加方法では、STORE関数を呼び出さないようだ(当然か)。
	say "@word";	# TODAY 20220131 本日は晴天なり。 HELLO WORLD . we are
	$word[$#word] = 'the world';	# 通常追加になるため、STORE関数を呼び出すようだ。
	say "@word";	# TODAY 20220131 本日は晴天なり。 HELLO WORLD . THE WORLD
	push @word, 'small talk';
	say pop @word;	# これもPushと同じで、FETCH関数の影響を受けない。
}

main();
```
パッケージ内の先頭に、`our @ISA = 'Tie::StdArray';`を付けているが、もし付けない場合、コンストラクタが定義されていないことでエラーになる。  


<a name="practicalusetiemagicallytiearrangementTiemethod"></a>
#### 配列のタイ変数用メソッド

* メソッドの種類。  
  * [`パッケージ(クラス)名->TIEARRAY(リスト)`](#practicalusetiemagicallytiearrangementTiemethodtiearray)  
    コンストラクタ  
    ブレス済みのリファレンスを返す(型不問)。  
  * [`オブジェクト名->FETCH(添え字)`](#practicalusetiemagicallytiearrangementTiemethodfetch)  
    配列内の要素を読み出し。  
  * [`オブジェクト名->STORE(添え字, 値)`](#practicalusetiemagicallytiearrangementTiemethodstore)  
    要素を配列に格納。  
  * [`オブジェクト名->DESTROY`](#practicalusetiemagicallytiearrangementTiemethoddestroy)  
    オブジェクト消滅時に呼び出される。  
  * [`オブジェクト名->FETCHSIZE`](#practicalusetiemagicallytiearrangementTiemethodfetchsize)  
    要素の個数を返す。  
    **scalar(@array)** と等価。  
    もしくは、 **$#array+1**と等しい。  
  * [`オブジェクト名->STORESIZE(拡張数)`](#practicalusetiemagicallytiearrangementTiemethodstoresize)  
    要素の個数を指定数に変更する。  
    拡張だけでなく、縮むこともあり、その場合は後ろの要素が削除される。  
    拡張の場合は、新しい追加部分が未定義になっていること。  
  * [`オブジェクト名->EXTEND(拡張予定数)`](#practicalusetiemagicallytiearrangementTiemethodextend)  
    配列要素数が指定数にまで膨れ上がる可能性の通知を行う(誰に？)。  
  * [`オブジェクト名->EXISTS(添え字)`](#practicalusetiemagicallytiearrangementTiemethodexists)  
    添え字の要素値が存在するかを調べる。  
  * [`オブジェクト名->DELETE(添え字)`](#practicalusetiemagicallytiearrangementTiemethoddelete)  
    添え字の要素値を削除する。  
  * [`オブジェクト名->CLEAR`](#practicalusetiemagicallytiearrangementTiemethodclear)  
    配列を空にするときに必ず呼び出される。  
    その条件は、新規に代入が発生するとき。  
    また、undef値の代入では呼び出されない。  
  * [`オブジェクト名->PUSH(リスト)`](#practicalusetiemagicallytiearrangementTiemethodpush)  
    配列の末尾に追加する。  
  * [`オブジェクト名->UNSHIFT(リスト)`](#practicalusetiemagicallytiearrangementTiemethodunshift)  
    配列の先頭に追加する。  
  * [`オブジェクト名->POP`](#practicalusetiemagicallytiearrangementTiemethodpop)  
    最後の要素を取り出して返す(そのため、最後の要素は配列から消える)。  
  * [`オブジェクト名->SHIFT`](#practicalusetiemagicallytiearrangementTiemethodshift)  
    先頭の要素を取り出して返す(そのため、先頭の要素は配列から消える)。  
  * [`オブジェクト名->SPLICE(オフセット, 長さ, リスト)`](#practicalusetiemagicallytiearrangementTiemethodsplice)  
    普段から[splice関数](#practicaluseArrangement配列)を付かないのであれば、このメソッドを作成するのは無駄骨になる。  
    独自の拡張をせず、既存(**Tie::Array**)に身を委ねた方が良い。  


<a name="practicalusetiemagicallytiearrangementTiemethodtiearray"></a>
##### 配列のタイメソッド-TIEARRAY
※変数のタイ変数メソッドと同じ。  
基本は、コンストラクタであることに変わりは無い。  

今回は、配列ではなく、ハッシュリファレンスを用いることにする。  
※型不問の証明のため。  

以下、プログラム。
```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。	←☆コンストラクタで、これを定義しておく必要は無い。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,	←☆配列の添え字にあたる()。
			DATA  => [],		←☆無名配列リファレンスをハッシュ値で紐付けている。。
		}, $class;
            # 構造
            #   DATA[$index]
            #   DATA[0] = 'a'
            #   DATA[1] = 'b'
            #   DATA[2] = 'c'
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
            # 上記の構造を具体的にした代入。
            # 例）
            #   Hash_A[0] = 'a';
            #   Hash_A[1] = 'b';
            #   Hash_A[2] = 'c';
            # 1つのハッシュを起点に、配列への代入を行っている。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

package main;
sub main() {
	tie my @word, "sample", 3;
	# 以下、STOREとFETCHを未構築の状態。
	#$word[0] = '1番目の要素';
	#	Not an ARRAY reference at 配列のタイ変数.pl line 25.
	#$word{0} = '1番目の要素';
	#	Global symbol "%word" requires explicit package name (did you forget to declare "my %word"?) at 配列のタイ変数.pl line 40.
	#	Execution of 配列のタイ変数.pl aborted due to compilation errors.

	# 以下、STOREとFETCHを構築済み。
	$word[0] = '1番目の要素';
	#say "@word";	←☆これが出来ないのは致命的だよね。
	#	Not an ARRAY reference at Array.pm line 89.
	say $word[0];	# 1番目の要素
}

main();
```

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodfetch"></a>
##### 配列のタイメソッド-FETCH(引数：インデックス)
※変数のタイ変数メソッドと同じ([配列のタイ変数プログラム例に使用済み](#practicalusetiemagicallytiearrangementTiesample))。  
　他のプログラム例は、上記の[TIEARRAY](#practicalusetiemagicallytiearrangementTiemethodtiearray)にも記載済み。  

このメソッドの機能は、(配列の)タイ変数が呼び出されるたびに、ここのメソッドも呼び出される。  
※引数の0番目は、パッケージ名が格納されている。  

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodstore"></a>
##### 配列のタイメソッド-STORE(引数：インデックス, 値)
※変数のタイ変数メソッドと同じ([配列のタイ変数プログラム例に使用済み](#practicalusetiemagicallytiearrangementTiesample))。  
　他のプログラム例は、上記の[TIEARRAY](#practicalusetiemagicallytiearrangementTiemethodtiearray)にも記載済み。  

このメソッドの機能は、(配列の)タイ変数に書き出すたびに、ここのメソッドを呼び出す。  
※引数の0番目は、パッケージ名が格納されている。  

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethoddestroy"></a>
##### 配列のタイメソッド-DESTROY
基本的に、Perlは、ガーベージコレクション(略称**GC**と言うらしい)が備わっているため、このメソッドを使うことは稀。  
そして、[bless演算子](#objectorientedPerl4894713004oneDestructor)での呼び出し動作(挙動？)と異なる。  

使用例）
```perl
sub DESTROY() {
	say '指定配列破棄';
}
```
配列のタイ変数での破棄時に呼び出すのだが、手動で呼び出せないため、いつ呼ばれるのか分からない。  
むしろ、このメソッドを自作する必要が無いのも確かではあるが・・・。  
ファイルハンドルを閉じるときに必要？  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名

	# 以下、無名ハッシュリファレンスをブレスする。
	bless {
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub DESTROY() {
	say '指定配列破棄';
}

package main;
sub main() {
	tie my @word, "sample";

	# 以下、STOREとFETCHを構築済み。
	say $word[0];	# 空文字列(undef)
	$word[0] = '1番目の要素';
	say $word[0];	# 1番目の要素
	#@word = ('代入');
	#	Not an ARRAY reference at perlbrew/perls/perl-5.34.0/lib/5.34.0/Tie/Array.pm line 93.
	my @word = ('代入');
	say '配列に新規代入。';
	say $word[0];	# 代入
	say "@word";	# 代入
					# 指定配列破棄	←☆これが最後に出力される(どういうこと？)。
                                  # 配列への新規代入時に発生するとばかり思っていたぞ。
                                  # 要は、上記の代入時に破棄されていないということなのだろう。
                                  # ここのブロックから抜け出たときに破棄されているのが証明されている。
}
main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodfetchsize"></a>
##### 配列のタイメソッド-FETCHSIZE
タイ配列の要素数を扱う(返却する)。  
これは、**scalar(@配列名)**と等価であり、**$#配列名 + 1**と等しい。  

使用例）
```perl
sub FETCHSIZE() {
    # このメソッド内での加工はできない？
	my $pkg = shift;
	scalar @{$pkg};
}
```
文字列などを構築して返却したかったが、できなかった。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名

	# 以下、無名ハッシュリファレンスをブレスする。
	bless {
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub FETCHSIZE() {
	my $pkg = shift;

	scalar @{$pkg->{DATA}};
}

package main;
sub main() {
	tie my @word, "sample";

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';
	say "@word";	# 1番目の要素 2番目の要素	←☆この出力が出来るようになったのは、FETCHSIZEメソッドで対処したおかげ。
					# このメソッドがない場合、
					#	Not an ARRAY reference at perlbrew/perls/perl-5.34.0/lib/5.34.0/Tie/Array.pm line 89.
					# エラーが発生する。
	say scalar(@word);	# 2
	say $#word;	# 1
}

main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodstoresize"></a>
##### 配列のタイメソッド-STORESIZE(引数：指定数)
タイ配列の要素数を引数の個数に変更する。  
※引数の0番目は、パッケージ名が格納されている。  
難しい。  
ちょっと触っただけではこの[メソッド](https://perldoc.jp/docs/perl/5.34.0/perltie.pod)に触れることが出来ない。  

使用例）
```perl
sub STORESIZE() {
	my $pkg = shift;
	my $count = shift;

	say 'STORESIZE関数';
}
```
文字列などを構築して返却したかったが、できなかった。  
むしろ、呼び出し方が全く分からない。  
同じパッケージ内(例：`$pkg->STORESIZE(5);`)からは呼び出せるが、外部(例：`$word[0] = '代入';`)からは無理だった。  
では、配列への代入は無理だったため、パッケージ内から呼び出して使うのかもしれない。  

todo:
使い方を調べる(むしろ、フック条件を調べる)。  
※フックの言葉の使い方はあっているよね？  

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodextend"></a>
##### 配列のタイメソッド-EXTEND(引数：指定数)
このメソッドは普段[使わない](https://perldoc.jp/docs/perl/5.34.0/perltie.pod)そうだ。  
※引数の0番目は、パッケージ名が格納されている。  

> 配列の割り当てサイズがperlプログラマが配列サイズを検査して見える物よりも大きい可能性があるtie配列実装にのみ関係があります。  
> 多くのtie配列実装ではこれを実装する理由はありません。  

**注意**
> これをSTORESIZEと等価にするのは一般的に誤りです。
> Perlは時々、実際に配列のサイズを直接変更する目的なしにEXTENDを呼び出すことがあります。
> tie配列は、例えおそらくこのメソッドが実装されている場合ほど効率ではない場合でも、このメソッドがなにもしない場合正しく動作するべきです。  

todo:
使い方を調べる(呼び出し動作のきっかけが全く分からない)。  

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodexists"></a>
##### 配列のタイメソッド-EXISTS(引数：添え字番号)
タイ配列の指定添え字に、要素が存在するかどうかを調べるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

使用例）
```perl
sub EXISTS() {
	my $pkg = shift;
	my $index = shift;

	exists $pkg->[ $count ];
}
```
※**$pkg**に紐付くのが配列である前提の例。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;
our @ISA = ("Tie::Array");

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub EXISTS() {
	my $pkg = shift;
	my $index = shift;

	# returnで返すつもりだったが、文字列を返すことは出来なかった。
	# そのため、ここのメソッド内で文字列を出力することにした。
	if( exists $pkg->{DATA}[$index] ) {
		say "値あり[$pkg->{DATA}[$index]]";
	}
	else{
		say "値なし[---]";
	}
}

package main;
sub main() {
	tie my @word, "sample", 2;

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';

	exists $word[1];	# 値あり[2番目の要素]
	exists $word[2];	# 値なし[---]
}

main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethoddelete"></a>
##### 配列のタイメソッド-DELETE(引数：添え字番号)
タイ配列の指定添え字から要素を削除するメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

使用例）
```perl
sub DELETE() {
	my $pkg = shift;
	my $index = shift;

	delete $pkg->[$index];
}
```
プログラムの作りによっては、独自にこのメソッドを用いて削除させる必要がある。  
※今回、**$pkg**に紐付くのが配列である前提の例。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub DELETE() {
	my $pkg = shift;
	my $index = shift;

	if( exists $pkg->{DATA}[$index] ) {
		say "指定添え字の要素削除実施：[$pkg->{DATA}[$index]]";
	}

	delete $pkg->{DATA}[$index];
}

package main;
sub main() {
	tie my @word, "sample", 2;

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';

	say $word[1];		# 2番目の要素
	delete $word[1];	# 指定添え字の要素削除実施：[2番目の要素]
	say $word[1];		# 空文字列(undef)
}

main();
```
今回は、配列と言う名のハッシュを使っているため、今回のメソッドで削除する必要がある(独自に作らずに削除する場合エラーになる)。  

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodclear"></a>
##### 配列のタイメソッド-CLEAR
配列を空にするときに必ず呼び出される必須のメソッド。  
配列への新規代入(空リスト含む)時に呼び出される。  
また、undef関数を代入したときには、呼び出されないそうだ(そんなことなかったが？)。  

使用例）
```perl
sub CLEAR() {
	my $pkg = shift;

	$pkg->{DATA} = [];
}
```
初期化時に呼ばれるため、消去しているのか代入しているのか判断できかねるのが困る。  
※今回、**$pkg**に紐付くのが配列である前提の例。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub CLEAR() {
	my $pkg = shift;

	say "配列消去" if $pkg->{DATA} = [];
}

package main;
sub main() {
	tie my @word, "sample", 2;

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';

	say $word[1];	# 2番目の要素
	@word = [];		# 配列消去
	say $word[1];	# 空文字列(undef)
}

main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodpush"></a>
##### 配列のタイメソッド-PUSH(引数：要素's)
配列末尾にリスト要素を追加する。  
※引数の0番目は、パッケージ名が格納されている。  

使用例）
```perl
sub PUSH() {
	my $pkg = shift;

	push @$pkg, @_;
}
```
※今回、**$pkg**に紐付くのが配列である前提の例。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub PUSH() {
	my $pkg = shift;

	say "配列末尾追加" if push @{$pkg->{DATA}}, @_;
}

package main;
sub main() {
	tie my @word, "sample";

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';

	tie my @today, "sample";
	$today[0] = '20220203';

	say $word[1];	# 2番目の要素
	say $word[2];	# 空文字列(undef)
	#push @word, @today;	Not an ARRAY reference at perlbrew/perls/perl-5.34.0/lib/5.34.0/Tie/Array.pm line 89.
	say $word[1];	# 2番目の要素
	say $word[2];	# 

	say "-" x 30;

	my @vocabulary = qw(20220203);
	push @word, @vocabulary;	# 配列末尾追加
	say $word[1];	# 2番目の要素
	say $word[2];	# 20220203
}

main();
```
今回、どう考えても異常なほどハッシュを配列として使っているため、面倒くさいことになっている。  

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodunshift"></a>
##### 配列のタイメソッド-UNSHIFT(引数：要素's)
配列先頭にリスト要素を追加する。  
※引数の0番目は、パッケージ名が格納されている。  

使用例）
```perl
sub UNSHIFT() {
	my $pkg = shift;

	unshift @$pkg, @_;
}
```
※今回、**$pkg**に紐付くのが配列である前提の例。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub UNSHIFT() {
	my $pkg = shift;

	say "配列先頭追加" if unshift @{$pkg->{DATA}}, @_;
}

package main;
sub main() {
	tie my @word, "sample";

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';

	tie my @today, "sample";
	$today[0] = '20220203';

	say $word[1];	# 2番目の要素
	say $word[2];	# 空文字列(undef)
	#unshift @word, @today;	Not an ARRAY reference at perlbrew/perls/perl-5.34.0/lib/5.34.0/Tie/Array.pm line 89.
	say $word[1];	# 2番目の要素
	say $word[2];	# 空文字列(undef)

	say "-" x 30;

	my @vocabulary = qw(20220203);
	unshift @word, @vocabulary;	# 配列先頭追加
	say $word[0];	# 20220203
	say $word[1];	# 1番目の要素
	say $word[2];	# 2番目の要素
}

main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodpop"></a>
##### 配列のタイメソッド-POP
配列末尾から要素を取り除き、それを返却する。  
※引数の0番目は、パッケージ名が格納されている。  

使用例）
```perl
sub POP() {
	my $pkg = shift;

	pop @$pkg;
}
```
※今回、**$pkg**に紐付くのが配列である前提の例。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub POP() {
	my $pkg = shift;

	say "配列末尾除去" if pop @{$pkg->{DATA}};
}

package main;
sub main() {
	tie my @word, "sample";

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';

	say "-" x 30;

	pop @word;		# 配列末尾除去
	say $word[0];	# 1番目の要素
	say $word[1];	# 空文字列(undef)
	say $word[2];	# 空文字列(undef)
}

main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodshift"></a>
##### 配列のタイメソッド-SHIFT
配列先頭から要素を取り除き、それを返却する。  
※引数の0番目は、パッケージ名が格納されている。  

使用例）
```perl
sub SHIFT() {
	my $pkg = shift;

	shift @$pkg;
}
```
※今回、**$pkg**に紐付くのが配列である前提の例。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名ハッシュリファレンスをブレスする。
	bless { index => $index,
			DATA  => [],
		}, $class;
}

sub STORE() {
	my $pkg   = shift;	# パッケージ(要素値？)。
	my $index = shift;	# インデックス
	my $value = shift;	# データ

	$pkg->{DATA}[$index] = $value;	# ハッシュとしてデータを格納する。
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->{DATA}[$index];	# ハッシュからデータを取り出す。
}

sub SHIFT() {
	my $pkg = shift;

	say "配列先頭除去" if shift @{$pkg->{DATA}};
}

package main;
sub main() {
	tie my @word, "sample";

	$word[0] = '1番目の要素';
	$word[1] = '2番目の要素';

	say "-" x 30;

	shift @word;	# 配列先頭除去
	say $word[0];	# 2番目の要素
	say $word[1];	# 空文字列(undef)
	say $word[2];	# 空文字列(undef)
}

main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiearrangementTiemethodsplice"></a>
##### 配列のタイメソッド-SPLICE(引数：オフセット, 長さ, 要素's)
splice関数を呼び出したときに呼び出されるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

* 引数  
  * オフセット  
    省略可能(その場合、0扱い)。  
    負値の場合は、末尾から先頭に向かう。  
  * 長さ  
    省略可能(その場合、配列の全体を表す)。  
  * 要素(リスト)  
    空の場合がある。  
    オフセットから指定長さの要素をリストとして返却する必要がある。  

使用例）
```perl
sub SPLICE() {
	my $pkg = shift;
	my $offset = shift;
	my $length = shift;

	splice @$pkg, $offset, $length, @_;
}
```
※今回、**$pkg**に紐付くのが配列である前提の例。  

通常は、独自に作成不要のメソッドになる。  
普段から使わない関数だろうから・・・。  

<details><summary>全文プログラム</summary>

```perl
use v5.24;
use Tie::Array;

package sample;
our @ISA = 'Tie::StdArray';	# 先頭(パッケージ外)に置いてはエラーになる。
sub TIEARRAY() {
	my $class = shift;	# クラス(パッケージ)名
	my $index = shift;	# 配列数(要素数)。

	# 以下、無名配列リファレンスをブレスする。
	bless [], $class;
}

sub STORE() {
	my $pkg   = shift;
	my $self = shift;
	my $value = shift;

	$pkg->[ $self ] = $value;
}

sub FETCH() {
	my $pkg   = shift;
	my $index = shift;	# インデックス

	$pkg->[ $index ];
}

sub SPLICE() {
	my $pkg = shift;
	my $offset = shift;
	my $length = shift;

	say "splice関数発動(オフセット$offset, 長さ$length, 要素@_)" if splice @$pkg, $offset, $length, @_;
}

package main;
sub main() {
	tie my @word, "sample";

	@word = qw(1番目の要素 2番目の要素 3番目の要素);

	say "-" x 30;

	say "@word";		# 1番目の要素 2番目の要素 3番目の要素
	splice @word, 1, 1;	# splice関数発動(オフセット1, 長さ1, 要素)
	say "@word";		# 1番目の要素 3番目の要素
}

main();
```

</details>

[先頭(メソッド用目次)に戻る](#practicalusetiemagicallytiearrangementTiemethod)  


<a name="practicalusetiemagicallytiemishmash"></a>
### ハッシュのタイ変数
ハッシュのタイ変数実装には、8個のメソッドを定義する必要がある(必須ではないと思うが・・・)。  
コンストラクタであるTIEHASHが1個目。  
2個目と3個目は、キーと値の組を格納取りだし用に、STORE・FETCHを定義する。  
4個目は、ハッシュ内のキー存在確認用に、EXISTSを定義する。  
5個目は、キーと値の組を削除する用に、DELETEを定義する。  
6個目は、ハッシュ内の全てのキーと値の組を削除するために、CLEARを定義する(要は、空にする)。  
7個目と8個目は、**keys**・**values**・**each**を呼び出したときに、ハッシュ内のキーと値の組を順に処理する用に、FIRSTKEY・NEXTKEYを定義する。  
9個目の定義をするならば、オブジェクト破棄用に、DESTROYメソッドを作成する。  

デフォルトメソッドを**Tie::Hash**モジュールから継承し、必要なメソッドを作成するのは、配列のタイ変数と変わらない。  
**Tie::StdHash**は、メソッド作成にハッシュを使う前提のクラスになる(`our @ISA = ("Tie::StdHash");`)。  


<a name="practicalusetiemagicallytiemishmashtiemethod"></a>
#### ハッシュのタイメソッド
コンストラクタを含めて、合計で9つのメソッドが存在する。  

* メソッド一覧  
  * [TIEHASH](#practicalusetiemagicallytiemishmashtiemethodtiehash)  
    コンストラクタ  
  * [FETCH](#practicalusetiemagicallytiemishmashtiemethodfetch)  
    ハッシュ内のキーを元に値を読み出し。  
  * [STORE](#practicalusetiemagicallytiemishmashtiemethodstore)  
    要素(キー・値)をハッシュに格納。  
  * [DELETE](#practicalusetiemagicallytiemishmashtiemethoddelete)  
    ハッシュ内から指定キーを元に値削除。  
  * [CLEAR](#practicalusetiemagicallytiemishmashtiemethodclear)  
    全ての要素を初期化。  
  * [EXISTS](#practicalusetiemagicallytiemishmashtiemethodexists)  
    値の存在有無確認。  
  * [FIRSTKEY](#practicalusetiemagicallytiemishmashtiemethodfirstkey)  
    todo: 使い方分からず。  
  * [NEXTKEY](#practicalusetiemagicallytiemishmashtiemethodnextkey)  
    todo: 使い方分からず。  
  * [DESTROY](#practicalusetiemagicallytiemishmashtiemethoddestroy)  
  * SCALAR  
    ハッシュがスカラコンテキストで評価されたときに呼び出される。  

基本的な機能は、既出の配列のタイ変数と同じ。  
反復子部分は異なるが、説明していない。  
todo:
不足部分のプログラミング方法を調べる。  


<a name="practicalusetiemagicallytiemishmashtiemethodtiehash"></a>
##### ハッシュのタイメソッド-TIEHASH(引数：キー)
コンストラクタ  

以下、プログラム。
```perl
use v5.24;
use Tie::Hash;

package sample;
our @ISA = ('Tie::StdHash');	←☆他にも必須のメソッドを記述する必要あるが、省略するためにこの処理が必要。
sub TIEHASH() {
	# コンストラクタ。
	my $pkg = shift;
	my $self = shift;

	my $value = "<$self>";	←☆ハッシュ変数作成時に、初期値として訳の分からないことをしてみる。

	bless {
			KEY => $value,
		}, $pkg;	←☆それをブレスでまとめる。
}

package main;
sub main() {
	tie my %mainHash, "sample";
	say $mainHash{KEY};	# <>	←☆呼び出す。
}
main();
```
利点が全く分からない。  


<a name="practicalusetiemagicallytiemishmashtiemethodfetch"></a>
##### ハッシュのタイメソッド-FETCH(引数：キー)
タイハッシュからの読み出しをするメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

以下、プログラム。
```perl
use v5.24;
use Tie::Hash;

package sample;
our @ISA = ('Tie::StdHash');	←☆他にも必須のメソッドを記述する必要あるが、省略するためにこの処理が必要。
sub TIEHASH() {
	# コンストラクタ。
	my $pkg = shift;
	my $self = shift;

	my $value = "<$self>";

	bless {
			KEY => $value,
		}, $pkg;
}

sub FETCH() {
	# 値の取り出し。
	my $pkg = shift;
	my $key = shift;

	my $hashvalue = "[$pkg->{$key}]";	←☆この部分が全く理解できない(なぜ$pkgでハッシュの中身にたどり着く？)。
	$hashvalue;
}

package main;
sub main() {
	tie my %mainHash, "sample";
	say $mainHash{KEY};	# <>

	$mainHash{today} = 20220204;
	say $mainHash{today};	# [20220204]
}
main();
```


<a name="practicalusetiemagicallytiemishmashtiemethodstore"></a>
##### ハッシュのタイメソッド-STORE(引数：キー, 値)
タイハッシュの要素に値を設定するメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

* 引数  
  1. キー  
  1. 値  

```perl
use v5.24;
use Tie::Hash;

package sample;
#our @ISA = ('Tie::StdHash');	←☆必須のメソッドを記載しているため、この処理不要。
sub TIEHASH() {
	# コンストラクタ。
	my $pkg = shift;
	my $self = shift;

	my $value = "<$self>";

	bless {
			KEY => $value,
		}, $pkg;
}

sub FETCH() {
	# 値の取り出し。
	my $pkg = shift;
	my $key = shift;

	my $hashvalue = "[$pkg->{$key}]";
	$hashvalue;
}

sub STORE() {
	# 値の格納。
	my $pkg = shift;
	my $key = shift;
	my $value = shift;

	$pkg->{$key} = "{$value}";
}

package main;
sub main() {
	tie my %mainHash, "sample";
	say $mainHash{KEY};	# <>

	$mainHash{today} = 20220204;
	say $mainHash{today};	# [{20220204}]

	say $mainHash{Yesterday};	# []
}
main();
```


<a name="practicalusetiemagicallytiemishmashtiemethoddelete"></a>
##### ハッシュのタイメソッド-DELETE(引数：キー)
タイハッシュの要素を削除するメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

以下、プログラム。
```perl
use v5.24;
use Tie::Hash;

package sample;
our @ISA = ('Tie::StdHash');
sub DELETE() {
	# 値の削除。
	my $pkg = shift;
	my $key = shift;

	say "値削除($pkg->{$key})";
	delete $pkg->{$key};	←☆直接削除させている。
}

package main;
sub main() {
	tie my %mainHash, "sample";
	say $mainHash{KEY};	# 空文字列(undef)

	$mainHash{today} = 20220204;
	say $mainHash{today};		# 20220204
	delete $mainHash{today};	# 値削除(20220204)
	say $mainHash{today};		# 空文字列(undef)

	say $mainHash{Yesterday};	# 空文字列(undef)
}
main();
```


<a name="practicalusetiemagicallytiemishmashtiemethodclear"></a>
##### ハッシュのタイメソッド-CLEAR
タイハッシュの要素を全削除(オールクリア)するメソッド。  
空リストが渡されたときに呼び出される。  
※引数の0番目は、パッケージ名が格納されている。  

```perl
use v5.24;
use Tie::Hash;

package sample;
our @ISA = ('Tie::StdHash');

sub CLEAR() {
	# ハッシュ内容全削除。
	my $pkg = shift;

	%$pkg = ();
	$pkg->{clear} = "全クリ";
}

package main;
sub main() {
	tie my %mainHash, "sample";

	$mainHash{today} = 20220204;
	say $mainHash{today};	# 20220204	←☆当然ある。
	say $mainHash{clear};	# 空文字列(undef)	←☆当然存在しない。
	%mainHash = ();
	say $mainHash{today};	# 空文字列(undef)	←☆消えている。
	say $mainHash{clear};	# 全クリ	←☆ここのクラス内で代入したわけでもないのに出力される。
}
main();
```


<a name="practicalusetiemagicallytiemishmashtiemethodexists"></a>
##### ハッシュのタイメソッド-EXISTS(引数：キー)
タイハッシュの要素を存在確認するメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

以下、プログラム。
```perl
use v5.24;
use Tie::Hash;

package sample;
our @ISA = ('Tie::StdHash');

sub EXISTS() {
	# ハッシュ内容存在確認。
	my $pkg = shift;
	my $key = shift;

	if( exists $pkg->{$key}) {
		say "ハッシュ内に値あり。";
	}
	else{
		say "ハッシュ内に値なし。";
		return 0;	←☆値がない場合、何を返すのが正解？
	}
}

package main;
sub main() {
	tie my %mainHash, "sample";

	$mainHash{today} = 20220204;
	if( exists $mainHash{today} ) {			# ハッシュ内に値あり。
		say "exists結果：$mainHash{today}";	# exists結果：20220204
	}
	if( exists $mainHash{Yesterday} ) {		# ハッシュ内に値なし。
		say "exists結果：$mainHash{Yesterday}";
	}
	else{
		say "exists結果見たくない。";	# exists結果見たくない。
	}
	if( defined(exists $mainHash{Yesterday} )) {	# ハッシュ内に値なし。
		say "exists結果：$mainHash{Yesterday}";		# exists結果：
	}
}
main();
```
アホなことやってないで、普通に結果を返せば良いだけだよね。  


<a name="practicalusetiemagicallytiemishmashtiemethodfirstkey"></a>
##### ハッシュのタイメソッド-FIRSTKEY
タイハッシュの要素を1つづつ取得するメソッド。  
正確に言うならば、**keys**・**values**・**each**の繰り返し時に呼び出されるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

調査断念。  
難しい。  


<a name="practicalusetiemagicallytiemishmashtiemethodnextkey"></a>
##### ハッシュのタイメソッド-NEXTKEY(引数：前回のキーを引数に取るがPerlがやる)
**keys**・**values**・**each**の関数に対する反復子(iterator)メソッド。  
※引数の0番目は、パッケージ名が格納されている。  

調査断念。  
難しい。  


<a name="practicalusetiemagicallytiemishmashtiemethoddestroy"></a>
##### ハッシュのタイメソッド-DESTROY
タイハッシュが破棄される直前に起動されるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

以下、プログラム。
```perl
use v5.24;
use Tie::Hash;

package sample;
our @ISA = ('Tie::StdHash');

sub DESTROY() {
	my $pkg = shift;

	say "ハッシュのタイ変数破棄。";
}

package main;
sub main() {
	tie my %mainHash, "sample";

	$mainHash{'today'} = '本日は晴天なり。';
	say $mainHash{'today'};
}
main();
```

以下、出力結果。
```terminal
本日は晴天なり。
ハッシュのタイ変数破棄。
```


<a name="practicalusetiemagicallytienamegivenconnection"></a>
### ファイルハンドルのタイ変数
最低でも[**TIEHANDLE**](#practicalusetiemagicallytienamegivenconnectiontiehandle)メソッドの定義が必須になる。  

* 作成可能なメソッド一覧。  
  * [PRINT](#practicalusetiemagicallytienamegivenconnectionprint)  
  * [PRINTF](#practicalusetiemagicallytienamegivenconnectionprintf)  
  * [WRITE](#practicalusetiemagicallytienamegivenconnectionwrite)  
    このメソッドは、SYSWRITE組み込み関数に対応しており、format宣言時の出力用write関数とは関係ない。  
  * [READLINE](#practicalusetiemagicallytienamegivenconnectionreadline)  
  * [GETC](#practicalusetiemagicallytienamegivenconnectiongetc)  
  * [READ](#practicalusetiemagicallytienamegivenconnectionread)  
  * [DESTROY](#practicalusetiemagicallytienamegivenconnectiondestroy)  

そして、タイファイルハンドルに対して、対応するPerl組み込み関数を使えるようにするメソッド作成が別途発生する。  

* その一覧  
  * [BINMODE](#practicalusetiemagicallytienamegivenconnectionbinmode)  
  * [OPEN](#practicalusetiemagicallytienamegivenconnectionopen)  
  * [CLOSE](#practicalusetiemagicallytienamegivenconnectionclose)  
  * [EOF](#practicalusetiemagicallytienamegivenconnectioneof)  
  * [FILENO](#practicalusetiemagicallytienamegivenconnectionfileno)  
  * [SEEK](#practicalusetiemagicallytienamegivenconnectionseek)  
  * [TELL](#practicalusetiemagicallytienamegivenconnectiontell)  

今回のタイ変数は、PerlプログラムをApacheやviの中に組み込んだときに、STDOUT・STDERRへの出力を特殊な方法でリダイレクトする必要があるときに使うそうだ。  
この説明だけで何を言っているのか分からない。  

通常は、タイファイルハンドルというだけで通じる？  

todo:
プログラム例を作成する。  


<a name="practicalusetiemagicallytienamegivenconnectiontiehandle"></a>
#### ファイルハンドルのタイメソッド-TIEHANDLE
コンストラクタ。  


<a name="practicalusetiemagicallytienamegivenconnectionprint"></a>
#### ファイルハンドルのタイメソッド-PRINT(引数：リスト)
printに渡された引数をそのまま受け取り、それをPRINTメソッドとして実装する(どういうこと？)。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectionprintf"></a>
#### ファイルハンドルのタイメソッド-PRINTF(引数：リスト)
printf呼び出し時に呼ばれるメソッド。  
引数のリストには、フォーマット指定および出力すべき値がある。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectionwrite"></a>
#### ファイルハンドルのタイメソッド-WRITE
syswrite経由にて、ファイルハンドルへのデータ書き込みをしたときに呼び出されるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectionreadline"></a>
#### ファイルハンドルのタイメソッド-READLINE
山括弧演算子(`<FH>`)またはreadlineからファイルハンドルを読むときに、データ供給をするメソッド。  
データが無くなったときは、undefを返却する。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectiongetc"></a>
#### ファイルハンドルのタイメソッド-GETC
getc呼び出し時に呼ばれるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectionread"></a>
#### ファイルハンドルのタイメソッド-READ(引数：リスト)
readもしくは、sysreadのファイルハンドルからデータ読み出し時に呼ばれるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectiondestroy"></a>
#### ファイルハンドルのタイメソッド-DESTROY
タイファイルハンドルが破棄される直前に起動されるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

このメソッドを実装するときは、[CLOSE](#practicalusetiemagicallytienamegivenconnectionclose)メソッドを呼び出して後始末した方が良い。  


<a name="practicalusetiemagicallytienamegivenconnectionbinmode"></a>
#### ファイルハンドルのタイメソッド-BINMODE(引数：ディシプリン)
ファイルハンドルに対して、適用すべきI/Oディシプリンを指定する。  
また、引数がない場合、テキストファイルとバイナリファイルを区別するファイルシステムでは、バイナリモード(:rawディシプリン)に設定する。  
※引数の0番目は、パッケージ名が格納されている。  

何を説明しているのか全く分からない。  


<a name="practicalusetiemagicallytienamegivenconnectionopen"></a>
#### ファイルハンドルのタイメソッド-OPEN(引数：リスト)
open呼び出し時に呼ばれるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

このメソッドを実装するときは、open前に[CLOSE](#practicalusetiemagicallytienamegivenconnectionclose)メソッドを呼び出してからopenした方が良い。  


<a name="practicalusetiemagicallytienamegivenconnectionclose"></a>
#### ファイルハンドルのタイメソッド-CLOSE
ファイルハンドルを閉じたときに呼ばれるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectioneof"></a>
#### ファイルハンドルのタイメソッド-EOF
ファイルハンドルがファイルの終わりに到達したかどうかをeof関数によってテストされたときに呼び出されるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  

呼び出し側を実装する必要は無い？  


<a name="practicalusetiemagicallytienamegivenconnectionfileno"></a>
#### ファイルハンドルのタイメソッド-FILENO
OS(オペレーティングシステム)がタイファイルハンドルに関連付けたファイル記述子(fileno)を返さなければならない。  
※引数の0番目は、パッケージ名が格納されている。  

どういう意味？  


<a name="practicalusetiemagicallytienamegivenconnectionseek"></a>
#### ファイルハンドルのタイメソッド-SEEK
seek発生時に呼ばれるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytienamegivenconnectiontell"></a>
#### ファイルハンドルのタイメソッド-TELL
tell発生時に呼ばれるメソッド。  
※引数の0番目は、パッケージ名が格納されている。  


<a name="practicalusetiemagicallytieuncpangettiemodule"></a>
### CPANから入手できるタイモジュール
todo:
要記載。  


</details>

<a name="practicaluseObjectorientation"></a>
<details><summary>応用知識-オブジェクト指向</summary>

<details><summary>参考文献</summary>

* 参考書籍  
  書籍名：オブジェクト指向Perlマスターコース―オブジェクト指向の概念とPerlによる実装方法  
概要
> Perlによるオブジェクト指向プログラミングの実践技法を紹介します。  
> 継承、ポリモーフィズム、カプセル化などのオブジェクト指向の概念を分かりやすく解説し、それら概念をPerlで実装する具体的な方法をサンプルコードを示しながら詳説します。  
> 保守性と再利用性に富んだPerlプログラムを構築するためのテクニックが凝縮された一冊といえるでしょう。  

20年以上前の本ではあるが、最近出版されたオブジェクト指向を対象かつ、Perl言語の組み合わせはない。  
残念ではあるが、そもそもがオブジェクト指向向けの言語ではないのだから当たり前と言えば当たり前ではある。  

* 目次  
  1. 章 [オブジェクト指向入門](#objectorientedPerl4894713004one)  
  1. 章 [Perl入門](#objectorientedPerl4894713004two)  
  1. 章 [オブジェクト指向Perl入門](#objectorientedPerl4894713004three)  
  1. 章 [配列とスカラのbless](#objectorientedPerl4894713004four)  
  1. 章 [その他のデータ型のbless](#objectorientedPerl4894713004five)  
  1. 章 [継承](#objectorientedPerl4894713004six)  
  1. 章 [ポリモーフィズム](#objectorientedPerl4894713004seven)  
  1. 章 [クラス生成の自動化](#objectorientedPerl4894713004eight)  
  1. 章 [統合](#objectorientedPerl4894713004nine)  
  1. 章 [演算子のオーバーロード](#objectorientedPerl4894713004ten)  
  1. 章 [カプセル化](#objectorientedPerl4894713004eleven)  
  1. 章 [総称](#objectorientedPerl4894713004twelve)  
  1. 章 [多重ディスパッチ](#objectorientedPerl4894713004thirteen)  
  1. 章 [永続オブジェクト](#objectorientedPerl4894713004fourteen)  
  1. 付録
  * 付録A クイックリファレンス
  * 付録B 他の言語との比較
  * 付録C 参考文献
  * 付録D 用語集

</details>


### [オブジェクト指向](https://perldoc.jp/docs/perl/5.10.0/perltoot.pod)
オブジェクト指向とは何かという初心者として始める。  
C言語出身なもので・・・。  

オブジェクト指向とは、型によって関数を選択する仕事をプログラミング言語に任せること。  

Perlとオブジェクト指向との関係は、後付けのものであり、生来ではない。  
そのため、実装が中途半端になっているそうだ。  
例えば、型保証と適切なデータカプセル化を強制しておらず、継承も完全なサポートになっていないそうだ。  
そして、オブジェクト経由でのメソッド呼び出しは、通常のPerlサブルーチン呼び出しよりも著しく遅いそうだ。  
もっとも、今から20年以上前のことなので、今はどうなっているのか分からない。  

非オブジェクト指向プログラムに比べて20〜50%の速度低下があるとは言え、20年以上前の出来事であるため、最新機種のコンピュータを使いさえすれば、瞬く間にコンパイルが終わるようだ。  


<details><summary>非オブジェクト指向プログラミング</summary>

オブジェクト指向と対極を成すプログラム。
```perl
use v5.24;

sub guipoison() {
	my $typeref = shift;

	if( $typeref->{key} eq 'LogMsg' ) {
		return "type == LogMsg";
	}
	elsif( $typeref->{key} eq 'errMsg' ) {
		return "type == errMsg";
	}
	elsif( $typeref->{key} eq 'warnMsg' ) {
		return "type == warnMsg";
	}
	else{
		return "？";
	}
}

my %type = ();
$type{'key'} = 'LogMsg';
say "LogMsg：" . &guipoison(\%type);	# LogMsg：type == LogMsg
$type{'key'} = 'errMsg';
say "errMsg：" . &guipoison(\%type);	# errMsg：type == errMsg
$type{'key'} = 'warnMsg';
say "warnMsg：" . &guipoison(\%type);	# warnMsg：type == warnMsg
$type{'eky'} = 'LogMsg';	# 間違ったキー名に代入している。
say "LogMsg：" . &guipoison(\%type);	# LogMsg：type == warnMsg	←☆意図しない結果。
```

以下、出力結果。
```terminal
LogMsg：type == LogMsg
errMsg：type == errMsg
warnMsg：type == warnMsg
warnMsg：type == LogMsg	←☆本来ならば、""が意図した内容。
```

以下、上記をオブジェクト指向プログラミングに置き換える。
```perl
use v5.24;

package LogMsg;
sub message() {
	my ($pkg, $data) = @_;
	$pkg = ref($pkg) || $pkg;
	bless { value => $data }, $pkg;	←☆第2引数必要。
}
sub output() {
	my $self = shift;
	say "$self->{value}";
}

package errMsg;
sub message() {
	my ($pkg, $data) = @_;
	$pkg = ref($pkg) || $pkg;
	bless { errValue => $data }, $pkg;	←☆第2引数必要。
}
sub output() {
	my $self = shift;
	say STDERR "$self->{errValue}";	←☆warnではエラーになった(異常はどうやって実装するのが正常？)。
                                        Warning: something's wrong at 非オブジェクト指向プログラミング.pl line 19.
}

package main;
sub main() {
	my $objectMsg;
	$objectMsg = message LogMsg('正常メッセージ');	←☆関数名の後ろにパッケージ名が来る場合、渡される関数の第1引数がそのパッケージ名になる(message関数内の第1引数は"LogMsg"になっている)。
	$objectMsg->output();	←☆正常メッセージ。
	$objectMsg = message errMsg('異常メッセージ');
	$objectMsg->output();	←☆異常メッセージ。
}

main();
```
これぞオブジェクト指向って感じかな。  

以下、出力結果。
```terminal
異常メッセージ	←☆指定した順番ではなく、警告メッセージが先に出てきた。
正常メッセージ
```

</details>


<a name="objectorientedPerl4894713004one"></a>
#### 第1章 オブジェクト指向入門
* 概要
オブジェクト指向の基本事項(オブジェクト・クラス・属性・メソッド・継承・ポリモーフィズム・集約・インタフェイス・総称性・永続性)について復習する。  

* オブジェクト指向理論5種類。  
  この5種類を把握することで、オブジェクト指向の大半を理解したと言い切れる(残った少しを会得しづらいのだろう)。  
  * [オブジェクト(インスタンス)とは](#objectorientedPerl4894713004oneObject)  
    データの特定・アクセス・修正・保護を行う手段の提供。  
  * [クラスとは](#objectorientedPerl4894713004oneClass)  
    特定オブジェクトからのアクセス可能なデータ種類及びアクセス方法を記述したものの提供。  
  * [コンストラクタとは](#objectorientedPerl4894713004oneConstructor)  
  * [デストラクタとは](#objectorientedPerl4894713004oneDestructor)  
  * [メソッドとは](#objectorientedPerl4894713004oneMethod)  
    オブジェクトのデータに対するアクセス・修正・処理を行うための手段の提供。  
  * [継承とは](#objectorientedPerl4894713004oneInheritance)  
    オブジェクトの既存クラスにデータもしくはメソッドを追加する手段の提供。  
    * 多重継承  
    * メソッド継承  
    * データの明示継承  
    * データ継承  
  * [ポリモーフィズム(多態性)とは](#objectorientedPerl4894713004oneDiversity)  
    個々のオブジェクトに属するクラスに応じて、同じメッセージに対して異なった応答を行うことが可能な手段の提供。  
    プログラミング言語によっては、かなりしんどい定義方法になる。  
  * [オーバーロードとは](#objectorientedPerl4894713004oneOverloading)  
  * [オーバーライドとは](#objectorientedPerl4894713004oneOverride)  
  * [インタフェイスとは](#objectorientedPerl4894713004oneInterface)  
  * [カプセル化とは](#objectorientedPerl4894713004oneEncapsulation)  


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
##### [オブジェクト](https://perldoc.jp/docs/perl/5.8.8/perlobj.pod)とは
別名：
クラスインスタンス・インスタンス変数・(Perlではメンバ変数とは言わない)  

メソッドの呼び出しに使うオブジェクトのことを呼び出しオブジェクトもしくは、メッセージターゲットと呼ぶ。  

Perlでは、ハッシュ・配列・スカラー変数などの通常データ型がパッケージに[**bless**](#practicaluseblessoperator)されたもの。  
一般的にはスカラーは用いない(ほぼ使い道がないためだが、着想によっては素晴らしいものになる)。  

* オブジェクト生成。  
  * [スカラーリファレンス](#objectorientedPerl4894713004oneObjectscalarreference)  
  * [ハッシュリファレンス](#objectorientedPerl4894713004oneObjecthashreference)  
    詳細⇒[無名ハッシュリファレンス](#practicaluseArrangementArrayStructurehashreference)  
  * [クラス専用・メソッド専用切り分け方法](#objectorientedPerl4894713004oneObjectclassmethod)  
  * [配列リファレンス](#objectorientedPerl4894713004oneObjectarrayreference)  

###### 簡易なインスタンス生成プログラム例。

以下、簡易なインスタンス生成プログラム例）
```perl
use v5.24;

package Package::object;
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $self = shift;
	$self = ref($self) || $self;	# 既存オブジェクトからインスタンス生成可能にする処理。

	# ハッシュリファレンス
	my $hash = {
			instance=>'インスタンス',
			@_,
		};

	# インスタンス生成。
	bless $hash, $self;
	return $hash;
}

sub output() {
	my $pkg = shift;
	my $key = shift;
	return $pkg->{$key};
}

package main;
sub main() {
	my $object = Package::object->new(data=>'文字列', value=>'2つ目' );
	say $object->output('instance');	# インスタンス
	say $object->output('data');		# 文字列
	say $object->output('value');		# 2つ目

    # 以下、上記の呼び出しを内部では以下のように置き換えて呼び出している。
	my $object = &Package::object::new( 'Package::object', new=>'新規追加', );
	#my $object = &Package::object::new( qw(Package::object new 新規追加) );	←☆こちらの書き方でも可能(同じ結果になる)。※ハッシュへの格納方法の別記法。
	say $object->output('instance');	# インスタンス
	say $object->output('new');	# 新規追加	←☆無事に呼び出せた。
}
main();
```

<details><summary>呼び出し方を変えたプログラム。</summary>

<details><summary>エラー(呼び出し失敗)。</summary>

※意識せずに、ただ呼ぶだけの呼び出し方ではエラーになる。  

以下、呼び出し方を変更するが、エラーになる。
```perl
package main;
sub main() {
	# Package::object::new('引数');	これがエラーになる原因がようやく分かった(分かっていなかった)。
	#	Too many arguments for Package::object::new at XXXX.pl line XX, near "'引数')"
	# Package::object::new('引数');	Too many arguments for Package::object::new at XXXX.pl line XX, near "'引数')"
		#	なぜにエラーになる？
	# Package::object::output( qw(Package::object 引数) );	Too many arguments for Package::object::output at XXXX.pl line XX, near "qw(Package::object 引数) )"
	my $object = Package::object::new();
	#say $object->output('data');	# Can't locate object method "output" via package "main" at XXXX.pl line XX.
	#say $object->output('instance');	# Can't locate object method "output" via package "main" at XXXX.pl line XX.
}
main();
```
エラー理由を突き止めたと思ったが、甘かった。  

以下、かろうじてインスタンス生成だけは成功した(要は失敗)。
```perl
package main;
sub main() {
	my $object = &Package::object::new('引数');	←☆これだけならばエラーは出ない(第1引数にはパッケージ名が必須)。
	say $object->output('data');	←☆メソッドを呼び出すことでエラーになる(ここでエラーになるのはインスタンス生成も失敗？)。
	#	Can't locate object method "output" via package "引数" at XXXX.pl line XX.
}
main();
```
関数呼び出しを関数として認識させることでエラーなく呼び出せた。  
当然オブジェクト指向呼び出しでは無いため、メソッドという概念はない。  

</details>

以下、関数呼び出し成功。
```perl
package main;
sub main() {
	# my $object = &new('Package::object');	←☆失敗。
		# Undefined subroutine &main::new called at XXXX.pl line XX.
	my $object = &Package::object::new('Package::object');
	say "<$object>";					# <Package::object=HASH(0x7ffba2003448)>
	say $object->output('data');		# 空文字列(undef)	←☆値を入れていないのだから当たり前だ。
	say $object->output('instance');	# インスタンス
}
main();
```
普通に関数として呼び出しているが、インスタンス生成扱いされている。  
むしろ、内部処理で行われているのが、今回の呼び出し方法。  
要は、new関数内の第1引数に**Package::object**が渡される。  

</details>

<a name="objectorientedPerl4894713004oneObjecthashreference"></a>
以下、ハッシュリファレンスからのオブジェクト(インスタンス)生成。

<details><summary>展開。</summary>

```perl
use v5.24;

package Package::object;
sub instance() {
	my $self = shift;	←☆インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	$self = ref($self) || $self;

	# ハッシュリファレンス
	my $hash = {
			instance=>'インスタンス',
			package=>$self->defaultPackage,	# ここでデフォルト値を設定している。
		};

	# インスタンス生成。
	bless $hash, $self;	←☆処理速度に懸念がある場合は、$selfではなく、$_[0]にする(目に見えて高速にはならないが)。
}

sub defaultPackage() {
	# デフォルト値(オブジェクト指向なのでパッケージはクラス扱い)。
	'クラス'
}

sub set_package() {
	my $pkg = shift;
	my $data = shift;

	if( defined wantarray ) {
		my $old = $pkg->{package};
		my $name = $pkg->classname;
		unless( $name eq 'パッケージ' ) {
			$pkg->{package} = $data;	←☆処理速度に懸念がある場合は、$dataではなく、$_[1]にする(目に見えて高速にはならないが)。
		}
		$old;
	}
	else{
		# 受取手がいない場合、ここの処理が走る(戻り値を不要とした呼び出しの場合)。
		$pkg->{package} = $data;
	}
}

sub classname() {
	# パッケージ名を返す関数。
	my $pkg = shift;
	my $class = ref $pkg
		? ref $pkg
		: 'パッケージ';
}

package main;
sub main() {
	my $object = instance Package::object;	←☆この呼び出し方法を間接オブジェクト構文という(悪手らしい)。
	say $object;	# Package::object=HASH(0x7fb79d003448)
	say %$object;	# packageパッケージinstanceインスタンス
	say '-' x 30;
	while( my( $key, $value ) = each %$object ){
		say "悪手：$key->$value";
			# 悪手：package->クラス
			# 悪手：instance->インスタンス
	}
	say '-' x 30;
	my $instance = Package::object->instance();	←☆この呼び出し方法を直接オブジェクト構文という(好手)。
	while( my( $key, $value ) = each %$instance ){
		say "好手：$key->$value";
			# 好手：package->クラス
			# 好手：instance->インスタンス
	}
	say '-' x 30;
	$$object{package} = 'mainパッケージ';	# デフォルト値の書き換え。
					# この書き換えは、オブジェクト指向プログラミングに反している。
	while( my( $key, $value ) = each %$object ){
		say "$key->$value";
			# package->mainパッケージ
			# instance->インスタンス
	}

	say '-' x 30;
	say $object->classname;	# Package::object
	my $old = $object->set_package('メインパッケージ');	←☆カプセル化に貢献している。
	while( my( $key, $value ) = each %$object ){
		say "$key->$value";
			# package->メインパッケージ
			# instance->インスタンス
	}
	say "書き換え前の値：$old";
	# 書き換え前の値：mainパッケージ

	$object->set_package('変数テスト');	# 戻り値を受け取らない呼び出し(値書き換えのみ実施)。

	#Package::object->set_package('間違った呼び出し。');	←☆現時点のプログラムでは、そもそも呼び出せない(blessされたオブジェクトが無いため)。
	# Can't use string ("Package::object") as a HASH ref while "strict refs" in use at オブジェクト(インスタンス).pl line 25.
}
main();
```
基本的に、**直接オブジェクト構文**を使うべきであり、**間接オブジェクト構文**での呼び出しはしないほうがいいようだ。  
間接オブジェクト構文の呼び出しがメソッドコール構文となり、特別な呼び出し方法で扱われる ~~ため、間接オブジェクト構文も使う必要があるはずだが？~~  
実際に試したところでは、結果が同じになった。  
そして、この好手版は、[DBI](#practicalusesqlDBI)を勉強したときに気づいた(このときは、newではなく**connect**だったが)。  

</details>

※何より、余計な処理が多く、ぱっと見何をしているのか分かりづらくなっているのが残念なところ。  
todo:
機会を見て、余計な処理をそぎ落とすこと。  

<a name="objectorientedPerl4894713004oneObjectarrayreference"></a>
以下、配列リファレンスからのオブジェクト(インスタンス)生成。

<details><summary>展開。</summary>

```perl
use v5.24;

package Package::object;
sub instance() {
	my $pkg = shift;	←☆インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	$pkg = ref($pkg) || $pkg;

	# 配列リファレンス
	my $array = [];

	# インスタンス生成。
	bless $array, $pkg;
}

sub set(){
	my $pkg = shift;
	my @data = @_;

	if( scalar(@_) > 0 ) {
		# 引数がある場合、配列の末尾に追加。
		push @$pkg, @data;
	}
}

sub get() {
	my $pkg = shift;
	my $index = shift;

	if( defined $index ) {
		if( scalar(@$pkg) > $index and $index =~ /[0-9]+/ ) {
			# 引数値が配列数より小さい場合、かつ引数が数字の場合。
			$index = $pkg->[$index];	# 第2引数($index)の数値を元に要素を取り出す。
		}
	}
	else{
		$index = "<$pkg->[0]>";	# 第2引数($index)が空のため、先頭要素を取り出す。
	}

	return $index;
}

package main;
sub main() {
	my $object = instance Package::object;	# 悪手なインスタンス生成。
	$object = Package::object->instance;	# 好手なインスタンス生成。

	say $object->get();				# <>	←☆先頭要素を無条件に取り出す。
	$object->set( qw(本日は晴天なり。 早起きは三文の得 ) );
	say $object->get(1);			# 早起きは三文の得
	say $object->get(0);			# 本日は晴天なり。
	say '-' x 30;
	my $instance = Package::object->instance;	# 好手なインスタンス生成。
	$instance->set('仕事');
	say $instance->get();	# <仕事>
	say $instance->get(0);	# 仕事
	say $object->get(0);	# 本日は晴天なり。
}
main();
```
配列リファレンスを祝福(bless)したプログラム結果。  
配列を利用する場合は、使い道に困り、意図していない添え字場所に格納や取り出しを行う可能性がある。  
そのため、出来ることならばハッシュリファレンスに祝福を与えた方が良いだろう。  
そして、疑似ハッシュなるものがあり、それを用いることで、配列とは違い、ハッシュとも違う運用が可能になる。  

<details><summary>疑似ハッシュ用プログラミング途中。</summary>

思った以上に難しいため、作業中断。  
todo:
技術力が身につき次第、作業再開。  

<a name="objectorientedPerl4894713004oneObjectpseudohashreference"></a>
以下、疑似ハッシュプログラム。
```perl
use v5.24;

package first;
use fields qw( name );	# パッケージの外に置くことが出来ない。
sub new() {
	# new(インスタンス)関数。
	my $self = shift;
	my first $self = fields::new( ref $self || $self);

	$self->{name} = '名無し';

	# インスタンス生成？
	return $self;
}

sub name() {
	my first $pkg = shift;
	$pkg->{name} = shift if @_;

	return $pkg->{name};
}

package main;
sub main() {
	my $object = first->new();
	say $object;				# first=HASH(0x7fc97d003460)
	say $object->name();		# 名無し
	say $object->name('名前');	# 名前
	say $object->name();		# 名前
}
main();
```
使いこなせていないため、これをどのように実運用させるのか分からない。  

</details>

</details>

<a name="objectorientedPerl4894713004oneObjectscalarreference"></a>
以下、スカラーリファレンスからのオブジェクト(インスタンス)生成。

<details><summary>展開。</summary>

```perl
use v5.24;

package Package::object;
sub instance() {
	my $pkg = shift;	←☆インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	$pkg = ref($pkg) || $pkg;

	# スカラーリファレンス
	my $scalar = 'スカラーオブジェクト';

	# インスタンス生成。
	bless \$scalar, $pkg;
}

sub className() {	←☆この関数で、パッケージ名を取得するようにした。そのため、A::B::shoutのように呼び出すことが出来ない。
	my $pkg = shift;
	my $ret = ref $pkg
		? $$pkg	# インスタンス認定。
		: 'クラス認定';
}

sub speak() {
	my $pkg = shift;
	my $data = shift;
	return "($pkg)引数：$data。"
}	←☆クラス内からこのメソッドを個別に呼び出すだけでもエラーになる。
	# say speak('テスト呼び出し');	Too many arguments for Package::object::speak at オブジェクト(インスタンス).pl line 20, near "'テスト呼び出し')"
	# 関数として認識されていないのが原因だろう(関数先頭にアンパサンド記号を付け、&speak('テスト呼び出し')であれば、問題なく呼び出せる)。

sub shout() {
	my $pkg = shift;
	my $data = shift;

	my $name = $pkg->className();
	return "引数：$data。及び($name)。"
}	←☆クラス内からこのメソッドを個別に呼び出すだけでもエラーになる。
	# say shout('テスト呼び出し。');	Too many arguments for Package::object::shout at オブジェクト(インスタンス).pl line 31, near "'テスト呼び出し。')"
	#	エラー内容が変わったぞ。
	# Can't call method "className" on an undefined value at オブジェクト(インスタンス).pl line 33.
	# (テスト呼び出し)引数：。

package main;
sub main() {
	my $object = instance Package::object;
	say $object;	# Package::object=SCALAR(0x7fe4b300a8c8)
	say $$object;	# スカラーオブジェクト	←☆こんな呼び出し方をしてはならない(インスタンス生成したのが無駄になる)。

	say $object->speak();		# (Package::object=SCALAR(0x7fe4b300a8c8))引数：。
	say Package::object::speak;	# ()引数：。	←☆こうなるのは分かる。
	#say Package::object::speak('本日は晴天なり。');	←☆なぜエラーになる？
				# Too many arguments for Package::object::speak at オブジェクト(インスタンス).pl line 41, near "'本日は晴天なり。')"
				# Execution of オブジェクト(インスタンス).pl aborted due to compilation errors.
				# 行頭に&記号を付け、'&Package::object::speak'にすることで、正常に呼び出せる。
	say Package::object->speak;	# (Package::object)引数：。
	say Package::object->speak('本日は晴天なり。');	# (Package::object)引数：本日は晴天なり。。

	say "-" x 30;
	say $object->shout();							# 引数：。及び(スカラーオブジェクト)。
	say $object->shout('我思う故に我あり');			# 引数：我思う故に我あり。及び(スカラーオブジェクト)。
	#say Package::object::shout;					Can't call method "className" on an undefined value at オブジェクト(インスタンス).pl line 33.	←☆speakメソッドのように呼べなくなった。
	#say &Package::object::shout;					&記号関係なく、エラーになるのは、関数内での処理方法によるため。
	#say Package::object::shout('吾輩は猫である');	Too many arguments for Package::object::shout at オブジェクト(インスタンス)
	#say &Package::object::shout('吾輩は猫である');	&記号関係なく、エラーになるのは、関数内での処理方法によるため。
	say Package::object->shout;						# 引数：。及び(クラス認定)。
	say Package::object->shout('本日は晴天なり。');	# 引数：本日は晴天なり。。及び(クラス認定)。
}
main();
```
上記 **$object->speak();** の呼び出しは、Perlから見た場合、**main::speak();** で呼び出した前提の解釈で処理が行われる。  

</details>

<a name="objectorientedPerl4894713004oneObjectclassmethod"></a>
以下、クラスとして呼ばれたのか、インスタントして呼ばれたのか区別するプログラム。

<details><summary>展開。</summary>

```perl
use v5.24;

package Package::instance::object;
use Carp qw(croak);
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $self = shift;
	$self = ref($self) || $self;

	# 配列リファレンスのインスタンス生成。
	bless ['初期値instance', ], $self;
}

sub speak() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	ref(my $self = shift) or croak "インスタンス限定のメソッド。";	←☆ここで区別している？

	return "$self->[0]";
}

package Package::class::object;
use Carp qw(croak);
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $class = shift;
	$class = ref($class) || $class;

	# 配列リファレンスのインスタンス生成。
	bless ['初期値class', ], $class;
}

sub speak() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	ref(my $class = shift) and croak "クラス限定のメソッド。";	←☆ここで区別している？

	return "$class->[0]";
}

package main;
sub main() {
	my $instance = new Package::instance::object;	# 古い呼び出し方。
	my $class = new Package::class::object;			# 古い呼び出し方。
	my $instance = Package::instance::object->new();
	my $class = Package::class::object->new();

	say $instance->speak();	# 初期値instance	←☆これを直接オブジェクト構文というようだ。
	say $class->speak();	# クラス限定のメソッド。 at XXXX.pl line 33.	←☆インスタンス限定とどう違うの？
   #say Package::class::object->speak();	# Can't use string ("Package::class::object") as an ARRAY ref while "strict refs" in use at XXXX.pl line 36.
	say Package::class::object::speak();	# 空文字列(undef)
	say Package::instance::object::speak();	# インスタンス限定のメソッド。 at XXXX.pl line 50.
	say Package::instance::object->speak();	# インスタンス限定のメソッド。 at XXXX.pl line 51.
	my $new = $instance->new();
	say $new->speak();	# 初期値instance
	my $new = $class->new();
	say $new->speak();	# クラス限定のメソッド。 at XXXX.pl line 61.
	say Package::instance::object->speak( qw(Package::instance::object) );	# 何も出力されない。
}
main();
```
違いが全く分からない。  
そのため、このプログラムは間違えているだろう。  
クラスで呼び出すとはどういうこと？  

補足：
インスタンスとは、blessによってデータ構造化されたリファレンスのこと。  
クラスで呼び出すとは、その名の通りクラス名から関数を呼び出すこと。  

以下、改良版？
```perl
use v5.24;

package Package::instance::object;
use Carp qw(croak);
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $class = shift;
	$class = ref($class) || $class;

	# 配列リファレンスのインスタンス生成。
	bless ['初期値instance', ], $class;
}

sub speak() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	ref(my $self = shift) or croak "インスタンス限定のメソッド。";	←☆ここで区別している？
	#defined(my $self = shift) or croak "インスタンス限定のメソッド。";	←☆warnにしていたのが原因だろう。
		# インスタンス呼び出しの場合は、ref関数により真になるため警告は出ない。
		# クラス呼び出しの場合は、ref関数により偽になるため、警告が出る。
        # todo: この区別方法で本当にあっているのか調べる。

	return "$self->[0]";
}

package Package::class::object;
use Carp qw(croak);
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $class = shift;
	$class = ref($class) || $class;	# blessしないため、比較が無駄になる。
	#say "$class";	# Package::class::object	←☆mainClassNewから呼び出されたときの出力

	# 配列リファレンスのインスタンス生成。
	#bless ['初期値class', ], $class;	←☆クラス呼び出し用クラス(パッケージ)のため、bless処理不要。
	['初期値class', ]
}

sub speak() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	ref(my $class = shift) or croak "クラス限定のメソッド。";	←☆ここで区別している？

	say "Package::class::object::speak($class)";
	new();	# newでの文字列を取り出す。
}

package main;
sub mainInstance() {
	say '-' x 30;
	my $instance = new Package::instance::object;	# 古い呼び出し方。
	say $instance->speak();		# 初期値instance
	say Package::instance::object::speak;
								# インスタンス限定のメソッド。 at XXXX.pl line 51.
}
&mainInstance();
sub mainClassNew() {
	say '-' x 30;
	my $class = Package::class::object->new;	←☆文字列を返してくるだけなので無駄な作業。
	say "$class";		# ARRAY(0x7fc6ed003610)
	say "@$class";		# 初期値class
	say "${$class}[0]";	# 初期値class
	#say $class->speak();	Can't call method "speak" on unblessed reference at XXXX.pl line 61.
}
&mainClassNew();
sub mainClassSpeak() {
	say '-' x 30;
	my $classSpeak = Package::class::object->speak();	# クラス限定のメソッド。 at XXXX.pl line 66.
	say $classSpeak;		# 出力なし(ここまで処理が来ていない)。
	say @$classSpeak;		# 出力なし(ここまで処理が来ていない)。
	say ${$classSpeak}[0];	# 出力なし(ここまで処理が来ていない)。
}
&mainClassSpeak();
sub maincClassclass() {
	say '-' x 30;
	my $class = Package::class::object::speak();	# クラス限定のメソッド。 at XXXX.pl line 74.
	my $instance = speak Package::class::object;	# クラス限定のメソッド。 at XXXX.pl line 75.
						# 最初の1行目でこけているため、ここまでは本来来ない。
	my $instance = Package::class::object->speak();	# クラス限定のメソッド。 at XXXX.pl line 77.
						# 最初の1行目でこけているため、ここまでは本来来ない。
}
&maincClassclass();
```
ようやく理解したように思うが、どうだろう。  

todo:
もう一度何をしたいのかを見返す。  

</details>

todo:
クラスとメソッドの呼び出しが違う場合の区別方法を調べる。  

TODO:
croakを詳細説明する(大雑把に言えば、エラーメッセージを詳細に出力する関数)。
別途die関数も調べる。  


<a name="objectorientedPerl4894713004oneClass"></a>
##### クラスとは
別名：
ユーザ定義型・オブジェクトテンプレート・メタオブジェクト・パッケージ・モジュール  

Perlでは、パッケージがクラスである。  
リファレンスの実体をリファレントとし、そのリファレントにパッケージ名を紐付けることをブレス([Blessing](#practicaluseblessoperator))と言う。  

<a name="objectorientedPerl4894713004oneClassprogram"></a>
以下、簡易的なクラスを作成し、それを呼び出すプログラム。

<details><summary>展開。</summary>

```perl
use v5.24;

package package::string;
sub new() {
	my $pkg = shift;	# 第1引数：パッケージ名	package::string	←☆関数名の後ろにパッケージ名が来るため、こうなる。
	$pkg = ref($pkg) || $pkg;	# 汎用性を高くする対応。
	my $name = shift;	# 第2引数：ブレス内容。	today	←☆その次に渡される引数に、直接渡した値が続く。

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { created => $name }, $pkg;	←☆パッケージ名が自身になるのだから第2引数不要だと思うが？	←☆間違い(必要)。
}
sub uppercaseletter() {
	# ブレス内容を大文字化して呼び出す(英字に限る)。
	my $self = shift;
	return "\U$self->{created}";
}

package main;
sub main() {
	say '-' x 30;
	my $object = new package::string( qw(today) );	←☆new関数の後ろにパッケージ名が来るため、new関数内の第1引数はそのパッケージ名が渡される(todayは、第2引数値になる)。
	say $object->uppercaseletter();	# TODAY
	say '-' x 30;
	my $new = package::string->new( qw(today) );	# 上記と同じ意味であり、この宣言方法が正しい。
	say $new->uppercaseletter();	# TODAY
	say '-' x 30;
	my $twoNew = $new->new( qw(20220223) );
	say $twoNew->uppercaseletter();	# 汎用性が高い対応が成されているため、新規にインスタンス生成が可能になっている。
			# 出力結果：20220223
}
main();
```
`$object = new package::string( qw(today) );`の場合、`$object = package::string::new ( qw(package::string today) );`と等価になる(インスタンス生成？)。  
そして、この前者での関数定義をすることにより、これをメソッドコールの構文と解釈され、特別な呼び出し方法として扱われる。  
故に、呼び出した先の関数内(第1引数)に、パッケージ名が渡されることになる。  
後者での呼び出しでは、わざわざパッケージ名を渡す必要がある。  

</details>

今回クラスとして作成しているのだが、[クラス限定](#objectorientedPerl4894713004oneObjectclassmethod)になっているのか分からない。  


<a name="objectorientedPerl4894713004oneConstructor"></a>
##### コンストラクタとは
別名：？  

Perlでは、新しく作成し、初期化したオブジェクト(blessされたデータ)へのリファレンスを返す関数。  
[クラス](#objectorientedPerl4894713004oneClass)で説明したとおり、関数名の後ろにパッケージ名を付けた場合が特別な呼び出し方法(メソッドコール構文)になり、呼び出された関数の第1引数には、パッケージ名が渡される。  
そのプログラム例で定義している**new**や**uppercaseletter**がメソッドにあたる。  
そして、**new**がパッケージから呼び出すのが一般的である(例：`new package::string( 'today' );`)。  


<a name="objectorientedPerl4894713004oneDestructor"></a>
##### デストラクタとは
別名：？  

Perlでは、オブジェクトの有効範囲から外れるか、他のオブジェクトから使われなくなったときに呼び出される関数。  
また、blessされたデータの場合は、**DESTROY**メソッドが定義されている場合、それが呼び出されてから破棄(解放)される。  
そして、一度見つけたデストラクタメソッドを使うが、それ以上継承をたどることが無いため、定義する場所はよくよく考える必要がある。  
しかし、基本は定義する必要が無いはず。  

今回のメソッドは、事前に定義がない場合の呼び出しにもエラーは発生しない(通常、定義がない場合のメソッド呼び出しはエラーになる)。  

<details><summary>展開。</summary>

以下、プログラム。
```perl
use v5.24;

package endofworld;
sub hello() {
	say "世界の終わりクラス";
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref($pkg) || $pkg;
	my $name = shift;	# 第2引数：ブレス内容。

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { created => $name }, $pkg;	# 第2引数必須。
}
sub world() {
	# ブレス内容を大文字化して呼び出す。
	my $self = shift;
	return "\U$self->{created}";
}
sub DESTROY {
	# 処理が終了するときに破棄されるが、その前に呼び出される。
	my $self = shift;
	say "破棄$self->{created}";

	$self->SUPER::DESTROY;	# 上位クラスを呼ぶ(例え呼び出す親がなくとも？)。
}

package main;
sub main() {
	my $object = hello endofworld( 'We Are The World.' );
	say $object->world(); #         WE ARE THE WORLD.
	say '変数に代入';
	$object = '終了';	←☆この時点で破棄されたのが分かる。
	say 'main抜ける。';
}

say "main関数呼び出し開始。";
main();
say "main関数呼び出し終了。";
```

```terminal
main関数呼び出し開始。
世界の終わりクラス
WE ARE THE WORLD.
変数に代入
破棄We Are The World.	←☆呼び出したつもりはないが、勝手に呼び出されている。
main抜ける。
main関数呼び出し終了。
```

</details>


<a name="objectorientedPerl4894713004oneMethod"></a>
##### メソッドとは
パッケージから呼び出されたメソッドの別名：静的メソッド・クラスメソッド・パッケージメソッド  
オブジェクトから呼び出されたメソッドの別名：オブジェクトメソッド・動的メソッド  

Perlでは、通常の関数を特別な呼び出し方にしたもの。  
[クラス](#objectorientedPerl4894713004oneClass)で説明したとおり、関数名の後ろにパッケージ名を付けた場合が特別な呼び出し方法(**メソッドコール構文**)になり、呼び出された関数の第1引数には、パッケージ名が渡される。  
上記[プログラム例](#objectorientedPerl4894713004oneClassprogram)で定義している**new**や**uppercaseletter**がメソッドにあたる。  
例）`my $object = new package::string( qw(today) );`(new関数内の第1引数で受け取った値はパッケージ名)。  
そして、**uppercaseletter**メソッドは、**$object**から間接的(?)に呼び出すのが一般的であり、パッケージ名と関数名を連ねた呼び出し(`package::string::uppercaseletter`など)はメソッド流儀に反する。  
例：`$object->uppercaseletter();`  

このとき **$object** は、クラス(パッケージ)を探すところから始めるが、通常はblessにより紐付けられているため、その作業は省略される？  
その次に、クラス内から必要な関数を探すことになる。  
呼び出された関数内では、第1引数として、左側から呼ばれた( **$object**->メソッド )オブジェクト(クラス)名が設定される。  
この第1引数のことをメソッドのインボカント(invocant)と呼ぶ。  
もし、必要な関数を探し出せない場合、[継承](#objectorientedPerl4894713004oneInheritance)問題が発生し、親クラスを探し始めることになる。  

※インボカントとは、パッケージ名のことであり、インスタントメソッドの場合のインボカントはオブジェクトを指すリファレンスとのことになる。  
別の言い方をするならば、メソッドはインボカントと共に起動される。  


<a name="objectorientedPerl4894713004oneMethodprivate"></a>
###### プライベートメソッド
[変数](#variable変数)のひとつに、[レキシカル変数](#subVariable2lexical)がある。  
これを用いることで、隔絶されたメソッドを作ることができる。  

<details><summary>展開。</summary>

以下、プログラム。
```perl
use v5.24;

package parent;
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $self = shift;
	$self = ref($self) || $self;
	my $data = [];

	# インスタンス生成。
	bless $data, $self;
}

sub AUTOLOAD {
	return if our $AUTOLOAD =~ /::DESTROY$/;

	my $self = shift;
	$self = ref($self) || $self;	←☆これは自己満足のために必要(もとい、出力結果が判断しやすくするため)。
	return "$selfパッケージのAUTOLOADが呼ばれた。";
}

package child;
our @ISA = qw( parent );	# 継承作業。

my $set = sub {	←☆関数を変数に代入。
	my $pkg = shift;
	push @{$pkg}, @_;
};

my $get = sub {	←☆関数を変数に代入。
	my $pkg = shift;
	shift @{$pkg};
};

sub setget() {
	my $pkg = shift;
	my $arg = shift;

	if( "$arg" eq 'set' ) {	←☆セッター。
		return $pkg->$set(@_);
	}
	elsif( "$arg" eq 'get' ) {	←☆ゲッター。
		return $pkg->$get;	←☆shiftで取り出しているため、配列からなくなる。
	}
}

package main;
sub main() {
	my $object = child->new();
	$object->setget(qw(set 値1 値2));	←☆第1引数で指定するのがめんどくさい。
	my $data = $object->setget('get');	←☆第1引数で指定するのがめんどくさい。
	say "$data";	# 値1
	$data = $object->setget('get');
	say "$data";	# 値2
	$data = $object->get();
	say "$data";	# childパッケージのAUTOLOADが呼ばれた。
}
main();
```
要は、[カプセル化](#objectorientedPerl4894713004oneEncapsulation)で行ったことの別版と言えるだろう。  

</details>


<a name="objectorientedPerl4894713004oneInheritance"></a>
##### 継承とは
別名：
サブクラス化・クラスの特殊化・導出  

Perlでは、データの継承はしないが、クラス(パッケージ)は継承(単一継承・多重継承)する。  
正確に言うならば、メソッド(関数)継承がある。  

そもそもの継承とは、既存の関数を引き継ぐこと。  
自分で定義(作成)していない関数をさも作成したように使えるようになる。  


パッケージ内で、**@ISA**を使う。  
```terminal
$ perl -E 'say @ISA';

$
```
現在は空になっているが、継承するときに、ここにクラスを持たせる。  
様式：
`our @ISA = qw( パッケージ名1 パッケージ名2 );`  
※多重継承例。  

* 探すメソッド優先順位。  
  1. 自身のクラス内からメソッドを探す。  
     ない場合、継承が行われ、次の方法で探す。  
  1. @ISAの先頭に追加されているクラス内からメソッドを探す。  
     ない場合、2番目・3番目と追加されたクラスを順に探し、それでも見つからない場合、次の方法に移る。  
     ※その継承元でも継承していた場合は、その継承をたどることを優先する。  
  1. 'UNIVERSAL::メソッド'を探す。  
     ない場合、次の方法で探す。  
  1. 自身のクラス内のAUTOLOADメソッドを探す(呼び出す名前で探すことを諦めた)。  
     ない場合、継承元から探す。  
  1. @ISAの先頭に追加されているクラス内からAUTOLOADメソッドを探す。  
     ない場合、2番目・3番目と追加されたクラスを順に探し、それでも見つからない場合、次の方法に移る。  
     ※その継承元でも継承していた場合は、その継承をたどることを優先する。  
  1. UNIVERSAL::AUTOLOADメソッドを探す。  
     ない場合、エラーが発生する。  

<a name="objectorientedPerl4894713004oneInheritancesample"></a>
以下、具体例）

<details><summary>展開。</summary>

```perl
use v5.24;

package succession;	# 親クラス定義
sub main() {
	say "succession Package main関数";
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref($pkg) || $pkg;
	my $name = shift;	# 第2引数：ブレス内容。

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { created => $name }, $pkg;	←☆第2引数必要。
}
sub output() {
	my $self = shift;
	return "\U$self->{created}";	# ブレス内容を大文字化して呼び出す。
}
sub parent() {
	my $self = shift;
	return '本当の親クラスのメソッド。';
}

package accession;	#	子クラス定義
our @ISA = qw( succession );	# 継承作業。
		#	blessの第2引数を省略した場合、このクラス内に上位関数と同名の関数を作成に関わらず、上位の関数を呼ぶ(日本語が可笑しい)。

sub output() {
	my $pkg = shift;
	my $data = $pkg->SUPER::output();	# 親クラスのメソッドを呼び出す。
	return "accession--->output($data)";
}

sub accession_output() {
	return "accession_output関数";
}

package inheritance;	# 孫クラス定義。
our @ISA = qw( accession );	# 継承作業。

sub output() {
	my $pkg = shift;
	#my $data = $pkg->SUPER::output();		# 子クラスのメソッドを呼び出す。
	my $data = $pkg->succession::output();	# 親クラスのメソッドを呼び出す。
	return "third_third($data)";
}

package main;
sub main() {
	my $objectFirst = succession->main( qw(helloWorld.) );	# succession Package main関数
	say $objectFirst->output();				# HELLOWORLD.	←☆親クラスの関数。

	my $objectSecond = accession->main( '20220one130' );	# accession Package main関数
	say $objectSecond->output();			# accession--->output(20220ONE130)	←☆子クラスの関数(大文字化されている)。

	my $objectThird = inheritance->main( qw(third) );	# inheritance Package main関数
	say $objectThird->output();	# third_third(THIRD)	←☆孫クラスの関数(大本の親クラスを利用している)。
						# もし、1つ上の子クラスを呼び出す場合は、処理が変わってくる。
						#	third_third(accession--->output(THIRD))
	say $objectThird->accession_output();	# accession_output関数	←☆孫から子(1つ上)クラスの関数を呼び出せている。
	say $objectThird->parent();	# 本当の親クラスのメソッド。	←☆子クラスに無いため、親クラスから探し出す。
}
main();
```
**@ISA**は、「イズア(〜is a)」と呼ぶ。  

以下、出力結果。
```terminal
succession Package main関数
HELLOWORLD.
succession Package main関数
accession--->output(20220ONE130)
succession Package main関数
third_third(THIRD)
accession_output関数
本当の親クラスのメソッド。
```

</details>

また、**our @ISA = qw( XXX );** は、**use base qw( XXX );** に書き換えることができる。  
書き換える利点は、コンパイル時に実行されるため、@ISAが引き起こすエラーを以前に知ることができる。  


<a name="objectorientedPerl4894713004oneInheritanceMultipleinheritance"></a>
###### 多重継承
他のプログラミング言語では、多重継承は忌み嫌われているほど尻尾を巻いて逃げ出すほどの存在で有名だ。  
しかし、Perlの場合は、継承するのは関数のみであり、データは継承しない。  
そのため、Perlでの多重継承はよく使われているとのこと。  

<a name="objectorientedPerl4894713004oneInheritanceMultipleinheritancesample"></a>
以下、多重継承プログラム。

<details><summary>展開。</summary>

```perl
use v5.24;

package ALPHABET::AAA;
sub AAAMethod() {
	return "AAA::AAAMethod";
}
sub output() {
	return "AAA::output";
}

package ALPHABET::BBB;
sub BBBMethod() {
	return "BBB::BBBMethod";
}
sub output() {
	return "BBB::output";
}

package HORNBOOK::ABC;
our @ISA = qw( ALPHABET::AAA ALPHABET::BBB );	# 多重継承作業(クォートする順番重要)。

sub new {
	bless{};
}

package main;
sub main() {
	#my $objectAAA = AAAMethod ALPHABET::AAA();	←☆下記のメソッド呼び出しにて、エラーが出る(blessしていないのが原因)。
	#my $objectBBB = BBBMethod ALPHABET::BBB();	←☆下記のメソッド呼び出しにて、エラーが出る(blessしていないのが原因)。
	#my $objectABC = new HORNBOOK::ABC();		←☆古い呼び出し方。
	my $objectABC = HORNBOOK::ABC->new();

	#say $objectAAA->AAAMethod();	←☆ここでエラー。
	#say $objectBBB->BBBMethod();	←☆ここでエラー。
	say $objectABC->output();
}
main();
```
今回、**HORNBOOK::ABC**クラス内に、outputメソッドを作成した場合は、問題なく呼び出せる。  
上記[継承](#objectorientedPerl4894713004oneInheritancesample)のときに、**bless**の第2引数を省略した場合呼び出せない説明をしたのは、bless処理を親クラスで行っていたからであって、今回は、blessを子クラスで行うため、問題なく呼び出せる。  

以下、出力結果。
```terminal
AAA::output
```

</details>

<a name="objectorientedPerl4894713004oneInheritanceMultipleinheritancesampleparent"></a>
以下、多重継承したことにより、どの親の関数を使うかを示したプログラム。

<details><summary>展開。</summary>

```perl
package main;
sub main() {
	my $objectABC = new HORNBOOK::ABC();	←☆古い呼び出し方。
	my $objectABC = HORNBOOK::ABC->new ();	# qw( ALPHABET::AAA ALPHABET::BBB )が基準になったオブジェクト。
	say $objectABC->output();	# AAA::output	←☆これは、多重継承作業で、先頭にAAAが来ていたため(上記)。
	@ISA = qw( ALPHABET::BBB ALPHABET::AAA );	# 多重継承作業の入れ込む順番を変える。
	say $objectABC->output();	# BBB::output	←☆入れ替えたことで、出力結果が変わった。
}
main();
```
※一部のみ抜粋(他の部分が同じため)。  

</details>


<a name="objectorientedPerl4894713004oneInheritanceautoloaduniversal"></a>
###### メソッド継承-AUTOLOAD・UNIVERSAL
※バグを含む(過去のPerlバージョンのみであり、現在解消済み)。  

**@ISA**探索後、さらに[**AUTOLOAD関数**](#objectorientedPerl4894713004oneInheritanceautoloaduniversalautoload)・[**UNIVERSALパッケージ(クラス)**](#objectorientedPerl4894713004oneInheritanceautoloaduniversaluniversal)を探す。  
パッケージの中に存在しない関数があり、かつAUTOLOAD関数がある場合は、そのAUTOLOAD関数を呼び出す。  
また、複数の親クラスがあり、その呼び出し方(継承方法)が特別な呼び出し方法(メソッドコール構文)の場合、親クラスの中から関数を探し出し、見つからなければ、さらに親をたどっていく。  
そして、それでも見つからない場合に、今回の機能が働く。  

* メソッド継承  
  * [AUTOLOAD関数呼び出し](#objectorientedPerl4894713004oneInheritanceautoloaduniversalautoload)  
    呼び出した関数がどこにもない場合、かつ、AUTOLOAD関数がある場合は、それを呼び出す。  
    また、DESTROY関数があれば、それも呼び出す。  
  * [UNIVERSALパッケージ内関数呼び出し](#objectorientedPerl4894713004oneInheritanceautoloaduniversaluniversal)  
    呼び出した関数がどこにもない場合、かつ、AUTOLOAD関数もない場合は、UNIVERSALクラス内から該当の関数を探す。  
    そして、このクラス内に上記のAUTOLOAD関数があれば、それを使う。  
    それだけでなく、DESTROY関数があれば、それも呼び出す。  


<a name="objectorientedPerl4894713004oneInheritanceautoloaduniversalautoload"></a>
以下、AUTOLOAD関数呼び出し用プログラム。

<details><summary>展開。</summary>

```perl
use v5.24;

package first;
sub new() {
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref($pkg) || $pkg;

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless {}, $pkg;	# 第2引数必須。
}
sub AUTOLOAD {	←☆下記の"$object->theThird();"時に、この関数が呼ばれる。
	our $AUTOLOAD;
	my $self = shift;
	$self = ref $self;

	my $method = $AUTOLOAD =~ s/.*:://sr;	# パッケージ名除去。
	if( $method eq "four" ) {
		# 文字列の羅列(呼び出されて初めて関数が作成される)。
		eval q{
			# 関数定義(現時点では関数ではない)。
			sub four() {
				return '4つ目の関数。';
			}
		};
		die $@ if $@;	# 入力漏れがある場合強制終了。
		goto &four;	# 上記で作成した関数にジャンプ。
	}

	return "$selfパッケージのAUTOLOADが呼ばれた。";
}

package second;
our @ISA = qw( first );	# 継承作業。

sub secondFunc() {
	my $self = shift;
	$self = ref $self;
	return "$selfパッケージのsecondFunc関数";
}

package main;
say "クラス利用";
sub main() {
	my $object = new second();	←☆古い呼び出し方。
	my $object = second->new();
		#	パッケージ名が引数に使われるため、出力内容にsecondパッケージ名が使われる。
	say $object->secondFunc();	# secondパッケージのsecondFunc関数
	say $object->theThird();	# secondパッケージのAUTOLOADが呼ばれた。

	say second::secondFunc();	# パッケージのsecondFunc関数

	say $object->four();		# 4つ目の関数。	←☆文字列としてだけ存在していた関数を実際に呼び出したため、関数として定義され、そこで処理が行われた。

'以下、余談処理。';
	my $new = $object->new();
	say $new->secondFunc();	# secondパッケージのsecondFunc関数
	say $new->theThird();	# secondパッケージのAUTOLOADが呼ばれた。
	say $new->four();		# 4つ目の関数。
}
main();
```
これ以降にも出来ることはあるが、理解の範疇を超えているため、後日調べる。  

</details>

todo:
grep・ucfirst・strictなど。  
[strict](#practicalusePointerAnonymoussymbolicreference)は調べたことあるのだが・・・結局なんだっけ？  

todo:
デストロイではない同名のデストロイを呼び出したときにオートロードメソッドが呼ばれるようだ。  
その呼び出し契機を調べる(対策できるかも確認する)。  


<a name="objectorientedPerl4894713004oneInheritanceautoloaduniversaluniversal"></a>
以下、UNIVERSALパッケージ内関数呼び出し用プログラム。

<details><summary>展開。</summary>

```perl
use v5.24;

package UNIVERSAL;	# 存在しない関数を呼んだ場合、ここが使われる。
sub AUTOLOAD {
	my $self = shift;
	$self = ref $self;
	return "$selfパッケージのAUTOLOADが呼ばれた。";
}

sub speak {
	my $self = shift;
	$self = ref $self;

	return "$selfパッケージのspeakが呼ばれた。";
}

package first;
sub new() {
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref($pkg) || $pkg;

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless {}, $pkg;	# 第2引数必須。
}
sub output() {
	return 'first';
}

package second;
our @ISA = qw( first );	# 継承作業。

sub output() {
	my $pkg = shift;
	#if( $pkg->can('output') ) {
	if( eval { $pkg->SUPER::can('output') } ) {
		# evalブロック内でエラーが発生した場合、if文に入ってくる。
		# しかし、今回の判定方法であれば、エラーが発生しない場合に、if文に入ってくる。
		# 上記の比較だけではメソッドの存在確認だけで、実際にメソッドを呼んだわけではない。
		say "outputメソッドは継承先にある。";	←☆継承元と言う表現が正しい？
			# outputメソッドは継承先にある。	←☆出力された。
			#say $pkg->SUPER::output();	←☆これで親クラスのメソッドを呼ぶ(自身を呼んでは無限ループに陥る)。
	}

	if( eval { $pkg->isa('first') } ) {
		# isaメソッドは、リファレンスもしくは、クラスを含んだように見えるスカラーのみから呼び出せる。
		# そうでない場合、エラーが発生する。その対処に、evalを使っている。
		say "secondは、firstから継承している。";
	}

	eval {
			$pkg->SUPER::output()
		};	# ここで親クラスのメソッドを呼んでいる。
	print "親クラスのoutputメソッド呼び出し失敗$@" if $@;
	#say "";
	#say;
	return '2番目のクラス名';
}

package main;
sub main() {
	my $object = second->new();
	say $object->output();	# outputメソッドは継承先にある。
							# secondは、firstから継承している。
							# 2番目のクラス名
	say $object->third();	# secondパッケージのAUTOLOADが呼ばれた。	←☆メソッドが存在しないため。
	say $object->speak();	# secondパッケージのspeakが呼ばれた。	←☆UNIVERSALのメソッドを呼ぶ。

	say second::output();	# 親クラスのoutputメソッド呼び出し失敗Can't call method "output" on an undefined value at XXXX.pl line 51.
							# 2番目のクラス名
							# eval対応がない場合、以下のエラーが発生する。
							# Can't call method "isa" on an undefined value at 継承時のuniversal呼び出し.pl line 36.
	say &second::output('second');	# outputメソッドは継承先にある
									# secondは、firstから継承している。
									# 2番目のクラス名

	if( $object->can('input') ) {
		say 'inputメソッド存在する。';
	}
	elsif( $object->can('output') ) {
		say 'outputメソッド存在する。';		# outputメソッド存在する。
		say 'main：' . $object->output();	# main：2番目のクラス名
	}

say '以下、余談作業。';
	my $new = $object->new();
	say $new->output();	# outputメソッドは継承先にある。
						# secondは、firstから継承している。
						# 2番目のクラス名
	say $new->third();	# secondパッケージのAUTOLOADが呼ばれた。
	say $new->speak();	# secondパッケージのspeakが呼ばれた。
}
main();
```
※[eval](#practicaluseevalexceptionhandling)は別途解説済み。  

</details>

ユニバーサルクラスは、他のメソッドと衝突を起こす可能性があるため、普段使わない方が良いようだ。  
定義するならば、普遍的な誰でも気兼ねなく使えるようなメソッドにしておく必要がある。

canメソッドにより、親クラス以降に使いたいメソッドがあるかどうかを調べることができる。  
当たり前だが、isaメソッドと同じくリファレンス利用が必須になるため、その対処も必須になる。  
VERSIONメソッドにより、クラス内の **$VERSION** 変数値を返す(使い方不明)。  


<a name="objectorientedPerl4894713004oneInheritanceExplicitdata"></a>
###### データの明示継承
Perlにデータ継承できない仕組みは問題ないことの説明。  
1. 基本的にPerlのオブジェクトは無名ハッシュリファレンスを使うため、キーと値の組みになり、親クラスでの変数宣言が不要である。  
1. コンストラクタ(一般に**new**で生成)は継承可能であり、非常に**薄く**汎用的にできる(1つの親のコンストラクタだけで、他の派生関数に応じられる)。  

<details><summary>展開。</summary>

以下、データ継承不要を証明するプログラム・・・らしい。
```perl
use v5.24;

package first;
sub new() {
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref $pkg || $pkg;

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless { @_ }, $pkg;	# 第2引数必須。
}
sub output() {
	my $pkg = shift;	# 第1引数：パッケージ名

	for my $key (keys(%$pkg)) {
		my $value = $pkg->{$key};
		say "$key -> $value";
	}
}

package second;
our @ISA = qw( first );	# 継承作業。

package main;
sub main() {
	#my $objectA = new first(	古い呼び出し方。
	my $objectA = first->new(
				first=>'1番',
				'ファースト'=>'First',
			);
	$objectA->output();
				# ファースト -> First
				# first -> 1番

	#my $objectB = new second(	古い呼び出し方。
	my $objectB = $objectA->new(	# こんな呼び出し方(生成方法)も可能。
				second=>'2番',
				'セコンド'=>'Second',
			);
	$objectB->output();
				# セコンド -> Second
				# second -> 2番
}
main();
```
よく考えれば、そもそものデータ継承が必要な理由を知らないのだから不要な理由を突きつけられても分からない。  

</details>

todo:
他のプログラミング言語でオブジェクト指向を理解したときに、ここに帰ってくること。  


<a name="objectorientedPerl4894713004oneInheritancedatainheritance"></a>
###### データ継承
結局なんだかんだ言いながらデータ継承する方法はある。  

<details><summary>展開。</summary>

以下、そのプログラム。
```perl
use v5.24;

package first;
sub new() {
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref $pkg || $pkg;

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	bless {
			first=>'1番',
			@_,
		}, $pkg;	# 第2引数必須。
}
sub output() {
	my $pkg = shift;	# 第1引数：パッケージ名

	for my $key (keys(%$pkg)) {
		my $value = $pkg->{$key};
		say "$key -> $value";
	}
}

package second;
our @ISA = qw( first );	# 継承作業。

sub new() {
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref($pkg) || $pkg;

	# 以下、無名ハッシュリファレンスを指定パッケージにブレスする。
	#SUPER::new $pkg(	古い呼び出し方。
	$pkg->SUPER::new(	# ここで、親の初期値を取り込む(親データの継承)。
			second=>'2番',
			@_,
		);
}

package main;
sub main() {
	#my $objectA = new first(	古い呼び出し方。
	my $objectA = first->new(
				'ファースト'=>'First',
			);
	$objectA->output();
			# ファースト -> First
			# first -> 1番	←☆デフォルト値。

	#my $objectB = new second(	古い呼び出し方。
	my $objectB = second->new(
				'セコンド'=>'Second',
			);
	$objectB->output();
			# セコンド -> Second
			# first -> 1番	←☆デフォルト値。
			# second -> 2番	←☆デフォルト値。

	my $object = $objectB->new(
				'子'=>'child',
				first=>'ファースト',
			);
	$object->output();
			# 子 -> child
			# second -> 2番	←☆デフォルト値。
			# first -> ファースト	←☆デフォルト値を上書き。
}
main();
```
デフォルト値があることをデータ継承という？
想像と違うデータ継承なのだが、これでいいのか？  
絶対に違うよね。  

</details>

todo:
データ継承とは何かを調べること。  


<a name="objectorientedPerl4894713004oneDiversity"></a>
##### ポリモーフィズム(多態性)とは
別名：？  

子クラスが親クラスのプロパティとメソッドを引き継いだ上で、それらを変更できるというもの。  
プロパティとは、クラスが定義するデータのこと。  


<a name="objectorientedPerl4894713004oneOverloading"></a>
##### オーバーロードとは
別名：？  

Perlでは、オーバーローディング可能であり、**overload**プラグマモジュールを使う場合は、さらに演算子のオーバーロードも(C++のように)可能になる。  


<a name="objectorientedPerl4894713004oneOverride"></a>
##### オーバーライドとは
別名：？  

同名のメソッド(関数)を定義すること。  
親クラスのメソッドを子クラスで定義した場合、子クラスのメソッドが使われ、親クラスの同名メソッドは呼び出されない。  
もし、呼び出す場合は、親クラスの同名クラスだという明示した呼び出し方が必要になる。  

<details><summary>展開。</summary>

以下、プログラム例）
```perl
use v5.24;

package parent;
sub new() {
	my $pkg = shift;	# 第1引数：パッケージ名
	$pkg = ref($pkg) || $pkg;

	# 以下、無名配列リファレンスを指定パッケージにブレスする。
	bless [@_], $pkg;	# blessへの第2引数必須。
}

sub speak() {
	my $pkg = shift;	# 第1引数：パッケージ名
	my $pkgname = ref $pkg;

	say "\L\u$pkgname\E：配列内容出力。";
	for my $value ( @$pkg ) {
		say "\t$value";
	}
}

package child;
our @ISA = qw( parent );	# 継承作業。

sub speak() {
	# オーバーライド
	my $pkg = shift;	# 第1引数：パッケージ名
	my $pkgname = ref $pkg;

	$pkg->SUPER::speak(@_);	# 親クラスのメソッドを呼び出している(引数渡し)。	←☆@_を付けない場合も出力結果は変わらなかった(todo: 調べる)。
	# 以下、親クラスのメソッドに存在しない処理を追加している(ゆえに、オーバーライドする価値がある)。
	say "\l\U$pkgname\Eでの実行(オーバーライド)終了。";
}

package main;
sub main() {
	# 親クラスを直接呼ぶ。
	#my $objectParent = new parent( qw(本日は 晴天なり。 我思う故に我あり。) );	古い呼び出し方。
	my $objectParent = parent->new( qw(本日は 晴天なり。 我思う故に我あり。) );
	$objectParent->speak();
	#	以下、出力結果。
		#Parent：配列内容出力。
		#	本日は
		#	晴天なり。
		#	我思う故に我あり。

	# 子クラス(オーバーライド済み)メソッドを呼ぶ。
	#my $objectChild = new child( qw( 就職 天職 蜀魏呉) );	古い呼び出し方。
	my $objectChild = child->new( qw( 就職 天職 蜀魏呉) );
	$objectChild->speak();
	#	以下、出力結果。
		#Child：配列内容出力。
		#	就職
		#	天職
		#	蜀魏呉
		#cHILDでの実行(オーバーライド)終了。

	my $new = $objectChild->new();
	$new->speak();
	#	以下、出力結果。
		#Child：配列内容出力。
		#cHILDでの実行(オーバーライド)終了。
}
main();
```
引数の渡し方に問題があるのか、継承方法に問題があるのか分からないが、小さいプログラムでは引数を渡さない方法が分からない。  
　　↑  
どういう意味で追記したのか忘れた。  
ありがたいことに、他の部分で説明されていた。  

</details>

todo:
@_なしの場合の引数を渡さない方法を調べる。  


<a name="objectorientedPerl4894713004oneInterface"></a>
##### インタフェイスとは
別名：？  

残念なことに、基本的には、[tie変数](#practicalusetiemagically)の[ハッシュ](#practicalusetiemagicallytiemishmash)を用いて実装するそうだ。  
あぁさすがに、そこまで不要だと思った矢先に、こんな結果になってしまった。  
余談だが、タイ変数のなかで最初に作られたのがハッシュとのこと(配列版が最後なのだろう)。  

しかし、タイ変数をどのようにインタフェイス作成に紐付けるのかが分からないため、実装断念。  

todo:
小さいプログラム例を作る。  


<a name="objectorientedPerl4894713004oneEncapsulation"></a>
##### カプセル化とは
別名：？  

クラス内で値を設定・取得するメソッドを作成するが、Perlの場合は、その値を直接書き換えできる。  
要は、メソッドを経由せずに書き換えることが出来るため、オブジェクト指向プログラミングの概念から逸脱している。  
そのため、それを避けるためにもgetter/setterメソッドを作成する。  
※今の時代は、遺物と言われているようだが・・・どうなんだろう。  

<details><summary>展開(破綻プログラム)。</summary>

以下、1つのメソッドでセッターとゲッターを担うプログラム。
```perl
use v5.24;

package Package::hashObject;
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $self = shift;
	$self = ref $self || $self;

	# ハッシュ向けのインスタンス生成。
	bless {}, $self;
}

sub package() {	←☆セッター・ゲッター
	my $pkg = shift;
	# 値の変更などを直接行わず、ここでカプセル化を行うことにより、安全に値の変更などができている。
	# ※今回の場合は単純だから以下の処理で対処できているが、本来であれば、セッターゲッターは分けた方が良い。

	if( @_ ) {
		# 引数がある場合、値を代入する。
		$pkg->{package} = shift;	←☆セッター処理。
	}
	else{
		# 引数が無いため、値を取り出す。
		$pkg->{package};	←☆ゲッター処理。
	}
}

package main;
sub main() {
	my $object = Package::hashObject->new();
	say $object->package();	# 空文字列(undef)	←☆値の取り出し。
	$object->package('メインパッケージ');	←☆値の代入(カプセル化により、直接渡さずに代入している)。
	while( my( $key, $value ) = each %$object ){
		say "$key->$value";	# package->メインパッケージ
	}
	say $object->package();	# メインパッケージ	←☆値の取り出し。
}
main();
```
欠点は、処理が複雑化すること。  
そのため、このやり方は採用してはならないとのこと。  

下位クラスのメソッド処理にも独自処理を入れられるが、その前に親クラスのメソッドを呼ぶ。
```perl
use v5.24;

package Package::parent;
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $self = shift;
	$self = ref $self || $self;

	# 無名配列リファレンスのインスタンス生成。
	bless [], $self;
}

sub get_package() {
	my $pkg = shift;
	my $index = shift;

	# 値を取り出す。
	return $$pkg[0] if "$index" eq '';
	return $$pkg[$index] unless "$index" eq '';
}

sub set_package() {
	my $pkg = shift;
	#my $data =shift;

	# 値を代入する。
	push @$pkg, shift;
}

package Package::hashObject;
our @ISA = qw( Package::parent );	# 継承作業。

sub set_package() {	←☆セッターではなく、インスタンス生成メソッドにすべきだったようだ。
	my $pkg = shift;

	# 値を代入する。
	foreach my $value (@_) {
		# 下位専用の処理をする前に、親クラスのメソッドを呼び出す。
		# その渡す前に、ここで加工している(加工後の値が親クラスのメソッドに渡される)。
		$pkg->SUPER::set_package("<$value>");
	}
	#push @$pkg, $_ for qw(one two three);	←☆値を代入するたびにこの処理も走るため、バグになっている。
}

package main;
sub main() {
	my $object = new Package::hashObject;	# 古い呼び出し方。
	my $object = Package::hashObject->new;
	say $object->get_package();		# 空文字列(undef)
	say $object->get_package(1);	# 空文字列(undef)	←☆セッターが動いていないため、何も取り出せない。
	$object->set_package('1つ目追加');	# この時点で、下位クラスのメソッドを呼び出しているため、3つの値も代入されている。
	my $get =  $object->get_package();
	say "$get";						# <1つ目追加>
	say $object->get_package();		# <1つ目追加>
	say '-' x 30;
	$object->set_package('2つ目追加');
	say $object->get_package();		# <1つ目追加>
	say $object->get_package(1);	# <2つ目追加>
}
main();
```
~~一部バグはあるが、やりたいことは分かるだろう~~。  

以下、ゲッターの自動生成により、値を取り出すだけならば、自動化できる。
```perl
sub _accessible() {
	exists $hash{$_[1]};
}

sub AUTOLOAD() {
	# ここでゲッターメソッドを定義する。
	my $self = shift;

	#say "呼び出しメソッド名：$AUTOLOAD";
	#$AUTOLOAD =~ /.*::get(_\w+)/	# 変数名取りだし。
	#	or croak "メソッドが存在しない：$AUTOLOAD";
	# exists $self->{$1}	# 属性を探す(変数の存在確認)。
	# 	or croak "属性が存在しない：$1";
	#$self->_accessible($1)	# getから始まるがそれ以降に存在しない変数の場合に呼び出される(例：get_hoge)。
	#	or croak "属性発見できず($1)。";
	#$self->{_read_count}++;	# 本メソッドの呼び出し回数を数える。  
	if( $AUTOLOAD =~ /.*::get(_\w+)/ && $self->_accessible($1, 'read') ) {
		my $attr_name = $1;
		say $_[0]->{$attr_name};
		*{$AUTOLOAD} = sub { return $_[0]->{$attr_name} };	←☆*{$AUTOLOAD}で警告が出る。
		return $self->{$attr_name};
	}

	#return $self->{$1};	# 値を返す。
	croak "不明メソッド：$AUTOLOAD";	←☆当たり前だが、異なる返し方をすることで、柔軟性を生むオートロードメソッドになる。
}
```
※ソースコードの一部のみ。  
呼び出し例）`$object->get_editor();`  

<details><summary>オブジェクト指向とは真逆の価値観(グローバル変数)。</summary>

親クラスと子クラスに関係なく、代入した配列内容を一度に取得する場合は、カプセル化とは真逆の価値観として、対象の配列をグローバルとして扱う必要がある。  
以下、それっぽいプログラム。
```perl
use v5.24;

our %ABSURDITY;	# どのようなパッケージだろうが、全ての配列リファレンスを格納するハッシュ変数。

package Package::parent;
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my $self = shift;
	$self = ref $self || $self;

	# 無名配列リファレンスのインスタンス生成。
	bless [], $self;
}

sub get_package() {
	my $pkg = shift;
	my $index = shift;

	# 値を取り出す。
	return @$pkg if "$index" eq '';
	return $$pkg[$index] unless "$index" eq '';
}

sub set_package() {
	my $pkg = shift;

	# 値を代入する。
	push @$pkg, shift;	←☆セッター処理。
	my $hash = ref $pkg;
	$ABSURDITY{$hash} = $pkg;	# ここで値を格納している($pkgではなく@$pkgのほうがよかったか？)。
}

package Package::hashObject;
our @ISA = qw( Package::parent );	# 継承作業。

sub set_package() {
	my $pkg = shift;

	# 値を代入する。
	foreach (@_){
		$pkg->SUPER::set_package(">$_<");	# 親クラスのメソッドを呼び出す前に加工する。
	}
}

package main;
sub main() {
	my $object = new Package::hashObject;
	say $object->get_package();		# 空文字列(undef)
	$object->set_package('1つ目追加');
	my ($get) =  $object->get_package();
	say "$get";						# >1つ目追加<
	$object->set_package(qw(2つ目追加 3つ目追加 4つ目追加));
	say $object->get_package();		# >1つ目追加<>2つ目追加<>3つ目追加<>4つ目追加<
	say $object->get_package(2);	# >3つ目追加<
	say "-" x 30;
	say $ABSURDITY{'Package::hashObject'};	# Package::hashObject=ARRAY(0x7fb9bb806320)
	say $ABSURDITY{'Package::parent'};		# 空文字列(undef)
	say "-" x 30;
	my $array = $ABSURDITY{'Package::hashObject'};	# グローバルハッシュ変数から取り出す。
	say "$array";	# Package::hashObject=ARRAY(0x7fb9bb806320)
	say "@$array";	# >1つ目追加< >2つ目追加< >3つ目追加< >4つ目追加<	←☆グローバルハッシュからさらに中身を取り出す。
}
main();
```
要は、今回ハッシュにしたことにより、パッケージごとに個別に取り出せるハッシュグローバル変数を使った。  
配列ならば、パッケージにかかわらず、全ての値を1つのグローバル配列に格納できると言うこと・・・だろう。  
このプログラムのどこにオブジェクト指向プログラミング要素が詰まっているのだろう・・・唾棄すべきプログラムを作ってしまったと思うべきだよね。  

</details>

</details>

循環参照を避けるには、弱い参照カウントとして、
`weaken( $変数など )`;
を使うことで解決できる。  
呼び出し：`use WeakRef qw(weaken);`  
しかし、私の環境では、呼び出せず、エラーになった。  
※[CPANモジュール](https://metacpan.org/pod/WeakRef)の導入が必須のようだ。  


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

* [CPANM](#practicalusecpanm)  
  * 利用方法  
  * ~~CPAN内の検索方法~~  


<a name="objectorientedPerl4894713004three"></a>
#### 第3章 オブジェクト指向Perl入門
オブジェクト指向プログラミングをPerl言語でやる場合、ルールは3つしかない。  

* ルール。  
  * クラス作成には、パッケージを付ける。  
    `package パッケージ名;`  
  * メソッド作成には、関数定義を行う(パッケージ内に処理を直接書くな)。  
    `sub 関数名{ 処理; }`  
  * オブジェクト作成には、リファレンスを[bless](#practicaluseblessoperator)する。  
    `bless Perlにある型, パッケージ名`  
    ※第1引数：スカラ・配列・ハッシュ・関数・正規表現・型グロブなどありとあらゆる型を指定できる。  
    ※第2引数：パッケージ指定必須。  

* 細かいルール  
  * ハッシュリファレンス利用時。  
    キーは、アンダースコアから名前を付けるのが暗黙の了解になっている。  
    例）`{_key => 'value'}`  

※基本は第1章の各項目で説明している部分で補われているだろう。  

<a name="objectorientedPerl4894713004treeconstructor"></a>
他の言語の場合は、**new**メソッド(コンストラクタ)により、新規オブジェクトを作成後に初期化用メソッドを呼び出すのが一般である。  
しかし、Perlの場合は、分けるのは短所になってしまうため、新規オブジェクト作成と初期化処理は一緒で構わない(構わないと言うより推奨というか必須とする)。  
当然、一緒にするため、コンストラクタメソッド内で新規オブジェクト作成と初期化処理を分けるのは意味が無い(複雑な処理のときは分ける場合がある)。  
ただし、どんな理由があろうが、**メソッド呼び出し**はアロー演算子を使うように統一すること。  


<a name="objectorientedPerl4894713004threereadonly"></a>
以下、ユーザへの正しい操作を示すやり方のひとつ。
```perl
use v5.24;	# 現時点でv5.38が端末にある最新版。
use Carp 'croak';
use utf8;
use Encode;

use Devel::Peek;	# 組み込みモジュールではない。

binmode STDOUT, ':encoding(UTF-8)';

package Package::object;	←☆オブジェクト指向プログラミングのルールの1つ(パッケージ作成)。
sub readOnly() {	←☆オブジェクト指向プログラミングのルールの1つ(関数定義)。
	my ($this, @args) = @_;	# レキシカルスコープ配列(@args)に(残りの)引数リストをコピーする。
	$self = ref($self) || $self;	# 既存オブジェクトからインスタンス生成可能にする処理。

	print "処理続行(@args)" if @args == 0;

	Dump $args[0];
	croak "読み取り専用-引数不要(@args)" if @args > 0;#	←☆引数値がある場合は、書き換える意図があると判断し、終了する。
}

&readOnly();	# 処理続行()
&readOnly('引数を渡す', 'その2');	# 読み取り専用-引数不要(その2) at main.pl line 16.
```
このやり方でも構わないが、使わない限り判断できないと言うことであり、スムースにコーディングが出来ない。  
~~そのため、やり方のひとつではあるが、お勧めではない~~ (どういう理由で勧められなかったか覚えていない3/13)。  

※croakは、仕様上日本語表記することができない(する場合は、モジュール導入が必須になるだろう)。  

<a name="objectorientedPerl4894713004threesetterreadonly"></a>
読み取り専用メソッドだと判明するのは呼び出してから判明するのは煩わしいため、最初からメソッド名で示しておけば良い。  
と言うことで、以下のように**set**と言う文字を付けることで、メソッドの利用時に引数設定を意識させることができる。
```perl
sub set_editor() {
	my ($self, $editor, @option) = @_;
	$self->{_editor} = $editor if $editor;

	return ($self->{_editor}, );
}
```
逆に、**get**とメソッド名に付けることで、設定値を呼び出すメソッドだと理解してもらえる(読み取り専用メソッド)。  

<a name="objectorientedPerl4894713004threenotencapsulation"></a>
以下、オブジェクト指向プログラミングに反したデータ取得。
```perl
sub main() {
	my $object = child::hoge->new();

	say $object->{_editor};	# vi	←☆データを直接触れるのはオブジェクト指向プログラミングに反している。
}
&main();
```
なぜか、データが裸になった状態なので、かなり危険なプログラムになっている。  
しかし、カプセル化する方法が分からない。  

<a name="objectorientedPerl4894713004threeFollowTheRules"></a>
以下、[冒頭](#objectorientedPerl4894713004three)のルールに従ったオブジェクト指向プログラム。
```perl
$VERSION = "0.002";
use v5.24;	# 現時点で端末に最新版のv5.42.0がある。

package Package::sample;#	←☆オブジェクト指向プログラミングのルールの1つ(パッケージ作成)。
sub new() {#	←☆オブジェクト指向プログラミングのルールの1つ(関数定義)。
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my ($self, @args) = @_;	# レキシカルスコープ配列(@args)に(残りの)引数リストをコピーする。
	$self = ref($self) || $self;	# 既存オブジェクトからインスタンス生成可能にする処理。

	# ハッシュリファレンス
	my $hash = {
			@args,
		};

	# インスタンス生成。
	bless $hash, $self;	#	←☆オブジェクト指向プログラミングのルールの1つ(オブジェクト作成にblessを使う)。
	return $hash;
}

sub output() {
	my ($pkg, $key) = @_;

	return $pkg->{$key};
}

package main;
sub main() {
	my $object = Package::sample->new(data=>"デ\tタ", value=>'バリュ\t' );
	say $object->output('data');		# 	デ	タ
	say $object->output('value');		# 	バリュ\t
	say $object->output();				#	(空行)	←☆croakで処理を中断したかったが、croakを(私の技術がなくて)動かせない。
}
main();
```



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

CPANに繋がらない(cpan利用は古い)。  
※今後は、CPANM(#practicalusecpanm)を使うこと。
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

現在、OLEと言うのは廃止されており、ActiveXという名称に変わっているようだ。  
しかし、Perlから操作できる方法はOLEに留まっているようでもある・・・情報が無く、全く分からない。  

* Excelの操作種類(モジュールの種類)  
  * [Win32::OLE](#practicalusemsExcelwinold)  
    Perl本体に同封モジュール。  
  * [Spreadsheet::ParseExcel](#practicalusemsExcelparseExcel)  
    別途モジュール導入が必須。  
    ※Excel2003まで対応可能(拡張子xlsのみ)。  
  * [Spreadsheet::ParseXLSX](#practicalusemsExcelparseXLSX)  
    別途モジュール導入が必須。  
    ※Excel2007以降も対応可能(拡張子xlsx)。  

きっとMacではどれも動きそうにない。  
そもそもMS-Office入れていないのだから動くわけないのだが・・・それとは別に、オフィス本体を入れている場合にモジュールを導入することで同じように動かせるのだろうか。  
だったらうれしいな(MacにMS-Office入れる気は無いけど)。  


<a name="practicalusemsExcelwinold"></a>
### Win32::OLE
[Win32::OLE](https://metacpan.org/pod/Win32::OLE)は・・・10年ほど前から更新が止まっているようだ(最終更新日は2014年？)。  
しかし、Perlプログラム本体に標準装備されていると思われるモジュールである。  
[OLEオートメーション拡張](https://perldoc.jp/docs/modules/libwin32-0.26/Win32/OLE.pod)(日本語訳)。  

α版というやる気の無い感じが何とも・・・もっとも、ソースコードは一般公開されているため、使いたければ自分で構築しろと言うことなのだろう・・・辛い(α版部分は、OLEイベントに限ってのことだと思うが・・・)。  

利用断念。  
名前通り、64ビットWindowsOSでは動かない。  
レジストリをいじることで動くようにできるのだろうが、Perlの範疇を超えるため、一時中断する。  

* メソッド一覧。  
  * new([プログラムID](#practicalusemsExcelwinoldprogidtable), [終了メソッド名] )  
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

<details><summary>読み取りのみのプログラム例）</summary>

以下、サンプルプログラム）
```perl
use v5.24;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
use Cwd;
use Encode;
use utf8;
use strict;

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

sub excelRead() {
	my $workBook;
	my $currentDir = Cwd::getcwd();

	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die "cannot get active excel!";
	Win32::OLE->Option(CP=>CP_UTF8, Warn=>3 );	←☆これが必須になったが、これは何をしている？
	my $fileName = 'メモYYYYMMDD.xlsx';	# xlsxファイル名。
	my $dirFilename = "$currentDir/$fileName";
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	if( -f $shiftJIS->encode($dirFilename) ){
		$workBook = $excel->Workbooks->Open( $dirFilename );
	}
	else{
		print "ファイルを見つけられない($dirFilename)";
		return 0;
	}
	my $sheet = $workBook->Worksheets("用語集");
	my $ii = 1;
	for( my $hashTmp = $sheet->Cells(1, $ii); $hashTmp->{Value} ne ""; $ii++ ) {
		# 1行目のA列から1列づつ右にづれてセル内容を表示する(連続することが前提であり、空セルになったった時点で処理を抜ける)。
		$hashTmp = $sheet->Cells(1, $ii);
		say $hashTmp->{Value};
	}
	$workBook->Close();
	$excel->Quit();
}
&excelRead();
```
他のモジュールでは、エンコードとデコードを駆使する必要があり、投げ出した。  
そして、純正品(?)に戻ってきたのだが、やっぱり必要だった。  
それでもある程度は少ないが。  

</details>

<details><summary>別名保存のプログラム例）</summary>

```perl
use v5.24;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
use Cwd;
use Encode;
use utf8;
use strict;

binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

sub excelRead() {
	my $workBook;
	my $currentDir = Cwd::getcwd();

	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die "cannot get active excel!";
	Win32::OLE->Option(CP=>CP_UTF8, Warn=>3 );	←☆これが必須になったが、これは何をしている？
	my $fileName = 'メモYYYYMMDD.xlsx';	# このファイルを開く。
	my $dirFilename = "$currentDir/$fileName";
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	if( -f $shiftJIS->encode($dirFilename) ){
		$workBook = $excel->Workbooks->Open( $dirFilename );
	}
	else{
		print "ファイルを見つけられない($dirFilename)";
		return 0;
	}
	my $sheet = $workBook->Worksheets("用語集");	# このシート内容を読み込む。
	my $ii = 1;
	say "以下、Excel内容。";
	for( my $hashTmp = $sheet->Cells(1, $ii); $hashTmp->{Value} ne ""; $ii++, $hashTmp = $sheet->Cells(1, $ii) ) {
		say "\t$hashTmp->{Value}";
	}
	say "以下、書き換え。";
	my @write = qw(本日は 晴天 なり。);
	my $newfile = "new_$fileName";	# 別名保存時のファイル名。
	while( my( $ii, $value) = each @write ) {
		$sheet->Cells(1, $ii+1)->{Value} = "<$value>";
	}
	$ii = 1;
	for( my $hashTmp = $sheet->Cells(1, $ii); $hashTmp = $sheet->Cells(1, $ii), $hashTmp->{Value} ne ""; $ii++ ) {	←☆こんなfor文が出来るんだね(,記号はどの論理演算子にあたるのだろうか)。
		say "\t$hashTmp->{Value}";
	}
	$excel->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
	$workBook->SaveAs($newfile);
	$excel->{DisplayAlerts} = 1;
	$workBook->Close();
	$excel->Quit();
	say "以上。";
}
&excelRead();
```

</details>

<details><summary>上書き保存のプログラム例）</summary>

```perl
use v5.24;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
use Cwd;
use Encode;
use utf8;
use strict;

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

sub excelRead() {
	my $currentDir = Cwd::getcwd();

	Win32::OLE->Option(CP=>CP_UTF8, Warn=>3 );
	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die "cannot get active excel!";
	my $fileName = 'メモYYYYMMDD.xlsx';	# 既存ファイルそして、上書き保存ファイルでもある。
	my $dirFilename = "$currentDir/$fileName";
	my $shiftJIS = find_encoding('Shift-JIS');

	$dirFilename = $shiftJIS->encode($dirFilename);	# SJISになったまま作業を継続するため、正規表現や比較演算子に使う場合は、utf8に戻す必要がある。
	unless( -f $dirFilename ) {
		print "ファイルを見つけられない($dirFilename)";
		return 0;
	}
	my $workBook = $excel->Workbooks->Open( $dirFilename );
	my $sheet = $workBook->Worksheets("用語集");
	my @write = qw(本日は 晴天 なり。);
	my $newfile = "new_$fileName";
	while( my( $ii, $value) = each @write ) {
		say $sheet->Cells(1, $ii+1)->{Value};	# 書き換え前の値を出力。
		$sheet->Cells(1, $ii+1)->{Value} = "<$value>";	# 書き換え。
	}
	say "-" x 30;
	my $read = $sheet->Cells(1, 1)->{Value};
	for( my $ii = 2; $read ne ""; $ii++ ) {
		say $read;	# 書き換えられたか確認。
		$read = $sheet->Cells(1, $ii)->{Value};
	}
	$excel->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
	#$workBook->SaveAs($newfile);	別名保存。
	$workBook->Save();	# 上書き保存。
	$workBook->Close();
	$excel->{DisplayAlerts} = 1;
	$excel->Quit();
	say "以上。";
}
&excelRead();
```
文字コードの扱いは、相変わらず難しい。  
Perl7では、普通に多バイト文字を何もせずに使えるようになって欲しい。  
しかし、Unicodeのセマンティクスは含めないこが絶対的に決まっているようだ。  
それがどういう意味か分かってないけど。  

</details>


<a name="practicalusemsExcelwinoldprogidtable"></a>
#### Win32::OLE-プログラムID
指定可能なプログラムIDを以下に示す。

|Microsoftオブジェクト名|プログラムID|
|-----------------------|------------|
|Microsoft Excel|Excel.Application|	←☆今回は、これのみ使う。
|Microsoft Word|Word.Application|
|Microsoft Word Document|Word.Document|
|Microsoft Access|Access.Application|
|Microsoft Outlook|Outlook.Application|
|ADODB Connection|ADODB.Connection|
|ADODB Recordset|ADODB.Recordset|
|Windows Scripting Host|Wscript.Shell|
|Microsoft Internet Explorer|InternetExplorer.Application|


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
　　　・
　　　・
　　　・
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
　　　・
　　　・
　　　・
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
$ perl -e "use Spreadsheet::ParseXLSX;"	←☆モジュール未導入確認。
Can't locate Spreadsheet/ParseXLSX.pm in @INC (you may need to install the Spreadsheet::ParseXLSX module) (@INC contains: C:/Perl64/site/lib C:/Perl64/lib .) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
$ ppm-shell	←☆PerlPackageManager起動。
ppm 4.21 (ActivePerl 2404)
Copyright (C) 2013 ActiveState Software Inc.  All rights reserved.
ppm> install Spreadsheet::ParseXLSX	←☆モジュールインストール。
Downloading Spreadsheet-ParseXLSX-0.27...redirect
Downloading Spreadsheet-ParseXLSX-0.27...done
　　　・
　　　・
　　　・
Updating files in site area...done
 317 files installed
ppm> quit
$ perl -e "use Spreadsheet::ParseXLSX;"	←☆エラーが出ないため、インストールに成功したと見なす。
$
```
※空行削除。  

今回、ActiveState社の[Perl](https://www.activestate.com/products/perl/)による**Perl Package Manage**を使っているため、それ以外のPerlディストリビューションでは同じ方法でインストールできないだろう。  

</details>

[Spreadsheet::ParseExcel](#practicalusemsExcelparseExcel)をXMLに拡張したようだ。  
これぞ、オブジェクト指向プログラミングって感じか？  

* 小さい目次。  
  * [読み取りサンプル](#practicalusemsExcelparseXLSXsampleprogram)  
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
	say encode('utf-8', $cell->value());	# 意味イミ	←☆末尾に振り仮名がついている(当然Excel側にはない片仮名)。
}
&main(@ARGV);
```
私には使いこなせない。  
エンコードとデコードの組み合わせとか無理。  
何より、末尾にゴミが付くのは勘弁願いたい。  

<details><summary>簡易プログラム</summary>

以下、既存のExcelファイルの読み込み。
```terminal
use v5.24;
use Spreadsheet::ParseXLSX;
use Encode qw(encode decode find_encoding);
use Cwd;
use strict;

sub excelXLSX() {
	my $currentDir = Cwd::getcwd();

	my $fileName = 'メモYYYYMMDD.xlsx';	# xlsxファイル名。
	my $dirFilename = "$currentDir/$fileName";
	my $excelObj = Spreadsheet::ParseXLSX->new();	# ParseXLSX用のインスタンス生成
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');
	unless( -f $dirFilename ) {
		print "ファイルが存在しない";
		say "($dirFilename)";
		return;
	}

	my $workBook = $excelObj->parse( $dirFilename );	# xlsxファイル読み込み
	for my $sheet ( $workBook->worksheets() ) {			# worksheetオブジェクト取得
		say "シート名：" . $shiftJIS->encode($sheet->get_name);
		if( $sheet->get_name eq $shiftJIS->decode("用語集") ) {	←☆こんなところでもデコード。
			for( my $ii = 0; 12 > $ii; $ii++ ) {	# 1行目のA列からK列のセルを順に読む。
				#my $cell = $sheet->get_cell(0, $ii);
				#say $shiftJIS->encode($cell->value);	←☆分割しても出力可能。
				say $shiftJIS->encode( $sheet->get_cell(0, $ii)->value );
			}
		}
		else{
			next;
		}
	}
}
&excelXLSX();
```
※UTF8プラグマはない及び、ファイルのエンコードはShift-JIS。  

どんなにこねくり回そうが、エンコード問題はついて回る。  
そして、このモジュール固有の問題として、振り仮名も末尾について回る。  
使い物にならない。  

</details>


<a name="practicalusemsExcelparseXLSXMethod"></a>
##### メソッド

日本語が入力されているセル内容は、振り仮名が末尾に付くようだった。  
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
また、基本的なGUI開発にはPackジオメトリマネージャを主に使っていくため、何かあれば、そこに書き込んでいくことにする。  

そして、簡易的な動作確認だけならば、事前準備はほぼ不要。  
ターミナル上で、`ptksh`を打ち込むだけで完了する。  
そうすることにより、XQuartzのコンソール画面が起動する。  
そこに、ウィジェットなどを追加することで、画面が起動する。  
※すでに、**MainWindow -> $mw**が定義済みであるため。  

以下、ボタン追加例）
```terminal
ptksh V2.03 perl V5.034000 Tk V804.036  MainWindow -> $mw

	@INC:
	  perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level
	  perl5/perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0
	  perl5/perlbrew/perls/perl-5.34.0/lib/5.34.0/darwin-2level
	  perl5/perlbrew/perls/perl-5.34.0/lib/5.34.0
Type 'h<Return>' at the prompt for help
Reading history ...
ptksh> $mw->Button(-text=>'testButton',)->pack()	←☆今回、これを追加した。
# Tk::Button=HASH(0x7fc925b95d68)
ptksh>
```
上記で追加した1行入力後にEnterキー押下により、ボタン付きのウィンドウが起動する。  
※終了は、コンソール画面で**exit**を打ち込む。  

<a name="practicaluseGUIPerlTkcontents"></a>
* 目次  
  * [Perl/Tkの概要](#practicaluseTksummary)  
  * [HelloWorld](#practicaluseTkHelloWorld)  
  * [ジオメトリ管理](#practicaluseTkgeometrymanagement)  
    かなり重要な存在。  
    現在pack・grid・placeを調べた。  
  * [ウィジェット](#practicaluseTkwidgetscompendium)  
  * 特別なウィジェット  
    以下2種類は、他のウィジェットを内包する。  
    * メインウィンドウウィジェット  
      他のどのウィジェットよりも先に作られる。  
    * トップレベルウィジェット  
  * イベントのバインディング  
  * フォント関係  


<a name="practicalTkuseprestageinstall"></a>
### Perl/TkによるGUI開発するための前段階。
Perlを用いたTk開発のために、Tkをインストールするのは当然だが、それ以前にXサーバとやらを導入済みであることが大前提になる。  
もし、Xサーバを起動せずにTkプログラムを動かす場合、失敗する。  
以下、エラーメッセージ。
```terminal
couldn't connect to display ":0" at MainWindow.pm line 53.
MainWindow->new() at xxxx.pl line 12.
```
そのため、Xサーバの準備をする。  

一昔前は、[Macにも導入済み](https://support.apple.com/ja-jp/HT201341)だったようだが、今は個別に入れる必要がある。  
今回は、MacのXサーバ(X11？)である[XQuartz](https://www.xquartz.org)を入手し、インストールする(GUI操作)。  
また、インストール後は、**端末のログアウトが必要**になるため、事前にありとあらゆるソフトウェアでの編集作業を保存しておいた方が良い。  
~~現時点の最新バージョンは**2.8.5**のリリース日**2023-01-26**が存在している~~。  
現時点の最新バージョンは**2.8.6**のリリース日**2026-07-14**が存在している(`XQuartz-2.8.6.pkg`)。  


<a name="practicaluseTkinstall"></a>
### Perl/TkによるGUI開発。
当たり前だが、Perlには、GUI開発するための道具がない。  
そのため、外部から入手する必要がある。  
そして、[Tcl/Tk](https://www.tcl.tk)から派生した[Perl/Tk](https://metacpan.org/dist/Tk/view/Tk.pod)を使うことにする。  
※Tkのリンク先が合っているのか不明(複数あり正解が分からない。[Pod版のTk？](https://metacpan.org/pod/Tk))。  

以下、Tkモジュール導入済みか確認する。
```terminal
$ perl -e 'use Tk'
Can't locate Tk.pm in @INC (you may need to install the Tk module) (@INC contains: darwin-2level 5.34.0 ) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
$
```
エラーが発生したため、インストールされていないと言うこと・・・。  

<details><summary>CPAN経由のインストール(古いやり方→最新方法cpanm)。</summary>

[CPAN@wikipedia](https://ja.wikipedia.org/wiki/CPAN)：簡易的な説明があるため読んでおくこと。  
せっかくcpanに入れるのに、なぜかインストールが行われない。  
最新インストール方法：[cpanm](#practicaluseTkinstall_cpanm_install)  

インストール方法はいくつかあるようだが、~~せっかくなので[CPAN](#practicalusecpan)を利用したい~~ 今はcpanmだ。  
以下、簡易[インストール記録](./環境構築(インストール).md#guiProgramPerltkuse)。
```terminal
$ sudo perl -MCPAN -e shell	←☆sudo権限が必要なのか不明。
cpan[1]> install Tk
Appending installation info to darwin-2level/perllocal.pod
  SREZIC/Tk-804.036.tar.gz
  /usr/bin/make install  -- OK
cpan[2]> q
$
```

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

<details><summary>CPANM経由のインストール。</summary>

以下、cpanmでのインストール。
```terminal
$ cpanm Tk
--> Working on Tk
Fetching http://www.cpan.org/authors/id/S/SR/SREZIC/Tk-804.036.tar.gz ... OK
Configuring Tk-804.036 ... N/A
! Configure failed for Tk-804.036. See /Users/asakunotomohiro/.cpanm/work/1742712969.83057/build.log for details.
$
```
なぜかエラーになる。  

仕方ないため、Homebrew経由で以下インストール(結果的に失敗)。
```terminal
$ brew install tk	←☆Perl用のはない。

==> Auto-updating Homebrew...
Adjust how often this is run with HOMEBREW_AUTO_UPDATE_SECS or disable with
HOMEBREW_NO_AUTO_UPDATE. Hide these hints with HOMEBREW_NO_ENV_HINTS (see `man brew`).
==> Auto-updated Homebrew!
==> Updated Homebrew from 4.4.22 (0e1d945068) to 4.4.25 (fa9f8bd781).
Updated 2 taps (homebrew/core and homebrew/cask).
==> New Formulae
falcosecurity-libs               immich-go                        node-red                         sequoia-sqv
==> New Casks
focu                                     font-special-gothic                      nethlink

You have 23 outdated formulae and 1 outdated cask installed.


The 4.4.25 changelog can be found at:
  https://github.com/Homebrew/brew/releases/tag/4.4.25
Warning: No available formula with the name "tk".
==> Searching for similarly named formulae and casks...
==> Formulae
atkmm@2.28                 gtk+3                      gtkmm                      itk                        python-tk@3.12             tcl-tk ✔
fltk@1.3                   gtkdatabox                 gtksourceviewmm3           python-tk@3.10             spice-gtk

To install atkmm, run:
  brew install atkmm

==> Casks
font-kanchenjunga                font-kdam-thmor-pro              font-kodchasan                   font-krub

To install font-atkinson-hyperlegible, run:
  brew install --cask font-atkinson-hyperlegible
$
```
なぜかインストールできない。  
よく考えたら広域範囲でTkを探したら**tcl-tk**が出てくるわな・・・。  

</details>

<details><summary>手動のインストール(少し古い)。</summary>

cpan利用での導入に失敗したため手作業実施。  

以下、手動インストール。
```terminal
$ cpanm Tk
--> Working on Tk
Fetching http://www.cpan.org/authors/id/S/SR/SREZIC/Tk-804.036.tar.gz ... OK	←☆このURLを使う。
Configuring Tk-804.036 ... N/A
! Configure failed for Tk-804.036. See /Users/asakunotomohiro/.cpanm/work/1742715912.87107/build.log for details.	←☆導入失敗。
$ ll Tk-804.036*
ls: Tk-804.036*: No such file or directory
$ curl -O http://www.cpan.org/authors/id/S/SR/SREZIC/Tk-804.036.tar.gz	←☆ローカルディレクトリにダウンロード。
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 6860k  100 6860k    0     0  3516k      0  0:00:01  0:00:01 --:--:-- 3516k
$ ll Tk-804.036*
-rw-r--r--  1 asakunotomohiro  staff  7024993  3 23 16:48 Tk-804.036.tar.gz
$ tar -xvf Tk-804.036.tar.gz
x Tk-804.036/
x Tk-804.036/ppport.h
x Tk-804.036/copydate
x Tk-804.036/lib/
x Tk-804.036/lib/Tie/
x Tk-804.036/lib/Tie/Watch.pm
x Tk-804.036/uninstall
x Tk-804.036/add_version
x Tk-804.036/README.HPUX
x Tk-804.036/Text/
　　　・
　　　・
　　　・
x Tk-804.036/Tk/Pretty.pm
x Tk-804.036/Tk/ErrorDialog.pm
x Tk-804.036/tkGlue.c
$ cd Tk-804.036	←☆ディレクトリ移動。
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

MacOS.Tahoe向けの手動のインストールでは、Perlのバージョンが古く、ヘッダファイルが用意されていないため、Tkモジュールを用意できない。  


</details>

<a name="practicaluseTkinstall_cpanm_install"></a>
<details><summary>CPANMのインストール(失敗・正確にはC言語周りが古いため、個別コンパイルが発生する)。</summary>

[公式のインストール方法](https://github.com/miyagawa/cpanminus/tree/master)：`curl -L https://cpanmin.us | perl - App::cpanminus`  
Perlドキュメント：[App::cpanminus](https://perldoc.jp/docs/modules/App-cpanminus-1.7001/lib/App/cpanminus.pod)  
Perlドキュメント：[Tk](https://metacpan.org/pod/Tk)  

　　※ローカルディレクトリへのインストール方法(管理者権限不要)。  
→しかし、今回私は別の方法でインストールする。  

以下、簡易[インストール記録](./環境構築(インストール).md)。
```terminal
$ mkdir cpanm	←☆このディレクトリにcpanmモジュールを作る。
$ cd cpanm
$ curl -LOk https://raw.githubusercontent.com/miyagawa/cpanminus/master/cpanm
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  295k  100  295k    0     0   626k      0 --:--:-- --:--:-- --:--:--  626k
$ echo $?
0
$ ll
total 592
-rw-r--r--  1 asakunotomohiro  staff   296K  9月 29 17:32 cpanm	←☆これが今回欲しかったモジュール。
$ chmod 744 cpanm	←☆実行権限変更。
$ ll
total 592
-rwxr--r--  1 asakunotomohiro  staff   296K  9月 29 17:32 cpanm*	←☆実行可能にした。
$
$ echo $PERL_CPANM_OPT	←☆環境変数設定ない。

$ echo $PERL5LIB	←☆環境変数設定ない。

$ export PERL_CPANM_OPT="--local-lib=~/ cpanm/"	←☆環境変数設定実施。
$ export PERL5LIB="$HOME/.:cpanm/lib/perl5:$PERL5LIB"	←☆環境変数設定実施。
$
$ echo $PERL_CPANM_OPT
--local-lib=~/ cpanm/
$ echo $PERL5LIB
/Users/asakunotomohiro/.:cpanm/lib/perl5:
$
$ cpanm --self-upgrade	←☆コマンド実行失敗(何でだよ)。
zsh: command not found: cpanm
$ ./cpanm --self-upgrade
Unknown option: 1ocal-1ib
You are running cpanm from the path where your current perl won't install executables to.
Because of that, cpanm --self-upgrade won't upgrade the version of cpanm you're running.

  cpanm path   : ./cpanm
  Install path : /usr/local/bin

It means you either installed cpanm globally with system perl, or use distro packages such
as rpm or apt-get, and you have to use them again to upgrade cpanm.
$ cpanm -h	←☆コマンド実行失敗(何でだよ)。
zsh: command not found: cpanm
$ ./cpanm -h	←☆cpanmコマンドのヘルプ内容。
Unknown option: 1ocal-1ib
Usage: cpanm [options] Module [...]

Options:
  -v,--verbose              Turns on chatty output
  -q,--quiet                Turns off the most output
  --interactive             Turns on interactive configure (required for Task:: modules)
  -f,--force                force install
  -n,--notest               Do not run unit tests
  --test-only               Run tests only, do not install
  -S,--sudo                 sudo to run install commands
  --installdeps             Only install dependencies
  --showdeps                Only display direct dependencies
  --reinstall               Reinstall the distribution even if you already have the latest version installed
  --mirror                  Specify the base URL for the mirror (e.g. http://cpan.cpantesters.org/)
  --mirror-only             Use the mirror's index file instead of the CPAN Meta DB
  -M,--from                 Use only this mirror base URL and its index file
  --prompt                  Prompt when configure/build/test fails
  -l,--local-lib            Specify the install base to install modules
  -L,--local-lib-contained  Specify the install base to install all non-core modules
  --self-contained          Install all non-core modules, even if they're already installed.
  --auto-cleanup            Number of days that cpanm's work directories expire in. Defaults to 7

Commands:
  --self-upgrade            upgrades itself
  --info                    Displays distribution info on CPAN
  --look                    Opens the distribution with your SHELL
  -U,--uninstall            Uninstalls the modules (EXPERIMENTAL)
  -V,--version              Displays software version

Examples:

  cpanm Test::More                                          # install Test::More
  cpanm MIYAGAWA/Plack-0.99_05.tar.gz                       # full distribution path
  cpanm http://example.org/LDS/CGI.pm-3.20.tar.gz           # install from URL
  cpanm ~/dists/MyCompany-Enterprise-1.00.tar.gz            # install from a local file
  cpanm --interactive Task::Kensho                          # Configure interactively
  cpanm .                                                   # install from local directory
  cpanm --installdeps .                                     # install all the deps for the current directory
  cpanm -L extlib Plack                                     # install Plack and all non-core deps into extlib
  cpanm --mirror http://cpan.cpantesters.org/ DBI           # use the fast-syncing mirror
  cpanm -M https://cpan.metacpan.org App::perlbrew          # use only this secure mirror and its index

You can also specify the default options in PERL_CPANM_OPT environment variable in the shell rc:

  export PERL_CPANM_OPT="--prompt --reinstall -l ~/perl --mirror http://cpan.cpantesters.org"

Type `man cpanm` or `perldoc cpanm` for the more detailed explanation of the options.

$
```

以下、ローカルディレクトリにPerl環境を構築する準備。
```terminal
$ curl -L https://install.perlbrew.pl -o /tmp/install-perlbrew.sh	←☆ダウンロード。
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   170  100   170    0     0    241      0 --:--:-- --:--:-- --:--:--   241
100  1689  100  1689    0     0   1577      0  0:00:01  0:00:01 --:--:--  1577
$ echo $?
0
$
$ head -n 30 /tmp/install-perlbrew.sh	←☆冒頭30行分の内容確認。
#!/bin/sh


if [ -z "${PERLBREWURL}" ]; then
    PERLBREWURL=https://raw.githubusercontent.com/gugod/App-perlbrew/master/perlbrew
fi

clean_exit () {
    [ ! -z "${LOCALINSTALLER:-}" -a -f "${LOCALINSTALLER:-}" ] && rm ${LOCALINSTALLER:-}
    exit $1
}

if [ -z "${TMPDIR:-}" -o ! -d "${TMPDIR:-}" ]; then
    if [ -d "/tmp" ]; then
        TMPDIR="/tmp"
    else
        TMPDIR="."
    fi
fi

# TMPDIR could have been exported as variable
# so it is required to change to such directory always
cd $TMPDIR || clean_exit 1
LOCALINSTALLER=$(mktemp perlbrew.XXXXXX)

echo
if type curl >/dev/null 2>&1; then
  PERLBREWDOWNLOAD="curl -f -sS -Lo $LOCALINSTALLER $PERLBREWURL"
elif type fetch >/dev/null 2>&1; then
  PERLBREWDOWNLOAD="fetch -o $LOCALINSTALLER $PERLBREWURL"
$
$ perlbrew version	←☆通常の状態で確認する(問題なくバージョンが出る)。
/Users/asakunotomohiro/perl5/perlbrew/bin/perlbrew  - App::perlbrew/1.02
$ echo "$PERLBREW_ROOT"
/Users/asakunotomohiro/perl5/perlbrew
$ export PERLBREW_ROOT="$HOME/perl"	←☆環境変数設定実施。
$ echo "$PERLBREW_ROOT"	←☆ローカルディレクトリに変更した。
/Users/asakunotomohiro/perl
$ perlbrew init	←☆ローカルディレクトリを使う準備。

perlbrew root (~/perl) is initialized.
$ source "$HOME/perl/etc/bashrc"	←☆perlbrewをシェル関数として扱う準備。
$ ll "$HOME/perl/etc/bashrc"
-rw-r--r--  1 asakunotomohiro  staff   3.2K  9月 30 13:51 /Users/asakunotomohiro/perl/etc/bashrc
$ perlbrew available
perlbrew:45: command not found: perlbrew
$ perlbrew version	←☆失敗している。
perlbrew:45: command not found: perlbrew
$ echo "$PERLBREW_ROOT"
/Users/asakunotomohiro/perl
$ /bin/bash /tmp/install-perlbrew.sh	←☆ローカルディレクトリにperlbrewをインストール実施。

## Download the latest perlbrew

## Installing perlbrew
Using Perl </usr/bin/perl>
perlbrew is installed: ~/perl/bin/perlbrew

perlbrew root (~/perl) is initialized.
## Installing patchperl

## Done.
$ ls -l "$HOME/perl/bin/perlbrew"
-rwxr-xr-x  1 asakunotomohiro  staff  357117  9月 30 13:55 /Users/asakunotomohiro/perl/bin/perlbrew
$ perlbrew version	←☆認識した。
/Users/asakunotomohiro/perl/bin/perlbrew  - App::perlbrew/1.02
$ ll "$HOME/perl/etc/bashrc"
-rw-r--r--  1 asakunotomohiro  staff   3.2K  9月 30 13:55 /Users/asakunotomohiro/perl/etc/bashrc
$ head "$HOME/perl/etc/bashrc"
export PERLBREW_SHELLRC_VERSION=1.02
export PERLBREW_ROOT=/Users/asakunotomohiro/perl


__perlbrew_reinit() {
    if [[ ! -d "$PERLBREW_HOME" ]]; then
        mkdir -p "$PERLBREW_HOME"
    fi

    [ -f "$PERLBREW_HOME/init" ] && rm "$PERLBREW_HOME/init"
$ source "$HOME/perl/etc/bashrc"	←☆ローカルディレクトリ内のPerlBrewシェル設定読み込み。
$ which perlbrew	←☆bashrcが勝手に作った関数。
perlbrew () {
	local exit_status
	local short_option
	export SHELL
	if [[ $1 == -* ]]
	then
		short_option=$1 
		shift
	else
		short_option="" 
	fi
	case $1 in
		(use) if [[ -z "$2" ]]
			then
				echo -n "Currently using ${PERLBREW_PERL:-system perl}"
				[ -n "${PERLBREW_LIB:-}" ] && echo -n "@${PERLBREW_LIB:-}"
				echo
			else
				__perlbrew_set_env "$2" && {
					__perlbrew_set_path
					true
				}
				exit_status="$?" 
			fi ;;
		(switch) if [[ -z "$2" ]]
			then
				command perlbrew switch
			else
				perlbrew use $2 && {
					__perlbrew_reinit $2
					true
				}
				exit_status=$? 
			fi ;;
		(off) __perlbrew_deactivate
			echo "perlbrew is turned off." ;;
		(switch-off) __perlbrew_deactivate
			__perlbrew_reinit
			echo "perlbrew is switched off." ;;
		(*) command perlbrew $short_option "$@"
			exit_status=$?  ;;
	esac
	hash -r
	return ${exit_status:-0}
}
$
$ type perlbrew
perlbrew is a shell function from /Users/asakunotomohiro/perl/etc/bashrc
$ command -v perlbrew	←☆実行ファイルperlbrewが実体として得られる。
perlbrew
$ ls -l "$HOME/perl/bin/perlbrew"
-rwxr-xr-x  1 asakunotomohiro  staff  357117  9月 30 13:55 /Users/asakunotomohiro/perl/bin/perlbrew
$ ls -l "$HOME/perl5/perlbrew/bin/perlbrew"
-rwxr-xr-x  1 asakunotomohiro  staff  357117  9月 29 23:57 /Users/asakunotomohiro/perl5/perlbrew/bin/perlbrew
$
```
当たり前だが、ターミナルを立ち上げ直したら上記設定は消えているため、シェルファイルに設定を書き込んでおくのが吉。  

以下、ローカルディレクトリにPerl実行環境を一時的に構築する。
```terminal
$ perlbrew available	←☆インストール可能な一覧。
# perl
   perl-5.44.0
   perl-5.42.3
   perl-5.40.5
   perl-5.38.5
   perl-5.36.3
   perl-5.34.3
   perl-5.32.1
   perl-5.30.3
   perl-5.28.3
   perl-5.26.3
   perl-5.24.4
   perl-5.22.4
   perl-5.20.3
   perl-5.18.4
   perl-5.16.3
   perl-5.14.4
   perl-5.12.5
   perl-5.10.1
    perl-5.8.9
    perl-5.6.2


$ perlbrew install perl-5.38.5	←☆インストール実施。
Fetching perl 5.38.5 as /Users/asakunotomohiro/perl/dists/perl-5.38.5.tar.gz
Download https://cpan.metacpan.org/src/5.0/perl-5.38.5.tar.gz to /Users/asakunotomohiro/perl/dists/perl-5.38.5.tar.gz
Installing /Users/asakunotomohiro/perl/build/perl-5.38.5/perl-5.38.5 into ~/perl/perls/perl-5.38.5

This could take a while. You can run the following command on another shell to track the status:

  tail -f ~/perl/build.perl-5.38.5.log

perl-5.38.5 is successfully installed.
$ echo $?
0
$ perlbrew list	←☆インストール済みのバージョン違い一覧。
  perl-5.38.5
$ perlbrew use perl-5.38.5	←☆今回指定したバージョンPerlに切り替え実施。
$ which perl	←☆Perl実体モジュール確認。
/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl
$ perl -v	←☆バージョン確認。

This is perl 5, version 38, subversion 5 (v5.38.5) built for darwin-2level

Copyright 1987-2025, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at https://www.perl.org/, the Perl Home Page.

$ /usr/bin/perl -v	←☆本来のPerlバージョン確認(こっちの方が古いぞ)。

This is perl 5, version 34, subversion 1 (v5.34.1) built for darwin-thread-multi-2level
(with 2 registered patches, see perl -V for more detail)

Copyright 1987-2022, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at http://www.perl.org/, the Perl Home Page.

$
```

以下、ローカルディレクトリにcpanm環境を構築する。
```terminal
$ which cpanm
cpanm not found
$ perlbrew install-cpanm	←☆cpanmインストール実施。

cpanm is installed to

    /Users/asakunotomohiro/perl/bin/cpanm

$ which cpanm	←☆成功。
/Users/asakunotomohiro/perl/bin/cpanm
$ cpanm --version	←☆バージョン確認。
cpanm (App::cpanminus) version 1.7049 (/Users/asakunotomohiro/perl/bin/cpanm)
perl version 5.038005 (/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl)

  %Config:
    archname=darwin-2level
    installsitelib=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5
    installsitebin=/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin
    sitearchexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5/darwin-2level
    sitelibexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5
    archlibexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/darwin-2level
    privlibexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5
  %ENV:
    PERLBREW_HOME=/Users/asakunotomohiro/.perlbrew
    PERLBREW_MANPATH=/Users/asakunotomohiro/perl/perls/perl-5.38.5/man
    PERLBREW_PATH=/Users/asakunotomohiro/perl/bin:/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin
    PERLBREW_PERL=perl-5.38.5
    PERLBREW_ROOT=/Users/asakunotomohiro/perl
    PERLBREW_SHELLRC_VERSION=1.02
    PERLBREW_VERSION=1.02
  @INC:
    FatPacked::51887815416=HASH(0xc14c13af8)
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5/darwin-2level
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/darwin-2level
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5
$
$ head -n 1 "$(which cpanm)"
#!/usr/bin/env perl
$ cpanm -V
cpanm (App::cpanminus) version 1.7049 (/Users/asakunotomohiro/perl/bin/cpanm)
perl version 5.038005 (/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl)

  %Config:
    archname=darwin-2level
    installsitelib=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5
    installsitebin=/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin
    sitearchexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5/darwin-2level
    sitelibexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5
    archlibexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/darwin-2level
    privlibexp=/Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5
  %ENV:
    PERLBREW_HOME=/Users/asakunotomohiro/.perlbrew
    PERLBREW_MANPATH=/Users/asakunotomohiro/perl/perls/perl-5.38.5/man
    PERLBREW_PATH=/Users/asakunotomohiro/perl/bin:/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin
    PERLBREW_PERL=perl-5.38.5
    PERLBREW_ROOT=/Users/asakunotomohiro/perl
    PERLBREW_SHELLRC_VERSION=1.02
    PERLBREW_VERSION=1.02
  @INC:
    FatPacked::47093889784=HASH(0xaf703baf8)
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5/darwin-2level
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/darwin-2level
    /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5
$
```

<a name="cpanm_tk_installFailure"></a>
<details><summary>インストール失敗。</summary>

以下、ローカルディレクトリにcpanmからTkモジュールをインストール(失敗)。
```terminal
$ perl -v

This is perl 5, version 38, subversion 5 (v5.38.5) built for darwin-2level

Copyright 1987-2025, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at https://www.perl.org/, the Perl Home Page.

$
$ cpanm Tk
--> Working on Tk
Fetching http://www.cpan.org/authors/id/S/SR/SREZIC/Tk-804.036.tar.gz ... OK
Configuring Tk-804.036 ... N/A
! Configure failed for Tk-804.036. See /Users/asakunotomohiro/.cpanm/work/1790827280.10703/build.log for details.
$ echo $?
1
$ perl -MTk -e 'print "$Tk::VERSION\n"'
Can't locate Tk.pm in @INC (you may need to install the Tk module) (@INC entries checked: /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5/darwin-2level /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/site_perl/5.38.5 /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/darwin-2level /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5).
BEGIN failed--compilation aborted.
$
$ sed -n '1,240p' /Users/asakunotomohiro/.cpanm/work/1790827280.10703/build.log
cpanm (App::cpanminus) 1.7049 on perl 5.038005 built for darwin-2level
Work directory is /Users/asakunotomohiro/.cpanm/work/1790827280.10703
You have make /usr/bin/make
You have /run/current-system/sw/bin/wget
You have /usr/bin/tar: bsdtar 3.5.3 - libarchive 3.7.4 zlib/1.2.12 liblzma/5.4.3 bz2lib/1.0.8 
You have /usr/bin/unzip
Searching Tk () on cpanmetadb ...
--> Working on Tk
Fetching http://www.cpan.org/authors/id/S/SR/SREZIC/Tk-804.036.tar.gz
-> OK
Unpacking Tk-804.036.tar.gz
Entering Tk-804.036
　　　・
　　　・
　　　・
Extracting tkUtil.c
Extracting tkVisual.c
Extracting tkWindow.c
$ sed -n '240,480p' /Users/asakunotomohiro/.cpanm/work/1790827280.10703/build.log
Extracting tkWindow.c
Extracting xbytes.h
Finding dependencies for ClientWin.c
Finding dependencies for Lang_f.c
Finding dependencies for Xlib_f.c
　　　・
　　　・
　　　・
checking for ANSI C header files... no
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
$
$ cd /Users/asakunotomohiro/.cpanm/work/1790827280.10703	←☆移動。
$ grep -n -i -E 'error|failed|cannot|not found|fatal|undefined|warning' build.log | tail -50	←☆ログファイル内容確認。
build.log:85:Extracting tixError.c
build.log:149:Extracting tkError.c
build.log:279:Finding dependencies for tixError.c
build.log:332:Finding dependencies for tkError.c
build.log:414:Warning: LINKTYPE set to '', no longer necessary
build.log:439:'pkg-config libpng' failed, continue with fallback values for cflags and libs...
build.log:440:'pkg-config zlib' failed, continue with fallback values for cflags and libs...
build.log:570:configure: WARNING: *** You have not enabled versioned symbols.
build.log:600:configure: error: installation or configuration problem: C compiler cannot create executables.
build.log:601:ERROR from evaluation of /Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.036/JPEG/Makefile.PL: ERROR from evaluation of /Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.036/JPEG/jpeg/Makefile.PL: Error opening Makefile: No such file or directory at ./Makefile.PL line 41.
build.log:656:-> FAIL Configure failed for Tk-804.036. See /Users/asakunotomohiro/.cpanm/work/1790827280.10703/build.log for details.
$ tail -100 build.log	←☆ログファイル内容確認。
checking for strings.h... (cached) yes
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking for stdlib.h... (cached) yes
checking for GNU libc compatible malloc... yes
checking for working strtod... no
　　　・
　　　・
　　　・
	Tk::MMutil::TkExtMakefile("VERSION", 804.036, "EXE_FILES", ARRAY(0x9681f3708), "NAME", "Tk", "DIR", ARRAY(0x968c13f30), ...) called at Makefile.PL line 80
 at /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/ExtUtils/MakeMaker.pm line 249.
	ExtUtils::MakeMaker::eval_in_subdirs(PACK001=HASH(0x968e85438)) called at /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/ExtUtils/MakeMaker.pm line 823
	ExtUtils::MakeMaker::new("MM", PACK001=HASH(0x968e85438)) called at /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/ExtUtils/MakeMaker.pm line 78
	ExtUtils::MakeMaker::WriteMakefile("VERSION", 804.036, "XS_VERSION", 804.036, "DEFINE", "", "INC", "-I/usr/X11R6/include -I/opt/X11/include/freetype2", ...) called at /Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.036/Tk/MMutil.pm line 588
	Tk::MMutil::TkExtMakefile("VERSION", 804.036, "EXE_FILES", ARRAY(0x9681f3708), "NAME", "Tk", "DIR", ARRAY(0x968c13f30), ...) called at Makefile.PL line 80
-> N/A
-> FAIL Configure failed for Tk-804.036. See /Users/asakunotomohiro/.cpanm/work/1790827280.10703/build.log for details.
$
$ cd /Users/asakunotomohiro/.cpanm/work/1790827280.10703	←☆移動。
$ grep -n -A20 -B10 'C compiler.*works' build.log	←☆ログファイル内容確認。
build.log-443-checking for a BSD-compatible install... /usr/bin/install -c
build.log-444-checking whether build environment is sane... yes
build.log-445-checking for gawk... no
build.log-446-checking for mawk... no
build.log-447-checking for nawk... no
build.log-448-checking for awk... awk
　　　・
　　　・
　　　・
build.log-614-	ExtUtils::MakeMaker::new("MM", PACK001=HASH(0x968e85438)) called at /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/ExtUtils/MakeMaker.pm line 78
build.log-615-	ExtUtils::MakeMaker::WriteMakefile("VERSION", 804.036, "XS_VERSION", 804.036, "DEFINE", "", "INC", "-I/usr/X11R6/include -I/opt/X11/include/freetype2", ...) called at /Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.036/Tk/MMutil.pm line 588
build.log-616-	Tk::MMutil::TkExtMakefile("VERSION", 804.036, "EXE_FILES", ARRAY(0x9681f3708), "NAME", "Tk", "DIR", ARRAY(0x968c13f30), ...) called at Makefile.PL line 80
build.log-617- at /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/ExtUtils/MakeMaker.pm line 266.
build.log-618-	ExtUtils::MakeMaker::eval_in_x(PACK021=HASH(0x967e0bdc8), "/Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.03"...) called at /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/ExtUtils/MakeMaker.pm line 245
build.log-619-	eval {...} called at /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/ExtUtils/MakeMaker.pm line 245
$
$ cd /Users/asakunotomohiro/.cpanm/work/1790827280.10703	←☆移動。
$ #grep -n -A30 -B10 -F 'checking whether the C compiler (cc -fno-common' build.log
$ cd /Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.036/JPEG/jpeg	←☆移動。
$ ls -l config.log
-rw-r--r--  1 asakunotomohiro  staff  1173 10月  1 13:01 config.log
$ grep -n -A10 -B10 -E 'error:|failed|cannot create' config.log | tail -80	←☆ログファイル内容確認。
config.log-1-This file contains any messages produced by compilers while
config.log-2-running configure, to aid debugging if configure makes a mistake.
config.log-3-
config.log-4-configure:538: checking for gcc
　　　・
　　　・
　　　・
config.log-8-  626 | main(){return(0);}
config.log-9-      | ^
config.log-10-      | int
config.log-11-1 error generated.
config.log:12:configure: failed program was:
config.log-13-#line 625 "configure"
config.log-14-#include "confdefs.h"
config.log-15-main(){return(0);}
$ grep -n -A10 -B10 -F 'error:' config.log | tail -80	←☆ログファイル内容確認。
config.log-1-This file contains any messages produced by compilers while
config.log-2-running configure, to aid debugging if configure makes a mistake.
config.log-3-
config.log-4-configure:538: checking for gcc
config.log-5-configure:615: checking whether the C compiler (cc -fno-common -DPERL_DARWIN -mmacosx-version-min=26.6 -DNO_POSIX_2008_LOCALE -fno-strict-aliasing -pipe -fstack-protector-strong   -fno-common -DPERL_DARWIN -mmacosx-version-min=26.6 -DNO_POSIX_2008_LOCALE -fno-strict-aliasing -pipe -fstack-protector-strong  -mmacosx-version-min=26.6 -fstack-protector-strong) works
config.log-6-configure:629: cc -o conftest -fno-common -DPERL_DARWIN -mmacosx-version-min=26.6 -DNO_POSIX_2008_LOCALE -fno-strict-aliasing -pipe -fstack-protector-strong    -fno-common -DPERL_DARWIN -mmacosx-version-min=26.6 -DNO_POSIX_2008_LOCALE -fno-strict-aliasing -pipe -fstack-protector-strong  -mmacosx-version-min=26.6 -fstack-protector-strong conftest.c  1>&5
config.log:7:configure:626:1: error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
config.log-8-  626 | main(){return(0);}
config.log-9-      | ^
config.log-10-      | int
config.log-11-1 error generated.
config.log-12-configure: failed program was:
config.log-13-#line 625 "configure"
config.log-14-#include "confdefs.h"
config.log-15-main(){return(0);}
$
```

</details>

以下、Tkモジュールインストール準備。
```terminal
$ cd /Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.036	←☆ディレクトリ移動。
$ printf "#include <math.h>\n" | cat - PNG/libpng/pngrtran.c > PNG/libpng/pngrtran.c.tmp && mv PNG/libpng/pngrtran.c.tmp PNG/libpng/pngrtran.c	←☆ソースファイル書き換え。
$ head -n 5 PNG/libpng/pngrtran.c
#include <math.h>

/* pngrtran.c - transforms the data in a row for PNG readers

 *
$ make	←☆準備作業。
cd pTk && make DEFINE="" LIBPERL_A="libperl.a" LINKTYPE="dynamic" OPTIMIZE="-O3" PREFIX="/Users/asakunotomohiro/perl/perls/perl-5.38.5" PASTHRU_DEFINE=' ' PASTHRU_INC='-I/usr/X11R6/include -I/opt/X11/include/freetype2 '
　　　・
　　　・
　　　・
Reading pTk/mTk/unix/pTk.exc
Reading pTk/mTk/win/pTk.exc
Reading pTk/mTk/xlib/pTk.exc
cp gedi blib/script/gedi
"/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/gedi
cp ptked blib/script/ptked
"/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/ptked
cp ptksh blib/script/ptksh
"/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/ptksh
Sorry no HTML building yet
$ echo $?
0
$
```
コンパイル作業完了。  

<a name="cpanm_tk_ModuleTESTCompilationFailure"></a>
<details><summary>Tkモジュールテストコンパイル失敗。</summary>

以下、Tkモジュールテスト導入実施。
```terminal
$ export DISPLAY=:0
$ make test
"/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Tk.bs blib/arch/auto/Tk/Tk.bs 644
cd pTk && make DEFINE="" LIBPERL_A="libperl.a" LINKTYPE="dynamic" OPTIMIZE="-O3" PREFIX="/Users/asakunotomohiro/perl/perls/perl-5.38.5" PASTHRU_DEFINE=' ' PASTHRU_INC='-I/usr/X11R6/include -I/opt/X11/include/freetype2 '
　　　・
　　　・
　　　・
cd zlib && make libz.a "CC=cc  " RANLIB="ranlib"
make[2]: `libz.a' is up to date.
/Library/Developer/CommandLineTools/usr/bin/make  all-am
make[2]: Nothing to be done for `all'.
make[2]: Nothing to be done for `test_dynamic'.
make[2]: Nothing to be done for `test_dynamic'.
"/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl" "-I../t" "-MTkTest" "-e" "checked_test_harness('../xt', 0, '../blib/lib', '../blib/arch')" t/*.t
t/basic.t .. 1/5 ^C	←☆XQuartzが動くのを待っているのだが、起動しているのに動かないため、中断した。
make[1]: *** [test_dynamic] Interrupt: 2
make: *** [subdirs-test_dynamic] Interrupt: 2

$
```
仕方ないため、テストせずにインストールしようと思う。  

</details>

以下、Tkモジュール導入実施。
```terminal
$ cd /Users/asakunotomohiro/.cpanm/work/1790827280.10703/Tk-804.036	←☆Tkモジュールディレクトリに移動。
$ make install	←☆インストール実施。
cd pTk && make DEFINE="" LIBPERL_A="libperl.a" LINKTYPE="dynamic" OPTIMIZE="-O3" PREFIX="/Users/asakunotomohiro/perl/perls/perl-5.38.5" PASTHRU_DEFINE=' ' PASTHRU_INC='-I/usr/X11R6/include -I/opt/X11/include/freetype2 '
"/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- X.bs ../../blib/arch/auto/Tk/X/X.bs 644
　　　・
　　　・
　　　・
Installing /Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/widget
Installing /Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/ptked
Installing /Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/tkjpeg
Installing /Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/ptksh
Installing /Users/asakunotomohiro/perl/perls/perl-5.38.5/bin/gedi
Appending installation info to /Users/asakunotomohiro/perl/perls/perl-5.38.5/lib/5.38.5/darwin-2level/perllocal.pod
$ echo $?
0
$
```

[Perl/附録](https://ja.wikibooks.org/wiki/Perl/%E9%99%84%E9%8C%B2#CPAN_Minus_(cpanm))  
> CPANのフル機能を使う必要がない場合、軽量で素早いcpanmも便利です。以下の手順でインストールできます。  
> curl -L https://cpanmin.us | perl - --sudo App::cpanminus  

どういうこと？  
CPANMはフル機能使えない？  
TODO: 調べること。  

</details>

以下、Tkモジュール導入済みか確認する。
```terminal
$ perl -e 'use Tk'
$ echo $?
0
$
```
エラーは発生せず(インストールされており、Pathも通っていると言うことだろう)。  

<a name="perl_tk_PerformOperationalCheckAgain"></a>
<details><summary>もう一度動作確認実施。</summary>

以下、もう一度動作確認実施。
```terminal
$ cd /Users/asakunotomohiro/study勉強用Githubリポジトリ/Perl言語
$ perl -v

This is perl 5, version 34, subversion 1 (v5.34.1) built for darwin-thread-multi-2level
(with 2 registered patches, see perl -V for more detail)

Copyright 1987-2022, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at http://www.perl.org/, the Perl Home Page.

$ perl ./gui_Helloworld.pl
Can't locate Tk.pm in @INC (you may need to install the Tk module) (@INC contains: /Library/Perl/5.34/darwin-thread-multi-2level /Library/Perl/5.34 /Network/Library/Perl/5.34/darwin-thread-multi-2level /Network/Library/Perl/5.34 /Library/Perl/Updates/5.34.1 /System/Library/Perl/5.34/darwin-thread-multi-2level /System/Library/Perl/5.34 /System/Library/Perl/Extras/5.34/darwin-thread-multi-2level /System/Library/Perl/Extras/5.34) at ./gui_Helloworld.pl line 4.
BEGIN failed--compilation aborted at ./gui_Helloworld.pl line 4.
$ export PERLBREW_ROOT="$HOME/perl"	←☆環境変数設定実施。
$ source "$HOME/perl/etc/bashrc"	←☆perlbrewをシェル関数として扱う準備。
$ perlbrew use perl-5.38.5	←☆今回指定したバージョンPerlに切り替え実施。
$ perl -v

This is perl 5, version 38, subversion 5 (v5.38.5) built for darwin-2level

Copyright 1987-2025, Larry Wall

Perl may be copied only under the terms of either the Artistic License or the
GNU General Public License, which may be found in the Perl 5 source kit.

Complete documentation for Perl, including FAQ lists, should be found on
this system using "man perl" or "perldoc perl".  If you have access to the
Internet, point your browser at https://www.perl.org/, the Perl Home Page.

$ perl ./gui_Helloworld.pl	←☆GUI画面起動確認。
Perl/TK開発でのハローワールド
say 'hello World.'
$ echo $?
0
$
```

</details>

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
    要は、[ハッシュ](#practicaluseHash)[リファレンス](#practicalusePointer)。  
    例）`$mw->Button( -text => "Done", -command => sub { exit })->pack;`  
    **-** がオプション開始の合図であり、その次の**text**がオプションそのもの(ハッシュで言うキー)になる。  

<a name="practicaluseTksummaryWidgetdisplay"></a>
* ウィジェット表示  
  2つの手順が必要。  
  1. ウィジェット生成。  
     例）`my $button = $mw->Button();`  
  1. ウィジェット表示。  
     例）`$button->pack;`  
     ※**pack**は、[ジオメトリマネージャ](#practicaluseTkgeometrymanagement)のひとつであり、他にもある。  

  上記をひとつにまとめるのが一般的。  
  例）`$mw->Button()->pack;`  

<a name="practicaluseTksummaryInfiniteeventexecution"></a>
* イベントループ`MainLoop;`  
  キーボードだけでなく、マウス操作も検知する。  
  そして、ユーザがウィンドウを終了させない限り、起動が維持される。  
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
  <a name="practicaluseTksummaryWidgetexitdestroy"></a>
  * `$mw->destroy`  
    上記[**MainLoop**](#practicaluseTksummaryInfiniteeventexecution)以降の終了説明通り、GUI終了後の処理をユーザが定義する。  
    ユーザ側で制御可能ということ。  

<a name="practicaluseTksummaryNamingconvention"></a>
* 命名規則  
  各個人が事前に決めること(プログラム開発前に)。  
  そして、一度決めた場合、覆さない方が良い。  
  例）`my $mw = MainWindow->new;`  
  のように、**$mw**は、メインウィンドウを表す。  
  違うプログラムを作るにしても、開発者側で一貫した方が良い。  
  検索のしやすさなどを考えれば分かることだろう。  

<a name="practicaluseTksummarydebug"></a>
* デバッグ  
  GUIによる実行時に**print**などによる出力をする場合、ターミナル側に出力される。  
  しかし、改行を含めない場合の出力は、GUI画面を終了するまでバッファにためられる。  
  そのため、実行都度出したい場合は、`\n`を**print**末尾に付けておくこと。  
  ※個人的に、どこの話をしているのか分からないが・・・。  

<a name="practicaluseTksummarydenomination"></a>
* 単位指定  
  画面上の距離(スクリーンユニット)用の値は、指定することができる。  
  ※指定無しは、ピクセル単位計算(通常はピクセルを使うこと)。  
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
    親ウィジェットから相対的な位置及び大きさを決める場合に向いている。  
  * `Tk::Adjuster`  
  * `Tk::form`  
  * `Tk::Table`  
  * `Tk::Tiler`  
  * `Tk::Wm`  

先頭3種類は、ウィジェットに対するメソッドとして呼び出される(他のジオメトリマネージャは全く分からない)。  
そして、1ウィンドウに1ジオメトリマネージャとしてウィンドウを構築するのが望ましい。  
しかし、入れ子にすることは問題ないようだ。  
例えば、packで構築したウィジェットにフレームを配置し、そのフレーム内にplaceを使うなど。  

各ジオメトリマネージャのオプション名とウィジェットのオプション名がそれぞれ同じ場合がある。  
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
			);	# ラベル。
	$mw->Checkbutton(
			-text => "check 1",
		)->pack(
				-side => 'left',
				-expand => 1,
			);	# チェックボタン1つ目。
	$mw->Checkbutton(
			-text => "check 2",
		)->pack(
				-side => 'left',
				-expand => 1,
			);	# チェックボタン2つ目。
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
    例えば、部品(ウィジェット)を風船に入れ、その風船を膨らませるような状態(実際は、部品そのものが膨らむ)。  
  * [`-padx`・`-pady`](#practicaluseTkgeometrymanagementpackoptionin)  
    ウィジェットの大きさを変更する(ウィジェットの周り)。  
    例えば、部品(ウィジェット)の周りに梱包材を敷き詰めるような状態。  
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
		);	# ラベル。
	$mw->Checkbutton(
			-text => "check1",
		)->pack(
			-side => 'top',
			-expand => 1,
		);	# チェックボタン1つ目。
	$mw->Checkbutton(
			-text => "check2",
		)->pack(
			-side => 'top',
			-expand => 1,
		);	# チェックボタン2つ目。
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
		);	# ボタン。
	$mw->Button(
			-text => "second",
		)->pack(
			-side => 'left',
			-fill => 'none',
		);	# チェックボタン1つ目。
	$mw->Button(
			-text => "third",
		)->pack(
			-side => 'top',
			-fill => 'none',
		);	# チェックボタン2つ目。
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

--    --    e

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
		)->pack();
	$mw->Button(
			-text => "none",
			-command => sub { exit }
		)->pack();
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

<a name="practicaluseTkgeometrymanagementpackoptionindirection"></a>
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
		)->pack();
	$mw->Button(
			-text => "sec",
			-command => sub { exit }
		)->pack(
				-pady => 6,	←☆見えない枠が作られるのが確認できる。
			);
	$mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->pack();
	$mw->Button(
			-text => "end",
			-command => sub { exit }
		)->pack();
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
		)->pack();	←☆このボタンが非表示になる。
	my $exit = $mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->pack();
	my $bottom = $mw->Button(
			-text => "bottom",
			-command => sub { exit }
		)->pack();

	$none->packForget();	←☆非表示用メソッド。
	MainLoop;
}
&method();
```
ウィジェットをアンパックするのが**packForget**メソッドであって、アンパックメソッドとは言わないよね。  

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
	my %topButtonList = $top->packInfo();	# Topボタンに関する情報を取得する。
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
	$mw->packPropagate(0);	# ウィンドウの自動リサイズ停止。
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

<a name="practicaluseTkgeometrymanagementgridcontents"></a>
* 目次。  
  * [gridオプション](#practicaluseTkgeometrymanagementgriddetail)  
    * 特殊文字(`-`・`x`・`^`)  
    * オプション  
  * [行と列の設定](#practicaluseTkgeometrymanagementgridmatrixestablishment)  
    * gridColumnconfigure  
    * gridRowconfigure  
    * gridBbox  
      todo: あり。  
  * [ウィジェットの非表示(gridForget)](#practicaluseTkgeometrymanagementgridWidgetdel)  
  * [ウィジェットの削除(gridRemove)](#practicaluseTkgeometrymanagementgridWidgetremove)  
  * [ウィジェットの情報(gridInfo)](#practicaluseTkgeometrymanagementgridcatalog)  
  * [ウィジェットの位置(gridLocation)](#practicaluseTkgeometrymanagementgridWidgetposition)  
  * [ウィジェットの伝播(gridPropagate)](#practicaluseTkgeometrymanagementgridMasterspread)  
    todo: あり。  
  * [行と列の数(gridSize)](#practicaluseTkgeometrymanagementgridcountrocession)  
  * [スレーブ(gridSlaves)](#practicaluseTkgeometrymanagementgridservant)  


<a name="practicaluseTkgeometrymanagementgridsampleprogram"></a>
<details><summary>プログラム例。</summary>

以下、改造後の表示姿。
```text
| Button1-0 |       Button1-2       |
|    空     | Button2-1 | Button2-2 |	←☆左端は空いているように見えるが、下記のプログラム上、ラベルがある。
| Button3-0 | Button2-1 |    空     |	←☆右端は本当に空いている。
|               exit                |	←☆端から端までexitボタンが占めている。
```
gridは、packよりも奥が深く、プログラミング前の設計に頭を使う必要がある。  
記号の使う場所で埋まり方が変わってくる。  


以下、プログラム例。
```perl
use v5.24;
use Tk;

sub guiGrid() {
	my $mw = MainWindow->new;
	$mw->title("Grid Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "Button1-0",
			-command => sub { exit },
		)->grid(
#			$mw->Button(
#				-text => "Button1-1",
#				-command => sub { exit },
#			),
#			"-",	←☆1-0ボタンで埋まってしまう。
			$mw->Button(
				-text => "Button1-2",
				-command => sub { exit },
			),
			"-",	# 1-2ボタンで埋まってくれる。
			-sticky => "nsew",	# 余白を埋める。
		);
	$mw->Label(
			#-text => "",
		)->grid(
			$mw->Button(
				-text => "Button2-1",
				-command => sub { exit },
			),
			$mw->Button(
				-text => "Button2-2",
				-command => sub { exit },
			),
			-sticky => "nsew",	# 余白を埋める。
		);
	$mw->Button(
			-text => "Button3-0",
			-command => sub { exit },
		)->grid(
#			$mw->Button(
#				-text => "Button3-1",
#				-command => sub { exit },
#			),
			"^",	# ボタンが上下(ここ)に埋まる。
#			$mw->Button(
#				-text => "Button3-2",
#				-command => sub { exit },
#			),
			#"-",	←☆3-2ボタンが無いため、空指定をする必要が無い(むしろ、指定した場合エラーになる)。
			-column => 0,
			-row => 2,
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			"-",
			"x",
			-sticky => "nsew",	# 左の余白をボタンで埋める。
		);
	MainLoop;
}
&guiGrid();
```
まだ、分かっていない状態。  

以下、改造前の表示姿。
```text
| Button1-0 | Button1-1 | Button1-2 |
| Button2-0 | Button2-1 | Button2-2 |
| Button3-0 | Button3-1 | Button3-2 |
|               exit                |
```

<details><summary>改造前のプログラム原本。</summary>

```perl
use v5.24;
use Tk;

sub guiGrid() {
	my $mw = MainWindow->new;
	$mw->title("Grid Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "Button1-0",
			-command => sub { exit },
		)->grid(
			$mw->Button(
				-text => "Button1-1",
				-command => sub { exit },
			),
			#"-",
			$mw->Button(
				-text => "Button1-2",
				-command => sub { exit },
			),
			#"-",
			-sticky => "nsew",	# 余白を埋める。
		);
	$mw->Button(
			-text => "Button2-0",
			-command => sub { exit },
		)->grid(
			$mw->Button(
				-text => "Button2-1",
				-command => sub { exit },
			),
			$mw->Button(
				-text => "Button2-2",
				-command => sub { exit },
			),
			-sticky => "nsew",	# 余白を埋める。
		);
	$mw->Button(
			-text => "Button3-0",
			-command => sub { exit },
		)->grid(
			$mw->Button(
				-text => "Button3-1",
				-command => sub { exit },
			),
			$mw->Button(
				-text => "Button3-2",
				-command => sub { exit },
			),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			"-",
			"-",
			-sticky => "nsew",	# 左の余白をボタンで埋める。
		);
	MainLoop;
}
&guiGrid();
```

</details>

</details>


<a name="practicaluseTkgeometrymanagementgriddetail"></a>
##### ジオメトリマネージャGridの詳細

* オプション  
  * [特殊文字](#practicaluseTkgeometrymanagementgriddetailspecialcharacter)([`-`](#practicaluseTkgeometrymanagementgridoptionspecialcharacterminus)・[`x`](#practicaluseTkgeometrymanagementgridoptionspecialcharacterx)・[`^`](#practicaluseTkgeometrymanagementgridoptionspecialcharactercaret))  
  * [オプション](#practicaluseTkgeometrymanagementgriddetailoption)(
  [`-column`](#practicaluseTkgeometrymanagementgriddetailoptioncolumn)・
  [`-row`](#practicaluseTkgeometrymanagementgriddetailoptionrow)・[`-columnspan`](#practicaluseTkgeometrymanagementgriddetailoptioncolumnspan)・[`-rowspan`](#practicaluseTkgeometrymanagementgriddetailoptionrowspan)・[`-sticky`](#practicaluseTkgeometrymanagementgriddetailoptionsticky)・[`-in`](#practicaluseTkgeometrymanagementpackprint)・[`-ipadx`](#practicaluseTkgeometrymanagementpackoptionin)・[`-ipady`](#practicaluseTkgeometrymanagementpackoptionin)・[`-padx`](#practicaluseTkgeometrymanagementpackoptionin)・[`-pady`](#practicaluseTkgeometrymanagementpackoptionin))  

[目次に戻る](#practicaluseTkgeometrymanagementgridcontents)  


<a name="practicaluseTkgeometrymanagementgriddetailspecialcharacter"></a>
###### Grid-特殊文字
上記の[プログラム例](#practicaluseTkgeometrymanagementgridsampleprogram)をもとに説明する。  

* 特殊文字。  
  * [**-**(負記号)](#practicaluseTkgeometrymanagementgridoptionspecialcharacterminus)  
    ウィジェットをこの記号の左部分を埋める。  
  * [**x**](#practicaluseTkgeometrymanagementgridoptionspecialcharacterx)  
    この記号のセル部分を空にする。  
  * [**^**](#practicaluseTkgeometrymanagementgridoptionspecialcharactercaret)  
    ウィジェットをこの記号の上セルを埋める。  
    **can't find slave to extend with "^". at Widget.pm line 1236.** のエラーが発生する。  
    その理由は、利用場所の上のセルを空けておく必要がある。  

<a name="practicaluseTkgeometrymanagementgridoptionspecialcharacterminus"></a>
<details><summary>-記号使用例。</summary>

以下、抜粋。
```perl
$mw->Button(
		-text => "Button1-0",
		-command => sub { exit },
	)->grid(
		$mw->Button(
			-text => "Button1-2",
			-command => sub { exit },
		),
		"-",	# 1-2ボタンで埋まってくれる。
		-sticky => "nsew",	# 余白を埋める。
	);
```
ここで使われている`"-"`は、負記号であり、この文字を使った部分を他のウィジェットで埋めることを意味する。  
そのため、**Button2-2**ボタンは、左右に広がっていた。  
ここで難しいのは、**Button2-2**を消した場合、**Button2-2**の右側が縮められてしまうと言うこと。  

</details>

<a name="practicaluseTkgeometrymanagementgridoptionspecialcharacterx"></a>
<details><summary>x記号使用例。</summary>

以下、抜粋。
```perl
$mw->Button(
		-text => "exit",
		-command => sub { exit },
	)->grid(
		"-",
		"x",	←☆今回は、これのこと。
		-sticky => "nsew",	# 左の余白をボタンで埋める。
	);
```
ここで使われている`"x"`は、ウィジェットが配置されるべき場所を空けたままにしておくことを意味する。  
そのため、**exit**ボタンの右側は開いている。  
余談だが、全ての右側が空いているのではなく、本当に右端が空いているのは、"-"で中間部分を埋めているため、ボタン2個分の幅を取り、3個分目が空になっている。  
ここの3個分目にも"-"を指定した場合、exitボタンで埋まってしまう。  

</details>

<a name="practicaluseTkgeometrymanagementgridoptionspecialcharactercaret"></a>
<details><summary>^記号使用例。</summary>

以下、抜粋。
```perl
$mw->Button(
		-text => "Button3-0",
		-command => sub { exit },
	)->grid(
		"^",	# ボタンが上下(ここ)に埋まる。
		-column => 0,
		-row => 2,
	);
```
ここで使われている`"^"`は、ここにウィジェットが広がってくる。  
今回は、上のセルから降りてきたが、指定方法を変えた場合、下のセルが迫ってくる。  

ここで言う空けるというのは、[x](#practicaluseTkgeometrymanagementgridoptionspecialcharacterx)記号を使って空けるのではなく、何も指定しないこと。  
もし、何かしらの指定がある場合は、**can't find slave to extend with "^". at perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/Tk/Widget.pm line 1236.** と言うエラーが発生する。  
エラー内容が不適切だと思うのだが、どうだろう(空きがあるとか埋まっているとか、何かしらの表現があるだろうに・・・英語圏の人にはこれで十分か？それとも私の技術力不足か？)。  


</details>


<a name="practicaluseTkgeometrymanagementgriddetailoption"></a>
###### Grid-オプション

* オプション  
  * [`-`](#practicaluseTkgeometrymanagementgriddetailspecialcharacter)  
    上記で説明済み。  
  * [`x`](#practicaluseTkgeometrymanagementgriddetailspecialcharacter)  
    上記で説明済み。  
  * [`^`](#practicaluseTkgeometrymanagementgriddetailspecialcharacter)  
    上記で説明済み。  
  * [`-column => n`](#practicaluseTkgeometrymanagementgriddetailoptioncolumn)  
    ウィジェットを配置するセルの列を指定する(**n >= 0**)。  
  * [`-row => m`](#practicaluseTkgeometrymanagementgriddetailoptionrow)  
    ウィジェットを配置するセルの行を指定する(**m >= 0**)。  
  * [`-columnspan => n`](#practicaluseTkgeometrymanagementgriddetailoptioncolumnspan)  
    上記 **-column** で指定した**列**を先頭とし、複数**列**にまたがってウィジェットを配置する場合の**列**の数を指定する。  
    要は、列の拡張。  
  * [`-rowspan => m`](#practicaluseTkgeometrymanagementgriddetailoptionrowspan)  
    上記 **-row** で指定した**行**を先頭とし、複数**行**にまたがってウィジェットを配置する場合の**行**の数を指定する。  
    要は、行の拡張。  
    todo: 使い方が分からない。  
  * [`-sticky => 文字列`](#practicaluseTkgeometrymanagementgriddetailoptionsticky)  
    **n**・**s**・**e**・**w**を含む文字列。  
    指定した辺にウィジェットが接する。  
  * [`-in => ウィジェット名`](#practicaluseTkgeometrymanagementpack)  
    Packジオメトリマネージャと同じ。  
    親ウィジェットを指定し、そこに配置する。  
    `-in => $otherwindow`  
  * [`-ipadx => 大きさ指定値`](#practicaluseTkgeometrymanagementpack)  
    Packジオメトリマネージャと基本は同じだが、微妙に異なる(ウィジェットへの大きさ指定ではなく、セルに対して指定する)。  
    ウィジェット内部のx方向の余白を指定する。  
  * [`-ipady => 大きさ指定値`](#practicaluseTkgeometrymanagementpack)  
    Packジオメトリマネージャと基本は同じだが、微妙に異なる(ウィジェットへの大きさ指定ではなく、セルに対して指定する)。  
    ウィジェット内部のy方向の余白を指定する。  
  * [`-padx => 大きさ指定値`](#practicaluseTkgeometrymanagementpack)  
    Packジオメトリマネージャと基本は同じだが、微妙に異なる(ウィジェットへの大きさ指定ではなく、セルに対して指定する)。  
    ウィジェットとのx方向の余白を指定する。  
  * [`-pady => 大きさ指定値`](#practicaluseTkgeometrymanagementpack)  
    Packジオメトリマネージャと基本は同じだが、微妙に異なる(ウィジェットへの大きさ指定ではなく、セルに対して指定する)。  
    ウィジェットとのy方向の余白を指定する。  


<a name="practicaluseTkgeometrymanagementgriddetailoptioncolumn"></a>
* Gridオプション-column  
指定列にウィジェットを配置するためのオプション。  

以下、6列目に配置するプログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "----",
		)->grid(
			$mw->Button(
					-text => "----",
				),
			$mw->Button(
					-text => "----",
				),
			$mw->Button(
					-text => "----",
				),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			-column => 5,
		);
	MainLoop;
}
&guiColumn();
```

以下、表示姿。
```text
| ---- | ---- | ---- | ---- |      |
|                             exit |	←☆左側が何も無い状態で、突然exitボタンが現れることになる。
```
間違いではない表示だが、0はじまりなので、もうひとつ右側にずれるだろう。  


<a name="practicaluseTkgeometrymanagementgriddetailoptionrow"></a>
* Gridオプション-row  
指定行にウィジェットを配置するためのオプション。  

以下、2行目に配置するプログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "----",
		)->grid();
	$mw->Button(
			-text => "----",
		)->grid();
	$mw->Button(
			-text => "----",
		)->grid();
	$mw->Button(
			-text => "----",
		)->grid();
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			-column => 1,	←☆左から2番目の列指定。
			-row => 2,	←☆上から3番目の行指定。
		);
	MainLoop;
}
&guiColumn();
```

以下、表示姿。
```text
| ---- |      |
| ---- |      |
| ---- | exit |	←☆上下側が何も無い状態で、突然exitボタンが現れることになる。
| ---- |      |
```


<a name="practicaluseTkgeometrymanagementgriddetailoptioncolumnspan"></a>
* Gridオプション-columnspan  
複数の列に跨いだ配置をする。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "----",
		)->grid(
			$mw->Button(
					-text => "----",
				),
			$mw->Button(
					-text => "----",
				),
			$mw->Button(
					-text => "----",
				),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-columnspan => 2,	# ボタン2つ分の領域を使う。
			#-sticky => "news",	# 利用可能な領域いっぱいいっぱいまで広げる。
		);
	MainLoop;
}
&guiColumn();
```

以下、表示姿。
```text
| ---- | ---- | ---- | ---- |
|空| exit |  空  | EXIT | 空|	←☆ボタンがそれぞれ中央に寄っている。
```


<a name="practicaluseTkgeometrymanagementgriddetailoptionrowspan"></a>
* Gridオプション-rowspan  
複数の行に跨いだ配置をする。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "----",
		)->grid(
			$mw->Button(
					-text => "----",
				),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			-rowspan => 2,
		);
	$mw->Button(
			-text => "----",
		)->grid(
			-column => 1,
			-row => 3,
		);
	MainLoop;
}
&guiColumn();
```
上記のプログラムでは動いてくれない。  

以下、表示姿。
```text
| ---- |      |
| exit |      |
|      | ---- |	←☆exitボタンが下段までくると思っていたのだが、微動だにしない。
```

todo:
**rowspan**について調べる。  


<a name="practicaluseTkgeometrymanagementgriddetailoptionsticky"></a>
* Gridオプション-sticky  
セルにおけるウィジェットのフィルについて。  
Packジオメトリマネージャには、**fill**や**expand**を用いて、ウィジェットを広げたが、Gridジオメトリマネージャにはそれがない。  
その代わりに、**sticky**がある。  
これは、どの辺に対してウィジェットを広げるかを指示するためのオプションになる。  


上辺に対して広げるには、**n**を指定する。  
ウィジェットの高さをセルの高さに合わせ、幅は最小限にするには、**ns**を指定する。  

以下、辺の位置。
```text
    n
w       e
    s
```


以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "----",
		)->grid(
			$mw->Button(
					-text => "----",
				),
			$mw->Button(
					-text => "----",
				),
			$mw->Button(
					-text => "----",
				),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-columnspan => 2,	# ボタン2つ分の領域を使う。
			-sticky => "news",	# 利用可能な領域いっぱいいっぱいまで広げる。
		);
	MainLoop;
}
&guiColumn();
```

以下、表示姿。
```text
| ---- | ---- | ---- | ---- |
|    exit     |    EXIT     |	←☆ボタンが左右に埋まっている。
```


<a name="practicaluseTkgeometrymanagementgridmatrixestablishment"></a>
##### Gridの行と列の設定
メソッドを用いて、各ウィジェットの設定を変更することができる。  

* [メソッド](#practicaluseTkgeometrymanagementgridmatrixestablishmentsample)  
  オプション一覧：**-weight**・**-minsize**・**pad**  
  * 列用メソッド名：**gridColumnconfigure**  
  * 行用メソッド名：**gridRowconfigure**  

* オプション  
  設定値単位を指定せずに使う場合は、[ピクセル](#practicaluseTksummarydenomination)になる。  
  * [重み変更](#practicaluseTkgeometrymanagementgridmatrixestablishmentweight)
    **-weight**  
  * [最小値設定](#practicaluseTkgeometrymanagementgridmatrixestablishmentminsize)
    **-minsize**  
  * [パッド](#practicaluseTkgeometrymanagementgridmatrixestablishmentpad)
    **-pad**  
  * -uniform  
    これ何？  

* バウンディングボックスメソッド  
  [**gridBbox**](#practicaluseTkgeometrymanagementgridmatrixestablishmentgridbbox)  
  todo: バウンディングボックスが何かを調べる。  

[目次に戻る](#practicaluseTkgeometrymanagementgridcontents)  


<a name="practicaluseTkgeometrymanagementgridmatrixestablishmentsample"></a>
以下、メソッド利用例プログラム。
```perl
use v5.24;
use Tk;

sub guiConfigure() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-sticky => "news",
		);
	my @column = $mw->gridColumnconfigure(0);	# 現在のオプションとそれに対する値を取得する(列)。
	my @row    = $mw->gridRowconfigure(0)   ;	# 現在のオプションとそれに対する値を取得する(行)。
	say '@column：' . "@column";	# @column：-minsize 0 -pad 0 -uniform  -weight 0
	say '@row：'    . "@row"   ;	# @row   ：-minsize 0 -pad 0 -uniform  -weight 0

	my $column_pad = $mw->gridColumnconfigure(0, -pad);	# 第2引数にオプション名を付けた場合、その値を取得する。
	say '$column_pad：' . "$column_pad";	# $column_pad：0

    # 以下、起動時の最小ウィンドウ設定例）
	$mw->gridColumnconfigure(0, -minsize => 500);	# 設定変更には、指定列・オプション名とその値を付ける。
	$mw->gridRowconfigure(0, -minsize => 300);	# 設定変更には、指定行・オプション名とその値を付ける。
	MainLoop;
}
&guiConfigure();
```

以下、表示姿。
```text
| ---------------- | ---- |
|       exit       | EXIT |
```
大きさ比率が可笑しいぞ。  

<a name="practicaluseTkgeometrymanagementgridmatrixestablishmentweight"></a>
**-weight**  
ウィンドウ分割時の列と行に割り当てる領域を指定する。  

**gridColumnconfigure**メソッドで使用した場合、指定**列**の相対的な**列**間の最小列幅が整数で設定される。  
**gridRowconfigure**メソッドで使用した場合、指定**行**の相対的な**行**間の最小行幅が整数で設定される。  

以下、重み付けを設定したプログラム。
```perl
use v5.24;
use Tk;

sub guiConfigure() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "topLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "topRight",
					-command => sub { exit },
				),
			-sticky => "news",
		);
	$mw->Button(
			-text => "underLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "underRight",
					-command => sub { exit },
				),
			-sticky => "news",
		);

	$mw->gridColumnconfigure(1, -weight => 5);	# 列への重み付け。	←☆Rightボタン(左から2番目の列)
	$mw->gridRowconfigure(   0, -weight => 1);	# 行への重み付け。	←☆上段のボタン(Top行)
	MainLoop;
}
&guiConfigure();
```


<a name="practicaluseTkgeometrymanagementgridmatrixestablishmentminsize"></a>
**-minsize**  
列の最小幅・行の最小高さを設定する。  
同時設定も可能。  

**gridColumnconfigure**メソッドで使用した場合、指定**列**の最小列幅がピクセルで設定される。  
**gridRowconfigure**メソッドで使用した場合、指定**行**の最小行幅がピクセルで設定される。  

以下、最小値設定したプログラム。
```perl
use v5.24;
use Tk;

sub guiConfigure() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "topLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "topRight",
					-command => sub { exit },
				),
			-sticky => "news",
		);
	$mw->Button(
			-text => "underLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "underRight",
					-command => sub { exit },
				),
			-sticky => "news",
		);

	$mw->gridColumnconfigure(1, -minsize => 500);	# 列への最小幅設定。	←☆Rightボタン(左から2番目の列)
	$mw->gridRowconfigure(   0, -minsize => 100);	# 行への最小高さ設定。	←☆上段のボタン(Top行)
	MainLoop;
}
&guiConfigure();
```


<a name="practicaluseTkgeometrymanagementgridmatrixestablishmentpad"></a>
**-pad**  
他のパッドと同じように、余白作成をする。  
今回のパッドは、ウィジェットの外側に付ける。  

**gridColumnconfigure**メソッドで使用した場合、もっとも**列**幅のあるウィジェットを基準に加えられる**横**方向の余白が設定される。  
**gridRowconfigure**メソッドで使用した場合、もっとも**行**高のあるウィジェットを基準に加えられる**縦**方向の余白が設定される。  

以下、最小値設定したプログラム。
```perl
use v5.24;
use Tk;

sub guiConfigure() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "topLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "topRight",
					-command => sub { exit },
				),
			-sticky => "news",
		);
	$mw->Button(
			-text => "underLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "underRight",
					-command => sub { exit },
				),
			#-sticky => "news",
		);

	$mw->gridColumnconfigure(1, -pad => 500);	# 列へのパッド設定。	←☆Rightボタン(左から2番目の列)
	$mw->gridRowconfigure(   0, -pad => 100);	# 行へのパッド設定。	←☆上段のボタン(Top行)
	MainLoop;
}
&guiConfigure();
```


<a name="practicaluseTkgeometrymanagementgridmatrixestablishmentgridbbox"></a>
**gridBbox**  
バウンディングボックスを得るためのメソッドなのだが、バウンディングボックスとはなんぞや。  

以下、バウンディングボックス設定したプログラム。
```perl
use v5.24;
use Tk;

sub guiConfigure() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "topLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "topRight",
					-command => sub { exit },
				),
			-sticky => "news",
		);
	$mw->Button(
			-text => "underLeft",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "underRight",
					-command => sub { exit },
				),
			#-sticky => "news",
		);

	my ($xoffset, $yoffset, $width, $height) = $mw->gridBbox(0, 2);	# 2行0列のセルからバウンディングボックスを求めている。
	say "$xoffset";	# 0	x座標のオフセット
	say "$yoffset";	# 0	y座標のオフセット
	say "$width";	# 0	セルの幅
	say "$height";	# 0	セルの高さ
	MainLoop;
}
&guiConfigure();
```
何なのか全く分からない。  
ウィンドウの大きさを変更した場合にバウンディングボックスの値も変わるはずなのだが、よく分かっていないのか、変わらない。  


<a name="practicaluseTkgeometrymanagementgridWidgetdel"></a>
##### Gridのウィジェット非表示
ウィジェットを非表示にするため、消えたように見えるが、実際は存在する。  
**gridForget**メソッド。  
※非表示にした場合、オプション設定は全て初期化される。  
再表示方法が分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	my $deleteButton;
	$mw->Button(
			-text => "----",
		)->grid(
			$mw->Button(
					-text => "----",
				),
			$deleteButton = $mw->Button(
					-text => "delete",
				),
			$mw->Button(
					-text => "----",
				),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-columnspan => 2,
			-sticky => "news",
		);
	$deleteButton->gridForget();	←☆非表示メソッド。
	MainLoop;
}
&guiColumn();
```

以下、表示姿。
```text
| ---- | ---- | | ---- |	←☆中途半端に消えている。
|    exit     |  EXIT  |
```


<a name="practicaluseTkgeometrymanagementgridWidgetremove"></a>
##### Gridのウィジェット削除(非表示)
ウィジェットを削除するが、消えたように見えるだけであり、実際は存在する・・・ようだ。  
**gridRemove**メソッド。  
※非表示にした場合、オプション設定は全て初期化される。  
再表示方法が分からない。  
むしろ、[非表示メソッド](#practicaluseTkgeometrymanagementgridWidgetdel)との違いが分からない。  

以下、削除前の姿。
```text
| ---- | ---- | delete | ---- |
|    exit     |      EXIT     |
```

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	my $deleteButton;
	$mw->Button(
			-text => "----",
		)->grid(
			$mw->Button(
					-text => "----",
				),
			$deleteButton = $mw->Button(
					-text => "delete",
				),
			$mw->Button(
					-text => "----",
				),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-columnspan => 2,
			-sticky => "news",
		);
	$deleteButton->gridRemove();	←☆削除メソッド。
	MainLoop;
}
&guiColumn();
```

以下、削除後の姿。
```text
| ---- | ---- | | ---- |	←☆中途半端に消えているため、ボタンの配置位置が崩れている。
|    exit     |  EXIT  |
```


<a name="practicaluseTkgeometrymanagementgridcatalog"></a>
##### Gridのウィジェット情報
指定ウィジェットのオプション情報を取得する。  
**gridInfo**メソッドを用いる。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	my $infoButton;
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$infoButton = $mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-columnspan => 2,	# ボタン2つ分の領域を使う。
			-sticky => "news",	# 利用可能な領域いっぱいいっぱいまで広げる。
		);
	my @info = $infoButton->gridInfo();	←☆メソッド利用。
	say "@info";
	MainLoop;
}
&guiColumn();
```
出力結果：
**-in MainWindow=HASH(0x7f880225d3a8) -column 2 -row 0 -columnspan 2 -rowspan 1 -ipadx 0 -ipady 0 -padx 0 -pady 0 -sticky nesw**  

todo:
各ウィジェットの設定を変更できるようにすること。  
ただ、これは、Packではできたというだけで、Gridでは出来ない可能性が高い。  


<a name="practicaluseTkgeometrymanagementgridWidgetposition"></a>
##### Gridのウィジェットの位置
指定する **(x, y)** の座標に最も近いウィジェットの列と行のインデックスを返す。  
`$mw->gridLocation($x, $y);`  
そもそも、そこに何を当てはめればいいのかわからい。  
ウィンドウもしくはフレームから外れる場合は、-1が返ってくる。  


以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	my $infoButton;
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$infoButton = $mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-columnspan => 2,	# ボタン2つ分の領域を使う。
			-sticky => "news",	# 利用可能な領域いっぱいいっぱいまで広げる。
		);
	my ($column, $row) = $mw->gridLocation(0, 0);	# exitボタンだと思っていたが、違うようだ。
	say '$column：' . $column;	# 0
	say '$row：'    . $row   ;	# 0
	my ($column, $row) = $mw->gridLocation(0, 1);	# EXITボタンだと思っていたが、違うようだ。
	say '$column：' . $column;	# 0
	say '$row：'    . $row   ;	# 0
	my ($column, $row) = $mw->gridLocation(1, 0);
	say '$column：' . $column;	# 0	←☆想定値ではあるが、設定が反映されていない。
	say '$row：'    . $row   ;	# 0	←☆想定値ではあるが、設定が反映されていない。
	my ($column, $row) = $mw->gridLocation(1, 1);
	say '$column：' . $column;	# 0	←☆想定値ではあるが、設定が反映されていない。
	say '$row：'    . $row   ;	# 0	←☆想定値ではあるが、設定が反映されていない。
	MainLoop;
}
&guiColumn();
```

todo:
無理。  
何を当てはめても0が返ってくるのは先に進めない。  


<a name="practicaluseTkgeometrymanagementgridMasterspread"></a>
##### Gridの伝播
packPropagateと同様のメソッドに、**gridPropagate**メソッドがある。  
これは、引数に偽を与えた場合、サイズに関する情報が親ウィジェットへの伝播が抑止される。  
通常(何もしなければ)伝播する(1が設定されているため)。  

これだけでは絶対に気づかない(影響するプログラムの記載が必要)。  
`$メインウィンドウ->gridPropagate(-1);`  
0を設定するのが言い？  
それでも変わらず。  

※高度な技術が必要なため、プログラム例はない。  
todo:
メインウィンドウのなかにメインウィンドウを配置して、子メインウィンドウに設定するのだと思っている。  


<a name="practicaluseTkgeometrymanagementgridcountrocession"></a>
##### Gridの行と列の数。
ウィジェットを配置しているグリッドの大きさは、**gridSize**メソッドを使う。  

以下のプログラムは、[ウィジェットの非表示](#practicaluseTkgeometrymanagementgridWidgetdel)の使い回し。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	my $deleteButton;
	$mw->Button(
			-text => "----",
		)->grid(
			$mw->Button(
					-text => "----",
				),
			$deleteButton = $mw->Button(
					-text => "delete",
				),
			$mw->Button(
					-text => "----",
				),
		);
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-columnspan => 2,
			-sticky => "news",
		);
	my ($column, $row) = $mw->gridSize();	←☆ここでメソッド利用。
    #     列      行

	say '$column：' . "$column";	# 4
	say '$row：'    . "$row"   ;	# 2
	MainLoop;
}
&guiColumn();
```

以下、表示姿。
```text
| ---- | ---- |delete| ---- |
|    exit     |    EXIT     |
```
4列・2行ということだろう。  

グリッドの特徴として、この得られた場所内にウィジェットを配置する必要がないと言うこと。  
範囲外にウィジェットを指定した場合、このサイズが大きくなるだけのこと。  


<a name="practicaluseTkgeometrymanagementgridservant"></a>
##### Gridのスレーブ
メインウィンドウもしくは、フレームに配置されているウィジェットを知る方法。  
メソッド名：**gridSlaves**  

* 調査方法。  
  * `$mw->gridSlaves(空);`  
    ウィジェットの一覧を取得する。  
  * `$mw->gridSlaves( -row => ウィジェットの配置場所, -column => ウィジェットの配置場所 );`  
    指定したウィジェットを取得する。  
    **-row**だけの場合、指定**行**ウィジェット一覧を取得する。  
    **-column**だけの場合、指定**列**ウィジェット一覧を取得する。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiColumn() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	my $infoButton;
	$mw->Button(
			-text => "exit",
			-command => sub { exit },
		)->grid(
			$infoButton = $mw->Button(
					-text => "EXIT",
					-command => sub { exit },
				),
			-sticky => "news",
		);
	my @slaves = $mw->gridSlaves();
	foreach my $slave ( @slaves ) {
		say $slave;	# ウィジェット一覧
			# Tk::Button=HASH(0x7ffe6728b3e0)
			# Tk::Button=HASH(0x7ffe6728b0f8)
	}
	say "-" x 30;
	my @info = $mw->gridInfo();
	foreach my $slave ( @info ) {
		say $slave;	# ウィジェット一覧
			# メインウィンドウ情報は取得できない。
	}
	my @infos = $infoButton->gridInfo();
	foreach my $info ( @infos ) {
		say $info;	# 個別ウィジェットの情報。
			# 細かい個別ウィジェット情報が出てくる。
	}
	MainLoop;
}
&guiColumn();
```
[インフォメソッド](#practicaluseTkgeometrymanagementgridcatalog)との違いがあるのかと思ったら全く違った。  
向こうは個別ウィジェットの情報であり、こちらは、ウィンドウ(もしくはフレーム)に付随するウィジェット情報だった。  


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
		);	# チェックボタン1つ目。
	$mw->Checkbutton(
			-text => "check2",
		)->place(
			-x => 65,
			-y => 60,
			-height => 30,
			-width => 30,
		);	# チェックボタン2つ目。
	$mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 85,
			-y => 75,
		);	# 終了ボタン。
	MainLoop;
}
&guiPlace();
```
これは扱いづらい。  
重ねる必要があるときに使うのだろうが、どんな場面でそんな状況が発生するのだろうか。  

</details>

* 大まかな目次。  
  * [placeオプション](#practicaluseTkgeometrymanagementplaceoption)  
    * [ウィジェットの相対位置決め。](#practicaluseTkgeometrymanagementplaceoptionpadxy)  
    * [ウィジェットの絶対位置決め。](#practicaluseTkgeometrymanagementplaceoptionxy)  
    * [ウィジェットの(相対・絶対)大きさ決め。](#practicaluseTkgeometrymanagementplaceoptionpadxy)  
  * [placeメソッド](#practicaluseTkgeometrymanagementplacemethod)  


<a name="practicaluseTkgeometrymanagementplaceoption"></a>
##### ジオメトリマネージャPlaceのオプション

* オプション一覧  
  * [`-anchor`](#practicaluseTkgeometrymanagementplaceoptionanchor)  
    ウィジェットの仮止め位置に鋲を打ち込む(その仮止めを基準に、他のオプションで今回のウィジェットを動かす)。  
  * [`-bordermode`](#practicaluseTkgeometrymanagementplaceoptionipadxy)  
    ウィンドウの枠の部分を座標系の一部として含めるか決める。  
  * [`-height`・`-width`・`-relheight`・`-relwidth`](#practicaluseTkgeometrymanagementplaceoptionpadxy)  
    ウィジェットの幅と高さを変更する。  
  * [`-x`・`-y`](#practicaluseTkgeometrymanagementplaceoptionxy)  
    ウィジェット配置の座標を指定値のまま用いる。  
  * [`-relx`・`-rely`](#practicaluseTkgeometrymanagementplaceoptionrelxrely)  
    ウィジェット配置の座標を親ウィジェット全体に対する割合で指定する。  
  * [`-in`](#practicaluseTkgeometrymanagementplaceoptionin)  
    子ウィジェットを指定ウィジェットの中に配置する。  
    しかし、相対的な座標・大きさは、親ウィジェットを元にする。  


<a name="practicaluseTkgeometrymanagementplaceoptionanchor"></a>
###### Placeオプション-アンカー
[Pack](#practicaluseTkgeometrymanagementpackoptionanchor)に似た挙動を取る。  
今回は、指定座標点にウィジェットのアンカー位置を決める。  

以下、座標点の大まかな位置。
```text
nw      n       ne

w     center    e

sw      s       se
```

以下、有効値。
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

以下、プログラム例）
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
			-height => 50,
			-width => 80,
		);	# ボタン。
	$mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
			-height => 50,
			-width => 90,
			-anchor => 'n',
		);	# 終了ボタン。
	MainLoop;
}
&guiPlace();
```
このオプションを使ったことで、先に宣言したウィジェットの位置に合うようになった(`'n'`指定)。  
~~その位置というのが**w**の延長であり、指定した**n**ではない~~。  
また、これもPackと同じように、このオプション単体では意味を成さないのだろう。  

以下、表示姿。
```text
|                |
|    |Button|    |
|   |->exit<-|   |	←☆anchorオプションが無い場合、もっと右に寄っている。
|                |
|                |
```


<a name="practicaluseTkgeometrymanagementplaceoptionipadxy"></a>
###### Placeオプション-枠(bordermode)
基本的に、枠の内部が座標の位置になるが、枠そのものを座標位置にすることができる。  
そのため、枠にかぶせる理由は分からないが、オプション値を変更することで、1〜2ピクセルほど枠を基準にすることで、本来の内部からずらすことができる(極端な表現をするならば、文字切れが発生する)。  

以下、有効値。
```perl
-bordermode =>
        'inside'|	←☆デフォルト値。
        'outside'|
        'ignore'|
```

* 機能  
  * inside  
    境界内部に配置する(?)。  
  * outside  
    枠の部分も含めて座標系の一部と見なす。  
  * ignore  
    枠の部分はウィンドウシステムが管理する領域として扱う。  

ただ、極端な話が必要なほど無駄な配慮になる。  
（目をこらさなければ気づかないどころか、見比べても気づかないほどだろう）。  


<a name="practicaluseTkgeometrymanagementplaceoptionpadxy"></a>
###### Placeオプション-幅と高さ
ウィジェットの幅と高さを決める方法は、3種類ある。  

* 種類  
  * ウィジェットに大きさを決めさせる。  
    オプションを使わないことで、自動で決まる。  
  * 幅または高さを[絶対座標系](#practicaluseTkgeometrymanagementplaceoptionheightwidth)の値で指定する。  
    `-height`・`-width`を用いる。  
  * 幅または高さを[相対座標系](#practicaluseTkgeometrymanagementplaceoptionrelheightrelwidth)の値で指定する。  
    `-relheight`・`-relwidth`を用いる。  
    1を指定することで、親と同じ大きさになる(ゆえに、通常は浮動小数点指定をする)。  

<a name="practicaluseTkgeometrymanagementplaceoptionheightwidth"></a>
以下、絶対座標系の値を用いたプログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
			-height => 50,	# 絶対座標系の値
			-width => 80,	# 絶対座標系の値
		);	# ボタン。
	$mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
			-height => 50,	# 絶対座標系の値
			-width => 90,	# 絶対座標系の値
		);	# 終了ボタン。
	MainLoop;
}
&guiPlace();
```

<a name="practicaluseTkgeometrymanagementplaceoptionrelheightrelwidth"></a>
以下、相対座標系の値を用いたプログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	$mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
			-relheight => 0.5,	# 相対座標系の値
			-relwidth => 0.2,	# 相対座標系の値
		);	# ボタン。
	$mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
			-relheight => 0.3,	# 相対座標系の値
			-relwidth => 0.8,	# 相対座標系の値
		);	# 終了ボタン。
	MainLoop;
}
&guiPlace();
```
これを使いこなせれば、どのようなOSだろうが、どのようなディスプレイサイズだろうが、柔軟に対応できるだろう。  
逆に言えば、使いこなすのはかなり難しい。  


<a name="practicaluseTkgeometrymanagementplaceoptionin"></a>
###### Placeオプション-ウィジェットを指定ウィンドウに表示。
指定ウィジェットを親として配置し直す。  
しかし、相対的な座標・大きさは、親ウィジェットを元にする。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
			-relheight => 0.5,
			-relwidth => 0.4,
		);	# ボタン。
	my $exit = $mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
			-relheight => 0.4,
			-relwidth => 0.3,
			-in => $button,	 # 上記ボタンを親ウィジェットとする。
		);	# 終了ボタン。
	MainLoop;
}
&guiPlace();
```
違いは現れているのだが、なぜこのような配置になるのかが分からない。  


<a name="practicaluseTkgeometrymanagementplaceoptionxy"></a>
###### Placeオプション-絶対座標(-x・-y)
ウィジェット配置の座標を指定値に設定する。  

* オプション  
  * `-x => x値`  
    ウィジェット配置用の指定x値をx座標として設定する。  
    指定x値は、任意の画面上の距離である。  
  * `-y => y値`  
    ウィジェット配置用の指定y値をy座標として設定する。  
    指定y値は、任意の画面上の距離である。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
		);	# ボタン。
	my $exit = $mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
		);	# 終了ボタン。
	MainLoop;
}
&guiPlace();
```


<a name="practicaluseTkgeometrymanagementplaceoptionrelxrely"></a>
###### Placeオプション-相対座標(-relx・-rely)
ウィジェット配置の座標を親ウィジェット全体に対する割合で指定する。  

* オプション  
  * `-relx => x値`  
    配置するx座標を親ウィジェットの幅全体に対する割合(x値)で指定する。  
  * `-rely => y値`  
    配置するy座標を親ウィジェットの高さ全体に対する割合(y値)で指定する。  

親ウィンドウの左上の角を(0, 0)とし、右下の角を(1.0, 1.0)とする。  
ウィンドウ中心点を(0.5, 0.5)とする。  
要は、浮動小数点を用いるのが一般的である(1以上でも構わないが、画面から見切れるだろう)。  

以下、参考プログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-relx => 0.1,
			-rely => 0.2,
		);	# ボタン。
	my $exit = $mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-relx => 0.2,
			-rely => 0.3,
		);	# 終了ボタン。
	MainLoop;
}
&guiPlace();
```
この相対指定での配置は、[`-anchor`](#practicaluseTkgeometrymanagementplaceoptionanchor)との併用によって見映えが変わってくる。  


<a name="practicaluseTkgeometrymanagementplacemethod"></a>
##### ジオメトリマネージャPlaceのメソッド
他のジオメトリマネージャと違い、Placeではウィジェットに対して複雑な操作はできない。  

* 目次  
  * [ウィジェットの削除](#practicaluseTkgeometrymanagementplacemethodforget)  
  * [placeに関する情報](#practicaluseTkgeometrymanagementplacemethodinfo)  
  * [placeにおけるスレーブ](#practicaluseTkgeometrymanagementplacemethodslave)  


<a name="practicaluseTkgeometrymanagementplacemethodforget"></a>
###### Placeメソッド-ウィジェットの削除
ウィジェットを削除する。  
**placeForget**メソッド。  
※実際に消すため、再表示させることは出来ないようだ。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	my $button = $mw->Button(	←☆このウィジェットを消す。
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
		);
	my $exit = $mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
		);
	$button->placeForget();	# ウィジェット削除。
	MainLoop;
}
&guiPlace();
```
再表示方法が分からないため、本当に削除されているのか判断できないが、メインウィンドウから消えたのは確認できる。  


<a name="practicaluseTkgeometrymanagementplacemethodinfo"></a>
###### Placeメソッド-placeにおける情報
指定ウィジェットのオプション情報を取得する。  
**placeInfo**メソッドを用いる。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
		);
	my $exit = $mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
		);
	my @info = $button->placeInfo();	# ウィジェット情報取得。
	say "@info";	# -in . -x 25 -relx 0 -y 30 -rely 0 -width  -relwidth  -height  -relheight  -anchor nw -bordermode inside
	MainLoop;
}
&guiPlace();
```
このメソッドを使って設定変更出来ないように思うのだが・・・。  
※設定値がない箇所は空文字列になっている。  


<a name="practicaluseTkgeometrymanagementplacemethodslave"></a>
###### Placeメソッド-placeにおけるスレーブ
メインウィンドウもしくは、フレームに配置されているウィジェットを知る方法。  
メソッド名：**placeSlaves**  
※[**packSlaves**](#practicaluseTkgeometrymanagementpackmethodcatalog)・[**gridSlaves**](#practicaluseTkgeometrymanagementgridservant)と同じ。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub guiPlace() {
	my $mw = MainWindow->new;
	$mw->title("Place Geometry Manager");

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-text => "Button",
			-command => sub { exit }
		)->place(
			-x => 25,
			-y => 30,
		);
	my $exit = $mw->Button(
			-text => "exit",
			-command => sub { exit }
		)->place(
			-x => 65,
			-y => 60,
		);
	my @slaves = $mw->placeSlaves();	# ウィジェット情報取得。
	foreach my $slave ( @slaves ) {
		say $slave;
			# Tk::Button=HASH(0x7fb5ca21ad38)
			# Tk::Button=HASH(0x7fb5ca205bd0)
	}
	MainLoop;
}
&guiPlace();
```


<a name="practicaluseTkeventbind"></a>
### イベントのバインディング
バインディングとは、イベントシーケンスとウィジェットとの対応関係を指す。  
イベントシーケンスとは、ボタン押下・マウス操作・キーボード入力などを言う。  
通常では、例えば、ボタンにマウスオーバしたときに色を変えるなどができる。  
これは、デフォルトバインディングにあたる。  
そして、任意のイベントシーケンスに関数ポインタ(コールバック)を結びつけることもできる。  
その方法が以下になる。  

様式：
`$widget->bind(シーケンス, コールバック);`  


<a name="practicaluseTkeventbindbindmethod"></a>
#### イベントのバインディング


<a name="practicaluseTkeventbindfuncargument"></a>
#### コールバックへの引数


<a name="practicaluseTkeventbindfuncescape"></a>
#### コールバックからの脱出


<a name="practicaluseTkeventbindDefinitioneventsequence"></a>
#### イベントシーケンスの定義


<a name="practicaluseTkeventbindeventinformation"></a>
#### イベント情報


<a name="practicaluseTkeventbindbindtagsmethod"></a>
#### bindtagsメソッド


<a name="practicaluseTkeventbindUse"></a>
#### bindの用途


<a name="practicaluseTkwidgetscompendium"></a>
### ウィジェット一覧

* ウィジェット群  
  * [x] [基本ボタン](#practicaluseTkwidgetscompendiumnormalbutton)  
  * 基本ボタン以外。  
    * [x] [チェックボタン](#practicaluseTkwidgetscompendiumnormalcheckbutton)  
    * [x] [ラジオボタン](#practicaluseTkwidgetscompendiumnormalradiobutton)  
  * [x] [メニュー](#practicaluseTkwidgetscompendiumnormalmenu)  
    * [ ] [メニューボタン](#practicaluseTkwidgetscompendiumnormalmenubutton)  
    * [ ] [オプションメニュー](#practicaluseTkwidgetscompendiumnormalmenuwidgetoption)  
  * [x] [ラベル](#practicaluseTkwidgetscompendiumnormallabel)  
  * [x] [エントリ](#practicaluseTkwidgetscompendiumnormalentry)  
  * [x] [スクロールバー](#practicaluseTkwidgetscompendiumnormalscrolled)  
  * [x] [キャンバス](#practicaluseTkwidgetscompendiumnormalcanvas)  
  * [x] [リストボックス](#practicaluseTkwidgetscompendiumnormallistbox)  
  * [x] [テキスト](#practicaluseTkwidgetscompendiumnormaltext)  
  * [x] [スケール](#practicaluseTkwidgetscompendiumnormalscale)  
  * [ ] [フレーム](#practicaluseTkwidgetscompendiumnormalframe)  
    目に見えないが、多数のウィジェットを区切るために用いる(配置に使う)。  
  * [x] [メッセージ](#practicaluseTkwidgetscompendiumnormalmessage)  
  * [x] [メッセージボックス](#practicaluseTkwidgetscompendiumnormalmessagebox)  
  * [x] [ダイアログ](#practicaluseTkwidgetscompendiumnormaldialog)  
  * [x] [ダイアログボックス](#practicaluseTkwidgetscompendiumnormaldialogbox)  
  * [x] [アジャスタ](#practicaluseTkwidgetscompendiumnormaladjuster)  
    todo: プログラムなし。  
  * [x] [バルーン](#practicaluseTkwidgetscompendiumnormalballoon)  
  * [x] [ブラウズエントリ](#practicaluseTkwidgetscompendiumnormalbrowseentry)  
  * [x] [カラーエディタ](#practicaluseTkwidgetscompendiumnormalcoloreditor)  
  * [x] [ファイルセレクト](#practicaluseTkwidgetscompendiumnormalfileselect)  
  * [ ] [階層構造ウィジェット](#practicaluseTkwidgetscompendiumnormalhierarchicalstructure)  
    * [x] 列リストツリー(作業途中)  
    * [ ] ツリー
    * [ ] ディレクトリツリー
  * [x] [枠フレーム](#practicaluseTkwidgetscompendiumnormallabframe)  
  * [x] [ノートブック](#practicaluseTkwidgetscompendiumnormalnotebook)  
  * [x] [読み専用テキスト](#practicaluseTkwidgetscompendiumnormalrotext)  
  * [x] [テーブル](#practicaluseTkwidgetscompendiumnormaltable)  
  * [x] [タイルフレームロール](#practicaluseTkwidgetscompendiumnormaltiler)  
  * [x] [格子テーブル](#practicaluseTkwidgetscompendiumnormaltixgrid)  
  * [x] [笊リスト](#practicaluseTkwidgetscompendiumnormaltlist)  
  * その他  
    * [ ] [複合ウィジェット](#practicaluseTkwidgetscompendiumnormalisaconstruct)  
      既存のウィジェットを継承して、新しいウィジェットを作ることのようだ。  
    * [ ] [ウィジェットの共通設定](#practicaluseTkwidgetscompendiumnormalcommonconfig)  
      現在、説明が無いどころか、ボタンウィジェトに記載している。  
    * [x] [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * [ ] [ウィジェットの共通メソッド](#practicaluseTkwidgetscompendiumnormalcommonmethod)  

[目次に戻る。](#practicaluseGUIPerlTkcontents)  


<a name="practicaluseTkwidgetscompendiumnormalbutton"></a>
#### 基本ボタンウィジェット
<https://metacpan.org/dist/Tk/view/pod/Button.pod>  
ボタンに一言付いているボタンのことを基本ボタンと表現している。  
例えば、Okボタン・終了ボタン・保存ボタンなど。  
複雑な機能を持つボタンは、別途解説している。  
例えば、チェックボタン・ラジオボタン・メニューボタンなど。  


<a name="practicaluseTkwidgetscompendiumnormalbuttongenerate"></a>
##### ボタン生成方法
例）
`my $button = $mainWindow->Button( オプション=>'値', ・・・ ); $button->pack;`  
`my $button = $mainWindow->Button( オプション=>'値', ・・・ )->pack;`  


<a name="practicaluseTkwidgetscompendiumnormalbuttonflickering"></a>
##### ボタン明滅(点滅)
メソッド名：
`$ボタン名->flash()`  

'normal'・'active'状態を切り替えるメソッドになる。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-activeforeground => 'red',	←☆マウスオーバー用文字色設定
			-command => sub { $mw->destroy },
		)->pack();
	$button->flash();	←☆ボタンの明滅
	MainLoop;
}
&generalButtonWidget();
```
私の環境では再現できなかった。  
どういうこと？  
何をフラッシュする？  
どの部分をフラッシュする？  

todo:
後日、光らせること。  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoption"></a>
##### ボタンオプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * 関数呼び出し(コールバック)設定。  
    * [command](#practicaluseTkwidgetscompendiumnormalbuttonoptioncommand)  
      左クリック時に呼び出す関数ポインタ設定。  
      * 無名関数での呼び出し方法(即興用・簡便用)。  
      * 関数ポインタからの呼び出し方法(引数なし)。  
      * 無名リストからの呼び出し方法(引数あり)。  
    * [invokeメソッド](#practicaluseTkwidgetscompendiumnormalbuttoninvoke)  
      ボタンに紐付けた関数を任意に呼び出すメソッド(ボタンオプションではない)。  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionactivebackground"></a>
###### マウスオーバー用背景色設定(-activebackground)
オプション：
`-activebackground => 色`  
この色には、文字列を指定する。  
例えば、**red**など。  
この指定できる色がどこに格納されているのか分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	$mw->Button(
			-activebackground => 'red',	←☆マウスオーバ用背景色設定。
			-text => "exit",
			-command => sub { exit }
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionactiveforeground"></a>
###### マウスオーバー用文字色設定(-activeforeground)
オプション：
`-activeforeground => 色`  
この色には、文字列を指定する。  
例えば、**red**など。  
この指定できる色がどこに格納されているのか分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	$mw->Button(
			-activeforeground => 'red',	←☆マウスオーバー用文字色設定
			-text => "exit",
			-command => sub { exit }
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionbackground"></a>
###### ボタンの背景色設定(-background)
オプション：
`-background => 色`  
この色には、文字列を指定する。  
例えば、**red**など。  
この指定できる色がどこに格納されているのか分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	$mw->Button(
			-background => 'red',	←☆ボタンの背景色設定
			-text => "exit",
			-command => sub { exit }
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionforeground"></a>
###### 表示テキストの色設定(-foreground)
オプション：
`-foreground => 色`  
この色には、文字列を指定する。  
例えば、**red**など。  
この指定できる色がどこに格納されているのか分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	$mw->Button(
			-foreground => 'red',	←☆表示テキストの色設定
			-text => "exit",
			-command => sub { exit }
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptiondisabledforeground"></a>
###### ボタン無効時の表示テキスト色設定(-disabledforeground)
オプション：
`-disabledforeground => 色`  
この色には、文字列を指定する。  
例えば、**red**など。  
この指定できる色一覧がどこに格納されているのか分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	$mw->Button(
			-disabledforeground => 'red',	←☆ボタン無効時の表示テキスト色設定
			-state => 'disabled',	←☆これ(ボタン無効化)が必須になる。
			-text => "exit",
			-command => sub { exit }
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightcolor"></a>
###### 強調表示用枠の背景となる領域の色設定(-highlightcolor)
オプション：
`-highlightcolor => 色`  
この色には、文字列を指定する。  
例えば、**red**など。  
そして、ボタン周りにフォーカスが当てられたときに設定色が出てくる。  
しかし、この指定できる色一覧がどこに格納されているのか分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub commonOptionWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "共通ウィジェット(usePack)"));

	# 以下、ウィジェット生成。
	$mw->Label(
			-text => decode('utf8', '赤色部分が今回の確認オプション'),	# フォーカスをもたせること。
		)->pack;
	$mw->Button(
			-highlightcolor => 'red',	←☆強調表示用枠の背景となる領域の色設定
			-highlightthickness => 10,	# 強調表示用枠の太さ設定
			-text => decode('utf8', '終了ボタン'),
			-takefocus => 1,	# フォーカス所持可否設定(今回意味が無い)
			-command => sub { $mw->destroy },
		)->pack();
	MainLoop;
}
&commonOptionWidget();
```
フォーカスを持たせることで、今回の設定が反映される。  
要は、キーボードのTabキー押下でボタンにフォーカスを移動させる必要がある。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightbackground"></a>
###### 強調表示用枠の非フォーカス時の色設定(-highlightbackground)
オプション：
`-highlightbackground => 色`  
この色には、文字列を指定する。  
例えば、**red**など。  
ボタン周りにフォーカスが当てられていないときに設定色が出てくる。  
そして、この指定できる色一覧がどこに格納されているのか分からない。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub commonOptionWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "共通ウィジェット(usePack)"));

	# 以下、ウィジェット生成。
	$mw->Label(
			-text => decode('utf8', '赤色部分が今回の確認オプション'),	# フォーカスを持たせないこと。
		)->pack;
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-highlightthickness => 30,	# 強調表示用枠の太さ設定
			-highlightbackground => 'red',	←☆強調表示用枠の非フォーカス時の色設定
			-command => sub { $mw->destroy },
		)->pack();
	MainLoop;
}
&commonOptionWidget();
```
太くしていなければ気づかないだろう。  
そもそも押す気も無いボタンの周りの色を付けておく必要は何だろうか。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightthickness"></a>
###### 強調表示用枠の太さ設定(-highlightthickness)
オプション：
`-highlightthickness => 強調表示枠の太さ`  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub commonOptionWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "共通ウィジェット(usePack)"));

	# 以下、ウィジェット生成。
	$mw->Label(
			-text => decode('utf8', '色つきの部分が今回の確認オプション'),	# 色が付いていることではなく、幅のこと。
		)->pack;
	my @button;
	my @focusColor = qw( red green blue );
	my @backfColor = qw( yellow cyan magenta );
	foreach my $num (1..3) {
		my $string = "終了" . (10*$num);
		my $text = decode('utf8', $string);
		$text = decode('utf8', $string);
		push @button, $mw->Button(
			-textvariable => \$text,
			-text => $text,
			-highlightthickness => ($num * 10),	←☆強調表示用枠の太さ設定
			-highlightbackground => $backfColor[$num-1],	# その部分に色を付ける(非フォーカス時に有効)。
			-highlightcolor => $focusColor[$num-1],	# その部分に色を付ける(フォーカス時のみ有効)。
			-command => sub { $mw->destroy },
		)->pack();
	}
	MainLoop;
}
&commonOptionWidget();
```
この太さ部分もボタンの一部のようで、ここをクリックするだけでもボタン押下になる。  
また、[フォーカス設定(takefocus)](#practicaluseTkwidgetscompendiumnormalbuttonoptiontakefocus)の設定値を0(フォーカス不可)にしていなければ、今回の太さを0にすべきではない。  
何より、フォーカスを当てなければ、気づかないだろう(色が付いていなければ、なおのこと分からない。)。  
デフォルト色は黒？  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionheight"></a>
###### 文字列(画像・ビットマップ)として文字単位(画面上での距離単位)の高さ設定(-height)
オプション：
`-height => ボタンの高さ`  
文字列の場合は、文字単位でボタンの高さ設定を行う。  
画像(もしくはビットマップ)の場合は、画面上の距離単位でボタンの高さ設定を行う。  
デフォルト値は、0であり、この場合は、プログラムにより、動的に決められる。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-height => 20,	←☆文字列の場合は文字単位そして画像の場合は画面上の距離単位での高さ設定
			-command => sub { $mw->destroy },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```
当たり前だが、縦に長くなる。  
それにしても20文字文の長さよりも長いように思うのだが・・・文字単位というのはどういう意味？  
それとも渡しの見間違いというか勘違い？  
正しく数えれば20文字文になる？  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionwidth"></a>
###### 文字列(画像・ビットマップ)として文字単位(画面上での距離単位)の幅設定(-width)
オプション：
`-width => ボタンの幅`  
文字列の場合は、文字単位でボタンの幅設定を行う。  
画像(もしくはビットマップ)の場合は、画面上の距離単位でボタンの幅設定を行う。  
デフォルト値は、0であり、この場合は、プログラムにより、動的に決められる。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-width => 20,	←☆文字列の場合は文字単位そして画像の場合は画面上の距離単位での幅設定
			-command => sub { $mw->destroy },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```
当たり前だが、横に長くなる。  
高さ設定に比べて、こちらは正しく20文字文の横幅に見える。  
ディスプレイによるのだろうか。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionpadx"></a>
###### ボタン内の左右に余白を設ける設定(-padx)
オプション：
`-padx => 左右の余白の幅`  
ボタンの枠内の左右余白部分を付与する。  
ただし、画像(もしくはビットマップ)の場合は、この設定が無視される。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-padx => 30,	←☆ボタン内の左右に余白を設ける設定(ボタンを大きくする設定をしていた場合、区別が付かない)
			-command => sub { $mw->destroy },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionpady"></a>
###### ボタン内の上下に余白を設ける設定(-pady)
オプション：
`-pady => 上下の余白の幅`  
ボタンの枠内の上下余白部分を付与する。  
ただし、画像(もしくはビットマップ)の場合は、この設定が無視される。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-pady => 30,	←☆ボタン内の上下に余白を設ける設定(ボタンを大きくする設定をしていた場合、区別が付かない)
			-command => sub { $mw->destroy },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptiontext"></a>
###### 通常のテキスト表示設定(-text)
オプション：
`-text => 文字列`  
ここでの文字列は、通常のPerlで利用する文字列と同じ扱いをする。  
要は、シングルクォートで囲んだ場合は、リテラルとして扱う。  
ダブルクォートで囲んだ場合は、変数値を置き換える(この置換は構文解析の1度目のみであり、後からの書き換えには対応しない)。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	my $text = 'exit';
	$mw->Button(
			-text => $text,	←☆通常のテキスト表示設定(再描画不可)
			-command => sub { exit }
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```
この形式では、変数内容が変わったことで、ボタン表示の文字列に反映されないままになる。  
変化させる場合は、**configure**メソッドで対応する必要がある。  

以下、configureメソッド利用プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	my $text = 'exit';
	my $button = $mw->Button(
			#-text => $text,	←☆ここでは文字列を設定しない。
			-command => sub { exit },
		)->pack();
	$button->configure(-text => $text);	←☆通常のテキスト表示設定(再描画可能)
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptiontextvariable"></a>
###### 再描画用テキスト表示設定(-textvariable)
オプション：
`-textvariable => 変数リファレンス`  
上記[**-text**](#practicaluseTkwidgetscompendiumnormalbuttonoptiontext)と異なり、今回の場合は変数内容変化に伴い、ボタン表示の文字列も変化する。  

以下、プログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	my $text = 'exit';
	my $button = $mw->Button(
			-textvariable => \$text,	←☆再描画用テキスト表示設定
			-command => sub { exit },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionfont"></a>
###### ボタン表示の文字列フォント設定(-font)
オプション：
`-font => フォント名`  

以下、古い利用形式(Tk4)のプログラム。
```perl
use v5.24;
use Tk;

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	my $text = 'exit';
	my $button = $mw->Button(
			-font => '',	←☆ボタン表示の文字列フォント設定(ここにフォント名を付ける)。
			-text => $text,
			-command => sub { exit },
		)->pack();
	my @font = $button->configure(-font);
	say "@font";	# -font font Font Helvetica -12 bold Tk::Font=SCALAR(0x7fcf9a0b68d0)
	MainLoop;
}
&generalButtonWidget();
```

以下、**-text**オプションの古い利用形式(Tk4)のプログラム(多バイト文字対応)。
```perl
use v5.24;
use Tk;
use Encode qw(decode);	←☆これが大事なようだ。

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	my $text = '終了';	←☆ボタンにこの文字列を表示させられた。
	my $button = $mw->Button(
			-text => decode('utf8', $text),	# フォントの文字コード設定
			-command => sub { exit },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

以下、**-textvariable**オプションの古い利用形式(Tk4)のプログラム(多バイト文字対応)。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	my $string = '終了';
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,	# 再描画用テキスト表示設定
			-command => sub { exit },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```
どれもフォント指定することが出来ない。  

以下、フォントメソッド利用形式(Tk8以降)のプログラム失敗。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title("Basis-Butto(usePack)");

	# 以下、ウィジェット生成。
	my $string = '終了';
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,	# 再描画用テキスト表示設定
			#-font => 'HKG',	←☆この指定意味が無い。
			#-font => 'K-H',	←☆この指定意味が無い。
			-font => '',	←☆空で動く(指定フォントを使っていないということだと思う)。
			-command => sub { exit },
		)->pack();
	#$button->fontCreate('HKG', -family => 'ヒラギノ角ゴシック', -size => 36);	←☆指定せずに動く
                                                                # $buttonではなく、$mwでも意味なし。
	#$button->fontCreate('K-H', -family => '黒体-繁', -size => 36);	←☆このフォントも反映されず。
	MainLoop;
}
&generalButtonWidget();
```
意図した動きをしていないように思うが、確証はない。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionunderline"></a>
###### キーボードマップ(ショートカットキー)設定(-underline)
オプション：
`-underline => 添え字`  
添え字部分に、テキストに表示させた文字数目を指定することで、キーボードからの入力でボタン押下が可能になる。  

例えば、`-text => "exit",`の場合**e**が0番目であり、**t**が3番目になる。  
`-underline => 1`を設定した場合、**x**が有効化され、ボタンにフォーカスがあたっている状態で、キーボードの**x**キー押下にて、アクティブボタンが押下される。  
※指定文字に下線が付くことで判別できるようになっている(他バイト文字を指定した場合、押下手段がなくなるだろう)。  

デフォルト値は、**-1**が設定されている(下線が付かない)。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = 'exit';
	my $button = $mw->Button(
			-textvariable => \$string,
			-underline => 1,	←☆キーボードマップ設定
			-command => sub { exit },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```
悲しいことに、私の環境では動かなかった。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionjustify"></a>
###### 複数行に渡る文字列の先頭揃え設定(-justify)
オプション：
```perl
-justify =>
        'left'  |
        'center'|	←☆デフォルト値。
        'right' |
```
ボタン内で複数行になっている文字列を整列させる方向の設定。  
複数行になっていることで寄っている状態が判断できるため、1単語程度では設定する意味が無い。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "このボタンを押すことで、\nこ\nの\nボタン\nだ\nけ\nで\nな\nく\n、\nウィンドウごと終了する。";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-font => 'HKG',
			-justify => 'right',	←☆文字列の複数行整列方向設定
			-command => sub { exit },
		)->pack();
	$button->fontCreate('HKG', -family => 'ヒラギノ角ゴシック', -size => 36);
	MainLoop;
}
&generalButtonWidget();
```
下記の[1文に収める画面距離指定設定](#practicaluseTkwidgetscompendiumnormalbuttonoptionwraplength)と組み合わせるのが良いかもしれない。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionwraplength"></a>
###### 1行に表示可能な画面上の距離を設定(-wraplength)
オプション：
`-wraplength => `  
デフォルトでは0に設定されている。  
また、文字数を設定するのではなく、画面上での[距離](#practicaluseTksummarydenomination)を指定するため、文字数で考えるのは御法度。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "このボタンを押すことで、このボタンだけでなく、ウィンドウごと終了する。";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-font => 'HKG',
			-wraplength => 50,	←☆1文に収める画面距離を設定
			-command => sub { exit },
		)->pack();
	$button->fontCreate('HKG', -family => 'ヒラギノ角ゴシック', -size => 36);
	MainLoop;
}
&generalButtonWidget();
```
上記の[複数行に渡る文字列の先頭揃え設定](#practicaluseTkwidgetscompendiumnormalbuttonoptionjustify)と組み合わせるのが良いかもしれない。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionanchor"></a>
###### 文字列の表示位置の指定設定(-anchor)
オプション：
```perl
-anchor =>
        'e'|
        'w'|
        's'|
        'n'|
        'center'|	←☆デフォルト値。
        'nw'|
        'ne'|
        'sw'|
        'se'|
```
packジオメトリマネージャでの[**-anchor**](#practicaluseTkgeometrymanagementpackoptionanchor)に似ているが、今回は文章位置を設定する。  
※ちなみに、pack用はウィジェット位置を設定する。  

以下、大まかな指定座標位置。
```text
nw      n       ne

w     center    e

sw      s       se
```
方位磁石の位置が基準になっている。  
ちなみに、[北の方向は動く](https://www.gsi.go.jp/buturisokuchi/press_magnetic_charts2020.html)そうだ。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "このボタンを押すことで、このボタンだけでなく、ウィンドウごと終了する。";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-font => 'HKG',
			-anchor => 'se',	←☆文章表示位置設定(今回右下)
			-command => sub { exit },
		)->pack();
	$button->fontCreate('HKG', -family => 'ヒラギノ角ゴシック', -size => 36);
	MainLoop;
}
&generalButtonWidget();
```
この程度の文章では違いが分からない。  
見比べれば分かるが、その程度。  

以下、日本語表記。
```text
北西   北   北東

 西   中央   東

南西   南   南東
```
日本語表記にした意味は無い。  

以下、英語表記。
```text
Northwest    North    Northeast

   West      中央        East

Southwest    South    Southeast
```
頭文字だけでは寂しいからな。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionimage"></a>
###### GIF形式画像の表示設定(-image)
オプション：
`-image => $イメージオブジェクトポインタ変数`  
文字列の代わりに、GIF画像またはPPM/PGM画像をボタンに表示する。  
※Jpeg画像は利用不可(専用モジュールの導入が必須`Tk::JPEG`)。また、他の画像形式もモジュールがあるならば利用可能。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	my @image = glob '~/Desktop/*.gif';	# 画像ファイル一覧抜き出し。
	my $image = $image[0];	# 画像ファイルを1枚だけ取り出す。
	$image = $mw->Photo(-file => $image);	# ポインタ変数変換

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-image => $image,	←☆GIF形式画像の表示設定
			-command => sub { exit },
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionbitmap"></a>
###### ビットマップ表示設定(-bitmap)
オプション：
`-bitmap => ビットマップ名(もしくは、Path/ファイル名)`  
文字列の代わりに、ビットマップをボタンに表示する。  
組み込みで用意されているビットマップを用いる場合は、シングルクォートで囲む必要がある。  
自作のビットマップを利用する場合は、Pathの先頭に@記号を付ける必要があり(`'@/usr/name/bitmap.bmp'`)、文字列をダブルクォートで囲む場合は@記号の先頭をバックスラッシュでエスケープする必要がある(`"\@/usr/name/bitmap.bmp"`)。  

* 組み込みビットマップ一覧  
  * error：エラー。  
  * gray12  
  * gray25  
  * gray50  
  * gray75  
  * hourglass：砂時計。  
  * info：**i**文字。  
  * questhead：頭部に？記号。  
  * question：疑問符(**?** 記号)。  
  * warning：感嘆符(**!** 記号)。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my @list = qw( error gray12 gray25 gray50 gray75 hourglass info questhead question warning );
	while( my($index, $bitmap) = each @list ){
		$mw->Button(
				-bitmap => $bitmap,	←☆ビットマップ表示設定
				-command => sub { exit },
			)->pack(
				-side => 'left',	# 左辺に配置。
				-fill => 'both',	# xy方向に広げる。
				-expand => 1,		# 空き領域まで広げる。
			);
	}
	MainLoop;
}
&generalButtonWidget();
```
**grayXX**は何？  
何に使うのか全く分からない。  
12と25は、見比べてもよく分からない。  

自前でビットマップ画像を用意したが、フォーマット形式が違うらしく、エラーになってしまった。  
**format error in bitmap dataerror reading bitmap file "~/Desktop/abc.bmp" at perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/Tk/Widget.pm line 205.**

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionrelief"></a>
###### ボタン周りの枠の種類設定(-relief)
オプション：
```perl
-relief =>
        'flat'   |
        'groove' |
        'raised' |	←☆デフォルト値。
        'ridge'  |
        'sunken' |
        'solid'  |
```
デフォルトではボタンの右下に影がついた3D効果を与える設定になっているため、少し浮き上がってみる。  

* 意味  
  * flat  
    文字列だけが表示された状態。  
    通常のラベルと同じように見え、ボタンだと気づかれないぐらい境目が分からない。  
  * groove  
    枠が少しくぼんでいるように見える状態。  
    文字列の周りに溝ができる。  
  * raised  
    デフォルト値。  
  * ridge  
    畝(うね・少し盛り上がった土手であり、ここに苗や種を植える場所)ができる。
  * sunken  
    上記**raised**と逆で、少し沈み込んだ3D効果のある状態。  
  * solid  
    **ridge**とは少し違う(だいぶか？)が、太枠が付く。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my @list = qw( flat groove raised ridge sunken solid);	←☆each使うときは、一旦配列で用意しておく必要があるんだね。
	while( my($index, $value) = each @list ){
		my $string = "$value" . ($index + 1);
		my $text = decode('utf8', $string);
		$mw->Button(
				-textvariable => \$value,
				-relief => $value,	←☆ボタン周りの枠の種類設定
				-command => sub { exit },
			)->pack();
	}
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionborderwidth"></a>
###### ボタン周りの枠の太さ設定(-borderwidth)
オプション：
`-borderwidth => 幅値`  
上記の[枠の種類(relief)](#practicaluseTkwidgetscompendiumnormalbuttonoptionrelief)と組み合わせるのが一般的だろう。  
デフォルト値は、2に設定されている。  

以下、設定値を10にしたプログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my @list = qw( flat groove raised ridge sunken solid);
	while( my($index, $value) = each @list ){
		my $string = "$value" . ($index + 1);
		my $text = decode('utf8', $string);
		$mw->Button(
				-textvariable => \$value,
				-relief => $value,	# ボタン周りの枠の種類設定
				-borderwidth => 10,	←☆ボタン周りの枠の太さ設定
				-command => sub { exit },
			)->pack();
	}
	MainLoop;
}
&generalButtonWidget();
```
異なる種類を見比べた場合、太くなっていないような錯覚をするが、同じ種類で比べれば変わっている。  
見映えは劇的に変わる。  
しかし、変えるべきではない。  
一時的に設定した箇所に気づくきっかけ用だけに留め、設置したウィジェットの場所を特定次第、設定を戻すべきである。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptioncommand"></a>
###### 左クリック時に呼び出す関数ポインタ設定(-command)
オプション：
`-command => 関数名`  
正確に言うならば、マウスクリック及びボタンが解放されたときにもマウスオーバしている場合に限り、関数を呼ぶ。  
ボタン上でマウスクリック後、クリックしたままボタンから移動して解放した場合、関数呼び出しは発生しない。  

* コールバック定義の種類。  
  詳細は、[リファレンス](#practicalusePointer)の[無名関数(サブルーチン)](#practicalusePointerAnonymousfuncreference)参照。  
  * 無名関数  
    例）`sub{ 処理; }`  
    既出(今までの終了ボタンに紐付けてきたexit処理が無名関数にあたる)。  
    ※簡易的に作れるのは利点だが、関数が実際に呼ばれるまで処理の中身が解析されないため、関数外での宣言(`$_`)は引き継がれないことに注意すること。  
  * [関数ポインタ](#practicaluseTkwidgetscompendiumnormalbuttonoptioncommandnoarg)  
    例）`\&tmpFunc`  
  * [無名リスト](#practicaluseTkwidgetscompendiumnormalbuttonoptioncommandargdo)(最初に関数ポインタ、2番目以降に引数)  
    例）`[ \&tmpFunc, $arg0, \@arg1, ・・・ ]`  

<a name="practicaluseTkwidgetscompendiumnormalbuttonoptioncommandnoarg"></a>
以下、関数ポインタ(引数なし)利用プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub funcExit() {	←☆この関数を呼び出す。
	say "関数ポインタ利用での関数呼び出し終了処理。";
	exit;
}

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			#-command => sub { exit },	←☆無名サブルーチン呼び出し。
			-command => \&funcExit,	←☆左クリック時に呼び出す関数ポインタ設定(関数ポインタ)
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

<a name="practicaluseTkwidgetscompendiumnormalbuttonoptioncommandargdo"></a>
以下、関数ポインタ(引数あり)利用プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub funcExit() {	←☆この関数を呼び出す。
	my $arg = shift;	←☆呼び出し元で$stringを渡していたのがここに来る。
	say "関数ポインタ利用での関数呼び出し終了処理(引数：$arg)。";
	# 関数ポインタ利用での関数呼び出し終了処理(引数：終了)。	←☆出力結果。
	exit;
}

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			#-command => sub { exit },	←☆無名サブルーチン呼び出し。
			-command => [\&funcExit, $string],	# 左クリック時に呼び出す関数ポインタ設定(関数ポインタ, 無名リストの1つ目は関数ポインタであり、2番目以降に引数を渡す)。
		)->pack();
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttoninvoke"></a>
##### ボダン作動(ボタンに設定した関数を任意に呼び出す)。
メソッド名：
`$ボタン名->invoke()`  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my $string = "終了";
	my $text = decode('utf8', $string);
	my $button = $mw->Button(
			-textvariable => \$text,
			-command => sub { $mw->destroy },
		)->pack();
	my $invokeButton = $mw->Button(
			-text => decode('utf8', 'invokeメソッドによろしく'),
			-command => sub { say "say hello to invoke." },	←☆何もせずともターミナル上に、このメッセージが出てきた。
		)->pack();
	$invokeButton->invoke();	←☆画面起動直後に、上記の関数を呼び出す。
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptionstate"></a>
###### ボタン押下可能可否状態の設定(-state)
オプション：
```perl
-state =>
        'normal'   |	←☆デフォルト値。
        'disabled' |
        'active'   |
```
デフォルトでは、マウスオーバ時に[ボタンの色](#practicaluseTkwidgetscompendiumnormalbuttonoptionactiveforeground)が変わったり、クリック時に[コールバック](#practicaluseTkwidgetscompendiumnormalbuttonoptioncommand)が行われる。  

* その他の設定値  
  * 'disabled'  
    ボタンが灰色になり、押せない(クリックできない)状態になる。  
  * 'active'  
    マウスオーバされた状態が維持されている(他はデフォルト値と一緒)。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my @list = qw( normal disabled active );
	while( my($index, $value) = each @list ){
		$mw->Button(
				-textvariable => \$value,
				-state => $value,	←☆ボタン押下可能可否状態の設定
				-activeforeground => 'blue',	# マウスオーバー用文字色設定
				-command => sub { $mw->destroy },
			)->pack();
	}
	MainLoop;
}
&generalButtonWidget();
```
今回、**active**の確認をするために、マウスオーバ用文字色設定をした。  
意図した通りに、マウスオーバせずとも文字色が設定色になっていた。  
しかし、一度マウスオーバさせた後、フォーカスを移動させたときには文字色がデフォルト値に戻っている(再びマウスオーバすれば色は変わるが、そういうことではない)。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptioncursor"></a>
###### マウスオーバ時のマウスカーソル形状変更設定(-cursor)
オプション：
`-cursor => カーソル名`  
マウスがボタンの上に来たときに、マウスカーソルの形状を変更する。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);
use Tk::Tiler;	# タイルフレームロール

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、タイルフレームロールウィジェット生成。
	my $tileFrame = $mw->Scrolled('Tiler', -columns => 5, -rows => 10)
		->pack(
				-expand => 1,	# 空き領域まで広げる。
				-fill => 'both',	# x,y方向に広げる。
			);

	# 以下、ウィジェット生成。
	my @list = qw( X_cursor arrow based_arrow_down based_arrow_up
			boat bogosity
			bottom_left_corner bottom_right_corner bottom_side bottom_tee
			box_spiral center_ptr circle clock coffee_mug
			cross cross_reverse crosshair diamond_cross
			dot dotbox
			double_arrow draft_large draft_small draped_box
			exchange fleur gobbler gumby
			hand1 hand2
			heart icon iron_cross
			left_ptr left_side left_tee leftbutton
			ll_angle lr_angle man
			middlebutton mouse pencil pirate plus
			question_arrow
			right_ptr right_side right_tee rightbutton
			rtl_logo sailboat sb_down_arrow sb_h_double_arrow sb_left_arrow sb_right_arrow sb_up_arrow sb_v_double_arrow
			shuttle sizing spider spraycan star target tcross
			top_left_arrow top_left_corner top_right_corner top_side top_tee
			trek ul_angle umbrella ur_angle watch xterm );
	my @buttonList; # ボタンを格納する。
	while( my($index, $value) = each @list ){
		push @buttonList, $tileFrame->Button(   # フレームにボタンを紐付けている。
				-textvariable => \$value,
				-cursor => $value,	←☆マウスオーバ時のマウスカーソル形状変更設定
				-command => sub { $mw->destroy },
			#)->pack(); # フレームに格納するため、ボタンにはジオメトリマネージャを付けない。
			);
	}
	$tileFrame->Manage(@buttonList);	# フレームにボタンを表示させる。

	MainLoop;
}
&generalButtonWidget();
```
全てを表示させるために、[タイルフレームロールウィジェット](#practicaluseTkwidgetscompendiumnormaltiler)を利用している。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbuttonoptiontakefocus"></a>
###### フォーカス所持可否設定(-takefocus)
オプション：
```perl
-takefocus =>
        0     |
        1     |
        undef |	←☆デフォルト値。
```
キーボードのTabキー押下時に、ボタンへのフォーカスを持たせるかどうかを決める設定。  
フォーカスを持たせない場合は、0を設定する。  
また、[state(押下可能可否設定)](#practicaluseTkwidgetscompendiumnormalbuttonoptionstate)にて、**disabled(ボタン無効化)** の場合は、フォーカスが移ることがない。  
1を設定する場合は、常にフォーカスを持つことになる。  

* 設定  
  * 0  
    決してフォーカスを持つことはない。  
  * 1  
    常にフォーカスを持つ。  
  * undef  
    アプリケーションが決める。  

以下、プログラム。
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub generalButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));

	# 以下、ウィジェット生成。
	my @list = qw( 0 1 undef );
	while( my($index, $value) = each @list ){
		if( $value eq 'undef') {
		$mw->Button(
				-textvariable => \$value,
				#-takefocus => $value,	←☆フォーカス所持可否設定として、今回undefにしている(Tabによるフォーカス移動あり)。
				-command => sub { $mw->destroy },
			)->pack();
		}
		else{
		$mw->Button(
				-textvariable => \$value,
				-takefocus => $value,	←☆フォーカス所持可否設定
				-command => sub { $mw->destroy },
			)->pack();
		}
	}
	MainLoop;
}
&generalButtonWidget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcheckbutton"></a>
#### チェックボタンウィジェット
<https://metacpan.org/dist/Tk/view/pod/Checkbutton.pod>  
様式：
`$mainWindow->Checkbutton( オプションなど )->packなど;`  

インジケータへの項目にチェックを入れることで、On/Offを切り替える。  
そこに紐付けている変数値が切り替わる。  
複数の項目にチェックが可能。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "チェックボタン(usePack)"));

	# 以下、ウィジェット生成。
	$mw->Checkbutton(
		-text => decode('utf8', 'チェックボタン'),
		-command => sub {
				say '終了ボタン押下確認。';
				$mw->destroy;
			},
		)->pack();
	MainLoop;
}
&widget();
```

* メソッド一覧  
  * select  
  * deselect  
  * toggle
  * flash  
  * invoke  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcheckbuttonoption"></a>
##### チェックボタンウィジェット-オプション
ここにも共通オプションを付けるのは重複にしかならず、利点はないように思う。  

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
      ウィジェットへの表示文字列フォント設定  
    * wraplength
      1行分の表示可能最大文字数の設定。  
      ラジオボタンと同じ機能。  
    * anchor
      文字列の表示位置の指定設定。  
      デフォルト値center。  
    * justify
      段落書式属性設定。  
      デフォルト値center。  
    * padx
      テキストとインジケータの間、およびウィジェット枠の左右の余白を設ける設定。  
    * pady
      テキストとインジケータの間、およびウィジェット枠の上下の余白を設ける設定。  
    * text
      通常のテキスト表示設定  
    * textvariable
      再描画用テキスト表示設定  
    * underline
      ショートカットキー設定(キーボードからの入力でボタン押下が可能)  
    * image
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
      ラジオボタンと同じ機能。  
    * bitmap
      ビットマップ表示設定(文字列の代わりに画像を使う)。  
      ラジオボタンと同じ機能。  
    * cursor
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height
      ボタンの高さ設定。  
    * width
      ボタンの幅設定。  
    * foreground
      表示テキストの色設定  
    * background
      チェックボタンの色設定(テキストの背景色)  
    * relief
      ウィジェット枠の種類設定  
      デフォルト値flat。  
    * borderwidth
      ウィジェット枠の太さ設定(インジケータの太さも連動)  
      デフォルト値2。  
    * highlightthickness
      ウィジェット周りの強調表示枠の太さ設定。  
    * highlightcolor
      強調表示枠のフォーカス用色設定(フォーカス有)。  
    * highlightbackground
      強調表示枠の非フォーカス用色設定(フォーカス無)。  
    * activeforeground
      マウスオーバー用文字色設定  
    * activebackground
      マウスオーバー用背景色設定  
    * disabledforeground
      チェックボタン無効(disabled)時の表示テキスト色設定  
    * state
      チェックボタンウィジェット全般に影響する設定をする。  
      ※disabledの場合は、入力受付不可。  
      デフォルト値normal。  
    * takefocus
      フォーカス所持可否設定。  
      デフォルト値undef。  
  * command  
    ボタンに関数を割り当てる。  
    ラジオボタンと同じ機能。  
  * selectimage  
    ボタンオン時に、テキスト部分を画像に差し替える設定(imageオプション併用必須)。  
    ※インジケータのみ対象。  
    ラジオボタンと同じ機能。  
  * selectcolor  
    ボタンオン時のインジケータ色設定。  
  * インジケータの状態管理  
    * onvalue  
      ボタンオン時の値設定(スカラー利用必須・デフォルト値は0)。  
      デフォルト値0。  
    * offvalue  
      ボタンオフ時の値設定(スカラー利用必須・デフォルト値は0)。  
      デフォルト値0。  
    * indicatoron  
      インジケータ表示有無設定。  
      デフォルト値1。  
      ラジオボタンと同じ機能。  
    * variable  
      インジケータのon/offを変数に紐付ける。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalradiobutton"></a>
#### ラジオボタンウィジェット
<https://metacpan.org/dist/Tk/view/pod/Radiobutton.pod>  
様式：
`$mainWindow->Radiobutton( オプションなど )->packなど;`  

チェックボタンのように、インジケータへの項目にチェックを入れる。  
複数の中から1つの項目だけにチェックが可能。  
そのためには、variableオプションに、同じ変数を割り当てる必要がある。  

以下、プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

my $globalColor = 'green';
sub radioButtonWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ラジオボタン(usePack)"));
	my $textButton = decode('utf8', '終了');

	# 以下、ウィジェット生成。
	my $button = $mw->Button(	# 終了ボタン
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

	my @color = qw( yellow cyan magenta );
	my @title = qw( 黄色 シアン マゼンタ );	# なぜにデコードが必要ない？
	my @radio;
	foreach my $num (1..3) {
		push @radio, $mw->Radiobutton(
				-text => decode('utf8', $color[$num-1]),	# チェック欄への文字列記載処理。
				-value => $color[$num-1],	# このラジオボタンに保持する値の設定。
				-variable => \$globalColor,	# このラジオボタンが選択された場合に、保持している値をこの変数に代入する。
				-command => [\&colorChange, $mw, ],	# 左クリック時に呼び出す関数ポインタ設定(無名関数)
			)->pack();
	}
	$radio[1]->invoke();	# シアンのラジオボタンの関数を実行しているため、色が変わる)。
	MainLoop;
}
&radioButtonWidget();

sub colorChange() {
	my $mw = shift;
	$mw->configure( -background => $globalColor );
}
```

* メソッド一覧  
  * select  
  * deselect  
  * flash  
  * invoke  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalradiobuttonoption"></a>
##### ラジオボタンウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
      ウィジェットへの表示文字列フォント設定。  
    * wraplength
      1行分の表示可能最大文字数の設定。  
      チェックボタンと同じ機能。  
    * anchor
      文字列の表示位置の指定設定。  
      デフォルト値center。  
    * justify
      段落書式属性設定。  
      デフォルト値center。  
    * padx
      文字列・インジケータ・ウィジェットの左右に余白を設ける設定。  
    * pady
      文字列・インジケータ・ウィジェットの上下に余白を設ける設定。  
    * text
      通常のテキスト表示設定。  
    * textvariable
      再描画用テキスト表示設定。  
    * underline
      ショートカットキー設定(キーボードからの入力でボタン押下が可能)。  
    * image
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
      チェックボタンと同じ機能。  
    * bitmap
      ビットマップ表示設定(文字列の代わりに画像を使う)。  
      チェックボタンと同じ機能。  
    * relief
      ウィジェット枠の種類設定。  
      デフォルト値flat。  
    * borderwidth
      ウィジェット枠の太さ設定。  
      デフォルト値2。  
    * cursor
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height
      画面上の距離単位での高さ設定  
    * width
      画面上の距離単位での幅設定  
    * foreground
      表示テキストの色設定。  
    * background
      ウィジェットの背景色設定。  
    * highlightthickness
      ウィジェット枠の強調表示用太さ設定。  
    * highlightcolor
      強調表示枠のフォーカス用色設定(フォーカスを持たせる)。  
    * highlightbackground
      強調表示枠の非フォーカス用色設定(フォーカスが無いとき)。  
    * activeforeground
      マウスオーバー用文字色設定。  
    * activebackground
      マウスオーバー用背景色設定。  
    * disabledforeground
      ウィジェット無効(disabled)時の表示テキスト色設定。  
    * state
      反応状態の設定(押下可能かどうかを決める)。  
      デフォルト値normal。  
    * takefocus
      フォーカス所持可否設定。  
      デフォルト値undef。  
  * command  
    ボタンに関数を割り当てる。  
    チェックボタンと同じ機能。  
  * selectimage  
    ボタンオン時に、テキスト部分を画像に差し替える設定(imageオプション併用必須)。  
    ※インジケータのみ対象。  
  * selectcolor  
    インジケータオン時の色設定。  
  * インジケータの状態管理  
    * indicatoron  
      インジケータ表示有無設定。  
      デフォルト値1(0非表示)。  
      チェックボタンと同じ機能。  
    * value  
      ラジオボタン選択時に、variableに紐付けた変数に代入する値の設定。  
      デフォルト値1。  
    * variable  
      ラジオボタンが選択されたときに紐付ける変数の設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmenu"></a>
#### メニューウィジェット
<https://metacpan.org/dist/Tk/view/pod/Menu.pod>  
※勘違いしていたが、メニューウィジェットに、メニューボタンウィジェットがある。  
様式：
`$mainWindow->Menu( オプションなど )->packなど;`  

項目を一覧にまとめたウィジェット群であり、1項目1行の間隔で積み上げる。  
言語化するのは辛いが、プログラマーであり、パソコン使いであれば普通に理解している内容を作成できる。  
また、作成できる種類は以下がある。  

* 作成可能メニュー例）  
  * アプリケーションの上段に、ファイル・編集・ヘルプなどの各メニュー作成が可能。  
  * 右クリックからメニューを表示し、その中に利用可能な項目一覧を作成できる。  

メニューに表示する各項目には、関数ポインタを紐付けられる。  

今までジオメトリマネージャを使ってきたが、今回のメニューには付けられない。  
その代わりに、postと呼ばれるメソッドを使う。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "メニューウィジェット(usePack)"));
	my $textButton = decode('utf8', '抜き出し');
	my $output = '空';

	# 以下、ウィジェット生成。
		# メニュー。
	my $menu = $mw->Menu();
	$mw->configure(
					-menu => $menu,
				);
		# メニューバの一覧。
	$menu->add('cascade',
				-label => decode('utf8', 'ファイル'),
			);
	$menu->add('cascade',
				-label => decode('utf8', '編集'),
			);
		# 各メニューバ一覧の各項目に、さらに項目追加。
	my $menuItem_File = $menu->Menu();
	$menu->entryconfigure(decode('utf8', 'ファイル'),
							-menu => $menuItem_File,
						);
	$menuItem_File->add('command',
							-label => decode('utf8', '開く'),
						);
	$menuItem_File->add('separator');
	$menuItem_File->add('cascade',
							-label => decode('utf8', '印刷...'),
						);
	$menuItem_File->add('separator');
	$menuItem_File->add('command',
							-label => decode('utf8', '終了'),
							-command => sub { exit; },
						);

	# カスケード
	my $cas = $menuItem_File->Menu();
	$menuItem_File->entryconfigure(decode('utf8', '印刷...'),
									-menu => $cas,
								);
	$cas->add('command',
						-label => decode('utf8', '設定'),
				);
	$cas->add('command',
						-label => decode('utf8', '印刷'),
				);

		# 各メニューバ一覧の各項目に、さらに項目追加。
	my $menuItem_Edit = $menu->Menu();
	$menu->entryconfigure(decode('utf8', '編集'),
							-menu => $menuItem_Edit,
						);
	$menuItem_Edit->add('command',
							-label => decode('utf8', '戻る'),
						);
	$menuItem_Edit->add('command',
							-label => decode('utf8', '進む'),
						);
	$menuItem_Edit->add('separator');
	$menuItem_Edit->add('command',
							-label => decode('utf8', '終了'),
							-command => sub { exit; },
						);

	MainLoop;
	say "終了。";
}
&widget();
```


[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmenuwidgetoption"></a>
###### メニューウィジェット-オプション
基本的には、[メニューボタンウィジェット](#practicaluseTkwidgetscompendiumnormalmenubutton)の[オプション](#practicaluseTkwidgetscompendiumnormalmenubuttonoption)と同じだが、違う箇所ももちろんある。  
その相違をここでまとめる。  

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * postCommand  
  * selectColor  
  * tearOff  
  * tearOffCommand  
  * title  
  * type  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmenubutton"></a>
##### メニューボタンウィジェット
様式：
`$mainWindow->Menubutton( オプションなど )->packなど;`  

メニューボタンには、  
　チェックボタンを付けられる。  
　ラジオボタンを付けられる。  
　子メニューを付けられる。
特徴がある(それぞれ関数ポインタを付けられる・・・はず)。  


<a name="practicaluseTkwidgetscompendiumnormalmenubuttonoption"></a>
###### メニューボタンウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmenubuttonoptionbutton"></a>
###### メニューボタンウィジェットのボタン-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmenuoption"></a>
##### オプションメニューウィジェット
様式：
`example`  


<a name="practicaluseTkwidgetscompendiumnormalmenuoptionoption"></a>
###### オプションメニューウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormallabel"></a>
#### ラベルウィジェット
<https://metacpan.org/dist/Tk/view/pod/Label.pod>  
様式：
`$mainWindow->Label( オプションなど )->packなど;`  

一般的には、他のウィジェトヘの説明促し用に使う。  
そのため、見かけをフラットにしたボタンウィジェットに似てはいるが、フォーカスが移ることも無ければ、クリックしたところで動きがあるわけでもない。  
何もせず、ただただ文字列もしくは画像を表示するだけに留めるウィジェットである。  

さらに具体的な何も出来なさを説明する。  

* できないこと一覧。  
  * 強調表示枠なし(任意付け可)
    highlightXXX
  * フォーカス移動なし
    takefocus
  * 具体的なオプション無し一覧。  
    * state
      状態設定  
      disabledforeground(状態無効時用設定)  
    * command
      関数ポインタ呼び出し。  
    * マウスオーバ設定
      activeforeground
      activebackground  

以下、プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ラベルウィジェット(usePack)"));

	# 以下、ウィジェット生成。
	my $check = $mw->Label(
			-text => decode('utf8', 'ラベルウィジェット'),
		)->pack();
	MainLoop;
}
&widget();
```
ラベルしか配置していないという・・・。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormallabeloption"></a>
##### ラベルウィジェット-オプション
ラベルウィジェットには独自のオプションがない。  
むしろ、通常オプションすら一部ない。  

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
      ウィジェットへの表示文字列フォント設定。  
    * wraplength
      1行分の表示可能最大文字数の設定。  
    * anchor
      文字列の表示位置の指定設定。  
      デフォルト値center。  
    * justify
      段落書式属性設定。  
      デフォルト値center。  
    * padx
      ウィジェット内の左右に余白を設ける設定。  
    * pady
      ウィジェット内の上下に余白を設ける設定。  
    * text
      通常のテキスト表示設定。  
    * textvariable
      再描画用テキスト表示設定。  
    * underline
      ショートカットキー設定(キーボードからの入力でボタン押下が可能)。  
      デフォルト値-1(無効)。  
    * image
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
    * bitmap
      ビットマップ表示設定(文字列の代わりに画像を使う)。  
    * relief
      ウィジェット枠の種類設定。  
      デフォルト値flat。  
    * borderwidth
      ウィジェット枠の太さ設定。  
    * cursor
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height
      文字列の場合は文字単位または画像の場合は画面上の距離単位での高さ設定  
    * width
      文字列の場合は文字単位または画像の場合は画面上の距離単位での幅設定  
    * foreground
      表示テキストの色設定。  
    * background
      ウィジェットの背景色設定。  
    * highlightthickness
      ウィジェット枠の強調表示用太さ設定。  
      デフォルト値0(太さなし)。  
    * highlightcolor
      強調表示枠のフォーカス用色設定(フォーカス有)。  
    * highlightbackground
      強調表示枠の非フォーカス用色設定(フォーカス無)。  
    * activeforeground
      項目なし。  
    * activebackground
      項目なし。  
    * disabledforeground
      項目なし。  
    * state
      項目なし。  
    * takefocus
      フォーカス所持可否設定。  
      デフォルト値0(フォーカスなし)。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalentry"></a>
#### エントリウィジェット
<https://metacpan.org/dist/Tk/view/pod/Entry.pod>  
様式：
`$mainWindow->Entry( オプションなど )->packなど;`  

キーボードから入力受け付け用ウィジェットのひとつ。  
そして、入力後に、ボタン押下を起爆剤として入力後の文字列などを処理する。  
入力できない文字が無いため、処理内容で文字列内容を捌く必要が出てくる。  
入力中を検知して処理することもできるが、その対処は莫大な労力になるため、おすすめしない。  

ボタンなどのクリックによって処理が走るウィジェットに比べれば複雑な処理が要求される。  
しかし、テキストウィジェットやキャンバスウィジェットよりは単純でもある。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "エントリ(usePack)"));
	my $textButton = decode('utf8', '抜き出し');
	my $output = '空';

	# 以下、ウィジェット生成。
		# エントリウィジェット。
	my $entry = $mw->Entry(
					-takefocus => 1,
					-justify => 'right',	# 入力文字列を右揃え。
			)->pack();

		# ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub {
								my $string = $entry->get();
								$output = $string;
							},
			)->pack();

		# ラベル(エントリへの入力文字列をボタン押下によりここに表示する)。
	$output = decode('utf8', $output);
	my $label = $mw->Label(
			-textvariable => \$output,
		)->pack();

	MainLoop;
	say "終了。";
}
&widget();
```
残念なのは、日本語入力できないこと。  
[Go言語](https://go.dev)の[fyne](https://github.com/fyne-io/fyne)と同等のゴミ・・・もとい、ゴミ・・・もとい・・・役立たず。  
私が理解していないだけだろうけど。  

* メソッド一覧。  
  * get()  
    textvariableオプションと同じだが、今回の場合は、必ず取得できる。  
  * insert()  
    文字列の挿入。  
    以下、その添え字の指定(第1引数に指定)。  
    * n(任意の整数)  
    * insert  
    * sel.first  
    * sel.last  
    * end  
    * anchor  
    * @x  
  * delete  
  * icursor  
  * index  
  * scanMark  
  * scanDragto  
  * selectionAdjust  
  * selectionClear  
  * selectionFrom  
  * selectionPresent  
  * selectionRange  
  * selectionTo  
  * xview  
  * xviewMoveto  
  * xviewScroll  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalentryoption"></a>
##### エントリウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
      ウィジェットへの表示文字列フォント設定。  
    * wraplength
      項目なし。  
    * anchor
      項目なし。  
    * justify
      段落書式属性設定。  
      デフォルト値left。  
    * padx
      項目なし。  
    * pady
      項目なし。  
    * text
      項目なし。  
    * textvariable
      再描画用テキスト表示設定。  
    * underline
      項目なし。  
    * image
      項目なし。  
    * bitmap
      項目なし。  
    * relief
      ウィジェット枠の種類設定。  
      デフォルト値sunken。  
    * borderwidth
      ウィジェット枠の太さ設定。  
      デフォルト値2。  
    * cursor
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height
      項目なし。  
    * width
      文字列の場合は文字単位での幅設定  
    * foreground
      表示テキストの色設定。  
    * background
      ウィジェットの背景色設定。  
    * highlightthickness
      ウィジェット枠の強調表示用太さ設定。  
      デフォルト値2。  
    * highlightcolor
      強調表示枠のフォーカス用色設定(フォーカスを持たせる)。  
    * highlightbackground
      強調表示枠の非フォーカス用色設定(フォーカスが無いとき)。  
    * activeforeground
      項目なし。  
    * activebackground
      項目なし。  
    * disabledforeground
      項目なし。  
    * state
      反応状態の設定(押下可能かどうかを決める)。  
      デフォルト値normal。  
    * takefocus
      フォーカス所持可否設定。  
      デフォルト値undef。  
  * exportselection  
    真の場合、選択文字列がウィンドウシステムのクリップボードに書き出す。  
    デフォルト値1。  
  * insertbackground  
    入力カーソルの色設定。  
  * insertborderwidth  
    入力カーソル枠の太さ設定。  
  * insertwidth  
    入力カーソル幅の設定。  
    デフォルト値2。  
  * insertontime  
    入力カーソル点滅時の点時間設定。  
  * insertofftime  
    入力カーソル点滅時の滅時間設定。  
  * selectforeground  
    選択テキストの色設定。  
  * selectbackground  
    選択テキストの背景色設定。  
  * selectborderwidth  
    強調表示枠の太さ設定。  
  * show  
    入力文字に置き換える文字設定。  
  * xscrollcommand  
    左右へのスクロール時に呼び出す関数ポインタ設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalscrolled"></a>
#### スクロールバーウィジェット
<https://metacpan.org/dist/Tk/view/pod/Scrolled.pod>  
<https://metacpan.org/dist/Tk/view/pod/Scrollbar.pod>  
様式：
`$mainWindow->Scrolled(ウィジェット, -scrollbars => 座標位置, オプションなど );`  
※使う場合、最初に**pack**しておくこと(そうしなければ他のウィジェットに隠れてしまい、動かせなくなる)。  

本ウィジェットは、ウィジェットの内容を一度に表示できない場合に用いられる。  
水平方向もしくは垂直方向に動かしながら表示できる。  

写真(スクリーンショット)を掲載することが出来ないため、図で示す。  
```text
←-----|-----→
```

* 図の説明(もどき)  
  * 矢印(**←→**)になっている部分が矢印を表す。  
  * 横棒線(**-**)がトラフ(trough)と言われる窪んだ部分を表す。  
  * 縦棒線(**|**)がスライダを表し、これをトラフ部分内で移動させる。  

矢印かスライダを用いてスクロールするのだが、移動距離はウィジェットに依存する。  

* 設置可能なウィジェット。  
  ※これ以外にもあることだろう。  
  * [テキストウィジェット](#practicaluseTkwidgetscompendiumnormaltext)  
  * [リストボックスウィジェット](#practicaluseTkwidgetscompendiumnormallistbox)  
  * [キャンバス](#practicaluseTkwidgetscompendiumnormalcanvas)  
  * [エントリ](#practicaluseTkwidgetscompendiumnormalentry)  
  * [タイルフレームロール](#practicaluseTkwidgetscompendiumnormaltiler)  
  * [階層構造](#practicaluseTkwidgetscompendiumnormalhierarchicalstructure)の列リストツリー  
  * ghostview  
    これだけが唯一把握できていない。  

* 設置可能な場所。  
  ※組み合わせ可能(2種類のみ)。  
  　また、上下のどちらかを指定する場合は、先に宣言すること(`se`・`nw`など)。逆は不可(~~`es`~~・~~`wn`~~)。  
  ※スクロールが必要な時にスクロールバーを表示する場合は、先頭に`o`をつける(`os`・`oe`・`ose`・`soe`・`osoe`など)。  
  　スクロールバーウィジェットの場合の表示有無切り替えは、方法不明。  
  * 右辺  
    一般的。  
    Scrolledメソッド(`scrollbars`)：`e`  
  * 下辺  
    一般的。  
    Scrolledメソッド(`scrollbars`)：`s`  
  * 左辺  
    Scrolledメソッド(`scrollbars`)：`w`  
  * 上辺  
    Scrolledメソッド(`scrollbars`)：`n`  


プログラム例は、[キャンバスウィジェット(Scrolledメソッド)](#practicaluseTkwidgetscompendiumnormalcanvas)・[~~テキストウィジェット~~](#practicaluseTkwidgetscompendiumnormaltext)・[タイルフレームロールウィジェット(Scrolledメソッド)](#practicaluseTkwidgetscompendiumnormaltiler)・[笊リストウィジェット(Scrolledメソッド)](#practicaluseTkwidgetscompendiumnormaltlist)に今回のウィジェットを利用している。  

以下、[読み専用テキストウィジェット](#practicaluseTkwidgetscompendiumnormalrotext)を土台とした簡易版(スクロールバーメソッド)プログラム例）
```perl
use v5.24;
use Tk;
use Tk::ROText;
use Cwd;
use utf8;	←☆扱いが難しい。

sub widget() {
	my $currentDir = getcwd();
	my $mw = MainWindow->new();
	$mw->title("読み取り専用テキストウィジェットにスクロールバーメソッド追加(usePack)");

	# 以下、ウィジェット生成。
	my @files = glob "$currentDir/*md";
	my $scroll = $mw->Scrolled( 'ROText',	# スクロールバーに読み取り専用テキストウィジェットを採用。
						-scrollbars => 'e',	# 右辺に垂直方向のスクロールバーをつける。
					)->pack(
						-fill => 'both',	←☆(ROTextウィジェットを外側のウィンドウに対して)x,y方向に広げる。
						-expand => 1,	←☆(ROTextウィジェットを外側のウィンドウに対して)空き領域まで広げる。
					);
	$scroll->Subwidget('yscrollbar')->configure(	# 個別設定は、複合ウィジェットとして扱う。
					-jump => 1,	# スクロールバー移動後に描写する(正確には、マウスでスライダ移動後にマウスを離した直後に描写する)
								#	デフォルトは0で、移動中も常に描写する。
					-relief => 'groove',	# ウィジェットの枠変更。
					-troughcolor => 'green',	# トラフの色変更(片方だけの変更は無理なようだ)。
					#-command => [\&commandFunc, ],
					#失敗(エラー)-command => ['yview' => $commandFunc, ],	# スクロールバークリック時の動作設定。
					-command => [\&commandFunc, 'hoge',],
				);
	open my $filefh, '<:utf8', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	while( <$filefh> ) {
		chomp;
		$scroll->insert('end', $_ . "\n");	←☆読み取り専用テキストウィジェットに文字列を末尾から押し込む。
	}
	close $filefh;

	MainLoop;
}
&widget();

sub commandFunc() {
	# 関数内でスクロールさせる処理が必須になる(やり方が不明なため、スクロールと連動させることができない)。
	#say "arg：@_";	# arg：test scroll 1 pages	←☆wideキャラクタは、カレントディレクトリに日本語名をつけているのが原因だ。
	my ($onearg, $move, $tmp, ) = @_;
	say "rotext：$onearg";	# hoge
	say "textbox：$move";	# moveto
	say "tmp：$tmp";	# 0.355872	←☆移動量？移動地点？
}
```
スクロールバーメソッド利用は、簡単に実装できる(その分、複雑な挙動制御はできない)。  
※コールバックの使い方が分からない。  

以下、[読み専用テキストウィジェット](#practicaluseTkwidgetscompendiumnormalrotext)を土台とした複雑版(スクロールバーウィジェットの)プログラム例）
```perl
use v5.24;
use Tk;
use Tk::ROText;
use Cwd;
use utf8;	←☆扱いが難しい。

sub widget() {
	my $currentDir = getcwd();
	my $mw = MainWindow->new();
	$mw->title("読み取り専用テキストウィジェットにスクロールバーウィジェット追加(usePack)");

	# 以下、ウィジェット生成。
	my @files = glob "$currentDir/*md";
	my $yscrollbar = $mw->Scrollbar(	# 垂直スクロールバーウィジェットの生成(スクロールバーのメソッドとは違う)。
				)->pack(
					-side => 'right',	# 右側に配置。
					-fill => 'both',
				);
	my $readonlytext = $mw->ROText(
				-yscrollcommand => ['set' => $yscrollbar],	# スクロールバーとの連動用オプション。
			)->pack(
					-fill => 'both',	←☆(ROTextウィジェットを外側のウィンドウに対して)x,y方向に広げる。
					-expand => 1,	←☆(ROTextウィジェットを外側のウィンドウに対して)空き領域まで広げる。
				);
	$yscrollbar->configure(
					-activebackground => 'red',	# トラフ・矢印のマウスオーバ時に色変更。
					-activerelief => 'solid',	# マウスオーバ時にレリーフを変更。
					-borderwidth => 10,	# 辺の太さ変更。
					-command => ['yview' => $readonlytext],	# スクロールバークリック時の動作設定。
				);
	#$yscrollbar->pack(	←☆宣言時ではなく、後から設定することも可能(どちらも設定しない場合、有らぬところに作られる)。
	#				-side => 'right',
	#				-fill => 'both',
	#			);

	open my $filefh, '<:utf8', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	while( <$filefh> ) {
		chomp;
		$readonlytext->insert('end', $_ . "\n");	←☆読み取り専用テキストウィジェットに文字列を末尾から押し込む。
	}
	close $filefh;

	MainLoop;
}
&widget();
```
※コールバックの使い方が分からない。  

TODO: コールバックでのスクロールバー移動を調べる。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalscrolledoption"></a>
##### スクロールバーウィジェット-オプション
[Scrolled](https://metacpan.org/dist/Tk/view/pod/Scrolled.pod)メソッドは、[Scrollbar](https://metacpan.org/dist/Tk/view/pod/Scrollbar.pod)とオプションが異なるため、実装時には気をつけること。  
[うぶんちゅ](https://manpages.ubuntu.com/manpages/trusty/man3/Tk::Scrollbar.3pm.html)も記載内容は同じようだ。  

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font  
    * wraplength  
    * anchor  
    * justify  
    * padx  
    * pady  
    * text  
    * textvariable  
    * underline  
    * image  
    * bitmap  
    * relief  
      ウィジェット枠の種類設定。  
    * borderwidth  
      ウィジェット枠の太さ設定。  
    * highlightthickness  
      ウィジェット枠の強調表示用太さ設定。  
    * cursor  
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height  
    * width  
      文字列の場合は文字単位または画像の場合は画面上の距離単位での幅設定  
    * foreground  
    * background  
      ウィジェットの背景色設定。  
    * highlightcolor  
      強調表示枠のフォーカス用色設定(フォーカスを持たせる)。  
    * highlightbackground  
      強調表示枠の非フォーカス用色設定(フォーカスが無いとき)。  
    * activeforeground  
    * activebackground  
      マウスオーバー用背景色設定。  
    * disabledforeground  
    * state  
    * takefocus  
      フォーカス所持可否設定。  
  * activerelief  
  * command  
  * elementborderwidth  
  * jump  
  * orient  
  * repeatdelay  
  * repeatinterval  
  * troughcolor  


[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvas"></a>
#### キャンバスウィジェット
<https://metacpan.org/dist/Tk/view/pod/Canvas.pod>  
様式：
`$mainWindow->Canvas( オプションなど )->packなど;`  
`$mainWindow->Scrolled('Canvas', オプションなど )->packなど;`  

画家用に用意されたウィジェットのようだが、キャンバスの大きさは端末性能に依存する。  
(画家では対応できない大きさ・・・画家に限らないだろうけど)。  
そのため、理由がない場合は、[スクロールウィジェット](#practicaluseTkwidgetscompendiumnormalscrolled)からの生成をするのがいい。  
そして、その場合は、[バインディング](#practicaluseTkwidgetscompendiumnormalcanvasbind)方法に一手間かかる。  
他にもキャンバスの[拡大縮小](#practicaluseTkwidgetscompendiumnormalcanvasexpansionshrink)は気をつける必要がある。  

キャンバス内部に作成する部品類には、円弧・ビットマップ・イメージ・線・矩形・楕円・多角形・文字列があり、これらを[図形](#practicaluseTkwidgetscompendiumnormalcanvasfigurecontent)と称する。  
個々の図形のIDを用いて細かい指定をすることが可能になる(いわゆる、図形ID)。  
そのIDを個別に取得するには、
`my $id = $canvas->selectItem();`
を使う(フォーカスを当てている必要がある？)。  

<a name="practicaluseTkwidgetscompendiumnormalcanvasfigurecontent"></a>
* 図形一覧  
  キャンバスに、以下の図形を利用(生成)する(生成名は、**createXXX**となる)。  
  * [円弧(arc)](#practicaluseTkwidgetscompendiumnormalcanvasfigurearc)  
  * [ビットマップ(bitmap)](#practicaluseTkwidgetscompendiumnormalcanvasfigurebitmap)  
  * [イメージ(image)](#practicaluseTkwidgetscompendiumnormalcanvasfigureimage)  
  * [線(line)](#practicaluseTkwidgetscompendiumnormalcanvasfigureline)  
  * [矩形・長方形(rectangle)](#practicaluseTkwidgetscompendiumnormalcanvasfigurerectangle)  
  * [楕円(oval)](#practicaluseTkwidgetscompendiumnormalcanvasfigureoval)  
  * [多角形(polygon)](#practicaluseTkwidgetscompendiumnormalcanvasfigurepolygon)  
  * [文字列(text)](#practicaluseTkwidgetscompendiumnormalcanvasfiguretext)  
  * [ウィンドウ(window)](#practicaluseTkwidgetscompendiumnormalcanvasfigurewindow)  

* キャンバスへの造詣(ゾウケイ)を深める。  
  * [キャンバスへのウィジェット追加](#practicaluseTkwidgetscompendiumnormalcanvaswidgetinsert)  
  * [キャンバスウィジェット設定](#practicaluseTkwidgetscompendiumnormalcanvaswidgetoption)  
  * [キャンバスウィジェットの図形設定](#practicaluseTkwidgetscompendiumnormalcanvaswidgetitemoption)  
  * [タグ](#practicaluseTkwidgetscompendiumnormalcanvastag)  
  * [バウンディングボックスの座標取得](#practicaluseTkwidgetscompendiumnormalcanvasbboxget)  
  * [座標変換](#practicaluseTkwidgetscompendiumnormalcanvascoordinatetrans)  
  * [図形の型判定](#practicaluseTkwidgetscompendiumnormalcanvasitemtypejudgment)  
  * [図形移動](#practicaluseTkwidgetscompendiumnormalcanvasitemmove)  
  * [図形表示順序](#practicaluseTkwidgetscompendiumnormalcanvasitemorderdisplay)  
  * [図形削除](#practicaluseTkwidgetscompendiumnormalcanvasitemdel)  
  * [入力フォーカス設定](#practicaluseTkwidgetscompendiumnormalcanvasiteminputfocus)  
  * [キャンバスのポストスクリプト出力](#practicaluseTkwidgetscompendiumnormalcanvaspostscript)  
  * [キャンバスの拡大縮小](#practicaluseTkwidgetscompendiumnormalcanvasexpansionshrink)  
  * [走査](#practicaluseTkwidgetscompendiumnormalcanvasscanning)  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	$canvas->createLine(
			10, 20, 170, 190,
			-arrow => 'last',	# 終点に矢印を付ける(今回の描写では、左上から右下に向かっているように見える)。
		);
	MainLoop;
}
&widget();
```
※今回の例は線図形のみ。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvascoordinate"></a>
##### キャンバスウィジェット-座標
キャンバスの座標は、左上が(0, 0)の起点になる。  
x座標の場合は、右に大きくなる場合は正値を使い、左に大きくなる場合は負値を使う。  
y座標の場合は、下に移動することになるため、負値を使うことになる。  

また、座標の移動[単位](#practicaluseTksummarydenomination)を指定することもできる。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasscroll"></a>
##### キャンバスウィジェット-スクロール可能領域
スクロール可能領域とは、ユーザの可視化可能領域のこと・・・ってこと？  
設定をしない場合、キャンバス外にも移動が可能になる・・・ということ？  
キャンバスを無限の大きさで使えるほど移動できるというということであり、作成した図形などの場所を行方不明になるほどの移動も可能になると言うこと？  

見えていない場所に図形も作成できる。  
そして、その図形を見るために、スクロール可能領域を広げる必要があると・・・。  
その広げる方法は、bboxメソッドを使う。  
`$canvas->configure( -scrollregion => [ $canvas->bbox("all") ]);`  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasbind"></a>
##### キャンバスウィジェット-バインディング
通常のbindメソッドでは不具合が発生する可能性がある。  
そのため、**Tk::bind**を明示的に呼び出し、使う必要がある(古い呼び出し方法)。  
`$canvas->Tk::bind("<Button-1>", sub { print "bind\n"; });`  
また、Tk::bindの代わりに、**SUPER::bind**を使うこともできる。  
現在(Tk8.0)のバインディングでは、**canvasBind**を使う必要がある。  

そして、キャンバスウィジェットからではなく、スクロールウィジェットからキャンバスを生成した場合は、**Subwidget**メソッドをかます必要がある。  
```perl
$canvas = $mainWindow->Scrolled("Canvas");
$realCanvas = $canvas->Subwidget("canvas");
$realCanvas->canvasBind("<Button-1>", sub { print "bind\n"; });
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasoption"></a>
##### キャンバスウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
      項目なし。  
    * wraplength
      項目なし。  
    * anchor
      項目なし。  
    * justify
      項目なし。  
    * padx
      項目なし。  
    * pady
      項目なし。  
    * text
      項目なし。  
    * textvariable
      項目なし。  
    * underline
      項目なし。  
    * image
      項目なし。  
    * bitmap
      項目なし。  
    * relief
      ウィジェット枠の種類設定。  
      デフォルト値flat。  
    * borderwidth
      ウィジェット枠の太さ設定。  
    * cursor
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height
      キャンバスの高さ設定  
    * width
      キャンバスの幅設定  
    * foreground
      項目なし。  
    * background
      ウィジェットの背景色設定。  
    * highlightthickness
      ウィジェット枠の強調表示用太さ設定。  
      デフォルト値2。  
    * highlightcolor
      強調表示枠のフォーカス用色設定(フォーカス有)。  
    * highlightbackground
      強調表示枠の非フォーカス用色設定(フォーカス無)。  
    * activeforeground
      項目なし。  
    * activebackground
      項目なし。  
    * disabledforeground
      項目なし。  
    * state
      項目なし。  
    * takefocus
      フォーカス所持可否設定。  
      デフォルト値undef。  
  * closeenough  
    カーソルが図形内部への干渉判定に対する最大距離設定。  
  * confine  
    設定値が1の場合、キャンバスの表示可能領域は**-scrollregion**指定の領域に制限される。  
    デフォルト値1。  
  * insertbackground  
    文字列入力カーソルの背後領域の色設定。  
  * insertborderwidth  
    入力カーソル枠の太さ設定。  
  * insertontime  
    入力カーソル点滅時の点時間設定。  
  * insertofftime  
    入力カーソル点滅時の滅時間設定。  
  * insertwidth  
    入力カーソル幅の設定。  
  * scrollregion  
    ユーザによるスクロール可能領域設定。  
  * selectborderwidth  
    選択領域枠の太さ設定。  
  * selectforeground  
    選択文字列の色設定。  
  * selectbackground  
  * 選択文字列の背景色設定。  
  * xscrollcommand  
    水平方向へのスクロール時に呼ばれる関数ポインタ設定。  
  * xscrollincrement  
    水平方向の矢印クリック時のキャンバス移動距離設定。  
  * yscrollcommand  
    垂直方向へのスクロール時に呼ばれる関数ポインタ設定。  
  * yscrollincrement
    垂直方向の矢印クリック時のキャンバス移動距離設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigurearc"></a>
##### キャンバスウィジェット-図形-円弧
図形生成様式：
`$itemId = $canvas->createArc(x1, y1, x2, y2, オプション)`  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * extent  
    円弧の長さを角度で指定する。  
    デフォルト値90°。  
  * fill  
    指定色の塗りつぶし設定。  
    デフォルト値塗りつぶし色無し。  
  * outline  
    円弧の輪郭線色変更設定。  
    デフォルト値黒色。  
  * outlinestipple  
    輪郭線をビットマップにするための設定。  
    デフォルト値実線。  
  * start  
    開始点の指定設定。  
    デフォルト値3時の位置(0°)。  
  * stipple  
    指定ビットマップの塗りつぶし設定。  
    fillオプションの指定必須。  
  * style  
    円弧の描画方式設定。  
    デフォルト値pieslice。  
  * tags  
    タグ名の割り当て設定。  
  * width  
    輪郭線の太さ設定。  
    デフォルト値1。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigurebitmap"></a>
##### キャンバスウィジェット-図形-ビットマップ
図形生成様式：
`$itemId = $canvas->createBitmap( x, y, -bitmap => ビットマップ画像 ,オプション, );`  

ビットマップ表示用メソッド。  
**-bitmap**オプションは任意だが、付けない場合何も表示されないため、何のために生成したのか分からなくなるだろう。  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * anchor  
    辺の中心もしくは中央を指定xy座標に配置する。  
    デフォルト値center。  
  * bitmap  
    組み込みビットマップもしくは自前のビットマップを指定する。  
  * foreground  
    ピクセル値が1の場所で使用される前景色の設定。  
    デフォルト値黒色。  
  * background  
    ピクセル値が0の場所で使用される背景色の設定。  
    デフォルト値透明。  
  * tags  
    タグ名の割り当て設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigureimage"></a>
##### キャンバスウィジェット-図形-イメージ
図形生成様式：
`$itemId = $canvas->createImage(x, y, -image => イメージ画像, オプション, );`  

ビットマップと同じようにイメージ画像を利用することができる。  
**-image**オプションを付けない場合も何も表示されない挙動は同じ。  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * image  
    イメージ画像のリファレンスを指定する([共通オプション参照](#practicaluseTkwidgetscompendiumnormalbuttonoptionimage))。  
  * anchor  
    辺の中心もしくは中央を指定xy座標に配置する。  
    デフォルト値center。  
  * tags  
    タグ名の割り当て設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigureline"></a>
##### キャンバスウィジェット-図形-線
図形生成様式：
`$itemId = $canvas->createLine(x1, y1, x2, y2, オプション, );`  

1本の線ではなく、複数の線から成り立っているようだが、よく分からない。  
todo:
調べる。  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * arrow  
    線の片方もしくは両方を矢印にできる設定。  
    デフォルト値none。  
  * arrowshape  
    **arrow**オプションで表示する矢印の大きさ設定。  
  * capstyle  
    線の両端の姿変更設定。  
    デフォルト値butt。  
  * joinstyle  
    線分どうしの結合部分の形状設定。  
    デフォルト値miter。  
  * fill  
    色設定。  
    デフォルト値黒色。  
  * smooth  
    値が1の場合、ベジェスプラインを用いた指定線を曲線として描画する設定。  
    デフォルト値0。  
  * splinesteps  
    **smooth**オプション利用時の曲線をなめらかにする設定。  
  * stipple  
    線にビットマップを用いる設定(線が太いほど視認性は上がる)。  
  * width  
    線を太くする設定。  
    デフォルト値1ピクセル。  
  * tags  
    タグ名の割り当て設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigurerectangle"></a>
##### キャンバスウィジェット-図形-矩形(長方形)
図形生成様式：
`$itemId = $canvas->createRectangle(x1, y1, x2, y2, オプション, );`  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * fill  
    指定色の塗りつぶし設定。  
    デフォルト値塗りつぶし色無し。  
  * outline  
    円弧の輪郭線色変更設定。  
    デフォルト値黒色。  
  * stipple  
    線にビットマップを用いる設定(線が太いほど視認性は上がる)。  
  * width  
    線を太くする設定。  
    デフォルト値1ピクセル。  
  * tags  
    タグ名の割り当て設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigureoval"></a>
##### キャンバスウィジェット-図形-楕円
図形生成様式：
`$itemId = $canvas->createOval(x1, y1, x2, y2, オプション, );`  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * fill  
    指定色の塗りつぶし設定。  
    デフォルト値塗りつぶし色無し。  
  * outline  
    円弧の輪郭線色変更設定。  
    デフォルト値黒色。  
  * stipple  
    線にビットマップを用いる設定(線が太いほど視認性は上がる)。  
  * width  
    線を太くする設定。  
    デフォルト値1ピクセル。  
  * tags  
    タグ名の割り当て設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigurepolygon"></a>
##### キャンバスウィジェット-図形-多角形
図形生成様式：
`$itemId = $canvas->createPolygon(x1, y1, x2, y2, x3, y3, オプション, );`  

createLineと同じだが、最初と最後の点を結び、枠になっていることが必要条件になる。  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * fill  
    指定色の塗りつぶし設定。  
    デフォルト値黒色。  
  * outline  
    円弧の輪郭線色変更設定。  
    デフォルト値黒色。  
  * smooth  
    値が1の場合、ベジェスプラインを用いた指定線を曲線として描画する設定。  
    デフォルト値0。  
  * splinesteps  
    **smooth**オプション利用時の曲線をなめらかにする設定。  
  * stipple  
    線にビットマップを用いる設定(線が太いほど視認性は上がる)。  
  * width  
    線を太くする設定。  
    デフォルト値1ピクセル。  
  * tags  
    タグ名の割り当て設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfiguretext"></a>
##### キャンバスウィジェット-図形-文字列
図形生成様式：
`$itemId = $canvas->createText(x, y, -text => 文字列, オプション, );`  

文字列表示用のキャンバスメソッドになる。  
**-text**オプションは任意だが、付けなければ何も表示されないため、必須として付ける(使う)必要がある。  

* オプション一覧(省略可能)  
  ※以下、ハイフン記号省略。  
  * text  
    通常のテキスト表示設定。  
  * font  
    ウィジェットへの表示文字列フォント設定。  
  * fill  
    文字色設定。  
    デフォルト値黒色。  
  * anchor  
    辺の中心もしくは中央を指定xy座標に配置する。  
    デフォルト値center。  
  * justify
    段落書式属性設定。  
    デフォルト値left。  
  * width  
    個々の文字幅ではなく、1行に収める長さを設定する。  
    デフォルト値0ピクセル。  
  * stipple  
    文字の代わりにビットマップを用いる設定(文字が隠れるだろう)。  
  * tags  
    タグ名の割り当て設定。  

* 文字列の添え字  
  * n(任意の整数)  
  * insert  
  * sel.first  
  * sel.last  
  * end  
  * @x,y  

* 文字の削除  
  `$canvas->(tag/$itemId, 削除の開始位置, [削除の終了位置]);`  
  終了位置を省略した場合、開始位置の文字だけを削除する。  

* カーソル位置の設定。  
  `$canvas->icursor(tag/$itemId, 位置 );`  

* インデックス情報  
  `$canvas->index(tag/$itemId, 添え字 );`  

* 文字列の追加。  
  `$canvas->insert(tag/$itemId, 添え字, 文字列 );`  

* 文字列の選択。  
  * 選択開始。  
    `$canvas->selectFrom(tag/$itemId, 選択開始位置 );`  
  * 選択終了。  
    `$canvas->selectTo(tag/$itemId, 選択終了位置 );`  
  * 選択範囲変更。  
    `$canvas->selectAdjust(tag/$itemId, 添え字 );`  
  * 選択解除。  
    `$canvas->selectClear();`  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcanvasiteminputfocus"></a>
##### 入力フォーカス設定
基本的に、入力フォーカスを持つことのできる図形に限り有効に働く。  
そうでない場合、何も起こらない。  
様式：
`$canvas->focus( tag/$itemId );`  

[文字列](#practicaluseTkwidgetscompendiumnormalcanvasfiguretext)図形以外は役に立たないはず。  


<a name="practicaluseTkwidgetscompendiumnormalcanvasfigurewindow"></a>
##### キャンバスウィジェット-図形-ウィンドウ
`$canvas->createWindow(〜);`  

今回の説明は、[下記に譲る](#practicaluseTkwidgetscompendiumnormalcanvaswidgetinsert)。  


<a name="practicaluseTkwidgetscompendiumnormalcanvaswidgetinsert"></a>
##### キャンバスへのウィジェット追加
キャンバスに、任意のウィジェットを追加できる。  
そのためには、キャンバスにウィジェットを追加し、その追加結果を元にしてキャンバスに描く指示を出すことで、キャンバスへの描写が完成する。  

以下、実際の手順例）
```perl
$button = $canvas->Button(
			-text => "追加ボタン",
			--command => sub { $mw->destroy },
		-);	←☆ジオメトリマネージャへの追加はない。
$itemId = $canvas->createWindow( x, y, -window => $button, );	←☆x,y座標を指定する。
```

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * window  
    キャンバスへの配置に必要なオプションになるため、必須。  
  * anchor  
    辺の中心もしくは中央を指定xy座標に配置する。  
    デフォルト値center。  
  * height
    キャンバスの高さ設定  
  * width
    キャンバスの幅設定  
  * tags  
    タグ名の割り当て設定。  

上記の作成を1行にまとめることもできる。  
```perl
$canvas->createWindow(
			x,
			y,
			-window => $canvas->Button(
					-text=>'ボタン',
					-command=>sub{exit;}
				)
		);
```


<a name="practicaluseTkwidgetscompendiumnormalcanvaswidgetoption"></a>
##### キャンバスウィジェット設定
[ウィジェットの共通設定](#practicaluseTkwidgetscompendiumnormalcommonconfig)にて、説明済み。  
※実際は、説明していない(記述枠があるだけ)。  


<a name="practicaluseTkwidgetscompendiumnormalcanvaswidgetitemoption"></a>
##### キャンバスウィジェットの図形設定
`my $itemOption = $canvas->itemcget(tag/$itemId, 取得したいオプション名);`  
`$canvas->itemconfigure(tag/$itemId, 設定したいオプション名 => 設定値, );`  

※オプション名を間違えないこと。  

todo:
プログラム例が必要。  


<a name="practicaluseTkwidgetscompendiumnormalcanvastag"></a>
##### タグ
各図形アイテムにはタグを付けることができる。  
そして、キャンバス自体も例外なく付けることができる。  
なにより、キャンバスの場合は、特別に用意されたタグが存在する。  
タグを付けることにより、複数の図形を一斉に設定変更可能になる。  

* 特別なタグ名  
  * current  
    マウスオーバ時のもっとも上にある図形を指す。  
    そのため、マウスポインタがキャンバス内の図形にない場合、もしくはキャンバスウィジェットから外れている場合は、このタグは存在しない。  
  * all  
    キャンバス内の全ての図形を指す。  

* キャンバス用メソッド一覧。  
  * [addtag](#practicaluseTkwidgetscompendiumnormalcanvastagadd)  
    タグ追加。  
  * [bind](#practicaluseTkwidgetscompendiumnormalcanvastagbind)  
    タグを用いた各図形へのイベントシーケンスをバインドすることにより、コールバックを発生させる。  
    今回のバインドは通常利用時と同じものを指している。  
    本来のキャンバス用バインドは、[**canvasBind**](#practicaluseTkwidgetscompendiumnormalcanvasbind)を用いる。  
  * [dtag](#practicaluseTkwidgetscompendiumnormalcanvastagdel)  
    タグ削除。  
  * [find](#practicaluseTkwidgetscompendiumnormalcanvastagfind)  
    タグ検索。  
  * [gettags](#practicaluseTkwidgetscompendiumnormalcanvastaggettags)  
    特定図形のタグ取得。  


<a name="practicaluseTkwidgetscompendiumnormalcanvastagadd"></a>
###### タグの追加。
図形へのタグ追加方法は複数存在する。  

* addtagメソッドの引数。  
  基本様式：(追加用タグ名, タグ付与条件, オプションなど, );  
  * (追加用タグ名, 'all');  
    キャンバス内にある全ての図形を対象とした特別なタグを用いて、タグを付与する。  
    そして、このメソッド以降に追加される図形には、このタグは付かない(当たり前だが)。  
  * (追加用タグ名, 'above', tag/$itemId);  
    指定タグもしくは指定図形に新しいタグを付与する。  
    指定タグに複数の図形が含まれる場合は、最後に見つかった(表示リストの先頭)図形に今回のタグを付ける。  
    todo: よく分からないため、詳しく調べる必要がある(先頭？最後？)。  
  * (追加用タグ名, 'below', tag/$itemId);  
    指定タグもしくは指定図形に新しいタグを付与する。  
    指定タグに複数の図形が含まれる場合は、最初に見つかった(表示リストの後尾)図形に今回のタグを付ける。  
    todo: よく分からないため、詳しく調べる必要がある(最後？先頭？)。  
  * (追加用タグ名, 'closest', x, y);  
    指定座標に近い図形に新しいタグを付与する。  
    複数ある場合は、最後に見つかった図形に今回のタグを付ける。  
    todo: よく分からないため、詳しく調べる必要がある(最後？先頭？)。  
  * (追加用タグ名, 'closest', x, y, 領域展開);  
    上記の指定座標の範囲を広げる場合は、5番目の引数に半径(?)を指定する。  
  * (追加用タグ名, 'closest', x, y, 領域展開, tag/$itemId);  
    上記の指定座標の範囲を広げた状態及び図形指定には第6引数にタグか図形IDを指定する。  
  * (追加用タグ名, 'enclosed', x1, y1, x2, y2);  
    指定座標(x1<=x2 and y2<=y2)の範囲にきれいに収まっている図形に新しいタグを付与する(その範囲からはみ出していないこと)。  
  * (追加用タグ名, 'overlapping', x1, y1, x2, y2);  
    指定座標(x1<=x2 and y2<=y2)の範囲に掛かっている図形に新しいタグを付与する(その範囲に1ピクセルでも掛かっている図形が対象)。  
  * (追加用タグ名, 'withtag', tag/$itemId);  
    指定タグもしくは指定図形IDがある図形全てに新しいタグを付与する。  
    この第2引数がよく使われる？  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $itemtype = $canvas->type( 'tagLine' );
	say $itemtype;	# 空文字列(undef)	←☆タグが存在しないのが分かる。
	my $arc = $canvas->createLine(
			115, 125, 50, 30,
			-tag => 'tagLine',	# タグ付け。
		);
	my $itemtype = $canvas->type( 'tagLine' );
	say $itemtype;	# line	←☆タグ指定での型取得に成功した。
	MainLoop;
}
&widget();
```


<a name="practicaluseTkwidgetscompendiumnormalcanvastagbind"></a>
###### タグから図形へのバインド設定。
様式：
`$canvas->bind(tag/$itemId, シーケンス, コマンド);`  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $item = $canvas->createOval(	# 楕円
			150, 150, 230, 80,
			-tag => 'itemTag',	# このタグを今回使う。
			-outline => 'red',	# 線の色を赤にする。
			-width => 40,		# 線の太さを40ピクセルにする。
		);
	$canvas->bind(	←☆これ。
			'itemTag',	←☆タグ指定。
			'<Enter>',	# マウスオーバ時に動く。
			sub {
				$canvas->itemconfigure(
						'itemTag',	# このタグが付いている図形に対して変更する。
						#-width => 10,	# 線の太さを変更する。	←☆この設定を有効化した場合、XQuartzが固まる。
						-outline => 'black',
					),
			},
		);
	$canvas->bind(	←☆これ。
			'itemTag',	←☆タグ指定。
			'<Leave>',	# マウスオーバから外れたときに動く。
			sub {
				$canvas->itemconfigure(
						'itemTag',	# このタグが付いている図形に対して変更する。
						-width => 25,	# 線の太さを変更する。
						-outline => 'blue',
					),
			},
		);
	MainLoop;
}
&widget();
```
todo:
異常挙動を調べる。  


<a name="practicaluseTkwidgetscompendiumnormalcanvastagfind"></a>
###### タグの検索。
タグ追加した方法が複数あるように、検索方法も複数ある。  

* findメソッドの引数。  
  基本様式：(タグ検索条件, オプションなど, );  
  * ('all');  
    キャンバス内にある全ての図形を対象とした特別なタグを用いて、タグを検索する。  
  * ('above', tag/$itemId);  
    指定タグもしくは指定図形のタグを検索する。  
    指定タグに複数の図形が含まれる場合は、最後に見つかった(表示リストの先頭)図形のタグを検索する。  
    todo: よく分からないため、詳しく調べる必要がある(先頭？最後？)。  
  * ('below', tag/$itemId);  
    指定タグもしくは指定図形のタグを検索する。  
    指定タグに複数の図形が含まれる場合は、最初に見つかった(表示リストの後尾)図形のタグを検索する。  
    todo: よく分からないため、詳しく調べる必要がある(最後？先頭？)。  
  * ('closest', x, y);  
    指定座標に近い図形のタグを検索する。  
    複数ある場合は、最後に見つかった図形のタグを検索する。  
    todo: よく分からないため、詳しく調べる必要がある(最後？先頭？)。  
  * ('closest', x, y, 領域展開);  
    上記の指定座標の範囲を広げる場合は、5番目の引数に半径(?)を指定する。  
  * ('closest', x, y, 領域展開, tag/$itemId);  
    上記の指定座標の範囲を広げた状態及び図形指定には第6引数にタグか図形IDを指定する。  
  * ('enclosed', x1, y1, x2, y2);  
    指定座標(x1<=x2 and y2<=y2)の範囲にきれいに収まっている図形のタグを検索する(その範囲からはみ出していないこと)。  
  * ('overlapping', x1, y1, x2, y2);  
    指定座標(x1<=x2 and y2<=y2)の範囲に掛かっている図形のタグを検索する(その範囲に1ピクセルでも掛かっている図形が対象)。  
  * ('withtag', tag/$itemId);  
    指定タグもしくは指定図形IDがある図形全てに

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $item = $canvas->createPolygon(	# 多角形
			130, 210, 70, 160, 240, 90,
			-tag => 'itemTag',
		);
	my @tagfind = $canvas->find('all');
	say "@tagfind";	# 1	←☆タグの検索結果が1って何？
	MainLoop;
}
&widget();
```
todo:
何を検索しているのかよく分からないため、再調査が必要。  


<a name="practicaluseTkwidgetscompendiumnormalcanvastaggettags"></a>
###### タグの取得。
様式：
`my @tags = $canvas->gettags( tag/$itemId );`  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $item = $canvas->createRectangle(	# 矩形	←☆四角形のことだよね。
			80, 110, 200, 30,
			-tag => 'itemTag',
		);
	my @tags = $canvas->gettags($item);
	say "@tags";	# itemTag
	MainLoop;
}
&widget();
```
よくよく考えたらタグの名前を知ったところでどうしようもないよね。  
タグの名前を知ることができるのであれば、その図形を特定する方法を既に知っていると言うことに思うのだが？  


<a name="practicaluseTkwidgetscompendiumnormalcanvastagdel"></a>
##### タグ削除
タグの削除もしくは、一部のタグの削除を行う。  

様式：
`$canvas->dtag(タグ名);`  
`$canvas->dtag(tag/$itemId, 削除したいタグ名);`  
1つ目の削除方法は、タグそのものを削除する。  
2つ目の削除方法は、図形に付いているタグの中から指定したタグだけを削除する。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $item = $canvas->createRectangle(
			80, 110, 200, 30,
			-tag => 'itemTag',
		);
	my @tags = $canvas->gettags($item);
	say "@tags";	# itemTag	←☆これが消える。
	$canvas->dtag($tags[0]);	←☆タグ削除実施。
	my @tags = $canvas->gettags($item);
	say "@tags";	# 空文字列(undef)	←☆消えた。
	MainLoop;
}
&widget();
```


<a name="practicaluseTkwidgetscompendiumnormalcanvasbboxget"></a>
##### バウンディングボックスの座標取得
[スクロール領域](#practicaluseTkwidgetscompendiumnormalcanvasscroll)の時と同じ。  
今回は、引数にタグか図形IDを指定する(複数可)。  

様式：
`my ($x, $y, $width, $height) = $canvas->bbox( tag/$itemId );`  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $item = $canvas->createRectangle(
			80, 110, 200, 30,
			-tag => 'itemTag',	# このタグを今回使う。
		);
	my @tags = $canvas->gettags($item);
	say "@tags";	# itemTag
	my ($x, $y, $width, $height) = $canvas->bbox( $tags[0] );
	say "x=>$x, y=>$y, width=>$width, height=>$height";	# x=>79, y=>29, width=>201, height=>111	←☆設定値と違うが？
	MainLoop;
}
&widget();
```
todo:
取得内容を調べる。  


<a name="practicaluseTkwidgetscompendiumnormalcanvasitemtypejudgment"></a>
##### 図形の型判定
様式：
`my $itemType = $canvas->type( tag/$itemId );`  

型の判定には**type**メソッドを使う。  
複数の図形を含む場合は、最初の図形の型のみが取得できる。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $arc = $canvas->createArc(
			# 円弧
			30, 15, 130, 110,
		);
	my $itemtype = $canvas->type( $arc );	# 円弧の型取得により、円弧であることが分かる。
	say $itemtype;	# arc
	MainLoop;
}
&widget();
```
todo:
使い道を調べたい。  


<a name="practicaluseTkwidgetscompendiumnormalcanvascoordinatetrans"></a>
##### 座標変換
todo:
やり方を調べる。  
オプションの意味も調べる。  

`$x = $canvas->canvasx(座標x, オプション);`
`$y = $canvas->canvasy(座標y, オプション);`

ここで言う座標xyは、Ev('x')・Ev('y')らしい。  
そして、これらは、関数の引数に指定する必要があるため、サブ関数で今回のメソッドを利用する必要があるだろう・・・きっと。  


<a name="practicaluseTkwidgetscompendiumnormalcanvasitemmove"></a>
##### 図形移動
2種類の移動方法が存在する。  
それぞれにメソッドが用意されている。  

* 移動メソッド。  
  * move(tag/$itemId, 座標x, 座標y )  
    移動量を引数に指定する。  
    座標x：指定量分xに向かって移動する。  
    座標y：指定量分yに向かって移動する。  
  * coords(tag/$itemId, 座標x1, 座標y1, [座標x2, 座標y2, ・・・] )  
    移動先を引数に指定する(図形が複数の座標を持つ場合はそれに応じて引数が増えるようだ)。  
    座標x：指定先xに向かって移動する。  
    座標y：指定先yに向かって移動する。  
    ※図形そのものの形・大きさ・場所を変更する。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $item = $canvas->createRectangle(	# 四角形
			80, 110, 200, 30,
			-tag => 'itemTag',	# このタグを今回使う。
		);
	$canvas->bind(
			'itemTag',
			'<Enter>',	# マウスオーバ時に動く。
			sub {
				$canvas->move('itemTag', 3, 8);	# 現在地から右下方向に移動する。
			},
		);
	MainLoop;
}
&widget();
```


<a name="practicaluseTkwidgetscompendiumnormalcanvasitemdel"></a>
##### 図形削除
様式：
`$canvas->delete( tag/$itemId, ・・・, );`  

図形アイテムの削除には、**delete**メソッドを用いる。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバス(usePack)"));

	# 以下、ウィジェット生成。
	my $canvas = $mw->Canvas()->pack();
	my $line = $canvas->createLine(
			# 線
			10, 20, 170, 190,
			-arrow => 'last',
		);
	my $arc = $canvas->createArc(
			# 円弧
			30, 15, 130, 110,
		);
	$canvas->delete( $line );	# 線アイテムだけが消え、円弧アイテムは残った。
	MainLoop;
}
&widget();
```
また、ここの引数には、複数指定が可能になっているため、削除対象外の図形を指定しないように気をつける必要がある。  


<a name="practicaluseTkwidgetscompendiumnormalcanvasitemorderdisplay"></a>
##### 図形表示順序の変更
図形を追加するたびにリストに追加される。  
作成順に追加されるため、見た目の図形は、上に重ねていくように見える。  
その順序を変更するめそっどがある。  

様式：
`$canvas->raise( tag/$itemId, tag/$itemIdの直後に移動 );`
`$canvas->lower( tag/$itemId, tag/$itemIdの直前に移動 );`

検証方法を思いつかないため、作業後回し。  
それとは別に、今回のメソッドは、個別にキャンバス追加した図形のみであり、[スクロールバー](#practicaluseTkwidgetscompendiumnormalscrolled)ウィジェットから生成した場合は使えない。  
※**subwidget**からキャンバスへのリファレンス生成することにより、使えるようにはなる。  

todo:
色々検証する。  


<a name="practicaluseTkwidgetscompendiumnormalcanvaspostscript"></a>
##### キャンバスのポストスクリプト出力
キャンバスのコピーを作成するのに使用するメソッドだが、ファイルに出力させることもできる。  

様式：
`my $postscript = $canvas->postscript( 設定したいオプション名 => 設定値, );`  

ファイル出力する場合は、
`$canvas->postscript( -file => 'canvas.prn' );`
を行う。  

todo:
オプションなどを調べる。  


<a name="practicaluseTkwidgetscompendiumnormalcanvasexpansionshrink"></a>
##### キャンバスの拡大縮小
キャンバスそのものを小さくしたり、大きくしたりできる。  

様式：
`$canvas->scale( tag/$itemId, 原点x座標, 原点y座標, 拡大率x, 拡大率y );`

基本の原点xy座標は(0, 0)にしたままがいい。  
要は、
`$canvas->scale( tag/$itemId, 0, 0, 拡大率x, 拡大率y );`
として、拡大率xyを変更した方が良い。  

気をつけることは、キャンバスを小さくした状態を忘れ、図形を配置したとき、その図形が異様な大きさになっている可能性があること。  
そのため、図形を配置するときは、拡大率を考慮した状態で配置した方が良いだろう。  

todo:
参考プログラムを作成すること。  


<a name="practicaluseTkwidgetscompendiumnormalcanvasscanning"></a>
##### 走査
調べたが言葉の意味が分からない。  

todo:
実際にプログラムを作成して試した方が良いのだろう。  

* 走査用メソッド  
  * scanMark(x, y)  
  * scanDragto(x, y)  


<a name="practicaluseTkwidgetscompendiumnormallistbox"></a>
#### リストボックスウィジェット
<https://metacpan.org/dist/Tk/view/pod/Listbox.pod>  
様式：
`$mainWindow->Listbox( オプションなど )->packなど;`  

多数の品目や項目などを一覧化した目録(1行に1品目(項目)を列挙)のこと。  
1行もしくは複数を選択し、他の操作を行うことができる。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "リストボックス(usePack)"));
	my $textButton = decode('utf8', '抜き出し');
	my $output = '未選択';

	# 以下、ウィジェット生成。
		# リストボックス。
	my $listbox = $mw->Listbox(
				-height => 5,
				-width => 10,
				-background => 'white',
			)->pack();
	#
	# 表示する項目定義。
	my $strList = decode('utf8', '一覧化');
	my @itemsList = ("リスト1", "List2", $strList, decode('utf8', "りすと三"), );
	# リストボックスの項目を挿入。
	foreach my $item (@itemsList) {
		$listbox->insert('end', $item);
	}

	# ラベル(リストボックスへの入力文字列をボタン押下によりここに表示する)。
	$output = decode('utf8', $output);
	my $label = $mw->Label(
			-textvariable => \$output,
		)->pack();

	# 選択イベントのバインド（単一選択）
	my $fmt = decode('utf8', "選択項目: ");
	$listbox->bind('<<ListboxSelect>>', sub {
		# curselection()はインデックスの「リスト」として返る。
		my ($index) = $listbox->curselection;
		return unless defined $index;	# 未選択(解除)なら何もしない。
		my $text = $listbox->get($index);
		$output = $fmt . $text;	# 文字列追加。
	});

	MainLoop;
	say "終了。";
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormallistboxoption"></a>
##### リストボックスウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * activeStyle  
  * height  
  * listVariable  
  * selectMode  
  * state  
  * width  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltext"></a>
#### テキストウィジェット
<https://metacpan.org/dist/Tk/view/pod/Text.pod>  
様式：
`$mainWindow->Text( オプションなど )->packなど;`  
`my $text = $mainWindow->Scrolled('Text')->packなど;`  

見映えの種類には、[ファイルセレクトウィジェット](#practicaluseTkwidgetscompendiumnormalfileselect)がある。  
今回のウィジェットには、他のウィジェットを付けることもできる。  
要は、テキスト表示のためのウィジェットだけに収まらず、予想以上に幅広い用途への応用力を持っている。  
そして、[スクロールウィジェット](#practicaluseTkwidgetscompendiumnormalscrolled)との組み合わせにより、小さいウィンドウのまま大量の文字列を格納することができる(目的の場所に移動するにはスクロールが必要)。  
スクロールウィジェットから生成したテキストウィジェットへの文字列挿入は、`$text->insert('end', '文字列');`などになる(**end**部分は任意の場所にできる)。  

<a name="practicaluseTkwidgetscompendiumnormaltextsmallContents"></a>
* 小さい目次。  
  * [オプション](#practicaluseTkwidgetscompendiumnormaltextoption)  
  * [インデックス](#practicaluseTkwidgetscompendiumnormaltextindex)  
  * [テキストタグ](#practicaluseTkwidgetscompendiumnormaltexttag)  
  * [テキストへの挿入](#practicaluseTkwidgetscompendiumnormaltextinsert)  
  * [テキストからの削除](#practicaluseTkwidgetscompendiumnormaltextdelete)  
  * [テキストからの取り出し](#practicaluseTkwidgetscompendiumnormaltextget)  
  * [インデックス値の変換](#practicaluseTkwidgetscompendiumnormaltextindexconversion)  
  * [インデックス値の比較](#practicaluseTkwidgetscompendiumnormaltextindexcomparison)  
  * [インデックス値の比較](#practicaluseTkwidgetscompendiumnormaltextindexcomparison)  
  * [インデックス箇所の表示](#practicaluseTkwidgetscompendiumnormaltextindexexpression)  
  * [文字の大きさの取得](#practicaluseTkwidgetscompendiumnormaltextcharactersize)  
  * [行情報の取得](#practicaluseTkwidgetscompendiumnormaltextrowinformation)  
  * [テキストの検索](#practicaluseTkwidgetscompendiumnormaltextpatternsearch)  
  * [スクロール](#practicaluseTkwidgetscompendiumnormaltextscroll)  
  * [マーク](#practicaluseTkwidgetscompendiumnormaltextmarkseries)  
  * [ウィジェットの埋め込み](#practicaluseTkwidgetscompendiumnormaltextembedded)  
  * [内部デバッグフラグ](#practicaluseTkwidgetscompendiumnormaltextdebugflag)  

* オプション一覧  
  * 共通オプション一覧。  
    * [font](#practicaluseTkwidgetscompendiumnormalbuttonoptionfont)  
      テキストへのフォント設定(テキストタグを用いない場合に適用される)。  
    * wraplength
      1行分の表示可能最大文字数の設定。  
    * anchor
      文字列の表示位置の指定設定。  
    * justify
      段落書式属性設定。  
    * [padx](#practicaluseTkwidgetscompendiumnormalbuttonoptionpadx)  
      テキストとウィジェット枠の左右に余白を設ける設定。  
    * [pady](#practicaluseTkwidgetscompendiumnormalbuttonoptionpady)  
      テキストとウィジェット枠の上下に余白を設ける設定。  
    * text
      通常のテキスト表示設定。  
    * textvariable
      再描画用テキスト表示設定。  
    * underline
      ショートカットキー設定(キーボードからの入力でボタン押下が可能)。  
    * image
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
    * bitmap
      ビットマップ表示設定(文字列の代わりに画像を使う)。  
    * [relief](#practicaluseTkwidgetscompendiumnormalbuttonoptionrelief)  
      ウィジェット枠の種類設定。  
      デフォルト値sunken。  
    * [borderwidth](#practicaluseTkwidgetscompendiumnormalbuttonoptionborderwidth)  
      ウィジェット枠の太さ設定。  
    * [cursor](#practicaluseTkwidgetscompendiumnormalbuttonoptioncursor)  
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * [height](#practicaluseTkwidgetscompendiumnormalbuttonoptionheight)  
      ウィジェットの高さ設定。  
      デフォルト値24。  
    * [width](#practicaluseTkwidgetscompendiumnormalbuttonoptionwidth)  
      ウィジェットの幅設定(文字単位で決める)。  
      デフォルト値80。  
    * [foreground](#practicaluseTkwidgetscompendiumnormalbuttonoptionforeground)  
      表示テキストの色設定。  
    * [background](#practicaluseTkwidgetscompendiumnormalbuttonoptionbackground)  
      テキストの背景色設定。  
    * [highlightthickness](#practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightthickness)  
      ウィジェット枠の強調表示用太さ設定。  
      デフォルト値2。  
    * [highlightcolor](#practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightcolor)  
      強調表示枠のフォーカス用色設定(フォーカス有り)。  
    * [highlightbackground](#practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightbackground)  
      強調表示枠の非フォーカス用色設定(フォーカス無し)。  
    * activeforeground
      マウスオーバー用文字色設定。  
    * activebackground
      マウスオーバー用背景色設定。  
    * disabledforeground
      ウィジェット無効時の表示テキスト色設定。  
    * [state](#practicaluseTkwidgetscompendiumnormalbuttonoptionstate)  
      反応状態の設定(操作可能かどうかを決める。不可の場合insertメソッドも利用不可)。  
      デフォルト値normal。  
    * [takefocus](#practicaluseTkwidgetscompendiumnormalbuttonoptiontakefocus)  
      フォーカス所持可否設定。  
      デフォルト値undef。  
  * exportselection  
    選択文字列がウィンドウシステムのクリップボードに書き出す設定。  
    デフォルト値1。  
  * insertbackground  
    入力カーソルの色設定。  
  * insertborderwidth  
    入力カーソル枠の太さ設定。  
  * insertwidth  
    入力カーソル幅の設定。  
  * insertontime  
    入力カーソル点滅時の点時間設定。  
    デフォルト値600。  
  * insertofftime  
    入力カーソル点滅時の滅時間設定。  
    デフォルト値300。  
  * selectforeground  
    選択テキストの色設定。  
  * selectbackground  
    選択テキストの背景色設定。  
  * selectborderwidth  
    選択テキスト枠の太さ設定。  
  * setgrid  
    テキストウィジェットのグリッド機能設定。  
    デフォルト値0。  
  * spacing1  
    テキスト行の表示上の先頭行(折り返される前の部分)上部に追加する余白量設定。  
    デフォルト値0。  
    位置的に、spacing3と合わさった行間になる可能性が高く、その分、設定値より広がったように見えるだろう。  
  * spacing2  
    テキスト行の表示上の継続行(折り返された後の部分)上部に追加する余白量設定(行間)。  
    デフォルト値0。  
  * spacing3  
    テキスト行の表示上の最終行(改行コードで終わっている行)上部に追加する余白量設定。  
    デフォルト値0。  
    位置的に、spacing1と合わさった行間になる可能性が高く、その分、設定値より広がったように見えるだろう。  
  * tabs  
    タブ位置のリスト設定。  
    様式：`-tabs=>[2, "center"]`もしくは、`-tabs=>[qw(2, center)]`  
    ※意味は、2ピクセルごとにタブを設定する。  
    デフォルト値タブ位置は8文字だが、未定義とのこと・・・どういう意味？  
    `$text->configure(-tabs=>[undef]);`にて、デフォルト値に戻せる。  
  * wrap  
    行の自動折り返し設定。  
    デフォルト値char。  
  * xscrollcommand  
    水平方向(左右)のスクロール時に呼び出す関数ポインタ設定。  
  * yscrollcommand  
    垂直方向(上下)のスクロール時に呼び出す関数ポインタ設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltextoption"></a>
##### テキストウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextindex"></a>
##### テキストウィジェット-インデックス
基本インデックスを元に、何文字分の前後・単語の先頭などを[修飾子](#practicaluseTkwidgetscompendiumnormaltextindexqualifier)の指定により、細かい位置取りができる。  
基本インデックスとは、行数(**n**)と文字数(**m**)の2次元で指定する。  

<a name="practicaluseTkwidgetscompendiumnormaltextindexbaseindex"></a>
* 基本インデックス値。  
  * **n.m**
    n行目のm番目の位置を示す。  
    n：1始まり。  
    m：0始まり。  
  * **@x,y**
    テキストウィジェット内のxy座標で示す位置にある文字を指す。  
  * **end**
    テキストの一番後の行の次の行の先頭を示すようだ。  
  * **マーク名**
    マーク名の次の位置を指す。  
  * **タグ名.first**
    タグ名の最初の文字の位置を指す。  
  * **タグ名.last**
    タグ名の最後の文字の次の位置を指す。  
  * **$widget**
    テキストウィジェットに埋め込まれた$widgetの位置を指す。  
  * **$image**
    テキストウィジェットに埋め込まれた$imageの位置を指す。  

<a name="practicaluseTkwidgetscompendiumnormaltextindexqualifier"></a>
* 修飾子。  
  todo: 実際に触ってみなければ理解できない。  
  * **+|-**(オプション)
    基本インデックスから行や文字の加減ができる。  
  * linestart
    当行の先頭文字を指し示す。  
    例）`$text->insert('end linestart, 文字列);`
    最終行の先頭に文字列を挿入する。  
    例）`$text->insert('insert linestart, 文字列);`
    先頭行の直前に文字列を挿入する。  
  * lineend
    当行の最後の文字を指す(通常は改行文字)。  
    文字数が分からないときに便利に使える。  
  * wordstart
    基本インデックスが指す文字を含んでいる単語の先頭文字を指す。  
  * wordend
    基本インデックスが指す文字を含んでいる単語直後の文字を指す。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltexttag"></a>
##### テキストウィジェット-テキストタグ
タグの使い方は複数ある。  

* タグ使用の用途
  * テキストの特定部分に対して整形のための情報を与える。  
  * ウィジェットのテキストに対してバインディングを与える。  
  * テキストの選択部分を管理する。  

その中でも**sel**と言う特別なタグが有り、これはユーザがテキスト部分を選択したときに、その部分に**sel**タグが付く。  

* タグとともに使われるオプション一覧  
  * ウィジェットへのテキスト表示設定。  
    * [font](#practicaluseTkwidgetscompendiumnormalbuttonoptionfont)  
      テキストフォント設定。  
    * [justify](#practicaluseTkwidgetscompendiumnormalbuttonoptionjustify)  
      テキスト位置設定。  
      デフォルト値left。  
    * [underline](#practicaluseTkwidgetscompendiumnormalbuttonoptionunderline)  
      テキストを下線にする設定。  
  * ウィジェットの色設定。  
    * [foreground](#practicaluseTkwidgetscompendiumnormalbuttonoptionforeground)  
      テキストの色設定。  
    * [background](#practicaluseTkwidgetscompendiumnormalbuttonoptionbackground)  
      テキストの背景色設定。  
  * ウィジェットの見映え設定。  
    * [relief](#practicaluseTkwidgetscompendiumnormalbuttonoptionrelief)  
      ウィジェット枠の種類設定。  
      デフォルト値flat。  
    * [borderwidth](#practicaluseTkwidgetscompendiumnormalbuttonoptionborderwidth)  
      テキスト枠の太さ設定。  
      todo: 要検証(既存のとは違うだろう)。  
  * 専用オプション？  
    * fgstipple  
      テキストのパターン設定。  
      todo: 要調査。  
    * bgstipple  
      テキストの背景パターン設定(影など設定可能)。  
      todo: 要調査。  
    * lmargin1  
      先頭段落行のウィンドウ左端からのインデント量の設定。  
    * lmargin2  
      2段落目以降のウィンドウ左端からのインデント量の設定(折り返し字下げのこと)。  
    * rmargin  
      テキストとウィジェット右端との間の余白量を設定。  
    * wrap  
      テキストの折り返し設定。  
      デフォルト値char。  
    * offset  
      テキスト描画時のベースラインからの上下方向のオフセット設定。  
    * overstrike  
      値が真の場合に、テキストに横線が表示される(打ち消し線のこと？)。  
      デフォルト値0。  
    * spacing1  
      テキスト行の表示上の先頭行(折り返される前の部分)上部に追加する余白量設定。  
      デフォルト値0。  
    * spacing2  
      テキスト行の表示上の継続行(折り返された後の部分)上部に追加する余白量設定(行間)。  
      デフォルト値0。  
    * spacing3  
      テキスト行の表示上の最終行(改行コードで終わっている行)上部に追加する余白量設定。  
      デフォルト値0。  
    * tabs  
      タブ位置のリスト設定。  
      ※同ウィジェット内で既出。  

* メソッド一覧。  
  * tagAdd  
    テキストの選択用？  
  * tagConfigure  
    タグの生成。  
  * tagCget  
    特定オプション値の取得。  
  * tagBind  
    タグと組み合わせたバインディング用。  
  * tagDelete  
    タグ削除(紐付いた設定も全て消える)。  
  * tagRemove  
    特定のテキストからタグを外す(タグは消えない)。  
  * tagRaise  
    タグの優先度がもっとも高く扱われる。  
  * tagLower  
    タグの優先度がもっとも低く扱われる。  
  * tagNames  
    タグ名の取得。  
  * tagRanges  
    タグの適用箇所の特定。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextinsert"></a>
##### テキストウィジェット-テキストへの挿入
様式：
`$text->insert(挿入場所, 挿入文字列, オプション, );`  

* オプション一覧。  
  * テキストに付加するタグ名。  
  * もしくは、タグ名リスト。  
  * など。  

第2引数以降幾つでも追加可能だが、文字列とオプションを使う場合は常に対になっている必要がある。  

存在しないタグを付けた場合、意味の無いことにはなるが、それでもタグ自体は付与されている。  
有効にする場合は、tagConfigureで定義すること。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextdelete"></a>
##### テキストウィジェット-テキストからの削除
様式：
`$text->delete( 削除開始場所, [削除終了場所], );`  

削除場所の指定には、[インデックス](#practicaluseTkwidgetscompendiumnormaltextindex)を使う。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextget"></a>
##### テキストウィジェット-テキストからの取り出し
様式：
`$string = $text->get( 取り出し開始位置, [取り出し終了位置], );`  

※取り出し開始位置は、取り出し終了位置より小さい値を指定する必要がある。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextindexconversion"></a>
##### テキストウィジェット-インデックス値の変換
様式：
`$newvalue = $text->index( インデックス );`  
戻り値：n行目のm番目の位置を戻す(n.m)。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextindexcomparison"></a>
##### テキストウィジェット-インデックス値の比較
様式：
`$text->compare( インデックス1, 演算子, インデックス2 );`  

|演算子|意味|
|------|----|
|**<**|
|**<=**|
|**==**|
|**>=**|
|**!=**|

条件が成立する場合は1を返す。  
条件不成立の場合は0を返す。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextindexexpression"></a>
##### テキストウィジェット-インデックス箇所の表示
様式：
`$text->see( インデックス );`  

インデックスを含むテキスト部分をテキストウィジェットに表示させることができる。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextcharactersize"></a>
##### テキストウィジェット-文字の大きさの取得
様式：
`my ( $x, $y, $w, $h ) = $text->bbox( インデックス );`  

インデックスの位置にある文字を囲むボックス(バウンディングボックス)を表す4つの要素からなるリストを取得する。  
**$x**・**$y**は、左上隅のx座標とy座標であり、**$w**・**$h**はボックスの幅と高さである。  
また、バウンディングボックスは、表示されている文字のみを表すため、戻り(リスト)値もそれが反映された値になっている。  
一部が隠れている部分も取得する場合は、[lineinfo](#practicaluseTkwidgetscompendiumnormaltextrowinformation)を使うこと。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextrowinformation"></a>
##### テキストウィジェット-行情報の取得
様式：
`my ( $x, $y, $w, $h, $base) = $text->lineinfo( インデックス );`  

行の領域を取得する。  

* 取得内容は5種類。  
  * 左上隅のx座標  
  * 左上隅のy座標  
  * 領域の幅  
  * 領域の高さ  
  * 行のベースラインの位置(y座標`$y`からの距離)  

[bbox](#practicaluseTkwidgetscompendiumnormaltextcharactersize)と異なり、一部が隠れている文字も隠れていないことを前提で取得する。  
しかし、全て隠れている場合は、空のリストが取得される。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextpatternsearch"></a>
##### テキストウィジェット-テキストの検索
様式：
`my $index = $text->search( [強制パターン], パターン, インデックス, [ストップインデックス] );`  

* 引数  
  * 強制パターン  
    `--`を指定することで、これ以降をパターンとし認識する。  
    ※通常は、**-** で始まる場合、スイッチ扱いになる。  
  * -forwards  
    指定インデックスから順方向に検索する。  
    デフォルトの挙動。  
  * -backwards  
    指定インデックスから逆順方向に検索する。  
  * -exact  
    テキストとパターンが完全一致する。  
    デフォルトの挙動。  
  * -regexp  
    パターンを正規表現とする。  
  * -nocase  
    パターンとテキストを大小文字区別せずに検索する。  
  * -count => リファレンス変数  
    マッチした文字数がこの変数に代入される。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextscroll"></a>
##### テキストウィジェット-スクロール
[スクロールバー](#practicaluseTkwidgetscompendiumnormalscrolled)を付けることができる。  

* スクロールバー  
  * xview  
    水平方向  
  * yview  
    垂直方向  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextmarkseries"></a>
##### テキストウィジェット-マーク
テキストウィジェットの場所を参照する方法のひとつ。  

* テキストの参照方法。  
  * [インデックス](#practicaluseTkwidgetscompendiumnormaltextindex)※既出。  
    文字を指す。  
  * [テキストタグ](#practicaluseTkwidgetscompendiumnormaltexttag)※既出。  
    特定の文字や文字列を指す。  
    注：文字を削除した場合、それに紐付いたタグも消える。  
  * マーク(今回の解説対象)。  

マークを付けた後は、インデックスとして利用できる。  
そして、文字の削除にかかわらず、場所に付けるのがマークになるため、そこに残る。  
また、文字の左右のどちらを指し示すのかはグラビティによって決まる。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextmarkgravity"></a>
###### マーク-グラビティの設定と取得
設定する場合は、左右のどちらかを指定する。  

様式：
`$text->markGravity( マーク名, 左右 );`  

取得する場合は、左右の指定をしない。  

* 左右名  
  * 左  
    left  
  * 右  
    right  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextmarknames"></a>
###### マーク-マーク名の取得
マーク一覧の取得には、**markNames**メソッドを使う。  

様式：
`my @names = $text->markNames();`  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextmarkset"></a>
###### マーク-生成
マークの生成として、インデックスに紐付けるには、**markSet**メソッドを使う。  

様式：
`$text->markSet( マーク名, インデックス );`  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextmarkunset"></a>
###### マーク-削除
マークを削除し、インデックスとの紐付けも外すには、**markUnset**メソッドを使う。  

様式：
`$text->markUnset( マーク名, [マーク名, マーク名, ・・・, ] );`  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextembedded"></a>
##### テキストウィジェット-ウィジェットの埋め込み
宣言様式：
`$widget = $text->Widget();`  
利用様式(ウィジェットの中にウィジェットを作る)：
`$text->windowCreate( インデックス, -window => $widget, オプション );`  

windowCreateメソッドで埋め込んだウィジェット型の確認様式：
`@types = $text->windowNames();`  

windowCreateメソッドで埋め込んだウィジェットの設定値取得様式：
`$value = $text->windowCget( インデックス, オプション );`  
※当たり前だが、インデックスを知っておく必要がある。  

windowCreateメソッドで埋め込んだウィジェットの設定値変更様式：
`$text->windowConfigure( インデックス, オプション => 値, ・・・, );`  
※オプションは、以下に限定されている(ウィジェットを直接変更する場合は`$widget->configure()`)。  

* オプション一覧。  
  ※先頭のハイフン記号省略。  
  * align => 場所  
    * 場所  
      * baseline  
      * bottom  
      * center  
      * top  
  * padx => 方向  
    x方向に対してウィジェットの周囲に余白を追加する。  
  * pady => 方向  
    y方向に対してウィジェットの周囲に余白を追加する。  
  * stretch => 0 | 1  
    真の場合：ウィジェットは行の高さを一致するように上下方向に伸ばされる。  
  * window => $widget  
    ウィジェットのリファレンスを指定する。  

todo:
見やすくしたい。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormaltextdebugflag"></a>
##### テキストウィジェット-内部デバッグフラグ
様式：
`$text->debug( フラグ );`  

* フラグ  
  * 真の場合  
    テキストウィジェットのB-treeコードに対して内部的な一貫性検査が行われる。  
  * 偽の場合  
    検査は実行されない。  
  * フラグ無し。  
    検査する場合の戻り値：**on**  
    検査しない場合の戻り値：**off**  

scanDragtoメソッドで利用するためのx座標とy座標の開始位置設定様式：
`$text->scanMark( x, y );`  

scanMarkメソッドでx座標とy座標の開始位置が設定されてからの終了位置取得様式：
`$text->scanDragto( x, y );`  

scanMarkメソッドからscanDragtoメソッドまでの座標間距離が10倍されてスクロールされる。  

todo:
全体的に意味が分からない。  
調べ直すこと。  

[小目次に戻る](#practicaluseTkwidgetscompendiumnormaltextsmallContents)。  


<a name="practicaluseTkwidgetscompendiumnormalscale"></a>
#### スケールウィジェット
<https://metacpan.org/dist/Tk/view/pod/Scale.pod>  
様式：
`$mainWindow->Scale( オプションなど )->packなど;`  

ユーザによるスライダ移動を行うことで任意の数字を設定することができる。  
そして、この数字を元にウィジェットなどに反映する。  

以下プログラム例）
```perl
use v5.24;
use Tk;

sub widget() {
	my $mw = MainWindow->new();
	$mw->title("スケール(usePack)");

	# 以下、ウィジェット生成。
	my $scale = 'スケール';
	my $label = $mw->Label(	←☆スケールを動かすたびにここに値が表示される。
			-textvariable => \$scale,
		)->pack();
	my $scale = $mw->Scale(
			-variable => \$scale,
		)->pack();

	MainLoop;
}
&widget();
```
変更途中にも関係なく、値を取得する挙動になるため、扱いには気をつけること。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalscaleoption"></a>
##### スケールウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
    * textvariable
    * underline
    * image
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width  
      スライダ幅をスクリーンのピクセル数で指定する。  
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state  
      反応設定。  
      **'normal'**・**'active'**・**'disable'**のいずれかの状態に設定する。  
    * takefocus
  * label  
    スケールラベルの文字列を指定する。  
  * orient  
    スケールの向きを指定する。  
    **'horizontal'**(水平)・**'vertical'**(垂直)。  
  * digits  
    目盛りに表示される数字の有効桁数を指定する。  
  * from  
    スケールの始点を実数で指定する。  
  * to  
    スケールの終点を実数で指定する。  
  * sliderlenght  
    スライダの長さをスクリーンのピクセル数で指定する。  
  * bigincrement  
    大きくずらすときのズレ量をスケールの目盛り単位で指定する。  
  * length  
    スケールの長さをスクリーンのピクセル数で指定する。  
  * resolution  
    スケールをスライドするときのズレ精度を実数で指定する。  
  * showvalue  
    スケールの値を表示するか指定する。  
  * tickinterval  
    スケールの目盛り間隔を実数で指定する。  
  * variable  
    スケールの値を格納する変数を設定する。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalframe"></a>
#### フレームウィジェット
<https://metacpan.org/dist/Tk/view/pod/Frame.pod>  
様式：
`$mainWindow->Frame( オプションなど )->packなど;`  

ウィジェットの説明。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalframeoption"></a>
##### フレームウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmessage"></a>
#### メッセージウィジェット
<https://metacpan.org/dist/Tk/view/pod/Message.pod>  
[様式](https://metacpan.org/dist/Tk/view/pod/Message.pod)：
`$mainWindow->Message( オプションなど )->packなど;`  

[ラベル](#practicaluseTkwidgetscompendiumnormallabel)は、1行表示に特化したウィジェットだった。  
複数行に渡る場合を想定した作りになっていないため、改行には **\n** 記号を用いる必要があった。  

今回のウィジェットでは、通常の文章をそのままウィジェットに表示させることができる。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "メッセージ(usePack)"));

	# 以下、ウィジェット生成。
	my $message = $mw->Message(
			-text => decode('utf8', 'テストメッセージ。'),
		)->pack();
	MainLoop;
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmessageoption"></a>
##### メッセージウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
    * wraplength
    * anchor
    * justify
      段落書式属性設定。  
    * padx
    * pady
    * text
      必須？  
    * textvariable
    * underline
    * image
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width
      文字単位での幅設定  
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state
    * takefocus
  * aspect  
    文字列表示の高さに対する幅の比率を100倍した正整数で指定する。  


[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmessagebox"></a>
#### メッセージボックスウィジェット
<https://metacpan.org/dist/Tk/view/pod/messageBox.pod>  
様式：
`$mainWindow->messageBox( オプションなど )->packなど;`  

[メッセージ](#practicaluseTkwidgetscompendiumnormalmessage)ウィジェットとは全く別ものと思えるほど価値観の異なったウィジェットになっている。  
今回のは、複数のボタンからユーザに選ばせる、もしくは注意喚起に近しい促しのために用いる。  
そのため、機能はだいぶ制限されており、ボタンに表示する文字列も選択肢が限られている。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new();
	$mw->title(decode('utf8', "メッセージボックス(usePack)"));

	# 以下、ウィジェット生成。
	my $text = decode('utf8', '終了');
	my $button = $mw->Button(
			-textvariable => \$text,
			-command => sub {
				my $box = $mw->messageBox(
						-title => decode('utf8', '選択'),	# ダイアログのタイトル。
						-type => 'OkCancel',	# 2種類のボタン(Ok・Cancel)。
						-message => decode('utf8', 'ボタン押下でウィンドウ終了。'),
						-icon => 'hourglass',
						-default => 'cancel',	# 標準選択(先頭小文字で反応した)。
					);
				if('Ok' eq $box){
					say "$box：終了";
					exit;	# ウィンドウ終了。
				} elsif( 'Cancel' eq $box ) {
					say "$box：終わり";
					$mw->destroy;	# ウィンドウ終了。
				} else{	# その他のボタン押下。
					say $box;
				}
			},
		)->pack();
	MainLoop;
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalmessageboxoption"></a>
##### メッセージボックスウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    現時点では、使えないと思われるオプションも含んでいる。  
    * font
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
    * textvariable
    * underline
    * image
    * bitmap
      オプション名が変わり、**icon**になる(変更理由は、組み込みのみに限定されているため)。  
    * relief
    * borderwidth
    * cursor
    * height
    * width
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state
    * takefocus
  * title  
    ダイアログのウィンドウタイトル設定。  
  * type  
    表示可能ボタンへの文字列指定設定。  
  * message  
    ダイアログのメッセージ部分のテキスト表示設定。  
  * icon  
    Tkへの[**組み込み**ビットマップ](#practicaluseTkwidgetscompendiumnormalbuttonoptionbitmap)表示設定。  
  * default  
    標準でフォーカスするボタンの設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaldialog"></a>
#### ダイアログウィジェット
<https://metacpan.org/dist/Tk/view/pod/Dialog.pod>  
様式：
`$mainWindow->Dialog( オプションなど );`  

メッセージボックスウィジェットに類似している。  
そして、違いは、今回ボタンに表示する文字列やビットマップを任意に設定できるところ(今回、その例はない)。  

ボタンへの表示文字列は無名配列を使う。  
例）
`-buttons => ['許諾', '拒絶', ],`  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::Dialog;	←☆今回これを呼び出す必要があるのは、なぜ？
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new();
	$mw->title(decode('utf8', "ダイアログ(usePack)"));

	# 以下、ウィジェット生成。
	my $text = decode('utf8', '終了');
	my $button = $mw->Button(
			-textvariable => \$text,
			-command => sub {
				my $ret = $mw->Dialog(	←☆ダイアログウィジェット。
						-title => decode('utf8', '選択'),	# ダイアログのタイトル。
						-text => decode('utf8', 'どれを選ぶ？'),	# ダイアログのメッセージ部分。
						-buttons => [qw(Y N M O end)],	# ボタン(今回5個分)
					);
				$ret = $ret->Show;
				if('Y' eq $ret){	# Yボタン押下の処理。
					say "$ret：終了";
					exit;
				} elsif( 'end' eq $ret ) {	# endボタン押下の処理。
					say "$ret：終わり";
					$mw->destroy;
				} else{	# その他のボタン押下。
					say $ret;
				}
			},
		)->pack();
	MainLoop;
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaldialogoption"></a>
##### ダイアログウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
      ダイアログのメッセージ部分のテキスト表示設定。  
    * textvariable
    * underline
    * image
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state
    * takefocus
  * title  
    ダイアログのウィンドウタイトル設定。  
  * buttons  
    ボタンに表示する文字列設定(無名配列リファレンスを用いること)。  
  * default\_button  
    標準でフォーカスするボタンの設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaldialogbox"></a>
#### ダイアログボックス
<https://metacpan.org/dist/Tk/view/pod/DialogBox.pod>  
様式：
`my $box = $mainWindow->DialogBox( ダイアログボックスのオプション );`  
`my $widget = $box->add(ウィジェット, 第1引数に指定したウィジェットのオプション );`  
`$box->Show();`  

[ダイアログ](#practicaluseTkwidgetscompendiumnormaldialog)の上位版が今回のウィジェットになる。  
今回のは、ダイアログウィジェットに比べ、メッセージ部分に任意のウィジェットを追加できるため、応用範囲が広く、複雑なことをしたいときに使うウィジェットになるだろう。  
他にも[メッセージ](#practicaluseTkwidgetscompendiumnormalmessage)・[メッセージボックス](#practicaluseTkwidgetscompendiumnormalmessagebox)に比べても自由度が高い。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::Dialog;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new();
	$mw->title(decode('utf8', "ダイアログボックス(usePack)"));

	# 以下、ウィジェット生成。
	my $text = decode('utf8', '終了');
	my $button = $mw->Button(
			-textvariable => \$text,
			-command => sub {
				my $box = $mw->DialogBox(
						-title => decode('utf8', '選択'),	# ダイアログのタイトル。
						-buttons => [qw(Y N M O end)],	# ボタン(今回5個分)
						-default_button => 'O',	# デフォルトボタンの設定。
					);
				my $addbox = $box->add('Label',	←☆ここでウィジェット追加することにより、拡張性の高さを証明できる結果を出せる。
						-text => decode('utf8', 'ダイアログボックスウィジェットにラベルを付けて、そこに表示している。'),
						-foreground => 'blue',
					)->pack();
				my $ret = $box->Show;	←☆これがなければ、ダイアログボックスウィジェットを表示させることが出来ない。
				if('Y' eq $ret){	# Yボタン押下の処理。
					say "$ret：終了";
					exit;	# ウィンドウ終了。
				} elsif( 'end' eq $ret ) {	# endボタン押下の処理。
					say "$ret：終わり";
					$mw->destroy;	# ウィンドウ終了。
				} else{	# その他のボタン押下。
					say $ret;
				}
			},
		)->pack();
	MainLoop;
}
&widget();
```
ダイアログウィジェットとほぼ変わらない。  
しかし、メッセージ部分がないため、今のままでは何もメッセージを出さずにボタンだけがある状態で、使い物にならない(ダイアログウィジェットより劣る)。  

* メソッド  
  * add  
    ダイアログボックスに付与するウィジェットを第1引数に指定し、第2引数以降にそのウィジェットのオプションを付ける。  
  * Show  
    ダイアログボックスウィジェットを表示する(戻り値として選択したボタンの文字列が返る)。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaldialogboxoption"></a>
##### ダイアログボックス-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
      項目なし。  
    * textvariable
    * underline
    * image
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state
    * takefocus
  * title  
    ダイアログのウィンドウタイトル設定。  
  * buttons  
    ボタンに表示する文字列設定(無名配列リファレンスを用いること)。  
  * default\_button  
    標準でフォーカスするボタンの設定。  
  * cancel\_button  
  * focus  
  * showcommand  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaladjuster"></a>
#### アジャスタウィジェット
<https://metacpan.org/dist/Tk/view/pod/Adjuster.pod>  
前提：`use Tk::Adjuster;`  
様式：
`my $adjuster = $mainWindow->Adjuster( オプションなど );`  
`$adjuster->packAfter(ウィジェット, オプションなど );`  
※packジオメトリマネージャは使わず、**packAfter**を使う(Grid・Placeの場合はどうなるのだろう)。  

packされたウィジェットの大きさをユーザが任意に変更可能にするためのウィジェットになる。  

プログラム例を提示できない。  
予想に反した挙動をしてしまう。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaladjusteroption"></a>
##### アジャスタウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
    * textvariable
    * underline
    * image
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state
    * takefocus

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalballoon"></a>
#### バルーンウィジェット
<https://metacpan.org/dist/Tk/view/pod/Balloon.pod>  
様式：
`$balloon = $mainWindow->Balloon( オプションなど );`  
`$balloon->attach(ウィジェット, オプションなど );`  
`$balloon->detach( ウィジェット );`  

ウィジェットにマウスオーバした場合、文字列をポップアップさせるウィジェットになる。  
また、ポップアップさせる先をラベルなどに変更も可能。  
もしくは、今回のウィジェットを使わず、**$mainWindow**の**overrideredirect**と**after**メソッドの応用でも代用できる(そこまでする必要があるとは思えないが)。  


以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::Balloon;	←☆ダイアログウィジェット同様に、今回のウィジェットでも個別呼び出しが必要。
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ダイアログ(usePack)"));

	# 以下、ウィジェット生成。
	my $text = decode('utf8', '終了');
	my $button = $mw->Button(
			-textvariable => \$text,
			-command => sub {
					$mw->destroy;
				},
		)->pack();
	my $balloon = $mw->Balloon();	←☆バルーン生成。
	$balloon->attach( $button,	←☆終了ボタンに紐付けている。
					-balloonmsg => decode('utf8', 'バルーン'),
				);
	MainLoop;
}
&widget();
```

* メソッド一覧。  
  * attach  
    バルーンウィジェットを利用するウィジェット指定。  
    以下、オプション一覧。  
    * statusmsg  
      メッセージ表示文字列設定。  
    * balloonmsg  
      バルーン表示文字列設定。  
    * msg  
      メッセージ及びバルーンへの共通文字列設定。  
  * detach  
    バルーンウィジェットの適用解除。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalballoonoption"></a>
##### バルーンウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
    * textvariable
    * underline
    * image
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state
    * takefocus
  * initwait  
    ポップアップ表示までの待機時間設定。  
    デフォルト値350ミリ秒(1ミリ秒==1秒の1000分の1(0.001秒))。  
  * state  
    バルーンの表示方法設定。  
    デフォルト値both。  
  * statusbar  
    メッセージの表示先ウィジェット設定。  
  * balloonposition  
    バルーンの表示位置設定。  
    デフォルト値widget。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbrowseentry"></a>
#### ブラウズエントリウィジェット
<https://metacpan.org/dist/Tk/view/pod/BrowseEntry.pod>  
様式：
`$mainWindow->BrowseEntry(-label => ラベル内容, -variable => 変数ポインタ, オプションなど )->packなど;`  

[エントリ](#practicaluseTkwidgetscompendiumnormalentry)ウィジェットの読み取り専用テキストボックス機能のように1行表示だが、矢印ボタンから一覧表示から選択できる。  
※もしかしたらエントリウィジェットのように入力可能にできるのかもしれない。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::BrowseEntry;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ブラウズエントリウィジェット(usePack)"));
	my $textButton = decode('utf8', '抜き出し');
	my $output = '未選択';

	# 端末利用可能なフォント群取得。
	my @fontFamilies = sort($mw->fontFamilies);
	my $fontName = $fontFamilies[0];

	# 以下、ウィジェット生成。
		# ブラウズエントリ。
	my $browseEntry = $mw->BrowseEntry(
				-label => "Font ",
				-variable => \$fontName,
				-choices => \@fontFamilies,
				-browsecmd => \&PrintFont,
			)->pack(
					-side => 'top',
					-fill => 'x',
				);

	# ラベル(リストボックスへの入力文字列をボタン押下によりここに表示する)。
	$output = decode('utf8', $output);
	my $label = $mw->Label(
			-textvariable => \$output,
		)->pack();

	MainLoop;
	say "終了。";

	sub PrintFont {
		print "${fontName}選択。";
		$output = "${fontName}";
	}
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalbrowseentryoption"></a>
##### ブラウズエントリウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * arrowimage  
  * autolimitheight  
  * autolistwidth  
  * browsecmd  
  * browse2cmd  
  * buttontakefocus  
  * choices  
  * colorstate  
  * listcmd  
  * listheight  
  * listwidth  
  * state  
  * style  
  * variable  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcoloreditor"></a>
#### カラーエディタウィジェット
<https://metacpan.org/dist/Tk/view/pod/ColorEditor.pod>  
様式：
`$mainWindow->ColorEditor(-title => タイトル, -cursor => カーソルリスト, オプションなど )->packなど;`  

* 色付けの対象となるTkウィジェットのリストを指定して、以下の設定及び変更などを行うことができます。  
  * メニュー項目やセパレータの追加・削除による色属性メニューの変更  
  * ステータスウィンドウの表示・非表示の切り替え  
  * 色設定対象ウィジェットのリストの変更  
  * さらには独自の色設定用コールバックの指定  

※実際に使用する際には、Showメソッドを呼び出す。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::ColorEditor;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "カラーエディタウィジェット(usePack)"));
	my $textButton = decode('utf8', '抜き出し');
	my $output = '空';

	# 現在の色を表示するラベル(編集対象の1つ)。
	my $output = decode('utf8', '空');
	my $label = $mw->Label(
				-textvariable => \$output,
				-anchor => 'w',
				-relief => 'groove',
			)->pack(
					-fill => 'x',
					-padx => 5,
					-pady => 5,
				);

	# 先に宣言だけ行い、その後で代入する。
	my $button;

	# 以下、ウィジェット生成。
		# カラーエディタウィジェット。
	$button = $mw->Button(
				-text => decode('utf8', '色編集'),
				-command => sub {
					my $editor = $mw->ColorEditor(	←☆生成。
								-widgets => [$mw, $label, $button,],
							);
					$editor->Show;	# 非モーダル表示。
				},
			)->pack();

	MainLoop;
	say "終了。";
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcoloreditoroption"></a>
##### カラーエディタウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * 以下利用可能か不明。  
    * command  
    * widgets  
    * display_status  
    * add_menu_item  
    * delete_menu_item  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalfileselect"></a>
#### ファイルセレクトウィジェット
<https://metacpan.org/dist/Tk/view/pod/FileSelect.pod>  
前提：`use Tk::FileSelect;`  
様式：
`my $fileselect = $mainWindow->FileSelect( -directory => ディレクトリ );`  
`$file = $fileselect->Show;`  

[テキストウィジェット](#practicaluseTkwidgetscompendiumnormaltext)の**getOpenFile**・**getSaveFile**と同じ機能だが、見た目が異なる。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);
use Tk::FileSelect;
use Cwd;

sub widget() {
	my $currentDir = getcwd();
	my $mw = MainWindow->new();
	$mw->title(decode('utf8', "ファイルセレクト(usePack)"));

	# 以下、ウィジェット生成。
	my $filename = decode('utf8', '選択ファイル名');
	my $label = $mw->Label(
			-textvariable => \$filename,
		)->pack();
	my $fileselect = $mw->FileSelect(
			-directory => $currentDir,	# カレントディレクトリを指定。
		);
	$filename = $fileselect->Show();	# 選んだファイルのPathとファイル名を上記ラベルに表示する(今のままでは多バイト文字が文字化けする)。

	MainLoop;
}
&widget();
```

* メソッド一覧。  
  * Show  
    選択したディレクトリを画面に出す。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalfileselectoption"></a>
##### ファイルセレクトウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * directory  
    開きたいディレクトリを指定する。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalhierarchicalstructure"></a>
#### 階層構造ウィジェット
ウィジェットの説明。  

* 種類  
  * [列リストツリー](#practicaluseTkwidgetscompendiumnormalhierarchicalstructure_HListpod)  
    様式：`$mainWindow->HList( オプションなど )->packなど;`  
    <https://metacpan.org/dist/Tk/view/pod/HList.pod>  
  * ツリー  
    様式：`$mainWindow->Tree( オプションなど )->packなど;`  
    <https://metacpan.org/dist/Tk/view/pod/Tree.pod>  
  * ディレクトリツリー  
    様式：`$mainWindow->DirTree( オプションなど )->packなど;`  
    <https://metacpan.org/dist/Tk/view/pod/DirTree.pod>  

<a name="practicaluseTkwidgetscompendiumnormalhierarchicalstructure_HListpod"></a>
以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::HList;	# 明示的にロードしておくのが無難。
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "HListウィジェット(usePack)"));
	my $textButton = decode('utf8', '抜き出し');
	my $output = '空';

	# 選択結果を表示するラベル。
	my $output = decode('utf8', '空');
	my $label = $mw->Label(
				-textvariable => \$output,
				-anchor => 'w',
			)->pack(-fill => 'x');

	# 以下、ウィジェット生成。
		# HList(2列構成でヘッダー付き)。
	my $hlist = $mw->HList(
				-columns => 2,		# 列数。
				-header => 1,		# ヘッダーを表示。
				-width => 40,
				-height => 8,
				-background => 'white',
				-selectmode => 'single',	# 単一選択。
			)->pack(
					-fill => 'both',
					-expand => 1,
				);

	# ヘッダー部(行番号-1を指定する決まり。0行目ではなく「header」)。
	$hlist->headerCreate(0,
				-itemtype => 'text',
				-text => decode('utf8', "名前"),
			);
	$hlist->headerCreate(1,
				-itemtype => 'text',
				-text => decode('utf8', "分類"),
			);

	# データ(項目定義)。
	my @rows = (
		[ 'item1', 'ラリー・ウォール', '人物' ],
		[ 'item2', '東京',   '場所' ],
		[ 'item3', 'Perl',   '言語' ],
		[ 'item4', '猫',     '動物' ],
	);
	# 行の追加。第1引数の文字列が「エントリーパス」(行の識別名)になる。
	foreach my $row (@rows) {
		my ($path, $col0, $col1) = @$row;
		$hlist->add($path);	# 行を追加してパスを登録。
		$hlist->itemCreate($path, 0,
				-itemtype => 'text',
				-text => decode('utf8', $col0),
			);
		$hlist->itemCreate($path, 1,
				-itemtype => 'text',
				-text => decode('utf8', $col1),
			);
	}

	# 選択イベント(リストボックスと同じく<<選択時の仮想イベント>>)。
	#	HListの場合は<<selectYndlListboxSelect相当>>(正確にはbelowを参照)。
	$hlist->bind('<Double-1>', sub {
			# infoSelectionは選択中のパスのリストを返す。
			my ($path) = $hlist->infoSelection;
			return unless defined $path;
			# 各セルの文字列はitemCgetで取り出す。
			my $name = $hlist->itemCget($path, 0, '-text');
			my $cat  = $hlist->itemCget($path, 1, '-text');
			$output = decode('utf8', "選択: ") . $name . " / " . $cat;
		});

	# 削除ボタン(選択行を削除する例)。
	my $delButton = $mw->Button(
				-text => decode('utf8', '選択行を削除'),
				-command => sub {
					my ($path) = $hlist->infoSelection;
					return unless defined $path;
					$hlist->delete('entry', $path);	# パス指定で削除。
					$output = decode('utf8', "削除: ") . $path;
				},
			)->pack();

	MainLoop;
	say "終了。";
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalhierarchicalstructureoption"></a>
##### 階層構造ウィジェット-オプション

* 種類  
  * [列リストツリー](#practicaluseTkwidgetscompendiumnormalhierarchicalstructureoption_HListpod)  
  * ツリー  
  * ディレクトリツリー  

<a name="practicaluseTkwidgetscompendiumnormalhierarchicalstructureoption_HListpod"></a>
* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * browsecmd  
  * columns  
  * command  
  * drawBranch  
  * foreground  
  * gap  
  * header  
  * height  
  * indent  
  * indicator  
  * indicatorCmd  
  * itemType  
  * padX  
  * padY  
  * selectBackground  
  * selectBorderWidth  
  * selectForeground  
  * selectMode  
  * sizeCmd  
  * separator  
  * width  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormallabframe"></a>
#### 枠フレームウィジェット
<https://metacpan.org/dist/Tk/view/pod/LabFrame.pod>  
様式：
`$mainWindow->LabFrame( オプションなど )->packなど;`  

フレームウィジェットにラベルと枠を追加したウィジェットになる。  
とりあえず、適切な名前が欲しい。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ラベルフレーム(usePack)"));

	# 以下、ウィジェット生成。
	my $text = decode('utf8', '終了');
	my $lf = $mw->LabFrame(
			-label => decode('utf8', '枠フレーム。'),
			-labelside => 'bottom',
		)->pack();
	$lf->Button(	←☆今回のウィジェットの中にボタンを配置している。
			-textvariable => \$text,
			-command => sub { $mw->destroy },
		)->pack();

	MainLoop;
}
&widget();
```
今回**use**で読み込むものは無かった。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormallabframeoption"></a>
##### フレームラベル](https://metacpan.org/dist/Tk/view/pod/LabFrame.pod)ウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
    * textvariable
    * underline
    * image
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground
    * state
    * takefocus
  * label  
    フレームに表示する文字列設定。  
  * labelside  
    フレームに表示する文字列の配置設定。


[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalnotebook"></a>
#### ノートブックウィジェット
<https://metacpan.org/dist/Tk/view/pod/NoteBook.pod>  
前提：`use Tk::NoteBook`  
様式：
`$mainWindow->NoteBook( オプションなど )->packなど;`  

タブ付きテキストエディタを構築できるウィジェットになる。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);
use Tk::NoteBook;

sub widget() {
	my $mw = MainWindow->new();
	$mw->title(decode('utf8', "ノートブック(usePack)"));

	# 以下、ウィジェット生成。
	my $text = decode('utf8', '終了');
	my $button = $mw->Button(
			-textvariable => \$text,
			-command => sub { $mw->destroy; },
		)->pack();
	my $note = $mw->NoteBook(
		)->pack(
				-expand => 1,		# 空き領域まで広げる。
				-fill => 'both',	# x,y方向に広げる。
			);
	my $tab1 = $note->add(
			'tabA',	# ここの名前がかぶることは許されない(タブ識別名)。
			-label => decode('utf8', 'タブ1'),	# タブ名。
		);
	$tab1->Button(
			-text => decode('utf8', 'ラベル表示A'),
			-activeforeground => 'blue',
			-command => sub { exit },
		)->pack();
	my $tab2 = $note->add(
			'tabB',	# ここの名前がかぶることは許されない(タブ識別名)。
			-label => decode('utf8', 'タブ2'),	# タブ名。
		);
	$tab2->Label(
			-text => decode('utf8', 'ラベル表示B'),
		)->pack();
	MainLoop;
}
&widget();
```

* メソッド一覧。  
  * add  
    ノートブックにページ追加。  
    戻り値：リファレンス。  
    * オプション一覧。  
      * anchor  
      * bitmap  
      * image  
      * label  
      * justify  
      * createcmd  
      * raisecmd  
      * state  
      * underline  
      * wraplength  
  * delete  
    指定ページの削除。  
  * pagecget  
    指定ページのオプション設定取得。  
  * pageconfigure  
    指定ページのオプション設定。  
  * raise  
    指定ページの表示。  
  * raised  
    表示ページのリファレンスを取得。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalnotebookoption"></a>
##### ノートブックウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font  
      ウィジェットへの表示文字列フォント設定。  
    * wraplength
    * anchor
    * justify
    * padx
    * pady
    * text
    * textvariable
    * underline
    * image
    * bitmap
    * relief
    * borderwidth
    * cursor
    * height
    * width
    * foreground
    * background
    * highlightthickness
    * highlightcolor
    * highlightbackground
    * activeforeground
    * activebackground
    * disabledforeground  
      ウィジェット無効時の表示テキスト色設定。  
    * state
    * takefocus
  * dynamicgeometry  
    false：ノートブックの大きさは一番大きいのに合わせて固定される。  
    true：ウィジェットの大きさに合わせてノートブックの大きさが変化する。  
  * ipadx  
    ノートブックのページとウィジェットの間のx方向への余白を指定する。  
  * ipady  
    ノートブックのページとウィジェットの間のy方向への余白を指定する。  
  * backpagecolor  
  * focuscolor  
  * inactivebackground  
  * tabpadx  
  * tabpady  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalrotext"></a>
#### 読み専用テキストウィジェット
<https://metacpan.org/dist/Tk/view/pod/ROText.pod>  
前提：`use Tk::ROText;`  
様式：
`$mainWindow->ROText( オプションなど )->packなど;`  

編集できない以外は、[テキスト](#practicaluseTkwidgetscompendiumnormaltext)ウィジェットと同じ。  
悪く言えば、[メッセージ](#practicaluseTkwidgetscompendiumnormalmessage)ウィジェットの上位版かな。  

* オプション一覧  
  * 共通オプション。  
    * font
      ウィジェットへの表示文字列フォント設定。  
    * wraplength
      1行分の表示可能最大文字数の設定。  
    * anchor
      文字列の表示位置の指定設定。  
    * justify
      段落書式属性設定。  
    * padx
      ウィジェット内の左右に余白を設ける設定。  
    * pady
      ウィジェット内の上下に余白を設ける設定。  
    * text
      通常のテキスト表示設定。  
    * textvariable
      再描画用テキスト表示設定。  
    * underline
      ショートカットキー設定(キーボードからの入力でボタン押下が可能)。  
    * image
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
    * bitmap
      ビットマップ表示設定(文字列の代わりに画像を使う)。  
    * relief
      ウィジェット枠の種類設定。  
    * borderwidth
      ウィジェット枠の太さ設定。  
    * cursor
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height
      文字列の場合は文字単位または画像の場合は画面上の距離単位での高さ設定  
    * width
      文字列の場合は文字単位または画像の場合は画面上の距離単位での幅設定  
    * foreground
      表示テキストの色設定。  
    * background
      ウィジェットの背景色設定。  
    * highlightthickness
      ウィジェット枠の強調表示用太さ設定。  
    * highlightcolor
      強調表示枠のフォーカス用色設定(フォーカスを持たせる)。  
    * highlightbackground
      強調表示枠の非フォーカス用色設定(フォーカスが無いとき)。  
    * activeforeground
      マウスオーバー用文字色設定。  
    * activebackground
      マウスオーバー用背景色設定。  
    * disabledforeground
      ウィジェット無効時の表示テキスト色設定。  
    * state
      反応状態の設定(押下可能かどうかを決める)。  
    * takefocus
      フォーカス所持可否設定。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::ROText;
use Cwd;
use utf8;	←☆扱いが難しい。

sub widget() {
	my $currentDir = getcwd();
	my $mw = MainWindow->new();
	$mw->title("読み取り専用テキスト(usePack)");

	# 以下、ウィジェット生成。
	my @files = glob "$currentDir/*md";
	my $readonly = $mw->ROText(	←☆読み取り専用テキストウィジェット。
		)->pack(
				-fill => 'both', # x,y方向に広げる。
				-expand => 1,    # 空き領域まで広げる。
			);
	open my $filefh, '<:utf8', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	while( <$filefh> ) {
		chomp;
		$readonly->insert('end', $_ . "\n");	←☆今回のウィジェットに文字列を末尾から押し込む。
	}
	close $filefh;

	MainLoop;
}
&widget();
```
どうしても文字化けするのを何とかしたい。  
そもそもawkやsedより優れたプログラム言語を目指しているはずなのに、多バイト文化圏への対応が後付けなのが困る。  
todo:
[utf8プラグマ](https://perldoc.jp/docs/perl/5.8.1/utf8.pod)を調べる。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalrotextoption"></a>
##### 読み専用テキストウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltable"></a>
#### テーブルウィジェット
<https://metacpan.org/dist/Tk/view/pod/Table.pod>  
様式：
`$mainWindow->Table( オプションなど )->packなど;`  

2次元の表形式で文字列やウィジェットを表示できる。  
状況に応じてスクロールバーを付けられる。  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Tk::Table;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "テーブルウィジェット(usePack)"));
	my $textButton = decode('utf8', '抜き出し');
	my $output = '空';

	# 以下、ウィジェット生成。
		# テーブルウィジェット。
	my $table = $mw->Table(
				-rows => 10,
				-columns => 5,
				-scrollbars => 'se',
				-fixedrows => 1,
				-fixedcolumns => 1,
				-takefocus => 1,
			)->pack(
				-side => 'top',
				-fill => 'both',
				-expand => 'yes',
				);
	my $msg = "";
	my $rel = "";
	for my $yy ( 0 .. 19 ) {
		for my $xx ( 0 .. 19 ) {
			my $cells = "cell$xx$yy";
			if($xx == 0) {
				$msg = "R$yy";
				$rel = "raised";
			}
			elsif(($yy == 0) and ($xx > 0)) {
				$msg = "C$xx";
				$rel = "raised";
			}
			else {
				$msg = "($xx, $yy)";
				$rel = "flat";
			}
			my $btn = $table->Button(
				-text    => $msg,
				-relief  => $rel,
				-command => [ sub {
									my ( $text ) = @_;	# Tkがクリック時に引数を渡す。
									$output = $text;
								},
								$msg,
							],
			);
			$table->put( $yy, $xx, $btn, );
		}
	}

		# ラベル(エントリへの入力文字列をボタン押下によりここに表示する)。
	$output = decode('utf8', $output);
	my $label = $mw->Label(
			-textvariable => \$output,
		)->pack();

	MainLoop;
	say "終了。";
}
&widget();
```

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltableoption"></a>
##### テーブルウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltiler"></a>
#### タイルフレームロールウィジェット
<https://metacpan.org/dist/Tk/view/pod/Tiler.pod>  
様式：
`my $tiles = $mainWindow->Scrolled('Tiler', -columns => 列数, -rows => 行数 )->packなど;`  
`$tiles->Manage(ウィジェットを多数備えた配列を指定する);`  

基本的には、今回のウィジェットをウィンドウの大きさに合わせた方が使いやすいように思う。  
その理由は、列と行を指定した場合、起動時にのみ適用するだけで、ウィンドウに大きさを合わせることにより、その列と行が都度変化する。  
固定したい場合は、ウィンドウの大きさに追随しないため、列と行の指定が意味のある物になる。  

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * columns  
    Manageメソッドに指定するウィジェットの配置列数を指定する。  
  * rows  
    Manageメソッドに指定するウィジェットの配置行数を指定する。  

* メソッド名  
  * Manage(引数1, 引数2, ・・・)  
    引数に渡されたウィジェットを行の左から順に列配置し、表示可能限界に到達次第、次の行に移動する。  
    表示順）**-columns => 3, -rows => 2**  
    1. [1-1]  
    1. [1-1][2-1]  
    1. [1-1][2-1][3-1]  
    1. [1-1][2-1][3-1]  
       [1-2]  
    1. [1-1][2-1][3-1]  
       [1-2][2-2]  
    1. [1-1][2-1][3-1]  
       [1-2][2-2][3-2]  
    * ウィンドウの自動リサイズにより、変化する。  
      * [1-1][2-1][3-1][1-2][2-2][3-2]  
      * [1-1][2-1]  
        [3-1][1-2]  
        [2-2][3-2]  

具体的なプログラムは、[ボタン](#practicaluseTkwidgetscompendiumnormalbutton)のマウスカーソルに記載してる。  
[マウスオーバ時のマウスカーソル形状変更設定(-cursor)](#practicaluseTkwidgetscompendiumnormalbuttonoptioncursor)  
※現在は、[共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)扱いの場所に移動済み。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltixgrid"></a>
#### 格子テーブルウィジェット
<https://metacpan.org/dist/Tk/view/pod/TixGrid.pod>  
様式：
`$mainWindow->TixGrid( オプションなど )->packなど;`  

[テーブルウィジェット](#practicaluseTkwidgetscompendiumnormaltable)より機能が豊富にある。  
しかし、
> The port of Tix C code and some of the bindings to perl/Tk is done but still need further work. In several places the intent of the Tix code is not yet understood.

とのことで、まだ十分に使えるとは思えず、使ったとしても仕様変更が入るかもしれない。  


[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltixgridoption"></a>
##### 格子テーブルウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
  * browseCmd  
  * Command  
  * editDoneCmd  
  * editNotifyCmd  
  * FloatingCols  
  * FloatingRows  
  * formatCmd  
  * leftMargin  
  * itemType  
  * selectMode  
  * selectUnit  
  * sizeCmd  
  * topMargin  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltlist"></a>
#### 笊リストウィジェット
<https://metacpan.org/dist/Tk/view/pod/TList.pod>  
前提：`use Tk::TList`  
様式：
`$mainWindow->TList( オプションなど )->packなど;`  
`my $tiles = $mainWindow->Scrolled('TList', オプションなど )->packなど;`  

Listboxウィジェットの2次元配列版。  
[タイルフレームロール](#practicaluseTkwidgetscompendiumnormaltiler)ウィジェットのように、ウィンドウの大きさに合わせてリストの並びが変化する。  
逆に、[格子テーブル](#practicaluseTkwidgetscompendiumnormaltixgrid)ウィジェットのように、列と行で位置を管理するわけではない。  
それらを踏まえれば笊(ザル・細かく裂いた竹で編んだ入れ物)は不適切な名前だったか？  

以下プログラム例）
```perl
use v5.24;
use Tk;
use Encode qw(decode);

sub widget() {
	my $mw = MainWindow->new();
	$mw->title(decode('utf8', "笊リスト(usePack)"));

	# 以下、ウィジェット生成。
	my $Bamboo = 'Bamboo';
	my $label = $mw->Label(
			-textvariable => \$Bamboo,
		)->pack(
			);
	my $tlist = $mw->TList(
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
				-expand => 1,		# 空き領域まで広げる。
			);
	while( <*> ) {	# ここでカレントディレクトリ配下のマークダウンファイルを表示する。
		chomp;
		if( -f $_ ) {
			$tlist->insert(
					'end',
					-text => decode('utf8', "$_"),
				);
		}
	}

	MainLoop;
}
&widget();
```
todo:
使い方が全く分からないため、調べる。  

* リスト用添え字一覧。  
  ※[リストボックス](#practicaluseTkwidgetscompendiumnormallistbox)ウィジェットと同様。  
  * n(任意の整数)  
    項目の位置を指す。  
    ※項目の先頭(一番上)を0とした整数値を使う。  
  * anchor  
    錨を降ろす位置を指す。  
  * end  
    最後尾の次の位置を指す。  
  * @x,y  
    リストボックスのxy座標上にある項目を指す。  

* メソッド一覧。  
  * anchorSet  
  * anchorClear  
  * delete  
  * entrycget  
  * entryconfigure  
  * insert  
  * infoAnchor  
  * infoSelection  
  * nearest  
  * selectionClear  
  * selectionIncludes  
  * selectionSet  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormaltlistoption"></a>
##### 笊リストウィジェット-オプション

* オプション一覧  
  ※以下、ハイフン記号省略。  
  * [ウィジェットの共通オプション](#practicaluseTkwidgetscompendiumnormalcommonoption)  
    * font
      ウィジェットへの表示文字列フォント設定。  
    * wraplength
      1行分の表示可能最大文字数の設定。  
    * anchor
      文字列の表示位置の指定設定。  
    * justify
      段落書式属性設定。  
    * padx
      ウィジェット内の左右に余白を設ける設定。  
    * pady
      ウィジェット内の上下に余白を設ける設定。  
    * text
      通常のテキスト表示設定。  
    * textvariable
      再描画用テキスト表示設定。  
    * underline
      ショートカットキー設定(キーボードからの入力でボタン押下が可能)。  
    * image
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
    * bitmap
      ビットマップ表示設定(文字列の代わりに画像を使う)。  
    * relief
      ウィジェット枠の種類設定。  
    * borderwidth
      ウィジェット枠の太さ設定。  
    * cursor
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
    * height
      文字列の場合は文字単位または画像の場合は画面上の距離単位での高さ設定  
    * width
      文字列の場合は文字単位または画像の場合は画面上の距離単位での幅設定  
    * foreground
      表示テキストの色設定。  
    * background
      ウィジェットの背景色設定。  
    * highlightthickness
      ウィジェット枠の強調表示用太さ設定。  
    * highlightcolor
      強調表示枠のフォーカス用色設定(フォーカスを持たせる)。  
    * highlightbackground
      強調表示枠の非フォーカス用色設定(フォーカスが無いとき)。  
    * activeforeground
      マウスオーバー用文字色設定。  
    * activebackground
      マウスオーバー用背景色設定。  
    * disabledforeground
      ウィジェット無効時の表示テキスト色設定。  
    * state
      反応状態の設定(押下可能かどうかを決める)。  
    * takefocus
      フォーカス所持可否設定。  
  * browsecmd  
    リスト項目から選んだときに実行する関数ポインタ設定。  
  * command  
    リスト項目をダブルクリックしたときに実行する関数ポインタ設定。  
  * itemtype  
    見映えの設定。  
    **image**・**imagetext**・**text**・**window**  
  * orient  
    リスト項目の並ぶ方向設定。  
    * vertical(垂直方向)  
      上から下へ順番に並べる。  
    * horizontal(水平方向)  
      左から右へ順番に並べる。  
  * selectmode  
    マウス選択時の挙動設定。  
    **single**(デフォルト値)・**browse**・**multiple**・**extended**  
  * sizecmd  
    ウィンドウの大きさ変更時に実行する関数ポインタ設定(ユーザによる変更時に呼び出される？)。  


[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalisaconstruct"></a>
### 複合ウィジェット
既存のウィジェットを継承して、新しいウィジェットを作ることのようだ。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcommonconfig"></a>
### ウィジェットの共通設定
todo:
ウィジェット全般に関する設定として調査する。  
設定情報の取得には、**configure**・**cget**の2種類がある。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcommonoption"></a>
### ウィジェットの共通オプション

* 共通オプション一覧(説明は、ボタンウィジェットにある)  
  * ウィジェットへのテキスト表示設定。  
    * [font](#practicaluseTkwidgetscompendiumnormalbuttonoptionfont)  
      ウィジェットへの表示文字列フォント設定。  
    * [wraplength](#practicaluseTkwidgetscompendiumnormalbuttonoptionwraplength)  
      1行分の表示可能最大文字数の設定。  
    * [anchor](#practicaluseTkwidgetscompendiumnormalbuttonoptionanchor)  
      文字列の表示位置の指定設定。  
    * [justify](#practicaluseTkwidgetscompendiumnormalbuttonoptionjustify)  
      段落書式属性設定。  
    * [padx](#practicaluseTkwidgetscompendiumnormalbuttonoptionpadx)  
      ウィジェット内の左右に余白を設ける設定。  
    * [pady](#practicaluseTkwidgetscompendiumnormalbuttonoptionpady)  
      ウィジェット内の上下に余白を設ける設定。  
    * [text](#practicaluseTkwidgetscompendiumnormalbuttonoptiontext)  
      通常のテキスト表示設定。  
    * [textvariable](#practicaluseTkwidgetscompendiumnormalbuttonoptiontextvariable)  
      再描画用テキスト表示設定。  
    * [underline](#practicaluseTkwidgetscompendiumnormalbuttonoptionunderline)  
      ショートカットキー設定(キーボードからの入力でボタン押下が可能)。  
  * ウィジェットへの画像表示設定。  
    * [image](#practicaluseTkwidgetscompendiumnormalbuttonoptionimage)  
      GIF形式画像の表示設定(文字列の代わりに画像を使う)。  
    * [bitmap](#practicaluseTkwidgetscompendiumnormalbuttonoptionbitmap)  
      ビットマップ表示設定(文字列の代わりに画像を使う)。  
  * ウィジェットの見映え設定。  
    * [relief](#practicaluseTkwidgetscompendiumnormalbuttonoptionrelief)  
      ウィジェット枠の種類設定。  
    * [borderwidth](#practicaluseTkwidgetscompendiumnormalbuttonoptionborderwidth)  
      ウィジェット枠の太さ設定。  
    * [highlightthickness](#practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightthickness)  
      ウィジェット枠の強調表示用太さ設定。  
    * [cursor](#practicaluseTkwidgetscompendiumnormalbuttonoptioncursor)  
      マウスオーバ時に、マウスカーソルの形状を変更する設定。  
  * ウィジェットの大きさ変更設定。  
    * [height](#practicaluseTkwidgetscompendiumnormalbuttonoptionheight)  
      文字列の場合は文字単位または画像の場合は画面上の距離単位での高さ設定  
    * [width](#practicaluseTkwidgetscompendiumnormalbuttonoptionwidth)  
      文字列の場合は文字単位または画像の場合は画面上の距離単位での幅設定  
  * ウィジェットの色設定。  
    * [foreground](#practicaluseTkwidgetscompendiumnormalbuttonoptionforeground)  
      表示テキストの色設定。  
    * [background](#practicaluseTkwidgetscompendiumnormalbuttonoptionbackground)  
      ウィジェットの背景色設定。  
    * [highlightcolor](#practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightcolor)  
      強調表示枠のフォーカス用色設定(フォーカスを持たせる)。  
    * [highlightbackground](#practicaluseTkwidgetscompendiumnormalbuttonoptionhighlightbackground)  
      強調表示枠の非フォーカス用色設定(フォーカスが無いとき)。  
    * [activeforeground](#practicaluseTkwidgetscompendiumnormalbuttonoptionactiveforeground)  
      マウスオーバー用文字色設定。  
    * [activebackground](#practicaluseTkwidgetscompendiumnormalbuttonoptionactivebackground)  
      マウスオーバー用背景色設定。  
    * [disabledforeground](#practicaluseTkwidgetscompendiumnormalbuttonoptiondisabledforeground)  
      ウィジェット無効時の表示テキスト色設定。  
  * ボタンの反応切り替え設定。  
    * [state](#practicaluseTkwidgetscompendiumnormalbuttonoptionstate)  
      反応状態の設定(押下可能かどうかを決める)。  
    * [takefocus](#practicaluseTkwidgetscompendiumnormalbuttonoptiontakefocus)  
      フォーカス所持可否設定。  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


<a name="practicaluseTkwidgetscompendiumnormalcommonmethod"></a>
### ウィジェットの共通メソッド

* 共通メソッド一覧  
  * 階層構造  
  * 色関連  
  * オプションデータベース  
  * アプリケーションの名前  
  * ウィジェットの存在  
  * ウィジェットのマップ確認  
  * 画面上の距離の換算  
  * ウィジェットの大きさ  
  * ウィジェットの位置  
  * スクリーン情報  
  * アトム関連  
  * ベル(鳴らす)  
  * クリップボード  
  * セレクション関連  
  * ウィジェット削除  
  * フォーカス関連  
  * グラブ関連  
  * アプリケーション間通信  
  * イベント発生待ち  
  * コマンド行オプション解析  
  * 実行遅延  

[ウィジェット一覧に戻る。](#practicaluseTkwidgetscompendium)  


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

<a name="practicaluseGUIPerlPrima"></a>
<details><summary>応用知識-Perl/Prima(GUI)</summary>

過去に、Tkモジュールを用いてGUI開発の勉強をしていたが、期間が空いた。  
そして、現在Perl/Tkに戻った・・・のだが、起動しない。  
何をしても再開できないため、今回[Perl/Prima](https://metacpan.org/dist/Prima/)モジュールを導入することにした。  
CPANでの[Perl/Tkx](https://metacpan.org/dist/Tkx)と言うのも存在する(Tkより新しいが、それでも古く、開発が止まっているようだ)。  

今回のGUI開発はTk環境を取り戻すまでのその場しのぎであるため、上っ面のみ調べる。  

※残念ながら**日本語**を埋め込むことができない(文字化けする)。  

<a name="practicaluseGUIPerlPrimacontents"></a>
* 目次  
  * [menuItems](#practicalusePrimaMenuItems) - メニューバー
  * [Prima::Buttons](#practicalusePrimaButtons) - ボタンとボタンのグループ化ウィジェット
  * [Prima::Calendar](#practicalusePrimaCalendar) - カレンダーウィジェット
  * [Prima::ComboBox](#practicalusePrimaComboBox) - コンボボックスウィジェット
  * [Prima::DetailedList](#practicalusePrimaDetailedList) - 制御ヘッダーウィジェットを備えた複数列リストビューア
  * [Prima::DetailedOutline](#practicalusePrimaDetailedOutline) - ヘッダーウィジェットを制御するマルチカラムアウトラインビューア
  * [Prima::Docks](#practicalusePrimaDocks) - ドッキング可能なウィジェット
  * [Prima::DockManager](#practicalusePrimaDockManager) - 高度なドッキング可能なウィジェット
  * [Prima::Edit](#practicalusePrimaEdit) - テキストエディターウィジェット
  * [Prima::ExtLists](#practicalusePrimaExtLists) - チェックボックス付きリストボックス
  * [Prima::FrameSet](#practicalusePrimaFrameSet) - フレームセットウィジェットクラス
  * [Prima::Grids](#practicalusePrimaGrids) - グリッドウィジェット
  * [Prima::Widget::Header](#practicalusePrimaWidgetHeader) - マルチカラムヘッダーウィジェット
  * [Prima::ImageViewer](#practicalusePrimaImageViewer) - ビットマップビューア
  * [Prima::InputLine](#practicalusePrimaInputLine) - 入力行ウィジェット
  * [Prima::Label](#practicalusePrimaLabel) - 静的テキストウィジェット(ラベルのこと)。
  * [Prima::Lists](#practicalusePrimaLists) - ユーザーが選択可能なアイテムリストウィジェット
  * [Prima::MDI](#practicalusePrimaMDI) - 非トップレベルのウィンドウエミュレーションクラス
  * [Prima::Notebooks](#practicalusePrimaNotebooks) - マルチページウィジェット
  * [Prima::Outlines](#practicalusePrimaOutlines) - ツリービューウィジェット
  * [Prima::PodView](#practicalusePrimaPodView) - PODブラウザウィジェット
  * [Prima::ScrollBar](#practicalusePrimaScrollBar) - スクロールバー
  * [Prima::Sliders](#practicalusePrimaSliders) - スライディングバー、スピンボタン、ダイヤルウィジェットなど
  * [Prima::TextView](#practicalusePrimaTextView) - リッチテキストブラウザウィジェット


<a name="practicalusePrimaMenuItems"></a>
### Perl/Primaのメニューウィジェット
ツリー形式のメニューバーを付けることができる。  
https://metacpan.org/dist/Prima/view/pod/Prima/Menu.pod

以下プログラム例）
```perl
use Prima qw(Application MsgBox);

sub widget() {
	my $window = Prima::MainWindow->new(	←☆ウィンドウ生成。
		text => 'Hello world!',
	);

	my $menu = Prima::Menu->new(	←☆メニューバーの生成。
		owner => $window,
	);

	$menu->items([	←☆メニューバーにアイテムを追加。
		[ '~File' => [
			['~Open', 'Ctrl+O', '^O', sub { message('open!') }],
			['~Save as...', sub { message('save as!') }],
			[],
			['~Exit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
		]],
		[ '~Two' => [
			[ '~subTwo' => [
				['~TwoOpen', 'Ctrl+O', '^O', sub { message('open!') }],
				['~TwoSave as...', sub { message('save as!') }],
				[],
				['~TwoExit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
			]],
			[ '~notSubTwo', sub { message('notSubTwo!') }],
		]],
		[ '~ThreeFile' => [
			[],
			['~ThreeOpen', 'Ctrl+O', '^O', sub { message('open!') }],
			[],
			['~ThreeSave as...', sub { message('save as!') }],
			[],
			['~ThreeExit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
			[],
		]],
	]);

	Prima->run;	←☆ウィンドウ実行。
}
&widget();
```
できることが多いため、個別に調べる必要がある。  



<a name="practicalusePrimaButtons"></a>
### Perl/Primaのボタンウィジェット
<https://metacpan.org/pod/Prima::Buttons>  

基本は、通常のボタン及びチェックボックスとラジオボタンの合計3種類が標準ボタンになる。  
SpeedButton及びPopupButtonは、通常ボタンからの派生ボタン扱い。  

以下プログラム例）
```perl
use Prima qw(Application Buttons);

sub widget() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
	);

	my $button = $window->insert( 'Prima::Button',
		text => 'Push button',
		pack => {expand => 1,},
		onClick => sub { print "hey!\n" },
	);
	$button-> flat(1);
	my $group = $window->insert( 'Prima::GroupBox',
		bottom  => 180,
		pack => {expand => 1,},
		onRadioClick => sub { print $_[1]-> text, "\n"; }
	);
	$group-> insert( 'Prima::Radio',
				text => 'Selection 1',
				pack => {anchor => 'n', expand => 1, fill => 'x'},
			);
	$group-> insert( 'Prima::Radio',
				text => 'Selection 2',
				pressed => 1,	←☆選択しているはずだが、何をしても'Selection 1'が選ばれる。
				pack => {anchor => 'n', expand => 1, fill => 'x'},
			);
	$group-> insert( 'Prima::SpeedButton',
				text => 'SpeedButton',
				pack => {anchor => 'n', expand => 1, fill => 'x'},
			);
	$group-> index(0);
	my $popupButton = $window->insert( 'Prima::PopupButton',
		# プルダウンメニュー？
		text => 'popup button',
		pack => {expand => 1,},
		#プルダウンメニューに表示する中身を実装しなければ、強制終了する。
		#onClick => sub { print "hey!\n" },
	);
	$popupButton-> flat(1);


	Prima->run;
}
&widget();
```
グループ内にラジオボタンを2種類詰め込んだが、なぜか2つ目のラジオボタンを初期値にしても1つ目が選択されたままになっている。  
    <https://metacpan.org/pod/Prima::Buttons#Prima::Radio>  
なぜだ!?  


<a name="practicalusePrimaCalendar"></a>
### Perl/Primaのカレンダーウィジェット
<https://metacpan.org/pod/Prima::Calendar>

標準のカレンダウィジェットとのことで、1900年から2099までの日付を選択できるようだ。  

以下プログラム例）
```perl
use Prima qw(Calendar Application);

sub widget() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
	);

	my $cal = Prima::Calendar-> new(
#			useLocale => 1,	←☆日本語表記が原因と思われる文字化けが発生している(1を与えることで利用者ロケールになる)。
			useLocale => 0,	←☆英語表記になる。
			size      => [ 150, 150 ],	←☆カレンダウィンドウを動かせない。
			onChange  => sub {
					print $_[0]-> date_as_string, "\n";	←☆ワイド文字として警告が出る。
				},
		);
	$cal->set( font => { name => 'Fixed', size => 12 } );	←☆フォント指定することで文字化け回避？
	$cal-> date_from_time( localtime );
	$cal-> month(5);	←☆0始まり。

	Prima->run;
}
&widget();
```
このままでは使い物にならないほど文字化け解消法が ~~わからない~~ とりあえず、端末に日本語表記可能なフォントを入れておけばいいようだ。  
曜日や月表記は確認出来た。


<a name="practicalusePrimaComboBox"></a>
### Perl/Primaのコンボボックスウィジェット
<https://metacpan.org/pod/Prima::ComboBox>

コンボボックスは、表示と非表示を切り替えられるドロップダウンリスト形式、または選択リストが常に表示される形式のいずれか。  
個人的には、コンボボックスとドロップダウンリストの違いがわからないという・・・。  

以下プログラム例）
```perl
use Prima qw(Application ComboBox);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => 'タイトル',
	#);

	my $combo = Prima::ComboBox-> new(
									style => cs::DropDown,
									items => [ 1 .. 10 ],
									font => { name => 'Fixed', size => 12 },
									);
	$combo-> style( cs::DropDownList );
	print $combo-> text;

	Prima->run;
}
&widget();
```
フォント指定しているが、以下のエラーが発生する。  
`X Error: BadValue (integer parameter out of range for operation), request: 45(X_OpenFont), after unix/corefont.c:914`  
しかし、実際は表示されているため、警告なのかもしれないし、無理矢理表示させているのかもしれない。  
どちらにしてもコンボボックス単体での起動は止めた方がいいと言うことだろう。  


<a name="practicalusePrimaDetailedList"></a>
### Perl/Primaの複数列リストビューア
※制御ヘッダーウィジェットを備え済み。  
<https://metacpan.org/pod/Prima::DetailedList>  

Prima::ListViewerの派生ウィジェット。  

以下プログラム例）
```perl
use Prima qw(Application DetailedList);

sub widget() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
	);

	#my $l = Prima::DetailedList->new(
	my $l = $window->insert( DetailedList =>
			columns => 2,
			headers => [ 'Column 1', 'Column 2', ],
			items => [
					['Row 1, Col 1', 'Row 1, Col 2',],
					['Row 2, Col 1', 'Row 2, Col 2',],
				],
		);
	$l -> sort(1);

	Prima->run;
}
&widget();
```

<a name="practicalusePrimaDetailedOutline"></a>
### Perl/Primaのマルチカラムアウトラインビューア
※ヘッダーウィジェット制御を含む。

ヘッダーウィジェットを制御する複数列表示のアウトラインビューア。  

以下プログラム例）
```perl
use Prima qw(DetailedOutline Application);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => 'タイトル',
	#);

	my $l = Prima::DetailedOutline->new(
		columns => 2,
		headers => [ 'Column 1', 'Column 2', ],
		size => [400, 250,],
		items => [
			[ ['Item 1, Col 1', 'Item 1, Col 2',], [
				[ ['Item 1-1, Col 1', 'Item 1-1, Col 2',], ],
				[ ['Item 1-2, Col 1', 'Item 1-2, Col 2',], [
					[ ['Item 1-2-1, Col 1', 'Item 1-2-1, Col 2',], ],
				], ],
			], ],
			[ ['Item 2, Col 1', 'Item 2, Col 2',], [
				[ ['Item 2-1, Col 1', 'Item 2-1, Col 2',], ],
			], ],
		],
	);
	$l -> sort(1);

	Prima->run;
}
&widget();
```

日本語表記がないのに、以下のエラーが発生した。
```text
X Error: BadValue (integer parameter out of range for operation), request: 45(X_OpenFont), after unix/corefont.c:914
Failed to load standard bitmap '/usr/local/lib/perl5/site_perl/5.36.3/aarch64-linux-gnu/Prima/sysimage.gif':No appropriate codec found. Did you compile Prima with GIF support?
```
何でなんだ!?  

<a name="practicalusePrimaDocks"></a>
### Perl/Primaの標準的なドッキング可能ウィジェット
<https://metacpan.org/pod/Prima::Docks>  

標準連結ウィジェット。  

以下プログラム例）
```perl
my $dock = $self-> dockingRoot;
my $session_id = $dock-> open_session({ self => $self });
return unless $session_id;
my @result = $dock-> query( $session_id, $self-> rect );
if ( 4 == scalar @result) {	# new rectangle is returned
	if ( ..... is new rectangle acceptable ? ... ) {
		$dock-> close_session( $session_id);
		$dock-> dock( $self);
		return;
	}
} elsif ( 1 == scalar @result) {	# another dock returned
	my $next = $result[0];
	while ( $next) {
		if ( ... is new docker acceptable? ....) {
			$dock-> close_session( $session_id);
			$next-> dock( $self);
			return;
		}
		$next = $dock-> next_docker( $session_id, $self-> origin );
	}
}
$dock-> close_session( $session_id);
```
※公式プログラムをコピペ。  
TODO: いずれ理解する。  

<a name="practicalusePrimaDockManager"></a>
### Perl/Primaの高度なドッキング可能なウィジェット
<https://metacpan.org/pod/Prima::DockManager>  

高度連結ウィジェット。  

以下プログラム例）
```perl
```
TODO: いずれ理解する。  

<a name="practicalusePrimaEdit"></a>
### Perl/Primaのテキストエディターウィジェット
<https://metacpan.org/pod/Prima::Edit>  

標準テキストエディタ。  

以下プログラム例）
```perl
use Prima qw(Edit Application);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => decode('utf8', 'タイトル'),
	#);

	my $e = Prima::Edit->new(
			# 通常のアルファベット入力するらできない。
			size         => [400, 250,],	# 横, 縦
			text         => 'Hello $world',
			syntaxHilite => 1,
		);

	Prima->run;
}
&widget();
```

<a name="practicalusePrimaExtLists"></a>
### Perl/Primaのチェックボックス付きリストボックス
<https://metacpan.org/pod/Prima::ExtLists>  

複数のチェックボタンということだと思う。  

`vector => $vec`について、
<https://metacpan.org/pod/perlfunc#vec>を参照すること。  

以下プログラム例）
```perl
use Prima qw(ExtLists Application);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => decode('utf8', 'タイトル'),
	#);

	my $vec = '';
	vec( $vec, 0, 8) = 0x55;
	Prima::CheckList-> new(
			items  => [1..10],
			vector => $vec,	# 奇数にチェックあり。
		);

	Prima->run;
}
&widget();
```


<a name="practicalusePrimaFrameSet"></a>
### Perl/Primaのフレームセットウィジェットクラス
<https://metacpan.org/pod/Prima::FrameSet>  

HTMLでいうフレームのことだと思う。  

以下プログラム例）
```perl
use Prima qw(Application);
use Prima qw(Buttons FrameSet);

sub widget() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
		#text => decode('utf8', 'タイトル'),
		#font => {	# 効果をなさず、日本語が文字化けする。
		#	name => 'fonts-vlgothic',
		#	size => 14,
		#},
		size => [550, 250,],	# 横, 縦
	);

	my $frame = $window -> insert('FrameSet' =>
			pack          => {fill => 'both', expand => 1,},
			frameSizes    => [qw(60% *)],
			frameProfiles => [0, 0, { minFrameWidth => 123 },],
		);

	$frame -> insert_to_frame(0, Button =>
			bottom    => 50,
			text      => '~Ok',
		);


	Prima->run;
}
&widget();
```


<a name="practicalusePrimaGrids"></a>
### Perl/Primaのグリッドウィジェット
<https://metacpan.org/pod/Prima::Grids>  

グリッドウィジェットを表現するための複数の抽象化レイヤーに対応するクラス。  

以下プログラム例）
```perl
use Prima qw(Application Grids);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => 'タイトル',
	#	size => [550, 250,],	# 横, 縦
	#);

	my $grid = Prima::Grid-> new(
			cells	=> [
					[qw(1.First 1.Second 1.Third)],
					[qw(2.First 2.Second 2.Third)],
					[qw(3.First 3.Second 3.Third)],
			],
			onClick	=> sub {
					print $_[0]-> get_cell_text( $_[0]-> focusedCell), " is selected\n";
			},
			size => [250, 100,],	# 横, 縦
		);


	Prima->run;
}
&widget();
```
**onClick**の効果は、ダブルクリックに限るようだが、クリックだけで反応する方法がわからない。  
画面に表示されたグリッドの幅を縦及び横を変更できるのだが、小さくしすぎた場合、どうすれば戻せるのかわからない。  


<a name="practicalusePrimaWidgetHeader"></a>
### Perl/Primaのマルチカラムヘッダーウィジェット
<https://metacpan.org/pod/Prima::Widget::Header>  

このウィジェットクラスは、ユーザーが移動やサイズ変更が可能な、ボタンのようなキャプションタブを複数提供する機能を備えています。  
このクラスは、リストウィジェットやグリッドウィジェットのテーブルヘッダーとして機能するように実装されました。  

以下プログラム例）
```perl
sub widget() {
	my $widget = Prima::Widget-> new(
		size    => [ 200, 200],
		color   => cl::Green,
		visible => 0,
		onPaint => sub {
			my ($self,$canvas) = @_;
			$canvas-> clear;
			$canvas-> text_out( "Hello world!", 10, 10);
		},
	);

# manipulate the widget
	$widget-> origin( 10, 10);
	$widget-> show;
}
&widget();
```
サンプル品がないため、[他のウィジェット](https://metacpan.org/dist/Prima/view/pod/Prima/Widget.pod)を使ったが、どういうこと？  
動かない。  


<a name="practicalusePrimaImageViewer"></a>
### Perl/Primaのビットマップビューア
<https://metacpan.org/pod/Prima::ImageViewer>  

**Prima::Widget::ScrollWidget** の派生モジュール。  

以下プログラム例）
```perl
use Prima qw(ImageViewer StdBitmap Application);
sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => 'タイトル',
	#);

	Prima::ImageViewer-> new(
			image => Prima::StdBitmap::image(0),
			zoom  => 2.718,
		);

	Prima->run;
}
&widget();
```
※画像を取り扱うライブラリのインストールが必須になる。  

TODO: [ ] 画像表示プログラムを完成させる。  
      何をしても画像が真っ黒になって表示される。  


<a name="practicalusePrimaInputLine"></a>
### Perl/Primaの入力行ウィジェット
<https://metacpan.org/pod/Prima::InputLine>  

テキストデータ用のウィジェット。  
※当然のように多バイト文字は化ける。  

以下プログラム例）
```perl
use Prima qw(Application InputLine);
    # use Encode qw(decode);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => decode('utf8', 'タイトル'),
	#);

	Prima::InputLine-> new( text => 'Hello world!');	←☆文字が詰めて表示されるため、文字化けしたかのように見える。
	#Prima::InputLine-> new( text => decode('utf8', 'ハロー'));	←☆四角表示される。
	#Prima::InputLine-> new( text => 'ハロー');	←☆完全に文字化け表示される。

	Prima->run;
}
&widget();
```


<a name="practicalusePrimaLabel"></a>
### Perl/Primaの静的テキストウィジェット
<https://metacpan.org/pod/Prima::Label>  

テキスト表示専用であり、テキストの折り返し・水平方向および垂直方向の配置・テキストの拡張子に合わせたウィジェットの自動サイズ変更などは[テキスト入力](#practicalusePrimaInputLine)と同じだが、読み取り専用なのが違うところ。  
要するにラベルのこと。  

以下プログラム例）
```perl
use Prima qw(Application Label);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#	text => 'タイトル',
	#);

	my $label = Prima::Label -> new(
					text      => 'label Text(Read only)',
					focusLink => 'InputLine1',
					alignment => ta::Center,
					#pack => { fill => 'x', side => 'top', pad => 10, },
					size => [250, 100,],	# 横, 縦
				);

	Prima->run;
}
&widget();
```
なぜか通常の英字ですら文字化け表示する。  
なぜだ？  


<a name="practicalusePrimaLists"></a>
### Perl/Primaのアイテムリストウィジェット
<https://metacpan.org/pod/Prima::Lists>  

テキストのみのアイテムリストの最もシンプルな構成は、Prima::ListBoxによって実現できる。  
それ以外の複雑なものは別の派生形(*1)を使う必要がある。  
今回はシンプル構成を採用する。  

以下プログラム例）
```perl
use Prima qw(Application Lists);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#		text => 'タイトル',
	#	);

	my $listBox = Prima::ListBox-> new(
			items       => [qw(First Second Third)],
			focusedItem => 2,
			onClick     => sub {
					print $_[0]-> get_items( $_[0]-> focusedItem), " is selected\n";
				},
		);

	Prima->run;
}
&widget();
```

*1 <https://metacpan.org/pod/Prima::Dialog::FileDialog>  


<a name="practicalusePrimaMDI"></a>
### Perl/Primaの非トップレベルのウィンドウエミュレーションクラス
<https://metacpan.org/pod/Prima::MDI>  

子ウィンドウのことだろう。  

以下プログラム例）
```perl
use Prima qw(Application MDI Buttons);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#		text => 'タイトル',
	#	);

	my $window = Prima::MainWindow->new;
	#my $window = Prima::MDIWindowOwner -> new;
	my $mdi   = $window -> insert( 'Prima::MDI');
	$mdi -> client -> insert( 'Prima::Button' =>
					text => 'Push button',
					centered => 1,
					onClick => sub { print "hey!\n" },
				);

	Prima->run;
}
&widget();
```


<a name="practicalusePrimaNotebooks"></a>
### Perl/Primaのマルチページウィジェット
<https://metacpan.org/pod/Prima::Notebooks>  

複数ページコンテナやノートブックを整理するのに便利なウィジェットがいくつか含まれているとのこと。  

以下プログラム例）
```perl
use Prima qw(Application Notebooks Buttons);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#		text => 'タイトル',
	#	);

	my $tabbedNotebook = Prima::TabbedNotebook-> new(
			tabs => [ 'First page', 'Second page', 'Second page', ],
			size => [ 300, 200 ],
		);
	$tabbedNotebook -> insert_to_page( 1, 'Prima::Button', );
	$tabbedNotebook -> insert_to_page( 2,
			[ 'Prima::Button', bottom => 10  ],
			[ 'Prima::Button', bottom => 150 ],
		);
	$tabbedNotebook -> Notebook -> backColor( cl::Green );

	Prima->run;
}
&widget();
```
ウィジェットをウィンドウに合わせる必要がある。  
<https://metacpan.org/dist/Prima/view/pod/Prima/Widget/pack.pod>  


<a name="practicalusePrimaOutlines"></a>
### Perl/Primaのツリービューウィジェット
<https://metacpan.org/pod/Prima::Outlines>  

ツリー表示するウィジェット。  

以下プログラム例）
```perl
use Prima qw(Application Outlines);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#		text => 'タイトル',
	#	);

	my $stringOutline = Prima::StringOutline -> new(
			items => [
					[ 'Simple item' ],
					[ 'Embedded items', [['#1'], ['#2']]],
				],
		);
	$stringOutline -> expand_all;

	Prima->run;
}
&widget();
```
TODO: [ ] "Prima::DirectoryOutline"について調べる。  


<a name="practicalusePrimaPodView"></a>
### Perl/PrimaのPODブラウザウィジェット
<https://metacpan.org/pod/Prima::PodView>  

[perlpod](https://metacpan.org/pod/perlpod)コンテンツビューアウィジェット。  

以下プログラム例）
```perl
use Prima qw(Application PodView);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#		text => 'タイトル',
	#	);

	my $window = Prima::MainWindow-> new;
	my $podview = $window-> insert( 'Prima::PodView',
			pack => {
					fill => 'both',
					expand => 1,
				}
		);
	$podview-> open_read;
	$podview-> read("=head1 NAME\n\nI'm also a pod!\n\n");
	$podview-> close_read;

	Prima->run;
}
&widget();
```
日本語表示するのはしんどいと思う。  


<a name="practicalusePrimaScrollBar"></a>
### Perl/Primaのスクロールバー
<https://metacpan.org/pod/Prima::ScrollBar>  
<https://metacpan.org/pod/Prima::Widget::ScrollWidget>  

標準的な垂直スクロールバーと水平スクロールバーを実装します。

以下プログラム例）
```perl
use Prima qw(Application ScrollBar);

sub widget() {
	my $window = Prima::MainWindow->new(
			text => decode('utf8', 'タイトル'),
		);

	my $ScrollBar = $window -> insert( ScrollBar =>
			width => 280,
			left => 10,
			bottom => 50,
			onChange => sub {
					$window -> text( $_[0] -> value);	←☆タイトルバーにスクロール位置を表示する。
				},
		);

	Prima->run;
}
&widget();
```
スクロールバーより、スクロールウィジェットを使うことが効率的にはいいだろう。  

**スクロールバー**：独立しているため、他のウィジェットと連携するにはすべてコーディングする必要がある。  
**スクロールウィジェット**：他のウィジェットを乗せることで連動する。  

TODO: [ ] 小さいプログラム作成として、スクロールバー及びスクロールウィジェットの使い分けを調べる。  
TODO: [ ] 小さいプログラム作成のスクロールウィジェットのスクロール範囲について調べる(カレンダの年月が表示されない)。  
TODO: [ ] 小さいプログラム作成のスクロールウィジェットのスクロール挙動について調べる(スクロール挙動がメインウィンドウに反映されない)。  


<a name="practicalusePrimaSliders"></a>
### Perl/Primaのスライディングバー・スピンボタン・ダイヤルウィジェットなど
<https://metacpan.org/pod/Prima::Sliders>  

整数値を入力または出力する、互いに関連性のないウィジェットクラスのセットが含まれているようだが、どういうこと？  

以下クラス群）
```perl
Prima::AbstractSpinButton
        Prima::SpinButton
        Prima::AltSpinButton
Prima::SpinEdit
Prima::Gauge
Prima::PrigressBar
Prima::AbstractSlider
        Prima::Slider
        Prima::CircularSlider
```
TODO: [ ] 上記のクラスを使ったプログラム例を作成する。  


<a name="practicalusePrimaTextView"></a>
### Perl/Primaのリッチテキストブラウザウィジェット
<https://metacpan.org/pod/Prima::TextView>  

書式設定されたテキスト・テキストのスクロール・文字列選択などを提供する読み取り専用テキストビューア。  

以下プログラム例）
```perl
use Prima qw(Application TextView);

sub widget() {
	#my $window = Prima::MainWindow->new(
	#		text => 'タイトル',
	#	);

	my $textView = Prima::TextView -> new(
			text    => 'Hello from TextView!',
			size    => [ 300, 200 ],
		);

	my $tb = tb::block_create();
	my $text_width_px = $textView -> get_text_width($textView -> text);
	my $font_height_px = $textView -> font -> height;
	$tb -> [tb::BLK_WIDTH]  = $text_width_px;
	$tb -> [tb::BLK_HEIGHT] = $font_height_px;
	$tb -> [tb::BLK_BACKCOLOR] = cl::Back;
	$tb -> [tb::BLK_FONT_SIZE] = int($font_height_px) + tb::F_HEIGHT;
	push @$tb, tb::text(0, length($textView -> text), $text_width_px);

	$textView -> {blocks} = [$tb];
	$textView -> recalc_ymap;

	#$textView -> paneSize($text_width_px, $font_height_px);

	Prima->run;
}
&widget();
```
失敗内容は、~~文字入力を受け付けてくれない~~。  
読み取り専用のはず。  
~~失敗理由は、リッチテキストブラウザウィジェットをメインウィンドウ扱いしたことだろう~~。  
~~しかし、[テキストデータ入力ウィジェット](#practicalusePrimaInputLine)では大丈夫だったため、別の原因があるのかもしれない~~。  
かなり煩わしい手間を掛けなければ文字列を表示させられないため、使う機会はないと思う。  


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
