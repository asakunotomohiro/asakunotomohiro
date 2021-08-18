# 自動コンパイル作業で得た知見をすべてここにメモを残す。

[個人メモ(総合的な優先度の高いメモ)](#memo99999)  

## 現在の自動コンパイル方法

* makefile  
何十年も昔から存在する`makefile`による自動化を勉強する。  
令和の時代になったのだから他の仕組みあるよね？  


## 参考URL
参考にするか分からないが、とりあえず`makefile`で検索を掛けたら出てきたため、いったん保存の意味で以下に残しておく。  

[江添亮のC++入門(2018-02-27)](https://ezoeryou.github.io/cpp-intro/)の[Make: ビルドシステム](https://ezoeryou.github.io/cpp-intro/#make-ビルドシステム)  
[東京大学情報基盤センタースーパーコンピューティング部門](https://www.cc.u-tokyo.ac.jp)の[makefile 入門](https://www.cc.u-tokyo.ac.jp/public/VOL6/No5/make-nyuumon.pdf)  

## 参考書籍(1冊目)。
書籍：江添亮のC++入門  
ISBN：978-4048930710  
ASIN：B07YXNM1Z3  
著者：江添 亮  
発行：2019/9/20 発売日  
出版社：KADOKAWA  
関連先URL：<https://www.kadokawa.co.jp/product/301908000774/>  
形式：B5変形判(単行本)  

<!-- 目次部分(リンクになるところ) -->
## 目次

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
1. 上記。  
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

## 参考書籍(2冊目)。
書籍：make 改訂版 (A nutshell handbook)  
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

<!-- 目次部分(リンクになるところ) -->
### 目次
make 改訂版復刊にむけて
序文

1章　簡単なメイクファイルを書く
　　　1.1　メイクファイル
　　　1.2　依存関係のチェック
      1.3　構築作業の最小化
      1.4　makeの実行
      1.5　メイクファイルの文法の基礎

2章　マクロ
      2.1　文法
      2.2　あらかじめ定義されているマクロ
      2.3　コマンドラインでのマクロ定義
      2.4　シェル変数
      2.5　マクロ参照の優先順位
      2.6　マクロ文字列の置換
      2.7　ターゲットやコンポーネントを表わす内部マクロ

3章　サフィックスルール
      3.1　What is サフィックスルール？
        3.1.1　コマンドへのオプション
        3.1.2　サフィックスルール用の内部マクロ
      3.2　サフィックスルールでサポートされるコマンド　
        3.2.1　 Fortran とPascal
        3.2.2   SCCS と RCS
          3.2.2.1　チルダ (~)規則
          3.2.2.2　サポートされるソースファイルの種類
          3.2.2.3　RCS用の改良
        3.2.3　ライブラリ　（アーカイブ）
        3.2.4　カッコで囲む
        3.2.5　ライブラリを使った例
        3.2.6　ライブラリの保守
        3.2.7　ダブルコロン
        3.2.8　lex と yacc
        3.2.9　サフィックスのないファイル
      3.3　デフォルトルールを調べる
        3.3.1　画面に表示する
        3.3.2　何が出力されるか
          3.3.2.1　マクロ定義
          3.3.2.2　ターゲット
          3.3.2.3　サフィックスルール
      3.4　.SUFFIXESと優先順位
      3.5　独自のサフィックスルールを作る
        3.5.1　特殊なプロジェクト用のメイクファイル
          3.5.1.1　状況設定
          3.5.1.2　メイクファイル
          3.5.1.3　新しいサフィックス
          3.5.1.4　サフィックスルール
          3.5.1.5　プロジェクト固有の部分
          3.5.1.6　直接プリントするための変更
       3.5.2　ルールを無効にする
       3.5.3　デフォルトルールとの衝突

4章　コマンド
       4.1　ファイル名パターンマッチング
       4.2　改行の影響
       4.3　エラーと終了コード
       4.4　どのシェルを使うか？
       4.5　パス名と保護

5章　プロジェクト管理
       5.1　ダミーターゲット
       5.2　ディレクトリにまたがったmakeの再帰呼び出し
       5.3　再帰makeを使う上絵での秘訣
       5.4　複数のディレクトリえを活用するためのテクニック
         5.4.1　内部マクロのディレクトリ部
         5.4.2　ビューパス（VPATHマクロ）
       5.5　コンパイラオプションと#ifdef命令
         5.5.1　強制的な再構築
         5.5.2　ファイル名によるバージョン管理
         5.5.3　ディレクトリによるバージョン管理
         5.5.4　サフィックスルールによるバージョン管理
       5.6　ヘッダファイル
       5.7　共有定義 (include 命令)
       5.8　分散ファイルとNFS の問題

６章　コマンドラインオプションと特殊なターゲット
       6.1　メイクファイルの名前
       6.2　状況表示とデバック
       6.3　エラーの発生とファイルの消去
       6.4　MAKEFLAGSマクロ
       6.5　デフォルトの設定に影響を与えるその他の機能

７章　トラブルシューティング
       7.1　構築作業のデバック（-d オプション）
       7.2　Syntax Error（文法エラー）
       7.3　Don't Know How to Make （構築方法が規定されていない）
       7.4　Target Up to Date （ターゲットは最新である）
       7.5　Command Not Found or Cannot Load （コマンドが実行されない）
       7.6　複数行コマンドの文法エラー
       7.7　矛盾のある依存関係行、重複しているコマンド行
       7.8　認識されないマクロ
       7.9　デフォルトルールが無視される場合

付録A　クイックリファレンス
       A.1　コマンドライン
       A.2　メイクファイルの文法
         A.2.1　依存関係行
         A.2.2　サフィックスルール
         A.2.3　コマンド行
         A.2.4　マクロ定義
         A.2.5　インクルード命令
       A.3　マクロ
         A.3.1　内部マクロ
         A.3.2　マクロ修飾子
         A.3.3　マクロ文字列置換
         A.3.4　特別な意味を持つマクロ
       A.4　特殊なターゲット

付録B　make 拡張
       B.1　mk と nmake
       B.2　GNU make
       B.3　imake
       B.4　makedepend
       B.5　shape
       B.6　並列分散実行機能

付録C　機能の違い
       C.1　背景
       C.2　相違点の一覧
       C.3　機能のテスト
         C.3.1　マクロ文字列置換
         C.3.2　ファイル名、ディレクトリ名の切り出し
         C.3.3　ライブラリのためのカッコを使った指定
         C.3.4　単一サフィックスルールと .sh ルール
         C.3.5　デフォルトのシェル
         C.3.6　MAkEマクロとMAKEFLAGSマクロ
         C.3.7　include 命令
         C.3.8　VPATH

索引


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
### 個人メモ(総合的な優先度の高いメモ)

---
## 書籍：**江添亮のC++入門**  

<a id=""></a>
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
## 書籍：**make 改訂版** (A nutshell handbook)  




ーーー 最終行 ーーー
<!-- vim:set ts=4 sts=4 sw=4 tw=0: -->
