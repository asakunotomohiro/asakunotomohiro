# makefile作成作業で得た知見をすべてここにメモとして残す。

[個人メモ(総合的な優先度の高いメモ)](#memo99999)  


## 参考URL
[江添亮のC++入門(2018-02-27)](https://ezoeryou.github.io/cpp-intro/)の[Make: ビルドシステム](https://ezoeryou.github.io/cpp-intro/#make-ビルドシステム)  

* 参考にするか分からないが、とりあえず`makefile`で検索を掛けたら出てきたため、いったん保存の意味で以下に残しておく。  
[東京大学情報基盤センタースーパーコンピューティング部門](https://www.cc.u-tokyo.ac.jp)の[makefile 入門](https://www.cc.u-tokyo.ac.jp/public/VOL6/No5/make-nyuumon.pdf)  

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

<a id="cplusplusEzoeIntroductionTwocontents"></a>
2. 章 [C++の実行](#cplusplusEzoeIntroductionEbook10002)  
   1. [Make: ビルドシステム](#cplusplusEzoeIntroductionEbook12001)  
   1. [コンパイルと実行のまとめ](#cplusplusEzoeIntroductionEbook12002)  
   1. [依存関係を解決するビルドシステム](#cplusplusEzoeIntroductionEbook12003)  
   1. [依存関係を記述するルール](#cplusplusEzoeIntroductionEbook12004)  
   1. [コメント](#cplusplusEzoeIntroductionEbook12005)  
   1. [変数](#cplusplusEzoeIntroductionEbook12006)  
   1. [自動変数](#cplusplusEzoeIntroductionEbook12007)  
   1. [$@ ターゲット](#cplusplusEzoeIntroductionEbook12008)  
   1. [$< 最初の事前要件](#cplusplusEzoeIntroductionEbook12009)  
   1. [$^ すべての事前要件](#cplusplusEzoeIntroductionEbook12010)  
   1. [自動変数の組み合わせ](#cplusplusEzoeIntroductionEbook12011)  
   1. [PHONYターゲット](#cplusplusEzoeIntroductionEbook12012)  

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

1. [個人メモ](#memo1999)  

---

<!-- 目次部分(リンクになるところ) -->
<a id="makefileOreilly20131012contents"></a>
### [make 改訂版-目次](#makefileOreilly9784900900608)
* [make 改訂版復刊にむけて](#makefileOreilly19970701)  
* [序文](#makefileOreilly29970701)  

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

* [索引](#makefileOreilly39970701)  
* [個人メモ](#memo2999)  

---
## 3冊目以降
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
## ーーー　上位、後ろの章になり、下側に若い章が来る。  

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
#### コンパイルと実行のまとめ


<a id="cplusplusEzoeIntroductionEbook12003"></a>
#### 依存関係を解決するビルドシステム


<a id="cplusplusEzoeIntroductionEbook12004"></a>
#### 依存関係を記述するルール


<a id="cplusplusEzoeIntroductionEbook12005"></a>
#### コメント


<a id="cplusplusEzoeIntroductionEbook12006"></a>
#### 変数


<a id="cplusplusEzoeIntroductionEbook12007"></a>
#### 自動変数


<a id="cplusplusEzoeIntroductionEbook12008"></a>
#### $@ ターゲット


<a id="cplusplusEzoeIntroductionEbook12009"></a>
#### $< 最初の事前要件


<a id="cplusplusEzoeIntroductionEbook12010"></a>
#### $^ すべての事前要件


<a id="cplusplusEzoeIntroductionEbook12011"></a>
#### 自動変数の組み合わせ


<a id="cplusplusEzoeIntroductionEbook12012"></a>
#### PHONYターゲット


<a id="memo1999"></a>
### 個人メモ


---
<a name="makefileOreilly9784900900608"></a>
## 書籍：**make 改訂版** (A nutshell handbook)  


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


<a id="makefileOreilly10002"></a>
### マクロ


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
ーーー 最終行 ーーー
<!-- vim:set ts=4 sts=4 sw=4 tw=0: -->
