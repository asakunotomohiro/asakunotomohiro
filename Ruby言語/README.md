# Ruby言語
ここは、プログラミング言語の[Ruby言語](https://www.ruby-lang.org/ja/)を勉強するブランチになる。  


<a name="algorithmHowToUseTheBranch"></a>
## ブランチの利用方法


<a name="algorithmHowToStudy"></a>
## 勉強方法
何も無いため、[公式ページ](https://www.ruby-lang.org/ja/documentation/)を使うしかないのかな。  


<a name="algorithmDevelopmentEnvironment"></a>
## 開発環境
Macvimを使う予定。  


<a name="algorithmTextbookLearnedinPythonBook"></a>
## 「[Pythonで学ぶアルゴリズムの教科書](https://book.impress.co.jp/books/1120101024)」
本の概要。  
> エンジニアの基礎体力を身につける  


<a name="algorithmCheckTheStatusOfTheActualWorkingEnvironment"></a>
## 実際に作業する環境の状況確認

* 勉強環境。  
  * 勉強環境のコンパイルバージョン：`ruby 3.0.2p107`  
```terminal
$ ruby --version
ruby 3.0.2p107 (2021-07-07 revision 0db68f0233) [x86_64-darwin18]
$
```

  * プログラムファイルの拡張子：`*.rb`  
  * 実行方式：[インタプリタ言語](https://docs.ruby-lang.org/ja/3.0.0/doc/spec=2fintro.html)  
  * 標準の文字コード(プログラムファイル)：  
　　例）UTF-8(今時はこれに統一されている？)。  
  * 文字コードの扱い：
　　例）UTF-8・Unicode  
  * 文字区切り(行末記号)：[改行(行を続ける場合はセミコロン(`;`)区切り)](https://docs.ruby-lang.org/ja/3.0.0/doc/spec=2fprogram.html)  
  * インデント：フリーフォーマット？  
  * 標準の出力関数：`print`  
  * 標準のフォーマット関数：？  
　　例）`printf`など。
　　※必須記入項目ではなく、勉強途中での記載でも可とする。  
  * 単数行コメント方法：`//`  
  * 複数行コメント方法：ない？  


<a name="algorithmHelloWorld"></a>
### ハローワールドプログラム
1行で完結する。  

```ruby
print "hello world!\n"	# hello world!
```


以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 expandtab: -->
