# Java言語
ここは、プログラミング言語のJava言語を勉強するブランチになる。  


<a name="algorithmHowToUseTheBranch"></a>
## ブランチの利用方法
アルゴリズムの勉強用プログラミング言語の一つ。  
ここのブランチは、書籍のアルゴリズムを勉強するのに使う。  
また、具体的なアルゴリズムの種類は、下記書籍の[目次チャプター](#algorithmTextbookLearnedinPythonContents)に限定する。  
※そして、チャプターごとにブランチを分けていく。  


<a name="algorithmHowToStudy"></a>
## 勉強方法
オラクルの[Javaサイト](https://education.oracle.com/ja/java/java/pFamily_48)では勉強しづらい。  

以下のサイトを参考にする。  
* [Javaチュートリアル](https://docs.oracle.com/cd/E26537_01/tutorial/)  

全体的に、Pythonのアルゴリズムの勉強を今回のJavaに流用するため、ネットを駆使するしか無いように思う。  
Java難しい(他のもだけど)。  

[個人メモ](#memo99999)  


<a name="algorithmDevelopmentEnvironment"></a>
## 開発環境
本当に基本的な部分のみ`MacVim`を使うことになるだろう(自動補完がうまく働かなければ普通にIDEを使う)。  
ある程度規模が大きくなった時に、`Visual Studio Code(VSCode)`に移行する。  
それとも`Eclipse`を使う？  
できる限り`MacVim`を使うつもりだが。  


<a name="algorithmCheckTheStatusOfTheActualWorkingEnvironment"></a>
<details><summary>実際に作業する環境の状況確認</summary>

* 勉強環境。  
  * 勉強環境のコンパイルバージョン：javac 17  
```terminal
$ javac --version
javac 20
$ java --version
openjdk 20 2023-03-21
OpenJDK Runtime Environment Homebrew (build 20)
OpenJDK 64-Bit Server VM Homebrew (build 20, mixed mode, sharing)
$
```
今回のアルゴリズムの勉強以降このバージョンを~~使う~~。  
※それまでは、openjdk16とOracleVer13を使っていた。  
Homebrew管理では、勝手にバージョンが上がるため、その都度変化があり、ここに記録付けできない。  
```terminal
$ /usr/libexec/java_home -V
Matching Java Virtual Machines (1):
    20 (arm64) "Homebrew" - "OpenJDK 20" /opt/homebrew/Cellar/openjdk/20/libexec/openjdk.jdk/Contents/Home
/opt/homebrew/Cellar/openjdk/20/libexec/openjdk.jdk/Contents/Home
$
```

  * プログラムファイルの拡張子：`*.java`  
  * 実行方式：コンパイラ方式  
  * 標準の文字コード(プログラムファイル)：UTF-8(BOMなし)  
    文字コード指定のコンパイル方法：`javac -encoding UTF-8 [ソースファイル名]`  
    文字コード指定のコンパイル方法：`javac -sjis UTF-8 [ソースファイル名]`  
  * 文字コードの扱い：
　　例）UTF-8・Unicode  
  * 文字区切り(行末記号)：セミコロン`;`  
  * インデント：フリーフォーマット  
  * 標準の出力関数：`System.out.println`・`System.out.print`  
  * 標準のフォーマット関数：`System.out.printf`  
　　※必須記入項目ではなく、勉強途中での記載でも可とする。  
  * 単数行コメント方法：`//`  
  * 複数行コメント方法：`/* ～ */`  
  * javadocと言われるドキュメント自動生成のコメント方法：`/** ～ */`  


<a name="algorithmHelloWorld"></a>
### ハローワールドプログラム
以下、ハローワールドプログラム。
```java
class helloWorld {
	public static void main(String[] args){
		System.out.println("hello World.");
	}
}
```
インポート文がなくても色々使える。  

<details><summary>実際の作業記録。</summary>

以下、コンパイル方法(及び実行)。
```terminal
$ javac helloWorld.java	←☆コンパイル実施。
$ ll
total 24
-rw-r--r--   1 hogebar  staff   426  8 21 16:16 helloWorld.class	←☆コンパイルでの生成ファイル。
drwxr-xr-x  10 hogebar  staff   320  8 21 16:13 基礎知識用の勉強/
-rw-r--r--   1 hogebar  staff   103  8 21 16:11 helloWorld.java
-rw-r--r--   1 hogebar  staff  3221  8 21 16:11 README.md
$ chmod 744 ./helloWorld.class	←☆実行権限を付与する。
$ java helloWorld	←☆コンパイル結果の実行ファイルを実行する。
hello World.
$
```
※クラス名とファイル名は同じ必要がある。  

以下、コンパイルせずに実行(他ファイル参照ない場合に有効)。
```terminal
$ ll
total 16
drwxr-xr-x  10 hogebar  staff   320  8 21 16:18 基礎知識用の勉強/
-rw-r--r--@  1 hogebar  staff   103  8 21 16:11 helloWorld.java
-rw-r--r--   1 hogebar  staff  3221  8 21 16:11 README.md
$ java helloWorld.java	←☆プログラムファイルそのものを実行する。
hello World.
$ ll	←☆クラスファイルなどの余分なものは生成されていない。
total 16
drwxr-xr-x  10 hogebar  staff   320  8 21 16:18 基礎知識用の勉強/
-rw-r--r--@  1 hogebar  staff   103  8 21 16:11 helloWorld.java
-rw-r--r--   1 hogebar  staff  3221  8 21 16:11 README.md
$
```

</details>

<a name="algorithmGUIHelloWorld"></a>
### GUI版ハローワールドプログラム
[GUI/Swing版](#practicaluseGUIJavaSwing)のハローワールド。  

以下、そのプログラム。
```java
import javax.swing.*;	// 何を使っているのか分からない。

class guiHelloWorld {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI版 Hello World." );	// JFrameを使う(ウィンドウのタイトルバーに表示する)。

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}
```
CUIと違い、GUIはそれなりにインポート作業が必須になる。  
しかし、個別呼び出しする知識がないため、すべてを取り込むという・・・(これから頑張ろう)。  


#### 一連のコンパイルから実行までの流れ
実行の流れを示すよりは、命名規則もどきの説明。  

* 以下、手順  
  1. ソースファイル名：[クラス名].java  
  1. コンパイル実施：javac [ソースファイル名]  
  1. 生成されるクラス名：[クラス名].class  
  1. 実行方法：java [クラス名]  

* 文字コード指定のコンパイル方法  
  様式：`javac -encoding [文字コード] [ソースファイル名]`  
  例）`javac -encoding UTF-8 hoge.java`  

</details>


<a name="algorithmTextbookLearnedinPythonBook"></a>
## 「[Pythonで学ぶアルゴリズムの教科書](https://book.impress.co.jp/books/1120101024)」
本の概要。  
> エンジニアの基礎体力を身につける  

<details><summary>基礎知識5種類の項目</summary>

※プログラミングに使う基礎知識を統一する(簡単に済ませられる量に絞り込む)。  
* 基礎知識5種類  
  * [x] [変数](#variable変数sub)  
  * [x] [配列](#arrangement配列sub)  
  * [x] [条件分岐](#Conditional条件分岐sub)  
  * [x] [繰り返し](#repetition繰り返しsub)  
  * [x] [関数](#function関数sub)  
    今回メソッドを関数と呼ぶ。  

</details>

<a name="algorithmTextbookLearnedinPythonContents"></a>
* [アルゴリズム勉強目次](#algorithmTextbookLearnedinPython)  
  * [x] Chapter 1 プログラミングの基礎知識  
    現時点で完了している(上記の基礎知識5種類として)。  
  * [x] [Chapter 2 プログラミングの力を養う](#algorithmTextbookLearnedinPythonChapter2)  
  * [ ] [Chapter 3 データ構造を学ぶ](#algorithmTextbookLearnedinPythonChapter3)  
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
基礎知識5種類の勉強は、アルゴリズムの勉強用に特化していたが、この部分は、通常開発ができる範囲に手を出す。  

* 基礎知識5種類の範囲を広げる  
  * [ ] [変数](#practicaluseVariable変数)  
  * [ ] [配列](#practicaluseArrangement配列)  
  * [ ] [条件分岐](#practicaluseConditional条件分岐)  
  * [ ] [繰り返し](#practicaluseRepetition繰り返し)  
  * [ ] [関数](#practicaluseFunction関数)  

* 応用知識  
  * [ ] [GUI開発Swing](#practicaluseGUIJavaSwing)  
  * [ ] [オブジェクト指向](#practicaluseObjectorientation)  
  * [ ] [デザインパターン](#practicaluseDesignpattern)  

<a name="rangeOtherThanBasicKnowledge"></a>
### 基礎知識5種類の勉強範囲を広げる。

<a name="appliedknowledge"></a>
## 応用知識
基礎知識5種類だけではアルゴリズムの勉強に足りない部分が発生したため、ちょっとだけ手を広げて勉強した。  

<a name="practicaluseGUIJavaSwing"></a>
<details><summary>応用知識-Java/Swing(GUI)</summary>

[Eclipse](https://www.eclipse.org/downloads/)を使う場合、プラグイン導入が必要になる。  
Appleシリコン向け(と思う)：**Download AArch64**  

オラクルの[Swing](https://docs.oracle.com/javase/jp/7/api/javax/swing/package-summary.html)仕様書。  

<details><summary>Eclipseへのプラグイン導入手順。</summary>

* プラグインの導入手順  
  1. Eclipse本体のメニューから**Help---\>Eclipse Marketplace...を選ぶ。  
  1. マーケットプレイス画面の**Find**の右側に**windowbuilder**を入力後に検索する。  
  1. 2種類のうちの**WindowBuilder Current**を選ぶ(**Install**ボタンクリック)。  
  1. 次の画面にて、**Confirm**ボタンクリック。  
  1. ライセンスに同意する。  
     Eclipse本体右下に、進捗バーが出てくる(100%になるまで待つ)。  
  1. 導入完了。  
  1. Eclipse本体を再起動する(**Restart Now**ボタンクリック)。  

以下、WindowBuilderプラグインの説明(ピリオドで勝手に改行した)。
```text
WindowBuilder is composed of SWT Designer and Swing Designer and makes it very easy to create Java GUI applications without spending a lot of time writing code.
Use the WYSIWYG visual designer and layout tools to create simple forms to complex windows; the Java code will be generated for you.
Easily add controls using drag-and-drop, add event handlers to your controls, change various properties of controls using a property editor, internationalize your app, and much more.

Ask your questions here: https://github.com/eclipse/windowbuilder/discussions
```
2種類あるうちのもう一つが**Nightly Build**版になり、こちらは早期アクセス版になるため、私の手に負えず、導入見送り。  

<details><summary>cleanオプション付き手動再起動方法。</summary>

以下、クリーン起動作業。
```terminal
$ pwd	←☆インストール場所。
/Users/asakunotomohiro/eclipse/java-2023-03/Eclipse.app/Contents/MacOS
$ ll
total 152
-rwxr-xr-x  1 asakunotomohiro  staff  75344  3  9 16:05 eclipse*
$ ./eclipse -clean	←☆クリーン起動実施。
[MacOS] $ ./eclipse -clean
WARNING: Using incubator modules: jdk.incubator.concurrent, jdk.incubator.vector
21:19:13.988 [main] DEBUG org.eclipse.m2e.core.internal.project.registry.ProjectRegistryRefreshJob - Queued refresh request: [/swingTest/pom.xml]


 ______                        _
(____  \                      (_)
 ____)  ) _   _   ____  ____   _  ____    ____  _ _ _  _____  _   _  _____
|  __  ( | | | | / ___)|  _ \ | ||  _ \  / _  || | | |(____ || | | || ___ |
| |__)  )| |_| || |    | | | || || | | |( (_| || | | |/ ___ | \ V / | ____|
|______/ |____/ |_|    |_| |_||_||_| |_| \___ | \___/ \_____|  \_/  |_____)
                                        (_____|

2023-04-16 09:19:16.200 [main] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:354) - No custom properties found for file burningwave.static.properties
2023-04-16 09:19:16.200 [main] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:356) - Instantiated org.burningwave.core.SimpleManagedLoggerRepository
2023-04-16 09:19:16.202 [main] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:357) -

    Configuration values for static components:

        background-executor.all-tasks-monitoring.enabled=\
            true
        background-executor.all-tasks-monitoring.interval=\
            30000
        background-executor.all-tasks-monitoring.logger.enabled=\
            false
        background-executor.all-tasks-monitoring.minimum-elapsed-time-to-consider-a-task-as-probable-dead-locked=\
            300000
        background-executor.all-tasks-monitoring.probable-dead-locked-tasks-handling.policy=\
            log only
        background-executor.queued-task-executor[0].name=\
            Low priority tasks
        background-executor.queued-task-executor[0].priority=\
            1
        background-executor.queued-task-executor[1].name=\
            Normal priority tasks
        background-executor.queued-task-executor[1].priority=\
            5
        background-executor.queued-task-executor[2].name=\
            High priority tasks
        background-executor.queued-task-executor[2].priority=\
            10
        background-executor.task-creation-tracking.enabled=\
            ${background-executor.all-tasks-monitoring.enabled}
        banner.file=\
            org/burningwave/banner.bwb
        banner.hide=\
            false
        buffer-handler.default-allocation-mode=\
            ByteBuffer::allocateDirect
        buffer-handler.default-buffer-size=\
            1024
        group-name-for-named-elements=\
            Burningwave
        iterable-object-helper.default-values-separator=\
            ;
        iterable-object-helper.parallel-iteration.applicability.default-minimum-collection-size=\
            2
        iterable-object-helper.parallel-iteration.applicability.max-runtime-thread-count-threshold=\
            autodetect
        iterable-object-helper.parallel-iteration.applicability.output-collection-enabled-types=\
            java.util.concurrent.ConcurrentHashMap$CollectionView;\
            java.util.Collections$SynchronizedCollection;\
            java.util.concurrent.CopyOnWriteArrayList;\
            java.util.concurrent.CopyOnWriteArraySet;\
            java.util.concurrent.BlockingQueue;\
            java.util.concurrent.ConcurrentSkipListSet;\
            java.util.concurrent.ConcurrentSkipListMap$EntrySet;\
            java.util.concurrent.ConcurrentSkipListMap$KeySet;\
            java.util.concurrent.ConcurrentSkipListMap$Values;
        jvm.driver.init=\
            false
        managed-logger.repository=\
            autodetect
        managed-logger.repository.enabled=\
            true
        managed-logger.repository.logging.warn.disabled-for=\
            org.burningwave.core.assembler.ComponentContainer$ClassLoader;\
            org.burningwave.core.classes.MemoryClassLoader;\
            org.burningwave.core.classes.PathScannerClassLoader;
        modules.export-all-to-all=\
            true
        resource-releaser.enabled=\
            true
        synchronizer.all-threads-monitoring.enabled=\
            false
        synchronizer.all-threads-monitoring.interval=\
            90000
        thread-supplier.default-daemon-flag-value=\
            true
        thread-supplier.default-thread-priority=\
            5
        thread-supplier.max-detached-thread-count=\
            ${thread-supplier.max-poolable-thread-count}
        thread-supplier.max-detached-thread-count.elapsed-time-threshold-from-last-increase-for-gradual-decreasing-to-initial-value=\
            30000
        thread-supplier.max-detached-thread-count.increasing-step=\
            autodetect
        thread-supplier.max-poolable-thread-count=\
            autodetect
        thread-supplier.poolable-thread-request-timeout=\
            6000


2023-04-16 09:19:16.204 [main] - org.burningwave.core.jvm.BufferHandler - (BufferHandler.java:127) - default buffer size: 1024 bytes
2023-04-16 09:19:16.204 [main] - org.burningwave.core.jvm.BufferHandler - (BufferHandler.java:141) - default allocation mode: ByteBuffer::allocateDirect
2023-04-16 09:19:16.206 [main] - org.burningwave.core.Cache - (Cache.java:76) - Building cache
2023-04-16 09:19:16.216 [main] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:432) - org.burningwave.core.assembler.StaticComponentContainer initialized in 0.056345833 seconds
jdk.internal.loader.ClassLoaders$PlatformClassLoader@8b329ae instantiated
2023-04-16 09:19:58.065 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:380) - ... Waiting for all tasks ending
2023-04-16 09:19:58.066 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:386) - Closing all component containers
2023-04-16 09:19:58.067 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:392) - Closing FileSystemHelper
2023-04-16 09:19:58.067 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:398) - ... Waiting for all tasks ending before shutting down the BackgroundExecutor
2023-04-16 09:19:58.067 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:403) - Shutting down BackgroundExecutor
2023-04-16 09:19:58.067 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:409) - Stopping all threads monitoring thread
2023-04-16 09:19:58.067 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:414) - Closing ThreadHolder
2023-04-16 09:19:58.068 [Burningwave - Resource releaser] - org.burningwave.core.assembler.StaticComponentContainer - (StaticComponentContainer.java:419) - Shutting down ThreadSupplier
$
```
再起動後、有効になっている。  
しかし、私のGUI開発プログラムを認識してくれない(swingインポートが有効化されず、エラーになる)。  

書籍名：JavaGUIプログラミング JavaSE6対応 Vol.1  
今のところこれ1冊で今後勉強していこうと思っている。  

書籍名：Java GUIプログラミング―Swingを使った今どきのアプリ開発  
使う予定はないかなと思っている(内容はそこまで変わらないと思っているため)。  

</details>

プロジェクトごとにLibrariesのPath(Classpathなど？)を変更する必要があるようだ。  

* クラスPathの正しく紐付ける手順  
  1. プロジェクトを右クリック。  
  1. **Properties**を選ぶ。  
  1. 左ペインから**Java Build Path**を選ぶ。  
  1. **Libraries**タブを開く。  
  1. **Classpath**を変更する。  
     * **Workspace default JRE(Home)**を選ぶ。  
  1. **Apply**ボタン後に画面を閉じる。  
  1. クラスPathが紐付き、コンパイルできる(はず)。  
     ※この手順でできない場合、他のやり方を模索する必要がある。  

</details>

※Swingは、マルチスレッドで動作するように作られていない(ゆえに、処理時間が長くなる処理は避けねばならぬ)。  

<a name="practicaluseGUIJavaSwing1Chapter"></a>
#### 第1章 ウィンドウ（JFrame）  
基本的にウィンドウは、終了ボタン(macでは左上の赤い○)からは完全に終了しない。  

以下は、[プログラム](#algorithmGUIHelloWorld)起動直後のプロセス。
```terminal
$ ps -ef | grep gui
(standard input):645:  501 15653 15622   0  2:41PM ??         0:00.83 /usr/bin/java -cp /Users/asakunotomohiro/study勉強用Githubリポジトリ/Java言語 guiHelloWorld
(standard input):815:  501 15680 15658   0  2:42PM ttys021    0:00.00 grep --color=always -EHin gui
$
```
終了ボタンだけでは、javaのバーチャルマシン(VM)が起動したままになるため、プロセスが消えることはない。  

以下、完全にプログラムを終了したときのプロセス。
```terminal
$ ps -ef | grep gui
(standard input):815:  501 15698 15658   0  2:42PM ttys021    0:00.00 grep --color=always -EHin gui
$
```

Swingの標準ではプログラム本体まで終了することはできないが、挙動を変えるメソッド(**setDefaultCloseOperation**)が用意されている。  

|挙動変更引数|動作|
|------------|----|
|**JFrame.DO_NOTHING_ON_CLOSE**|何もしない(AWTのFrame同様)|
|**JFrame.HIDE_ON_CLOSE**|ウィンドウを隠す(Swingの標準挙動)|
|**JFrame.DISPOSE_ON_CLOSE**|ウィンドウ破棄後、アプリケーション終了|
|**JFrame.EXIT_ON_CLOSE**|ウィンドウ破棄後、アプリケーション終了|

下二つは同じ挙動に思えるが、どう違うのだろうか。  

<a name="practicaluseGUIJavaSwing1Chapter_actionSpecification"></a>
ウィンドウクローズの際の動作を指定する。  
以下、**DISPOSE_ON_CLOSE**引数の挙動確認用プログラム。
```terminal
import javax.swing.*;

class dispose_on_close挙動確認jframe {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI dispose_on_closeメソッド確認" );

		frame.setDefaultCloseOperation( JFrame.DISPOSE_ON_CLOSE );

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}
```
※終了直前に**WINDOW_CLOSED**イベント通知後にアプリケーション終了する。  
完全に終了するまで時間がかかる。  

ウィンドウクローズの際の動作を指定する。  
以下、**EXIT_ON_CLOSE**引数の挙動確認用プログラム。
```terminal
import javax.swing.*;

class exit_on_close挙動確認jframe {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI exit_on_closeメソッド確認" );

		frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}
```
※終了直前に**System.exit()**を呼び出し、アプリケーション終了する。  
そのため、一瞬で完全に終了する。  

<a name="practicaluseGUIJavaSwing1Chapter_onCloseEvent"></a>
ウィンドウクローズ時のイベント。  
以下、**EXIT_ON_CLOSE**引数と同等の挙動確認用プログラム。
```terminal
import java.awt.event.*;
import javax.swing.*;

class window_closingイベント挙動確認jframe {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI window_closingイベント挙動確認" );

		frame.addWindowListener( new WindowAdapter() {
			public void windowClosing( WindowEvent e ) {
                // ウィンドウの終了ボタンクリックにより、ここの処理が呼び出される。
				System.exit( 0 );	// プログラム終了処理。
			}
		});

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化
	}
}
```
こちらのほうが終了処理を細かく制御できる。  

<a name="practicaluseGUIJavaSwing1Chapter_exitConfirmationDialogBox"></a>
ウィンドウクローズ時の終了確認ダイアログボックス。  
以下、ウィンドウクローズ時のwindowClosingイベントを拡張し、**EXIT_ON_CLOSE**引数と同等の挙動確認用プログラムを広げる。
```terminal
import java.awt.event.*;
import javax.swing.*;

public class dialog_In_window_closingEvent4jframe extends JFrame {
	public static void main(String[] args){
		new dialog_In_window_closingEvent4jframe ( "GUI window_closingイベント挙動確認(ダイアログにて終了確認)" );
            // この引数値(文字列)がウィンドウのタイトルバーにそのまま表示される。
	}

	public dialog_In_window_closingEvent4jframe( String title ) {
		super( title );	// 今回作成したプログラムをスーパクラス(JFrame)と同じにしている。
                        //  第1引数は、ウィンドウのタイトルバーに表示する文字列。
		setDefaultCloseOperation( JFrame.DO_NOTHING_ON_CLOSE );	// ダイアログボックスで「いいえ」を選んだ場合、何もしないようにしている。
		addWindowListener( new WindowClosing() );	// 
		setSize( 400, 300 );	// ウィンドウの大きさ
		setVisible( true );	// ウィンドウの可視化
	}

	class WindowClosing extends WindowAdapter {
		public void windowClosing( WindowEvent e ) {
			int ans = JOptionPane.showConfirmDialog( dialog_In_window_closingEvent4jframe.this, "終了しますか？");	// 終了確認メッセージの出力。
			if( ans == JOptionPane.YES_OPTION ) {
                // 「はい」を選んだ場合の処理。
				System.exit( 0 );
			}
		}

	}
}
```
警告：**dialog_In_window_closingEvent4jframe.java|4 error| 警告:[serial] 直列化可能なクラスdialog_In_window_closingEvent4jframeには、serialVersionUIDが定義されていません**
この警告を消すために試行錯誤したが、解決せず(実行できないと思っていたが、警告なので一応動く)。  
クラス名の長さは無関係だった(とはいえ、長いのは迷惑だよね)。  

TODO: この警告が何かを調べること(解決したと思ったが、ルックアンドフィールにて発生)。  

<a name="practicaluseGUIJavaSwing1Chapter_iconize"></a>
JFrameのアイコン化として、2種類ある。  

* アイコン化。  
  * 通常(デフォルト)：`JFrame.NORMAL`  
  * アイコン化：`JFrame.ICONIFIED`  

以下、アイコン化のプログラム。
```java
import javax.swing.*;

class iconifiedアイコン化jframe {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI iconifiedアイコン化jframe" );
		frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		frame.setVisible( true );

		frame.setState( JFrame.ICONIFIED );	// アイコン化。
	}
}
```
これで、ウィンドウ(このプログラム)がタスクバーのなかに潜む(アイコン化する)。  

<a name="practicaluseGUIJavaSwing1Chapter_maximize"></a>
JFrameの最大化は、3種類ある。  

* 最大化。  
  * 水平方向に最大化：`JFrame.MAXIMIZED_HORIZ`  
  * 垂直方向に最大化：`JFrame.MAXIMIZED_VERT`  
  * 画面全体に最大化：`JFrame.MAXIMIZED_BOTH`  

また、上記3種類がすべてのOSで対応しているかは別問題になるため、別途調べる必要がある。  
`isFrameStateSupported`メソッドにて、対応可否が判断できる。  

以下、対応有無判断および最大化のプログラム。
```java
import javax.swing.*;
import java.awt.*;	// Toolkit用のインポート。

class maximized最大化jframe {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI maximized最大化jframe" );
		frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

		boolean maxframeHoriz = Toolkit.getDefaultToolkit().isFrameStateSupported( JFrame.MAXIMIZED_HORIZ );
		boolean maxframeVert = Toolkit.getDefaultToolkit().isFrameStateSupported( JFrame.MAXIMIZED_VERT );
		boolean maxframeBoth = Toolkit.getDefaultToolkit().isFrameStateSupported( JFrame.MAXIMIZED_BOTH );
		if( maxframeHoriz == true ) {
			System.out.println("水平方向に最大化はサポートあり。");
			frame.setExtendedState( JFrame.MAXIMIZED_HORIZ );
		}
		else if( maxframeVert == true ) {
			System.out.println("垂直方向に最大化はサポートあり。");
			frame.setExtendedState( JFrame.MAXIMIZED_VERT );
		}
		else if( maxframeBoth == true ) {
			System.out.println("画面全体に最大化はサポートあり。");	←☆私の環境ではこれが動いた(要は、上記2つは未対応)。
			frame.setExtendedState( JFrame.MAXIMIZED_BOTH );
		}
		else{
			System.out.println("不明なエラー。");
		}
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_eventandlistener"></a>
WindowEventと[WindowListener](https://docs.oracle.com/javase/jp/8/docs/api/java/awt/event/WindowListener.html)  
WindowEventは、ウィンドウの状態変化(ウィンドウの表示・閉じるなど)を通知する。  
別の言い方をするならば、アプリケーションの開始・終了を通知するとも表現できるため、メインウィンドウ(SwingではJFらめだけ)のみに関連したイベントである。  
※ウィンドウの大きさ変更は、[ComponentEvent](#practicaluseGUIJavaSwing1Chapter_componenteventandcomponentlistener)として通知される。  

WindowEvent発生後に、WindowListenerを実装しているクラスの対応メソッドが呼び出される。  
対応させるには、WindowEventのaddWindowListenerメソッドを使い、WindowListenerを実装しているクラスのインスタンスを登録する。  

|WindowEvent|WindowListenerメソッド|説明|備考|
|-----------|----------------------|----|----|
|WINDOW\_OPENED|`public void windowOpened(WindowEvent e)`|ウィンドウが最初に表示された直後に一度だけ通知される。||
|WINDOW\_CLOSING|`public void windowClosing(WindowEvent e)`|ウィンドウの閉じるボタンを押された直後に通知される(閉じる処理はまだ)。||
|WINDOW\_CLOSED|`public void windowClosed(WindowEvent e)`|アプリケーション終了時に一度だけ通知される。|[DISPOSE\_ON\_CLOSE](#practicaluseGUIJavaSwing1Chapter_actionSpecification)が設定されている場合は、WINDOW\_CLOSING後に呼び出される。|
|WINDOW\_ICONIFIED|`public void windowIconified(WindowEvent e)`|ウィンドウがアイコン化されたときに通知される。|アイコン化とは、最小化のことでいいよね。|
|WINDOW\_DEICONIFIED|`public void windowDeiconified(WindowEvent e)`|ウィンドウがアイコン化から通常の大きさに戻ったときに通知される。||
|WINDOW\_ACTIVATED|`public void windowActivated(WindowEvent e)`|ウィンドウにフォーカスが移ってきたときに通知される。|通知条件(最初にウィンドウが開くとき・ウィンドウ内をクリックしたとき・アイコン化から通常の大きさに戻ったとき・JFrameのsetVisible(true)で表示をオンにしたとき)|
|WINDOW\_DEACTIVATED|`public void windowDeactivated(WindowEvent e)`|ウィンドウからフォーカスが失われるときに通知される。|通知条件(他のウィンドウorデスクトップをクリックしたとき・アイコン化したとき・JFrameのsetVisible(false)で表示をオフにしたとき))|

以下、プログラム例）
```java
import java.awt.event.*;
import javax.swing.*;

public class WindowEventとWindowListener extends JFrame {
	private static final long serialVersionUID = 1L;    // 不要か？

	public static void main(String[] args){
		new WindowEventとWindowListener( "GUI WindowEventとWindowListener" );
	}

	public WindowEventとWindowListener(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		addWindowListener(new WindowEventHandler() );
		setSize( 400, 300 );	// ウィンドウの大きさ
		System.out.println("ウィンドウの準備完了");
		setVisible(true);
		System.out.println("ウィンドウの表示完了");
		setVisible(false);
		setVisible(true);
	}
}

class WindowEventHandler implements WindowListener {
	// 下記7種類を実装しなければエラーになる。
	public void windowOpened(WindowEvent e) {
		System.out.println("ウィンドウ開く");
	}
	public void windowClosing(WindowEvent e) {
		System.out.println("ウィンドウ閉じる手前");
	}
	public void windowClosed(WindowEvent e) {
		System.out.println("ウィンドウ閉じる実施");	←☆これが表示されないため、本当にここに処理が来ているのか不安になる。
	}
	public void windowIconified(WindowEvent e) {
		System.out.println("ウィンドウ最小化実施");
	}
	public void windowDeiconified(WindowEvent e) {
		System.out.println("ウィンドウ標準化実施");
	}
	public void windowActivated(WindowEvent e) {
		System.out.println("ウィンドウ活性化実施");
	}
	public void windowDeactivated(WindowEvent e) {
		System.out.println("ウィンドウ非活性化実施");
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_shutdownhook"></a>
シャットダウンフックとは、ソフトウェア終了時に、前もって登録済み処理を自動実行させることができる。  
登録件数に制限はないようだ。  
そして、登録処理には、Threadクラスを継承したクラスの**run()**メソッド内に記述することで意味をなす。  
何より、確実に呼びされるため、終了時に必要な処理を記述しておくことで、後始末をしてくれることに役立つ。  
先入れ先出し技法が用いられているようだ(後から入れたものから先に出す)。  

以下、プログラム例）
```java
import java.awt.event.*;
import javax.swing.*;

public class シャットダウンフック extends JFrame {
	private static final long serialVersionUID = 1L;    // 不要か？

	public static void main(String[] args){
		new シャットダウンフック( "GUI シャットダウンフック" );
	}

	public シャットダウンフック(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。
		Runtime.getRuntime().addShutdownHook(new Shutdown1());	←☆今回の目的の処理。
		Runtime.getRuntime().addShutdownHook(new Shutdown2());	←☆今回の目的の処理。
		setSize( 400, 300 );	// ウィンドウの大きさ
		setVisible(true);	// ウィンドウ可視化
	}

	class Shutdown1 extends Thread {
		// 今回の目的のクラス(メソッド処理)。
		public void run() {
			System.out.println("シャットダウンフック1が呼び出された。");
		}
	}

	class Shutdown2 extends Thread {
		// 今回の目的のクラス(メソッド処理)。
		public void run() {
			System.out.println("シャットダウンフック2が呼び出された。");
		}
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_componentLocationSizeBound"></a>
ウィンドウの(コンポーネント)位置の変更・サイズの変更・占有矩形の変更が可能になっている。  
コンポーネントに対して故に、すべてのウィンドウが対象になっている(逆か？)。  
数値単位は、ピクセル。  

* 位置変更用メソッド  
  * `public void setLocation( int x, int y )`  
    **x**・**y**は、ウィンドウの左上隅を基準とした座標位置を示している。  
    メインウィンドウ(JFrame)の場合は、画面全体(ディスプレイ)の左上隅が基準。  
    サブウィンドウは、親ウィンドウの左上隅が基準。  
  * `public void setLocation( Point p )`  
    **x**・**y**の代わりにPoint指定も可能。  

* サイズ変更用メソッド  
  * `public void setSize( int width, int height )`  
    * **width**：ウィンドウの幅。  
    * **height**：ウィンドウの高さ。  
  * `public void setSize( Dimension d )`  
    **width**・**height**の代わりに、Dimension指定も可能。  

* 位置およびサイズを同時変更するメソッド  
  上記2種類を同時変更できるメソッド(占有矩形の変更と言うらしい)。  
  * `public void setBounds( int x, int y, int width, int height )`  
  * `public void setBounds( Rectangle r )`  
    4つの引数の代わりに、Rectangle指定も可能。  

* 最低サイズ指定用メソッド  
  指定サイズより小さくできない制限をかける。  
  * `public void setMinimumSize( Dimension d )`  

以下、プログラム例）
```java
import java.awt.*;	// 他のプログラムに比べて利用する範囲が広いようだ。
import javax.swing.*;

public class コンポーネント位置サイズ占有矩形の変更 extends JFrame {
	private static final long serialVersionUID = 1L;    // 不要か？

	public static void main(String[] args){
		JFrame frame = new JFrame("GUI コンポーネント位置の変更・サイズの変更・占有矩形の変更");
		frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		Dimension screenSize = Toolkit.getDefaultToolkit().getScreenSize();	// 今回の目的の処理。
		int w = screenSize.width;	// 幅
		int h = screenSize.height;	// 高さ
		frame.setBounds( w / 4, h / 4, w / 2, h / 2 );	// 今回の目的の処理。
		frame.setMinimumSize( new Dimension( 300, 200 ));	// 今回の目的の処理。

		frame.setVisible( true );
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_componenteventandcomponentlistener"></a>
[ComponentEvent](https://docs.oracle.com/javase/jp/7/api/java/awt/event/ComponentEvent.html)と[ComponentListener](https://docs.oracle.com/javase/jp/7/api/java/awt/event/ComponentListener.html)とは。  
ウィンドウ状態変化通知は、[WindowEvent](#practicaluseGUIJavaSwing1Chapter_eventandlistener)で対応する。  
今回のComponentEventは、コンポーネントの表示状態変化通知イベントとして対応する。  
これは、メインウィンドウ(JFrame)だけに限らず、すべてのGUIコンポーネントに適用される。  

ComponentEvent発生後に、ComponentListenerを実装しているクラスの対応メソッドが呼び出される。  
対応させるには、ComponentEventのaddComponentListenerメソッドを使い、ComponentEventを実装しているクラスのインスタンスを登録する。  

|ComponentEvent|ComponentListenerメソッド|説明|備考|
|-----------|----------------------|----|----|
|COMPONENT\_MOVED|`public void componentMoved(ComponentEvent e)`|コンポーネントの位置が変更されたときに通知される。|非表示状態でも通知される(`setLocation()`・`setBounds()`メソッド)。|
|COMPONENT\_RESIZED|`public void componentResized(ComponentEvent e)`|コンポーネントのサイズが変更されたときに通知される。|非表示状態でも通知される(`setLocation()`・`setBounds()`メソッド)。|
|COMPONENT\_SHOWN|`public void componentShown(ComponentEvent e)`|コンポーネントが可視になったときに通知される。|表示状態に通知される(最初にウィンドウが開く時・`setVisible(true)`が実行されたとき)。|
|COMPONENT\_HIDDEN|`public void componentHidden(ComponentEvent e)`|コンポーネントが不可視になったときに通知される。|非表示状態に通知される(`setVisible(false)`が実行されたとき)。|
|COMPONENT\_FIRST|`public void componentFirst(ComponentEvent e)`|コンポーネントイベントに使用されるIDの範囲内の最初の番号||
|COMPONENT\_LAST|`public void componentLast(ComponentEvent e)`|コンポーネントイベントに使用されるIDの範囲内の最後の番号||

・`getComponent()`メソッド  
ComponentEvent自体には、コンポーネントの状態を調べるメソッドはない。  
しかし、ComponentEventの`getComponent()`メソッドにより、変化が起きたコンポーネントのインスタンスを取得できる。  
Componentのメソッドを呼び出すことにより、その状態を調べることができる。  

* Componentのメソッドを使い、位置の変更・サイズの変更・占有矩形を調べることができる。  
  数値単位は、ピクセル。  
  * `public Point getLocation()`  
    コンポーネントの左上隅座標をPointオブジェクトとして返す(そのメンバは、x・y)。  
  * `public Dimension getSize()`  
    コンポーネントのサイズをDimensionオブジェクトとして返す(そのメンバは、width・height)。  
  * `public Rectangle getBounds()`  
    コンポーネントの占有矩形をRectangleオブジェクトとして返す(そのメンバは、x・y・width・height)。  

以下、プログラム例）
```java
import java.awt.*;	// 他のプログラムに比べて範囲が広くなっているわけではないようだ。
import java.awt.event.*;
import javax.swing.*;

public class コンポーネント位置サイズ占有矩形の取得 extends JFrame {
	private static final long serialVersionUID = 1L;    // 不要か？

	public static void main(String[] args){
		new コンポーネント位置サイズ占有矩形の取得( "GUI コンポーネント位置の取得・サイズの取得・占有矩形の取得" );
	}

	public コンポーネント位置サイズ占有矩形の取得(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		addComponentListener(new ComponentEventHandler() );	// 今回の目的の処理確認。

		setLocation( 136, 127 );	// ウィンドウの位置。
		setSize( 400, 300 );	// ウィンドウの大きさ

		System.out.println("ウィンドウの準備完了");
		setVisible(true);
		System.out.println("ウィンドウの表示完了");
		setVisible(false);	←☆これで非表示にする必要がある(他ウィンドウの後ろに隠す程度では非表示にできない)。
		setVisible(true);
	}
}

class ComponentEventHandler implements ComponentListener {
	// 今回の目的のクラス(メソッド処理)。
	// 下記4種類を実装しなければエラーになる。
	public void componentMoved(ComponentEvent e) {
		System.out.println("ウィンドウの移動");
	}

	public void componentResized(ComponentEvent e) {
		System.out.println("ウィンドウのサイズ変更");
	}

	public void componentShown(ComponentEvent e) {
		System.out.println("ウィンドウの表示");
	}

	public void componentHidden(ComponentEvent e) {
		System.out.println("ウィンドウの非表示");
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_jMenubarContentpaneTooltip"></a>
JMenuBar・ContentPane・ツールチップとは。  
メニューバー([JMenuBar](#practicaluseGUIJavaSwing1Chapter_jmenubarprogram))：コンテンツパネルを使わずに、唯一JFrameに直接配置できる。  
コンテンツパネル([ContentPane](#practicaluseGUIJavaSwing1Chapter_contentpaneprogram))：ここに各々のコンポーネントを配置する(強制)。  
ツールチップ([ToolTip](#practicaluseGUIJavaSwing1Chapter_tooltipprogram))：ヘルプ機能の一種(マウスホバーにて説明文が出る)。  

<a name="practicaluseGUIJavaSwing1Chapter_jmenubarprogram"></a>
以下、メニューバー(JMenuBar)について。  
このオブジェクトのみ、コンテンツパネルを利用せずに直接**JFrame**に配置できる。  
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class menuBarの利用 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		new menuBarの利用( "GUI メニューバーの利用" );
	}

	public menuBarの利用(String title) {
		super(title);
		setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );

		JMenuBar menuBar = new JMenuBar();	// 今回の目的の処理確認(インスタンス生成)。要はオブジェクト。
		super.setJMenuBar(menuBar);	// そのオブジェクトを引数に渡したことにより、タイトルバー直下に配置する。

		JMenu file = new JMenu("ファイル");	// メニューバー上の各項目インスタンス生成
		JMenu edit = new JMenu("編集");
		JMenu help = new JMenu("ヘルプ");

		menuBar.add(file);	// メニューバーオブジェクトの引数に渡すことにより、メニューバー上に項目として並べることができる。
		menuBar.add(edit);
		menuBar.add(help);

		super.setSize( 400, 300 );
		super.setVisible( true );
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_contentpaneprogram"></a>
以下、コンテンツパネル(ContentPane)について。  
上記のメニューバー以外のオブジェクトを任意の場所に配置する場合、今回のコンテンツパネル上に配置することが強制されている。  
その理由は、座標原点を**(0, 0)**にするためであり、もし使わない場合、ウィンドウの左上が座標原点になってしまい、タイトルバーやメニューバの高さを考慮した上で配置するプログラム作成が必要になってくる。  
そのため、コンテンツパネルを使うことで、その煩わしさから解放される。
```java
他のプログラム参照のこと。
JPanel contentPanel = (JPanel)this.getContentPane();
contentPanel.add( jToolBar, BorderLayout.North );
など。
```
正確には、コンテントパネルと言うべきか？  
1つしかないと断言できるから複数形の**s**が付かないのだろうな。  

JPanelから生成されたオブジェクトは、JPanel型とのこと。  
当たり前のように思うが、本来の**JFrame.getContentPane**は、Container型を返却することになっている。  

<a name="practicaluseGUIJavaSwing1Chapter_tooltipprogram"></a>
以下、ツールチップ(ToolTip)について。  
マウスカーソルをコンポーネント(オブジェクト・部品)の上にとどめた場合、事前設定の説明文が表示される(ヘルプ機能の一種)。  
様式：`public void setToolTipText(String text)`  
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class toolTipの利用 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？
	JPanel contentPanel = (JPanel)getContentPane();	// 今回の目的とはずれるが、今回に大事(ここにツールチップを配置する)。

	public static void main(String[] args){
		new toolTipの利用( "GUI ツールチップの利用" );
	}

	public toolTipの利用(String title) {
		super(title);
		super.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		JMenuBar menuBar = new JMenuBar();	// 今回の目的の処理確認のために、利用するオブジェクト。
		super.setJMenuBar(menuBar);

		JMenu file = new JMenu("ファイル");
		JMenu edit = new JMenu("編集");
		JMenu help = new JMenu("ヘルプ");

		menuBar.add(file);
		menuBar.add(edit);
		menuBar.add(help);

		menuBar.setToolTipText("ここはメニューバです。");	// ファイル・編集・ヘルプ上では表示されない。
		contentPanel.setToolTipText("ContentPaneはSwingコンポーネントです。");

		super.setSize( 400, 300 );
		super.setVisible( true );
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_MyContentPaneprogram"></a>
以下、ContentPaneを自作する。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class setContentPanelの利用 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		new setContentPanelの利用("GUI コンテンツパネルの自作" );
	}

	public setContentPanelの利用(String title) {
		super(title);
		super.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );

		super.setContentPane(new MyContentPanel());	// 今回の目的の処理確認のために、利用するオブジェクト。

		super.setSize( 400, 300 );
		super.setVisible( true );
	}

	class MyContentPanel extends JPanel{
		// 自作したコンテンツパネル(こいつをコンテンツパネルとして利用する)。
		private static final long serialVersionUID = 1L;

		MyContentPanel() {
			super.setLayout(null);
			JLabel label = new JLabel("自作パネルをContentPaneにする。");
			label.setBounds(0, 0, 300, 28);
			JButton b1 = new JButton("ボタン1");
			b1.setBounds(0, 30, 100, 28);
			JButton b2 = new JButton("ボタン2");
			b2.setBounds(0, 60, 100, 28);
			super.add(label);
			super.add(b1);
			super.add(b2);
		}
	}
}
```

<a name="practicaluseGUIJavaSwing1Chapter_lookandfeel"></a>
以下、[ルックアンドフィール](https://docs.oracle.com/javase/jp/7/api/javax/swing/LookAndFeel.html)について。  

```java
import java.awt.*;
import java.awt.event.*;
import java.util.*;
import javax.swing.*;
import javax.swing.plaf.metal.*;

public class ルックフィール表示切り替え extends JFrame implements ActionListener {
	private static final long serialVersionUID = 1L;	// 不要か？

	UIManager.LookAndFeelInfo[] laf;	// error| 警告: [serial] 直列化可能なクラスの常駐インスタンス・フィールドは、直列不可のベース・コンポーネント・タイプLookAndFeelInfoを持つ配列で宣言されています

	public static void main(String[] args){
		ルックフィール表示切り替え w = new ルックフィール表示切り替え("ルックフィール表示切り替え");
		w.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);	// 即終了引数の処理。
		w.setSize( 400, 300 );	// ウィンドウの大きさ
		w.setVisible(true);
	}

	ルックフィール表示切り替え(String title) {
		super(title);
		JToolBar toolBar = new JToolBar();
		getContentPane().add(toolBar, BorderLayout.NORTH);
		JSlider slider = new JSlider();
		getContentPane().add(slider, BorderLayout.SOUTH);

		laf = UIManager.getInstalledLookAndFeels();

		JButton[] button = new JButton[laf.length];
		for( int ii = 0; ii < laf.length; ii++ ) {
			String text = ii + " " + laf[ii].getName();
			button[ii] = new JButton(text); // ボタン押下を判明しやすくするために、識別番号を埋め込む。
			toolBar.add(button[ii]);
			button[ii].addActionListener(this);
		}
	}

	public void actionPerformed(ActionEvent ev) {
		JButton button = (JButton)ev.getSource();
		String text = button.getText();
		int index = (int)(text.charAt(0)) - '0';	// 事前に仕込んだ識別番号を取り出す。

		try {
			UIManager.setLookAndFeel(laf[index].getClassName());	// ルックアンドフィールのクラス名を指定するが、変化はまだ起こらない。
			SwingUtilities.updateComponentTreeUI(this);	// 上記のクラス名指定がここで反映される。
		}
		// 以下の4種類でルックアンドフィールの指定時に発生する可能性のある例外を処理する(この4種類を用いるのは必須)。
		catch(UnsupportedLookAndFeelException ex) {
			System.out.println( ex );
		}
		catch(ClassNotFoundException ex) {
			System.out.println( ex );
		}
		catch(InstantiationException ex) {
			System.out.println( ex );
		}
		catch(IllegalAccessException ex) {
			System.out.println( ex );
		}
	}
}
```

コンポーネント単位でルックアンドフィール利用可否を選べる。  

TODO: 上記警告が何かを調べること。  
※書籍上では、WindowsOS以外で実行した場合例外発生する説明だったが、私の環境では発生していない。  
4つ目のボタン表記が**3 Windows Classic**ではなく、**3 Mac OS X**だったのも気になる(だからこそ、例外が発生しなかったのだろうが・・・)。  


<a name="practicaluseGUIJavaSwing1Chapter_applet"></a>
以下、アプレットについて。  
省略。  

<a name="practicaluseGUIJavaSwing1Chapter_layout"></a>
##### 第1章 ウィンドウ-レイアウトについて。  
レイアウトはコンテントパネル(ContentPane)に設定することが多い。  
しかし、Swingコンポーネントの祖先クラスのJComponentはコンテナなので、どのSwingコンポーネントに対しても設定できる。  

* レイアウトの種類  
  * [GridLayout](#practicaluseGUIJavaSwing1Chapter_layout_gridlayout)  
    行列指定の格子状にコンポーネントを配置する。  
  * [FlowLayout](#practicaluseGUIJavaSwing1Chapter_layout_flowlayout)  
    コンポーネントを大雑把に配置する。  
  * [BoxLayout](#practicaluseGUIJavaSwing1Chapter_layout_boxlayout)  
    縦横どちらか1列に並べて配置する。  
  * [BorderLayout](#practicaluseGUIJavaSwing1Chapter_layout_borderlayout)  
    ウィンドウいっぱい(東西南北中)にまでコンポーネント配置をする。  
  * [SpringLayout](#practicaluseGUIJavaSwing1Chapter_layout_springlayout)  
    コンポーネントにつっかえ棒を付けて配置する。  
  * GroupLayout  

<a name="practicaluseGUIJavaSwing1Chapter_layout_gridlayout"></a>
###### [GridLayout](https://docs.oracle.com/javase/jp/7/api/java/awt/GridLayout.html)について。  
行と列をそれぞれ数を指定し、格子状にコンポーネントを配置する。  

以下、そのプログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトGridLayout基本 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトGridLayout基本 layout = new レイアウトGridLayout基本( "GUI レイアウトgridLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトGridLayout基本(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new GridLayout( 4, 3) );	// ここでレイアウトを決める(4行3列)。

		for( int ii = 0; ii < 10; ii++ ) {
			pane.add( new JButton( Integer.toString(ii)));	// ボタン生成および配置。
		}
	}
}
```
1行目の3列目に配置が終わった時に、次の行に移動し、配置が始まる。  
それは、ウィンドウの大きさを変更する場合に、コンポーネントの配置が換わらないことを意味する。  

以下、ボタンを縦1列に配置するプログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトGridLayout基本の縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトGridLayout基本の縦1列 layout = new レイアウトGridLayout基本の縦1列( "GUI レイアウトgridLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトGridLayout基本の縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new GridLayout( 10, 1) );	// ここでレイアウトを決める(8行1列)。	←☆要は、縦に長い。

		for( int ii = 0; ii < 10; ii++ ) {
			pane.add( new JButton( Integer.toString(ii)));	// ボタン生成および配置。
		}
	}
}
```


<a name="practicaluseGUIJavaSwing1Chapter_layout_flowlayout"></a>
###### [FlowLayout](https://docs.oracle.com/javase/jp/7/api/java/awt/FlowLayout.html)について。  
コンポーネントを追加順に、大雑把に配置する。  
また、コンポーネントの大きさを指定しない場合、必要最小限の大きさで配置される(今回はボタンを使うが、そのボタンへの表記分の大きさになる)。  

以下、プログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトFlowLayout基本 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトFlowLayout基本 layout = new レイアウトFlowLayout基本( "GUI レイアウトflowLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトFlowLayout基本(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// ここ以降が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new FlowLayout() );	// ここでレイアウトを決めるようだ(以下のボタン配置をベタにするためかな)。
		for( int ii = 0; ii < 16; ii++ ) {
			pane.add( new JButton( Integer.toString(ii)));	// ボタン生成および配置。
		}
	}
}
```
ウィンドウの大きさを変更するたびに配置が変わる。  
どうなるかはそのときのウィンドウの大きさによるため、使いづらいレイアウトだろう。  

以下、ボタンを縦1列に配置するプログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトFlowLayoutの縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトFlowLayoutの縦1列 layout = new レイアウトFlowLayoutの縦1列( "GUI レイアウトflowLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトFlowLayoutの縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new FlowLayout() );	// ここでレイアウトを決めるようだ。

		for( int ii = 0; ii < 16; ii++ ) {
			JButton bt = new JButton( Integer.toString(ii));	// ボタン生成。
			bt.setPreferredSize( new Dimension( 240, 25));	// ボタンサイズ変更(幅240ピクセル・高さ25ピクセル)。
			pane.add( bt );	// ボタン配置。
		}
	}
}
```
今回のボタンサイズ変更は、指定通りの大きさに変わる。


<a name="practicaluseGUIJavaSwing1Chapter_layout_boxlayout"></a>
###### [BoxLayout](https://docs.oracle.com/javase/jp/7/api/javax/swing/BoxLayout.html)について。  
縦1列もしくは横1行に並べる(複数はできない)。  

以下、縦1列配列プログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトBoxLayout基本の縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトBoxLayout基本の縦1列 layout = new レイアウトBoxLayout基本の縦1列( "GUI レイアウトboxLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトBoxLayout基本の縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new BoxLayout( pane, BoxLayout.Y_AXIS));	// ここでレイアウトを決める(縦1列)。
		for( int ii = 0; ii < 10; ii++ ) {
			JButton bt = new JButton( Integer.toString(ii));	// ボタン生成。
			// 縦ではsetPreferredSize指定が無視される。
			pane.add( bt );	// ボタン配置。
		}
	}
}
```
縦配置の場合は、コンポーネント(今回はボタン)が最小限の大きさにされる(大きさ指定が無視される)。  
そのため、縦に並べる場合は、[GridLayout](#practicaluseGUIJavaSwing1Chapter_layout_gridlayout)を利用するのがいいかもしれない。  

以下、横1行配列プログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトBoxLayout基本の横1行 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトBoxLayout基本の横1行 layout = new レイアウトBoxLayout基本の横1行( "GUI レイアウトboxLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトBoxLayout基本の横1行(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		pane.setLayout( new BoxLayout( pane, BoxLayout.X_AXIS));	// ここでレイアウトを決める(横1行)。
		for( int ii = 0; ii < 10; ii++ ) {
			JButton bt = new JButton( Integer.toString(ii));	// ボタン生成。
			bt.setPreferredSize( new Dimension( 240, 25));	// ボタンの大きさ決めるが効果があるように見えない。
			pane.add( bt );	// ボタン配置。
		}
	}
}
```
横に並べる場合は、ウィンドウの真ん中に移動するため、上寄せしたい場合は、[FlowLayout](#practicaluseGUIJavaSwing1Chapter_layout_flowlayout)を使うのが吉？  
横並びの場合は、ボタンの大きさを指定できるはずだが、変わっているように見えなかった。  


<a name="practicaluseGUIJavaSwing1Chapter_layout_borderlayout"></a>
###### [BorderLayout](https://docs.oracle.com/javase/jp/7/api/java/awt/BorderLayout.html)について。  
ウィンドウへの配置を東西南北中の5つに分割して配置する。  

以下、基本配置のプログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトborderLayout基本 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトborderLayout基本 layout = new レイアウトborderLayout基本( "GUI レイアウトborderLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトborderLayout基本(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		JButton centerButton = new JButton("Center");	// 中央配置のボタン。	←☆他のに比べて中央にあるコンポーネントが大きめに割り当てられる。
		pane.add( centerButton, BorderLayout.CENTER );	// 実際の配置。

		JButton northButton = new JButton("北(North)");	// 北配置のボタン。
		pane.add( northButton, BorderLayout.NORTH );	// 実際の配置。

		JButton eastButton = new JButton("東(East)");	// 東配置のボタン。
		pane.add( eastButton, BorderLayout.EAST );	// 実際の配置。

		JButton southButton = new JButton("南(South)");	// 南配置のボタン。
		pane.add( southButton, BorderLayout.SOUTH );	// 実際の配置。

		JButton westButton = new JButton("西(West)");	// 西配置のボタン。
		pane.add( westButton, BorderLayout.WEST );	// 実際の配置。
	}
}
```
`add`メソッドの第2引数で配置場所を指定する。  

<details><summary>縦1列に並べる場合の単純配置。</summary>

以下、プログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトborderLayoutの縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトborderLayoutの縦1列 layout = new レイアウトborderLayoutの縦1列( "GUI レイアウトborderLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトborderLayoutの縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		// 以下が、今回の目的の処理確認のために、利用するオブジェクト。
		JButton centerButton = new JButton("Center");	// 中央配置のボタン。
		pane.add( centerButton, BorderLayout.CENTER );	// 実際の配置。

		JButton northButton = new JButton("北(North)");	// 北配置のボタン。
		pane.add( northButton, BorderLayout.NORTH );	// 実際の配置。

		JButton southButton = new JButton("南(South)");	// 南配置のボタン。
		pane.add( southButton, BorderLayout.SOUTH );	// 実際の配置。
	}
}
```
何も指定をせずに配置するだけの場合、中央のコンポーネントが他に比べて極端に大きくなる。  

</details>

以下、縦1列に並べる場合の大きさ均等配置プログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class レイアウトborderLayoutの均等縦1列 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトborderLayoutの均等縦1列 layout = new レイアウトborderLayoutの均等縦1列( "GUI レイアウトborderLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトborderLayoutの均等縦1列(String title) {
		super(title);
		JPanel pane = (JPanel)getContentPane();

		JButton centerButton = new JButton("Center");	// 中央配置のボタン。
		centerButton.setPreferredSize( new Dimension( 300, 50 ));	// ボタンサイズ変更(幅300ピクセル・高さ50ピクセル)。
		pane.add( centerButton, BorderLayout.CENTER );	// 実際の配置。

		JButton northButton = new JButton("北(North)");	// 北配置のボタン。
		northButton.setPreferredSize( new Dimension( 300, 50 ));	// ボタンサイズ変更(幅300ピクセル・高さ50ピクセル)。
		pane.add( northButton, BorderLayout.NORTH );	// 実際の配置。

		JButton southButton = new JButton("南(South)");	// 南配置のボタン。
		southButton.setPreferredSize( new Dimension( 300, 50 ));	// ボタンサイズ変更(幅300ピクセル・高さ50ピクセル)。
		pane.add( southButton, BorderLayout.SOUTH );	// 実際の配置。
	}
}
```
`setPreferredSize`メソッドにより、レイアウトマネージャの指定表示サイズを変更することができる。  
しかし、中央のコンポーネントが他に比べて極端に大きくなったままに見える。  


<a name="practicaluseGUIJavaSwing1Chapter_layout_springlayout"></a>
###### [SpringLayout](https://docs.oracle.com/javase/jp/7/api/javax/swing/SpringLayout.html)について。  
コンポーネントにバネ(つっかえ棒)を付けて調整して配置する。  

基準コンポーネントから相対配置すると思っていいのだろうか。  
ただし、ウィンドウを基準に配置する場合だけは、直接距離を測ると考えた方がいいかな。  
この2行だけで何を言っているのか分かるならば、ここの説明はそもそも見ていないだろう(それぐらいプログラムを動かさなければ、どのような動きをするか想像しにくい)。  

以下、プログラム。
```java
import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

/*	インポートにより、記述量を減らした。 */
import static javax.swing.SpringLayout.EAST;	// 東
import static javax.swing.SpringLayout.WEST;	// 西
import static javax.swing.SpringLayout.SOUTH;	// 南
import static javax.swing.SpringLayout.NORTH;	// 北

public class レイアウトspringLayout基本 extends JFrame {
	private static final long serialVersionUID = 1L;	// 不要か？

	public static void main(String[] args){
		レイアウトspringLayout基本 layout = new レイアウトspringLayout基本( "GUI レイアウトspringLayout" );
		layout.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );
		layout.setSize( 400, 300 );
		layout.setVisible( true );
	}

	public レイアウトspringLayout基本(String title) {
		super(title);

		SpringLayout layout = new SpringLayout();	// 今回の目的の処理(宣言)。
		Container con = getContentPane();	// なぜ他と宣言方法が異なる？

		con.setLayout( layout );	// 利用レイアウト決め。

		JButton bt1 = new JButton( "1つ目" );	// ボタン生成。
		JButton bt2 = new JButton( "2つ目" );	// ボタン生成。
		JButton bt3 = new JButton( "3つ目" );	// ボタン生成。
		con.add( bt1 );	// ボタン配置。
		con.add( bt2 );	// ボタン配置。
		con.add( bt3 );	// ボタン配置。

		// 以下が、今回の目的の処理確認のために、コンテナに配置するオブジェクト。
		layout.putConstraint( NORTH, bt1, 50, NORTH, con );	// ここで配置を決める(ウィンドウから50ピクセル下)。
		layout.putConstraint( WEST, bt1, 80, WEST, con );	// ここで配置を決める(ウィンドウから80ピクセル右)。

		layout.putConstraint( NORTH, bt2, 20, NORTH, con );	// ここで配置を決める(ウィンドウから20ピクセル下)。
		layout.putConstraint( WEST, bt2, 30, WEST, bt1 );	// ここで配置を決める(ボタン1の左辺から30ピクセル右)。

		layout.putConstraint( NORTH, bt3, 70, SOUTH, bt2 );	// ここで配置を決める(ボタン2の下辺から70ピクセル下)。
		layout.putConstraint( WEST, bt3, 0, WEST, bt2 );	// ここで配置を決める(ボタン2の左辺の位置と同じ)。
	}
}
```
配置方法がわかりにくい。  
`putConstraint`メソッドの第1引数と第2引数が同じオブジェクトを指す。  
`putConstraint`メソッドの第3引数と第4引数が同じオブジェクトを指す。  
そのため、第4引数のコンポーネントの第3引数の辺を基準に、第2引数のコンポーネントの第1引数の辺を配置する。  
そう思っているのだが、合っているだろうか。  
紙に方角を書いて理解に努めているが、不安。  


<a name="practicaluseGUIJavaSwing1Chapter_layout_grouplayout"></a>
###### [GroupLayout](https://docs.oracle.com/javase/jp/7/api/javax/swing/GroupLayout.html)について。  
JavaSE6に追加されたレイアウト。  
NetBeans用のため、GUI上からフォーム操作により、利用するレイアウト。  
ゆえにソースコードは自動生成されるのだが、手動開発でも問題なく利用できる。  

しかし、理解するのはかなりしんどい。  
そのため、BeansIDEを使ってみたが・・・グループレイアウトはどうすれば選べる？  

オラクル解説の[クラスGroupLayout.Group](https://docs.oracle.com/javase/jp/8/docs/api/index.html?javax/swing/GroupLayout.ParallelGroup.html)  
こっち？⇒[クラスGroupLayout](https://docs.oracle.com/javase/jp/8/docs/api/javax/swing/GroupLayout.html)  
アパッチネットビンズの[GUIビルドの概要](https://netbeans.apache.org/kb/docs/java/gui-functionality_ja.html)  
~~[NetBeans IDEでのSwing GUIのデザイン](https://netbeans.apache.org/kb/docs/java/quickstart-gui_ja.html)~~  
[NetBeans IDE](https://netbeans.apache.org/front/main/index.html)  

IDEを使って作る方法が見つからない。  
どういうこと？  


<a name="practicaluseGUIJavaSwingBibliography"></a>
<details><summary>参考文献</summary>

書籍名：JavaGUIプログラミング JavaSE6対応 Vol.1  
    <https://www.cutt.co.jp/book/4-87783-185-1.html>  
今のところこれ1冊で今後勉強していこうと思っている。  

書籍名：Java GUIプログラミング―Swingを使った今どきのアプリ開発  
    <https://www.cutt.co.jp/book/978-4-87783-490-6.html>  
使う予定はないと思っている(内容はそこまで変わらないと思っているため)。  

* 目次(JavaGUIプログラミング JavaSE6対応 Vol.1)  
 * 第1章 ウィンドウ（JFrame）  
    * 1-1 最も簡単なGUIアプリケーション  
    * 1-2 [ウィンドウクローズの際の動作を指定する](#practicaluseGUIJavaSwing1Chapter_actionSpecification)  
    * 1-3 [ウィンドウクローズ時のイベント](#practicaluseGUIJavaSwing1Chapter_onCloseEvent)  
    * 1-4 [ウィンドウクローズ時の終了確認ダイアログボックス](#practicaluseGUIJavaSwing1Chapter_exitConfirmationDialogBox)  
    * 1-5 [JFrameのアイコン化](#practicaluseGUIJavaSwing1Chapter_iconize)  
    * 1-6 [JFrameの最大化](#practicaluseGUIJavaSwing1Chapter_maximize)  
    * 1-7 [WindowEventとWindowListener](#practicaluseGUIJavaSwing1Chapter_eventandlistener)  
    * 1-8 [シャットダウンフック](#practicaluseGUIJavaSwing1Chapter_shutdownhook)  
    * 1-9 [コンポーネント位置の変更・サイズの変更・占有矩形の変更](#practicaluseGUIJavaSwing1Chapter_componentLocationSizeBound)  
    * 1-10 [ComponentEventとComponentListener](#practicaluseGUIJavaSwing1Chapter_componenteventandcomponentlistener)  
    * 1-11 [JMenuBar、ContentPane、ツールチップ](#practicaluseGUIJavaSwing1Chapter_jMenubarContentpaneTooltip)  
           [**ContentPane**の自作](#practicaluseGUIJavaSwing1Chapter_MyContentPaneprogram)。  
    * 1-12 [ルックアンドフィール](#practicaluseGUIJavaSwing1Chapter_lookandfeel)  
    * 1-13 アプレット  
    * 1-14 [レイアウト](#practicaluseGUIJavaSwing1Chapter_layout)  
      * Nullレイアウト  
        レイアウトを使わない(使わないことを明示する必要がある)。  
      * [オーバーレイレイアウト](https://docs.oracle.com/javase/jp/7/api/javax/swing/OverlayLayout.html)  
      * [カードレイアウト](https://docs.oracle.com/javase/jp/7/api/java/awt/CardLayout.html)  
      * [グリッドバッグレイアウト](https://docs.oracle.com/javase/jp/7/api/java/awt/GridBagLayout.html)  
      * [グリッドレイアウト(GridLayout)](#practicaluseGUIJavaSwing1Chapter_layout_gridlayout)  
      * [フローレイアウト(FlowLayout)](#practicaluseGUIJavaSwing1Chapter_layout_flowlayout)  
      * [ボックスレイアウト(BoxLayout)](#practicaluseGUIJavaSwing1Chapter_layout_boxlayout)  
      * [境界線レイアウト(ボーダーレイアウト)](#practicaluseGUIJavaSwing1Chapter_layout_borderlayout)  
      * 絶対レイアウト  
        これは、Nullレイアウトのこと？  
      * [スプリングレイアウト](#practicaluseGUIJavaSwing1Chapter_layout_springlayout)  
      * GroupLayout  
      * [スクロールパネレイアウト](https://docs.oracle.com/javase/jp/7/api/javax/swing/ScrollPaneLayout.html)  
  * 第2章 ラベル・ボタン・メニュー・ツールバー  
    * 2-1 Swingコンポーネントと画像（イメージ）  
    * 2-2 ラベルでのテキストとアイコンの位置  
    * 2-4 メニュー  
    * 2-5 ボタンやメニュー項目におけるテキストとアイコンの位置関係  
    * 2-6 チェック付きメニュー  
    * 2-7 ポップアップメニュー  
    * 2-8 ツールバー  
    * 2-9 マウスカーソルの動きと連動して、表示を変化させる  
  * 第3章 SwingコンポーネントでのHTMLサポート  
    * 3-1 SwingにおけるHTMLの利用  
    * 3-2 テキスト装飾機能  
    * 3-3 色指定  
    * 3-4 画像指定機能  
    * 3-5 テーブル表示機能  
    * 3-6 スタイル属性  
    * 3-7 メニューとボタン  
    * 3-8 Action  
    * 3-9 ツールチップ  
    * 3-10 リストボックス  
    * 3-11 コンボボックス  
    * 3-12 ツリー  
    * 3-13 タブペイン  
    * 3-14 テーブル（JTable）  
    * 3-15 SwingのHTML解析部の内部テーブルに登録されている項目一覧  
  * 第4章 Actionクラス・Actionイベント・InputMap・キーストローク  
    * 4-1 ActionListenerとAbstractAction  
    * 4-2 Actionクラスを生成し、コンポーネントにセットする  
    * 4-3 Actionクラスをコンテナに追加する  
    * 4-4 Actionクラスと従来の方法とを比較する  
    * 4-5 ActionMapとInputMap  
    * 4-6 キーストローク  
    * 4-7 キーストローク定義文字列  
    * 4-8 電卓プログラム  
  * 第5章 KeyEvent・MouseEvent・MouseWheelEvent  
    * 5-1 コンポーネント内部でキーイベントを監視する  
    * 5-2 キーイベントを外部から監視する  
    * 5-3 KeyEventから取得できる情報  
    * 5-4 キーコード  
    * 5-5 コンポーネント内部でマウスイベントを監視する  
    * 5-6 マウスイベントを外部から監視する  
    * 5-7 マウスイベントの発生位置  
    * 5-8 MouseMotionイベント（マウス移動イベント）  
    * 5-9 マウスクリック回数  
    * 5-10 マウスイベントとモディファイヤ  
    * 5-11 ホイールマウス対応  
  * 第6章 ダイアログボックス・ファイルダイアログ  
    * 6-1 単純なメッセージボックス  
    * 6-2 メッセージボックス MessageDialog()  
    * 6-3 ボタンで選択を促すメッセージボックス ConfirmDialog  
    * 6-4 選択を促すメッセージボックス OptionDialog()  
    * 6-5 ユーザーからの文字列入力を受け付けるダイアログボックス InputDialog  
    * 6-6 コンボボックスを持つダイアログボックス〜オプション付きの InputDialog  
    * 6-7 JOptionPaneの中にコンポーネントを置く  
    * 6-8 内部（Internal）メッセージボックス  
    * 6-9 ファイル選択はJFileChooser  
    * 6-10 指定された種類のファイルだけを表示するFileFilter  
  * 第7章 リストボックス(JList)  
    * 7-1 リストボックスの基本  
    * 7-2 JListの選択モード  
    * 7-3 JListで選択された項目を調べる  
    * 7-4 JList内での項目の検索とスクロール  
    * 7-5 JListとマウスイベント349  
    * 7-6 ListModelを使って選択リストを操作する  
    * 7-7 変更・追加・削除ができるようにする  
    * 7-8 独自の項目表示処理を定義する ListCellRenderer  
    * 7-9 独自の項目選択ルールを定義する ListSelectionModel  
  * 第8章 追加された新機能  
    * 8-1 スプラッシュウインドウの表示  
    * 8-2 プロセスの起動  
    * 8-3 システムトレイの使用  
    * 8-4 SwingWorkerを使った処理  

</details>

### 将来的に
[NetBeans IDE](https://www.oracle.com/jp/tools/technologies/netbeans-ide.html)(統合開発環境)を使ってみる。  
今のところVimエディタだけで十分だが、、、きっと・・・。  
そう思ったのもつかの間で、[オブジェクト指向](#practicaluseObjectorientation)で速攻使うことになった。  
そして、日本語化することはできないが、誰が作ったか分からないプラグイン導入で日本語化できた(それでも使い方が分からない)。  

### 課題
10個の入力ボックスから消費税を出すと思っていたが、それぞれ計算させる必要があった。  

</details>



<a name="practicaluseObjectorientation"></a>
<details><summary>応用知識-オブジェクト指向</summary>

<a name="practicaluseObjectorientationHowto"></a>
### オブジェクト指向とは。
※ほぼ書籍通りに進めていくことにする。  


<a name="practicaluseObjectorientation1Chapter"></a>
#### 第1章 クラスの作り方
オブジェクトとしてわかりやすいのは表のようだ。  

<a name="practicaluseObjectorientation1Chapter_table"></a>
|連番|管理番号|書籍名|価格|発売日|在庫有無|
|----|--------|------|----|------|--------|
|1|978-4-79806-500-7|新わかりやすいJava オブジェクト指向徹底解説 第2版|1,485円|2022/01/28|有り|
|2|978-4-87783-185-1|JavaGUIプログラミング JavaSE6対応 Vol.1|3,800円|2007/10/1|無し|
|3|978-4-87783-490-6|Java GUIプログラミング|3,200円|2020年 7月10日|有り|
|4|978-4-87311-824-6|初めてのPerl 第7版|3,960円|2018年01月|有り|
|5|4894713004|オブジェクト指向Perlマスターコース―オブジェクト指向の概念とPerlによる実装方法|6,200円|2001/2/1|無し|

5件のデータかつ、6項目ある。  
項目がバラバラの型であり、統一することができない(数値・文字列・日付・論理値)。  
そのため、それを1つのオブジェクトという塊で管理する必要がある。  
オブジェクトを作るための土台(ひな形？)としてクラスが必要になる。  

以下、そのひな形(クラス)プログラム。
```java
public class Product {
	String	number;	// 連番
	String	isbn;	// 管理番号
	String	book;	// 書籍名
	int		price;	// 価格
	LocalDate	date;	// 発売日
	boolean	stock;	// 在庫有無
}
```
これをフィールド変数という。  
※どうでもいいことだが、変数名やコメントなどの先頭がそろっていないのは気持ち悪いな。  
オブジェクトとして管理するため、プログラムの中でずっと存在する(故意に破棄することもできるようだ)。  
※フィールド変数をオブジェクトの属性(プロパティ)と呼び、代入値を属性値と表現する。  

* クラスの基本機能。  
  * コンストラクタ  
    オブジェクトを作るとき、フィールド変数に初期値を代入する。  
  * ゲッター  
    オブジェクトからフィールド変数の値を取り出す。  
    ※この概念古いように思うぞ。  
  * セッター  
    オブジェクトのフィールド変数の値を変更する。  
    ※この概念古いように思うぞ。  

* クラスの作成手順  
  1. フィールド変数を持つだけのクラスを作る。  
     ※引数とフィールド変数を同名にできるが、区別するためにフィールド変数側に[**this**](#practicaluseObjectorientation2Chapter_whatthis)をつける(同名変数がない場合は不要)。  
     ※**static**をつけずに作成する(これらを**インスタンスメンバ**と呼ぶ)。  
  1. コンストラクタからインスタンスを生成する。  
  1. ゲッター・セッターを生成する。  
     Eclipseの出力順序：**First getters, then setters**を選ぶ。  

※フィールド変数を作成した場合、それ以外のゲッター・セッターは自動生成してくれるはずだが、エディタではそれが不可能。  
そのため、使うのは大分先になるだろうと思っていた~~[NetBeans IDE](https://www.oracle.com/jp/tools/technologies/netbeans-ide.html)~~ [Eclipse](https://www.eclipse.org/downloads/)を使うことにする。  
GUI開発(Swing)で使うのは大分先だと宣言したばかりなのに、、、(エディタを使いこなす技術力がなくて悲しい)。  
**Download AArch64**
というのがAppleシリコン向けだと思う(で、これは日本語化できないようだ)。  
そして、[Vrapper](https://vrapper.sourceforge.net/home/)と言うプラグインを導入する。  

**The installation cannot be completed as requested.**
<details><summary>Vrapperインストールのための前提。</summary>

私の場合は、導入にエラーになった。

```text
Cannot complete the install because one or more required items could not be found.
  Software being installed: Vrapper - Python Extensions (Optional, requires PyDev) 0.74.0 (net.sourceforge.vrapper.eclipse.pydev.feature.feature.group 0.74.0)
  Missing requirement: Vrapper - Python Extensions (Optional, requires PyDev) 0.74.0 (net.sourceforge.vrapper.eclipse.pydev.feature.feature.group 0.74.0) requires 'org.eclipse.equinox.p2.iu; org.python.pydev 2.6.0' but it could not be found
```
Python側の[手順書](../Python言語/環境構築.md#pydevinstallInEclipse)参照。  

</details>

* プラグインの導入手順  
  1. Eclipse本体のメニューから**Help---\>Install New Software...**を選ぶ。  
  1. インストール画面の**Available Software(作業対象)**の右側にある**Add(追加)...**ボタンをクリック。  
  1. 名前は**Vrapper**にして、ロケーションに**https://vrapper.sourceforge.net/update-site/stable/**を入力する。  
  1. **Add(追加)**ボタンクリック。  
  1. インストール対象一覧が出てくるため、好きなのを選ぶ(3種類全部でいいと思う)。  
  1. **Next(次へ)**ボタンクリックし続ける(ライセンスにも同意する)。  
     Eclipse本体右下に、進捗バーが出てくる(100%になるまで待つ)。  
  1. 進捗途中で**Do you trust unsigned content of unknown origin?**画面が出てくるため、信用するしかない。  
     私の時のバージョンは**0.74.0**だった。  
  1. 導入完了。  
  1. Eclipse本体を再起動するが、`-clean`オプションを付けて起動する必要がある(再起動そのものは確認**Restart Now**ダイアログ選択後にしてくれるため、オプションはなくていいのかもしれない)。  

<details><summary>cleanオプション付き手動再起動方法。</summary>

以下、クリーン起動作業。
```terminal
$ pwd
/Users/asakunotomohiro/eclipse/java-2023-03/Eclipse.app/Contents/MacOS
$ ll
total 152
-rwxr-xr-x  1 asakunotomohiro  staff  75344  3  9 16:05 eclipse*
$ ./eclipse -clean	←☆クリーン起動実施。
WARNING: Using incubator modules: jdk.incubator.concurrent, jdk.incubator.vector
19:15:10.160 [main] DEBUG org.eclipse.m2e.core.internal.project.registry.ProjectRegistryRefreshJob - Queued refresh request: [/swingTest/pom.xml]
$
```
再起動後、有効になっている。  


</details>


※メソッドに**static**をつけない。  
staticは、**静的作成**の意味があり、プログラムの実行開始前にあらかじめメモリ配置をしておくことを指す。  
そのため、メソッドには不要だが、main関数は必須となる(必ず呼ばれる関数は事前に作っておく必要があるため)。  
また、オブジェクトは動的生成をするため、staticをつけるのは御法度になる(同じ理由でフィールド変数にもstaticをつけない)。  

※フィールド変数には**private**をつける。  
直接変数値を書き換えられるより、段階を踏むことにより、後から変更が生じた場合も元の編集箇所だけの修正で済む。  
直接代入している場合は、利用箇所をすべて探し出す必要があり、バグを生じさせてしまう。  


<a name="practicaluseObjectorientation2Chapter"></a>
#### 第2章 インスタンスの作り方と使い方
クラスをコピーして作ったオブジェクトをインスタンスという。  
そのインスタンス生成について説明する。  

<a name="practicaluseObjectorientation2Chapter_instance"></a>
* インスタンス生成  
  以下の2種類を使う。  
  * new演算子  
    例）`new Product 〜〜`  
  * コンストラクタ  
    例）[上記の表](#practicaluseObjectorientation1Chapter\_table)に書き込んだ内容を**new**の引数に渡す。  
    `new Product (1, 978-4-79806-500-7, 新わかりやすいJava オブジェクト指向徹底解説 第2版,,,)`  

<a name="practicaluseObjectorientation2Chapter_whatthis"></a>
* thisとは。  
  **this == このクラスのオブジェクト**  
  引数とフィールド変数を紐付けるためにも同名が望ましい。  
  違う名前を使う場合は、わざわざ**this**をつける必要はない。  
  しかし、混乱を防ぐためにも同じにした方がいいようだ。  

<a name="practicaluseObjectorientation2Chapter_whatconstructor"></a>
* コンストラクタとは。  
  * new演算子と一緒に使う(引数として渡す値がコンストラクタ)。  
  * クラス名と同名。  
  * 戻り値型は不要(メソッドではないため)。  
  * フィールド変数に初期値設定のために存在する。  

<a name="instanceGenerationResultIsAssignedToClassTypeVariable"></a>
作成したインスタンスはクラス型の変数に代入する。  
様式：`型 変数 = new コンストラクタ`  
例）`Product product = new Product(〜〜〜)`  

※既存の型をプリミティブ型(基本データ型)と言い、新しい型をクラス型と表現する。  
今回で言えば、Product型はクラス型である。  

* 型で宣言した変数に代入する値の呼び方。  
  * リテラル：プリミティブ型(既存の型)で宣言した変数に代入する値。  
  * インスタンス：クラス型で宣言した(フィールド)変数に代入する値。  


<a name="practicaluseObjectorientation2Chapter_tostringMethod"></a>
##### 2.toStringメソッドを使ってみる
`toString`メソッドは、出力系メソッド(**println**・**print**・**printf**)から呼ばれるときに、自動呼び出しをする。  
そのため、わざわざ明記する必要がない。  
例）`public String toString() {`というメソッドを宣言していた場合、
`Product p4 = new Product(〜〜〜);`にてインスタンス生成後、`System.out.println(p4);`として文字列を出力することができる。  


<a name="practicaluseObjectorientation3Chapter"></a>
#### 第3章 クラスの仕組み

* private・public  
  この2種類のように、制限をつけるキーワードをアクセス修飾子という。  
  アクセス修飾子をつけない場合、規定の制限が自動付与される(同じパッケージ内で利用可能な制限がかかる)。
  これをデフォルトアクセスまたは、パッケージアクセスという。  

* private  
  **private**が付いた変数は、他クラスから参照できないが、同じクラス内であれば自由に使える。  

* public  
  他クラスからでも使えるようにする(制限無し)。  
  他のクラスで使えるものにつける(フィールド変数以外につけるのが一般なようだ)。  

* カプセル化  
  バラバラなデータとメソッドを1つにまとめること。  
  公開情報の制限により、クラスをデザインすることで、独立性の高いプログラム部品を作ることにつながる(情報隠蔽を適切にすることにより、あとあとの変更にも強くなる)。  


<a name="practicaluseObjectorientation3Chapter_HowMembersWork"></a>
##### メンバの仕組み
**static**を付けたメンバを**スタティックメンバ**(orクラスメンバor静的メンバ)と言う。  

|\nメンバの名称|staticメンバ\nスタティック変数\nスタティックメソッド|インスタンスメンバ\nインスタンス変数\nインスタンスメソッド|
|-----------|----|----|
|メンバの名称|static付き|static無し|
|メモリへのコピー|JVMが自動実行|プログラマがnew演算子で実施|
|コピータイミング|プログラム実行前|プログラム実行中|
|コピー回数|1回だけ|何回でも可能|
|メソッド実行|いつでも実行可能|インスタンス生成後に実行可能|


<a name="practicaluseObjectorientation3Chapter_overload"></a>
##### オーバーロード
オーバーロードとは、同名の機能違いを指す。  
同じ目的のメソッドは同名にすることで、引数の違いから機能に幅を持たせるようにする。  

以下、例）
```java
public void add() {	←☆これが元のメソッドの場合、
    number++;
}

public void add(int val) {	←☆これがオーバーロードしたメソッドになる(引数に差がある)。
    number += val;
}
```

* 条件  
  * 引数の数が違う。  
  * 引数の型が違う。  
  * (同数・同型でも)引数の並びが違う。  

また、引数のないコンストラクタは、すべてのクラスに共通で最も基本のコンストラクタになるため、**オーバーロード推奨**の処理になる。  
以下、その例）
```java
// 引数のないコンストラクタ
public Product() {
    // フィールド変数を後で決める時に作成する(しかし、引数無しコンストラクタは作成必須)。
}
```
ただし、フィールド変数には、規定の初期値が自動代入される。  

* 規定の初期値  
  * **int**・**double**などの数値型変数：`0`or`0.0`  
  * **boolean**型の変数：`false`  
  * **String**やその他のオブジェクト型の変数：`null`  


<a name="practicaluseObjectorientation3Chapter_simplificationConstructor"></a>
##### thisによるコンストラクタの簡単化
既存のコンストラクタがある場合、簡便用として冗長な記述を短くできる。  
※**簡便用**とは、糖衣構文が正式名称であり、**シンタックスシュガー**([syntax](https://perldoc.jp/func/-f) [sugar](https://perldoc.jp/docs/perl/5.10.0/perlfunc.pod))が元になっている。  
何より、簡便用という言葉はそもそも存在しないようだ・・・Perl言語を勉強したときに出てきたと思ったが、勘違いだったようだ。  

以下、例）
```java
public Product(String one, int two, boolean three) {
    // 大本のメソッド。
    this.one = one;
    this.two = two;
    this.three = three;
}

public Product(String one, boolean three) {
    // 引数を減らしたオーバーロードコンストラクタ
    this(one, 123, three);
}
```
大本がなければ、~~簡便用~~ 糖衣構文は使えない。  


<a name="practicaluseObjectorientation3Chapter_defaultConstructor"></a>
##### デフォルトコンストラクタ
コンストラクタを定義しない場合、自動で作成される。  
1つでもある場合は、自動作成されない。  

以下、自動作成のコンストラクタを呼び出す。
```java
package sample;

public class simpleObject {

	public static void main(String[] args) {
		simpleObject obj = new simpleObject();	// デフォルトコンストラクタ
		System.out.println(obj);	// sample.simpleObject@251a69d7
	}
}
```
フィールド変数がある場合は、規定の初期値が代入される。  
そもそもコンストラクタは通常自作する。  
そのため、利用機会はないと思うべし(もしその機会に恵まれた場合、欠陥があると思うべし)。  


<a name="practicaluseObjectorientation4Chapter"></a>
#### 第4章 インスタンスと参照
参照とはポインタのこと？  

* メモリの配置場所  
  * プログラム：コード領域。  
  * ローカル変数：スタック領域。  
  * インスタンス：**ヒープ領域**。  
    ヒープ領域に配置されたインスタンスは、メモリの位置を示す参照値が決まる。  
    変数に代入される値は、インスタンスではなく、インスタンスの参照値が代入される。  
    インスタンスの参照値と変数をJVMが紐付けさせることで、実際のインスタンスを扱うことができる。  
    参照値にする理由は、データ量が小さくできるため、処理速度を早くできる。  

* 参照値の変更可否  
  * [ミュータブル](#practicaluseObjectorientation4Chapter_beAwareReferences_mutable)(**mutable**：変更可能)  
    通常クラスは、フィールド変数値をいつでも変更可能。  
  * [イミュータブル](#practicaluseObjectorientation4Chapter_beAwareReferences_immutable)(**immutable**：変更不可)  
    フィールド変数値を変更不可にする(後から変更できないため、他メソッドに引き数値として渡す場合に使う)。  


<a name="practicaluseObjectorientation4Chapter_beAwareReferences"></a>
##### 参照を意識する

<a name="practicaluseObjectorientation4Chapter_beAwareReferences_mutable"></a>
以下、参照値が変数に代入されていることの確認。
```java
package sample;

import java.time.LocalDate;	←☆打ち込んだわけではないが、自動挿入されている(さすがIDE)。

public class Exec {
	public static void main(String[] args) {
		Product p1 = new Product(
				999,				// number
				9999999999999L,		// isbn
				"名称未設定",		// book
				12345,				// price
				LocalDate.now(),	// date
				false				// stock
			);
		System.out.println(p1);
				// Product [number=999, isbn=9999999999999, book=名称未設定, price=12345, date=2023-04-03, stock=false]
		Product p2 = p1;	// これは、値のコピーではなく参照値をコピーしている。
		p2.setPrice(999);	// 値を変更する。
		System.out.println(p1);	←☆p2の変数値を変更したはずが、p1の変数値まで変わっているのが確認できる(price)。
				// Product [number=999, isbn=9999999999999, book=名称未設定, price=999, date=2023-04-03, stock=false]
		System.out.println(p2);
				// Product [number=999, isbn=9999999999999, book=名称未設定, price=999, date=2023-04-03, stock=false]
	}
}
```

以下、参照値の変更が他のメソッドで書き換えられたことに気づかない例）
```java
package sample;

import java.time.LocalDate;

public class ExecMethod {

	public static void main(String[] args) {
		Product p2 = new Product(
				2,
				9784866515434L,
				"もし世界が１つのクラスだったら",
				499,
				LocalDate.of(2022,9,8),
				true
			);
		sub(p2);
		System.out.println(p2);
				// Product [number=2, isbn=9784866515434, book=もし世界が１つのクラスだったら, price=1848, date=2022-09-08, stock=true]
	}
	
	public static void sub(Product argP2) {
		argP2.setPrice(1848);
		System.out.println(argP2);
				// Product [number=2, isbn=9784866515434, book=もし世界が１つのクラスだったら, price=1848, date=2022-09-08, stock=true]
	}
}
```
**499**の値が**1848**に変わっているが、実際の業務ではさらに複雑なプログラムになるため、原因を突き止めるのは難しくなるだろう。  

<a name="practicaluseObjectorientation4Chapter_beAwareReferences_immutable"></a>
* [イミュータブルクラスを作る方法](#practicaluseObjectorientation4Chapter_finalImmutable)。  
  * クラス宣言に**final**修飾子を付ける。  
    ※クラス継承にて値の変更を防ぐため。  
  * フィールド変数に**final**修飾子を付ける。  
    ※値の設定後は、後から変更できないようにするため。  
    ただし、フィールド変数がオブジェクトの場合、そのオブジェクトがfinalになっていない可能性があり、その場合は変更できる。  
    そのため、他の項目(以下3種類)を実施することで、対応できる。  
  * コンストラクタでは、引数のコピーをfinalフィールド変数に設定する。  
  * セッターメソッドを作らない。  
  * ゲッターメソッドではフィールド変数のコピーを返す。  

※当たり前のことだろうが、Java言語に特化した説明だろう。  
他の言語では、この注意を気にする必要があるのか、もしくは対策方法がないかもしれないし、、、  

<details><summary>final修飾子に関係なく書き換え可能プログラム例）</summary>

以下、Member.javaの**final**修飾子を付けているプログラムの一部。
```java
public final class Member {	←☆final付き(このクラス内にはセッターメソッドはない)。
	private final IdNumber id;	←☆final付きだが、変更可能(オブジェクト型であるため)。
	private final String name;
```

以下、**final**修飾子が付いていないIdNumber.javaプログラムの一部。
```java
public class IdNumber {	←☆finalが付いていない(上記のプログラムで呼び出している)。
	private int number;	←☆finalが付いていない。
　　・
　　・
　　・
	public void setNumber(int number) {	←☆このセッターメソッドにより、上記呼び出しプログラムで値を変更できる。
		this.number = number;
	}
```

以下、上記2種類を今回のプログラムで使う(main関数)。
```java
public class ExecMember {
	public static void main(String[] args) {
		IdNumber id = new IdNumber(100);
		Member m1 = new Member(id, "一番");
		id.setNumber(202);	←☆m1の中でfinalを付けているが、全く意味をなさず、値の変更ができてしまっている。
```

</details>

<a name="practicaluseObjectorientation4Chapter_finalImmutable"></a>
以下、final修飾子付きの完全なるイミュータブルプログラム。
```java
public final class Member {
	private final IdNumber id;	// イミュータブル(final)ではないクラスのfinalフィールド変数。
	private final String name;
	
	public Member(IdNumber id, String name) {	←☆コンストラクタ
		this.id = new IdNumber(id.getNumber());	←☆引数のコピーをfinalフィールド変数に設定する。
		this.name = name;
	}

	public IdNumber getId() {	←☆ゲッターメソッド
		return new IdNumber(id.getNumber());	←☆フィールド変数のコピーを返す。  
	}
```

以下、上記プログラムを今回のプログラムで使う(main関数)。
```java
public class ExecMember {
	public static void main(String[] args) {
		IdNumber id = new IdNumber(100);
		Member m1 = new Member(id, "一番");
		id.setNumber(202);	←☆Memberクラスがfinalになっているため、書き換え処理(このセッター)が無駄になる。
		System.out.println(m1);	←☆インスタンス値の100が出力される(書き換え処理の202は無効)。
```


<a name="practicaluseObjectorientation4Chapter_referencetype"></a>
##### 参照型

* 型の種類。  
  * プリミティブ型(基本データ型)  
    * 整数型  
      byte・short・int・longなど  
    * 浮動小数点型  
      float・doubleなど  
    * 文字型  
      char  
    * 論理型  
      boolean  
  * 参照型  
    * クラス型  
      String・LocalDateなど  
    * 配列型  
    * インタフェイス型  
    * record型(レコード型)  
    * enum型(列挙型)  
    * などなど。  
  * null型  
    例）`Product p1 = null;`・`int[] array = null;`  

以下、null型への値代入プログラム。
```java
package sample;

public class ExecNull {
	public static void main(String[] args) {
		IdNumber n1 = null;	←☆どこも指し示していない。
		n1.setNumber(100);
        // Exception in thread "main" java.lang.NullPointerException: Cannot invoke "sample.IdNumber.setNumber(int)" because "n1" is null
        //     at sample.ExecNull.main(ExecNull.java:7)
	}
}
```
コンパイルエラーになる。  

以下、初期化されていない変数への代入プログラム。
```java
package sample;

public class ExecNull {
	public static void main(String[] args) {
		IdNumber n1;	←☆初期化していない。
		n1.setNumber(100);
        // Exception in thread "main" java.lang.Error: Unresolved compilation problem:
        // 	The local variable n1 may not have been initialized
        //
        // 	at sample.ExecNull.main(ExecNull.java:10)
	}
}
```
コンパイルエラーになる。  

<a name="practicaluseObjectorientation4Chapter_referencetype_nulltype"></a>
* nullとは。  
  * 参照型の値である。  
  * 参照型に属す変数ならどれにでも代入できる。  
  * オブジェクトにリンクしていないため、利用できるオブジェクトは存在しない。  
  * 終了/異常を示す符号・変数の一時初期化として使う。  

<details><summary>C言語の無駄な検証</summary>

やりたいことは、未初期化との比較だった。  

以下、C言語の未初期化配列。
```c
int main()
{
	int hoge[10];	←☆未初期化。
	int boo[10] = {0};	←☆0で初期化。
	printf("hoge[0]：%d\n", hoge[0]);	// 2145972
	printf("boo[0]：%d\n",  boo[0]);	// 0
}
```

しかし、Javaの[配列](https://docs.oracle.com/javase/tutorial/java/nutsandbolts/arrays.html)は、0などで初期化されるようだ。  
```java
public class testArray {
	public static void main(String[] args) {
		int hoge[] = new int[10];
		System.out.println(hoge[0]);	// 0
		System.out.println(hoge);		// [I@251a69d7

		int boo[] = new int[10];
		System.out.println(boo[0]);		// 0
		System.out.println(boo);		//  [I@7344699f
	}
}
```
String型やBoolean型などの配列の場合は、異なるため、仕様書がほしい。  

</details>

<a name="practicaluseObjectorientation5Chapter"></a>
#### 第5章 オブジェクト・モデリング
データを集めたオブジェクトだけでなく、処理機能に特化したオブジェクトも必要になる。  
それぞれに必要なオブジェクト作成をオブジェクトモデリングという。  

* オブジェクトの種類  
  * データを集めたオブジェクト  
  * 機能を実現するオブジェクト  

* 機能を実現するオブジェクト作成手順  
  1. 「〜〜〜の機能を実現するクラス」の**〜〜〜**に当てはまる言葉を考える。  
  1. クラス名を決める。  
  1. フィールド変数を決める。  

今回は書籍通りにCSVファイルを操作するプログラムを作っていくことにする。  
1. そのため、今回は「**"CSVデータを操作する"**機能を実現するクラス」になる。  

2. クラス名はそのまま「Csv」とする。
```java
public class Csv {
}
```

3. フィールド変数は、CSVを取り扱う名前にする。
```java
public class Csv {
	private String csvString;	// CSVデータ
}
```

4. コンストラクタは、上記フィールド変数1つのみを受け取る。
```java
public class Csv {
	private String csvString;	// CSVデータ

	public Csv(String csvString) {	// コンストラクタ
		this.csvString=csvString;
	}
}
```

5. インスタンス生成方法。  
コンストラクタがあることで、インスタンスを作れるようになるため。
```java
Csv csv = new Csv("1,978-4-79806-500-7,新わかりやすいJava オブジェクト指向徹底解説 第2版,1485,2022/01/28,有り");
```
注意しなければならないことは、数列などをカンマ区切りしないこと(CSVの区切りと勘違いする)。  

6. メソッド名は、目的の機能から名付けるため、各項目から取り出す名前として「**get**」を付ける。  
**get**メソッド名になったことで、次は使い方を考える必要がある(何事も手順通りにするのが大事)。  

* getメソッドの使い方  
  * 目的：CSV項目を指定して、その項目内容を取得する。  
  * 概要：CSVは、先頭を0から数えるため、数値指定を必要とし、項目内容を文字列として取得するメソッドになる。  
    ※取得後に、文字列のままにするのか数値にするのかなどを考慮する必要があり、取得値は文字列のままとする。  

以下、考案(草案？)。
```java
String number = csv.get(0); // 「1」が取得される。
String isbn = csv.get(1); // 「978-4-79806-500-7」が取得される。
String book = csv.get(2); // 「新わかりやすいJava オブジェクト指向徹底解説 第2版」が取得される。
```
などなど続く。  

以下、上記に基づいた実際のインタフェイス(中身はまだない)。
```java
public String get(int index) {	←☆この文言だけでは不足している(何を取得するつもり？)。
	return "";
}
```
中身よりも実際の呼び出し方をしっかり確定させておくことで、あとからどうとでもできるようになるようだ(日本語OK？)。  

書籍では、名前(string)・年齢(int)・体重(double)で分けてメソッド名を作っていた。  
しかし、それでは身長と体重が混在することにはなるまいか？  
`getDouble`って・・・。  
そこで私は項目名をメソッド名に付けることにした(引き数値に問題があるため、結局使いにくい結果になった)。  
連番(number)・管理番号(isbn)・書籍名(book)などなど(これを**get**を接頭辞としてメソッドを作る)。  
そして、CSVファイルに項目数が何件有るかを返すメソッドも作成する。  

以下、そのプログラム。
```java
package project5Chapter;
import java.text.ParseException;
import java.text.SimpleDateFormat;	// 日付変換。
import java.time.LocalDate;	// 日付変換。
import java.time.ZoneId;	// 日付変換。
import java.util.Date;	// 日付返却用。

public class Csv {
	private String[] items;		// CSVデータの1件を項目データごとに区切る(配列格納)。

	public Csv(String csvString) {
		// コンストラクタ
		this.items = csvString.split(",");	// カンマ区切りで分割後、配列に格納。
	}

	public String get(int index) {
		// CSVファイルの1行から指定された項目番目から指定内容を返却する。
		return items[index];
	}

	public int getNumber(int index) {
		// CSVファイルの連番(0番目)を取得するメソッド。
		return Integer.parseInt(items[index]);
	}

	public String getIsbn(int index) {
		// CSVファイルのISBN(1番目)を取得するメソッド。
		return items[index];
	}

	public String getBook(int index) {
		// CSVファイルの書籍名(2番目)を取得するメソッド。
		return items[index];
	}

	public int getPrice(int index) {
		// CSVファイルの価格(3番目)を取得するメソッド。
		return Integer.parseInt(items[index]);
	}

	public LocalDate getDate(int index) throws ParseException {
		// CSVファイルの日付(4番目)を取得するメソッド。
		SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd");
		Date date = dateFormat.parse(items[index]);
		// 以下、Date → Localdatetime の変換
		LocalDate localDate = LocalDate.ofInstant(date.toInstant(), ZoneId.systemDefault());
		return localDate;
	}

	public boolean getStock(int index) {
		// CSVファイルの在庫有無(5番目)を取得するメソッド。
		return false;
	}

	public int size() {
		// CSVファイルの各項目個数を返却する。
		return items.length;
	}

	public static void main(String[] args) {
		String str = "1,978-4-79806-500-7,新わかりやすいJava オブジェクト指向徹底解説 第2版,1485,2022/01/28,有り";
		Csv csv = new Csv(str);
		String book = csv.getBook(2);	←☆使いづらい(引数を項目番目にするのは間違っている)。
		System.out.println("本の名前：" + book);	// 本の名前：新わかりやすいJava オブジェクト指向徹底解説 第2版
		System.out.println("出版日：" + csv.getBook(4));	// 出版日：2022/01/28
	}
}
```

* 結論  
  処理内容を把握した場合、どんなクラスにするかを考えることが重要(プログラミング方法は手段でしかない)。  
  そのためにも「〜〜〜の機能を実現するクラス」を真っ先に考える必要がある。  
  1. フィールド変数を考える。  
  1. 目的達成の機能実現メソッドを考える(**どういう風に使えるのが便利か？**など)。  
     その結果、引数や戻り値が自動的に決まる(インプット／アウトプットであるAPIを先に決めるのが大事)。  
  1. メソッドの中身をコーディングする。  
  1. 動作確認用に、mainメソッドの中で作成したクラスのインスタンス生成後にそのメソッドを使い、処理を実行する。  


<a name="practicaluseObjectorientation5Chapter_whatisrecord"></a>
##### 第5章-5.2　recordとは。
Java16(2021年)に生まれた新機能として、**record**があり、これは「**データを集めたオブジェクト**が1行の記述で簡単に作成できる」ようになった。  
データ専用のコンテナ(もどき)クラスの概念であり、データの大半は読み取り専用かつメソッドも自動生成のみで十分なため、機能を単じゅんんにして生まれたのが、これ。  
そのため、内容の変更ができず、継承してサブクラスを作ることもできない。  
その代わり、簡単に定義できる。  
定義例）
`public record Book(String number, String isbn, String book, int price, LocalDate date, boolean stock){}`  
インスタンス例）
`Book book = new Book("1", "978-4-79806-500-7", "オブジェクト指向徹底解説", 1485, LocalDate.of(2022,1,28),true);`  
データの取り出し例）
`String number = book.number();`・
`String isbn = book.isbn();`・
`boolean stock = book.stock();`  
※**ゲッター**・**toString()**・**equals()**・**hashcode()**は自動生成されるが、**セッター**は作られず作れない。  
値の表示例）
`System.out.println(book);`  

上記4種類のメソッドが自動生成されるため、便利ではあるが、セッター以外のメソッド作成・コンストラクタ増加など可能ではあるが、その場合は、従来のクラスから作成した方が使い勝手がよくなる・・・はず。  

* Eclipse上での自動生成手順  
  * クラスディレクトリ上で右クリック。  
  * **New**---\>**Record**  
  * **New Java Record**画面にて、必要な名前入力など実施。  
  * **Finish**ボタンクリック。  
  * 名前を付けたファイルが作成され、そこにレコードクラスが作られている。  

* recordの特徴(不変性)  
  内容を変えられないことが決まっている。  
  * recordは継承**できない**。  
  * フィールド変数は、すべて**private final**。  
  * セッターがない(コンパイルエラー)。  

* recordへの新機能。  
  * コンストラクタのオーバーロードが可能。  
  * コンストラクタのオーバーライドが可能。  
  * デフォルトのゲッターをオーバーライド可能。  
    ※コンストラクタへのチェック機能が使えなくなる。  
  * デフォルトの**toString()**・**equals()**・**hashcode()**がオーバーライド可能。  
  * インスタンスメソッド定義が可能。  
  * クラスメソッド定義が可能。  
  * インタフェイスの実装可能。  
  * アノテーションを付けることが可能。  
  * ネストのrecord作成が可能(class・record定義に、別の新たなrecordを定義できる)。  

イミュータブルなレコードを作ったはずだが、取り出し方が分からない。  


<a name="practicaluseObjectorientationBibliography"></a>
<details><summary>参考文献</summary>

書籍名：新わかりやすいJava オブジェクト指向徹底解説 第2版  
    出版社：<https://www.shuwasystem.co.jp/book/9784798065007.html>  
    著者：<https://k-webs.jp/oop/>  
Java版のオブジェクト指向本はこれしか持っていない。  

<details><summary>目次</summary>

まずは概要(勝手に改行を加えた)。
> あなたはオブジェクト指向を本当に理解できていますか？ その問いに、誰もがイエスと答えられるように、本書を書き下ろしました。  
> 本書は、Javaのオブジェクト指向について、わかりやすい図版や先輩ネコと新人ネコの楽しい会話文でじっくり丁寧に解説したJavaオブジェクト指向徹底解説本の第二版です。  
> Java8で登場したラムダ式やストリーム処理はもちろん、オブジェクトモデリングやrecordについての詳細な解説を新たに追加しました。  

* 目次  
  * 第1章 [クラスの作り方](#practicaluseObjectorientation1Chapter)  
    * 1.1 オブジェクトとは  
      * 1.オブジェクトって何？  
      * 2.データの集まりをオブジェクトにする  
      * 3.まずクラスを作る  
      * 4.クラスの作り方  
      * 5.基本機能として必要なもの  
    * 1.2 クラスを作る  
      * 1.クラスを作る手順  
      * 2.完成したクラスについて  
    * 1.3 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第2章 [インスタンスの作り方と使い方](#practicaluseObjectorientation2Chapter)  
    * 2.1 インスタンスを作る  
      * 1.作成には new演算子とコンストラクタを使う  
      * 2.作成したインスタンスはクラス型の変数に代入する  
      * 3.インスタンスとは  
    * 2.2 ゲッターとセッターの使い方  
      * 1.メンバ参照演算子  
      * 2.ゲッターの使い方  
      * 3.セッターの使い方  
    * 2.3 メソッドを追加する  
      * 1.toStringメソッドの作成  
      * 2.[toStringメソッドを使ってみる](#practicaluseObjectorientation2Chapter_tostringMethod)  
      * 3.メソッドを増やすには  
      * 4.メソッドを書いてみよう  
    * 2.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第3章 [クラスの仕組み](#practicaluseObjectorientation3Chapter)  
    * 3.1 他のクラスからのアクセスを制限する  
      * 1.privateとpublic  
      * 2.privateでもpublicでもないケース  
      * 3.カプセル化とは  
    * 3.2 [メンバの仕組み](#practicaluseObjectorientation3Chapter_HowMembersWork)  
      * 1.スタティックメンバとは  
      * 2.インスタンスメンバとは  
      * 3.インスタンスメンバとスタティックメンバの混在  
    * 3.3 コンストラクタの仕組み  
      * 1.[オーバーロード](#practicaluseObjectorientation3Chapter_overload)  
      * 2.コンストラクタをオーバーロードする  
      * 3.[thisによるコンストラクタの簡単化](#practicaluseObjectorientation3Chapter_simplificationConstructor)  
      * 4.[デフォルトコンストラクタ](#practicaluseObjectorientation3Chapter_defaultConstructor)  
    * 3.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第4章 [インスタンスと参照](#practicaluseObjectorientation4Chapter)  
    * 4.1 参照とは  
      * 1.参照とその役割  
      * 2.参照を使う理由  
    * 4.2 参照を意識する  
      * 1.変数から変数への代入  
      * 2.イミュータブル（immutable）なクラス  
    * 4.3 [完全にイミュータブルなクラス](#practicaluseObjectorientation4Chapter_finalImmutable)  
    * 4.4 [参照型](#practicaluseObjectorientation4Chapter_referencetype)  
      * 1.Java言語の型  
      * 2.[nullとは](#practicaluseObjectorientation4Chapter_referencetype_nulltype)  
    * 4.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第5章 [オブジェクト・モデリング](#practicaluseObjectorientation5Chapter)  
    * 5.1 何かの機能を実現するクラス  
      * 1.処理の概要  
      * 2.クラスの定義（仕様）を考える  
      * 3.クラスの最終的な仕様を検討する  
      * 4.コーディング  
      * 5.クラスのインスタンスを作って処理を実行する  
      * 6.結論  
    * 5.2 [record](#practicaluseObjectorientation5Chapter_whatisrecord)  
      * 1.recordとは  
      * 2.recordの定義と機能  
      * 3.recordへの機能追加  
      * 4.完全にイミュータブルなレコード  
      * 5.簡易な使い方  
    * 5.3 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第6章 継承とは  
    * 6.1 クラス図  
      * 1.クラス図の見方  
      * 2.クラス図の書き方  
    * 6.2 継承  
      * 1.継承してクラスを作る  
      * 2.インスタンスの初期化  
      * 3.継承の効果を確認する  
    * 6.3 継承の規則  
      * 1.Is-a の関係  
      * 2.継承できないクラス  
      * 3.封印されたクラス（シールクラス）  
      * 4.継承できないメンバ  
    * 6.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第7章 継承関係  
    * 7.1 継承ツリー  
      * 1.継承ツリーとは  
      * 2.Objectクラス  
    * 7.2 コンストラクタの連鎖  
      * 1.コンストラクタの連鎖  
      * 2.super( )の省略  
    * 7.3 複数のクラスを1つのファイルにする  
    * 7.4 protected修飾子  
      * 1.protectedの機能  
      * 2.protectedの注意点  
      * 3.アクセス修飾子のまとめ  
    * 7.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第8章 参照の自動型変換  
    * 8.1 参照の自動型変換  
      * 1.自動型変換  
    * 8.2 アップキャストとダウンキャスト  
      * 1.視覚的な模式図  
      * 2.アップキャストとダウンキャスト  
    * 8.3 instanceof演算子  
    * 8.4 switchによる型の判定  
      * 1.switch文／switch式  
      * 2.switchによるオブジェクト型の判定  
      * 3.関係式による条件  
    * 8.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第9章 ポリモーフィズム（多態性）  
    * 9.1 オーバーロード  
      * 1.サブクラスでのオーバーロード  
      * 2.メソッドのシグネチャー  
    * 9.2 オーバーライド  
      * 1.オーバーライドとは  
      * 2.オーバーライドの例外  
      * 3.@Overrideアノテーション  
    * 9.3 ポリモーフィズム（多態性）  
      * 1.ポリモーフィズムとは  
      * 2.ダイナミックバインディング  
      * 3.汎用化の仕組み  
    * 9.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第10章 抽象クラス  
    * 10.1 抽象クラスとは  
      * 1.抽象クラスの特徴  
      * 2.抽象クラスの書き方  
    * 10.2 抽象クラスを継承する  
      * 1.抽象メソッドの実装  
      * 2.サブクラスも抽象クラスにする  
    * 10.3 抽象クラスのクラス図  
    * 10.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第11章 インタフェース  
    * 11.1 インタフェースとは  
      * 1.インタフェースの定義  
      * 2.クラスへの実装  
      * 3.封印されたインタフェース  
    * 11.2 インタフェース型への型変換  
      * 1.インタフェース型  
      * 2.インタフェース型への型変換  
    * 11.3 インタフェースによるポリモーフィズム  
      * 1.ポリモーフィズム  
      * 2.インタフェースの使い方  
    * 11.4 インタフェースの継承  
      * 1.インタフェース同士の継承  
      * 2.インタフェースはサブクラスに継承される  
    * 11.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第12章 例外処理の基礎  
    * 12.1 例外処理の必要性  
      * 1.例外とは  
      * 2. if文による例外対策と限界  
    * 12.2 例外処理  
      * 1.throw文で例外を投げる  
      * 2.try文で例外処理をする  
    * 12.3 例外処理の手順と流れ  
      * 1.例外処理のあるプログラム  
      * 2.例外の伝播  
    * 12.4 例外の型  
      * 1.例外クラス  
      * 2.Errorクラス（システムエラー）  
      * 3.チェック例外  
      * 4.実行時例外(非チェック例外）  
    * 12.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第13章 例外処理の使い方  
    * 13.1 例外の投げ方  
      * 1.例外の投げ方  
      * 2.例外のコンストラクタとメソッド  
    * 13.2 カスタム例外  
      * 1.カスタム例外クラスの作り方  
      * 2.カスタム例外クラスの使い方  
    * 13.3 例外のかわし方と受け方  
      * 1.例外をかわす  
      * 2.複数のcatchブロック  
      * 3.マルチキャッチ  
      * 4. finallyブロック  
    * 13.4 オーバーライドと例外処理  
    * 13.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第14章 ファイルとディレクトリの操作  
    * 14.1 Pathインタフェースの使い方  
      * 1.パスオブジェクトの作成  
      * 2.絶対パスと相対パス  
      * 3.Pathインタフェースのメソッド  
      * 4.Pathインタフェースのその他のメソッド  
    * 14.2 Filesクラスの使い方  
      * 1.ディレクトリの作成  
      * 2.ファイルの作成  
      * 3.ファイルのコピー  
      * 4.ファイル名の変更と移動  
      * 5.ファイル削除  
      * 6.ディレクトリの削除  
      * 7.Filesクラスのメソッドのまとめ  
    * 14.3 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第15章 ファイル入出力  
    * 15.1 I/Oストリームと標準クラス  
      * 1.I/Oストリームとは  
      * 2.バイナリストリームとテキストストリーム  
      * 3.I/Oストリームのクラス  
    * 15.2 テキスト入力ストリーム  
      * 1.BufferedReaderの使い方  
      * 2.文字セットを指定して読み出す方法  
    * 15.3 リソース付きtry文  
      * 1.例外処理  
    * 15.4 テキスト出力ストリーム  
      * 1.PrintWriterの使い方  
      * 2.BufferedWriterで追記する  
      * 3.Scanner --- データを解析して入力する方法  
    * 15.5 オブジェクトの入出力  
      * 1.ObjectOutputStreamとObjectInputStream  
      * 2.オブジェクトとデータの入出力  
      * 3.シリアライズとデシリアライズ  
    * 15.6 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第16章 コレクションフレームワークとリスト  
    * 16.1 コレクションフレームワーク  
      * 1.コレクションフレームワークの構成  
      * 2.各クラスの特徴  
      * 3.格納するオブジェクトの要件  
    * 16.2 リストの使い方  
      * 1.ArrayList  
      * 2.一般的なオブジェクトのリスト  
      * 3.ラッパークラス型のリスト  
      * 4.LinkedList  
    * 16.3 リストのAPI  
      * 1.ArrayListのコンストラクタ  
      * 2.Listインタフェースのメソッド  
      * 3.配列からリストを作る  
      * 4.既存のリストから不変リストを作る  
      * 5.リストを並び替える（sortメソッド）  
    * 16.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第17章 SetとMap  
    * 17.1 Setの使い方  
      * 1.Set系クラスの特徴  
      * 2.HashSetクラス  
      * 3.LinkedHashSetクラス  
      * 4.TreeSetクラス  
    * 17.2 Set系のAPI  
    * 17.3 Mapの使い方  
      * 1.Map系クラスの特徴  
      * 2.HashMapクラス  
      * 3.すべてのエントリを取り出す  
      * 4.LinkedHashMapとTreeMap  
    * 17.4 Map系のAPI  
    * 17.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第18章 総称型とインタフェースの応用  
    * 18.1 総称型  
      * 1.基本的な総称型の作成  
      * 2.総称型のインタフェース  
      * 3.境界ワイルドカード型  
      * 4.結論  
    * 18.2 インタフェース文法の拡張  
      * 1.デフォルトメソッド  
      * 2.スタティックメソッド  
    * 18.3 匿名クラス  
      * 1.匿名クラス  
    * 18.4 ネストクラス  
    * 18.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第19章 ラムダ式  
    * 19.1 ラムダ式とは  
      * 1.ラムダ式の書き方  
      * 2.ラムダ式を使う  
    * 19.2 ラムダ式の詳細  
      * 1.関数型インタフェース  
      * 2.ラムダ式の文法  
      * 3.標準の関数型インタフェース  
    * 19.3 メソッド参照とコンストラクタ参照  
      * 1.クラスメソッド参照  
      * 2.インスタンスメソッド参照  
      * 3.コンストラクタ参照  
    * 19.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第20章 ストリーム処理入門  
    * 20.1 ストリーム処理の概要  
      * 1.ストリーム処理とは  
      * 2.簡単なストリーム処理  
      * 3.いろいろなソースからのストリーム生成  
    * 20.2 中間操作の概要  
      * 1.中間操作メソッドの概要  
      * 2.例題で使用するPCレコードのリストについて  
    * 20.3 いろいろな中間操作  
      * 1. 抽出（filter）  
      * 2. 変換（map）  
      * 3.重複の除去 （distinct）  
      * 4.並び替え （sorted）  
      * 5.処理のスキップと上限 （skip 、 limit）  
      * 6.平坦化 （flatMap）  
      * 7.１対多変換（mapMulti）  
      * 8.切り捨てと切り取り（dropWhile、takeWhile）  
      * 9.デバッグ処理（peek）  
    * 20.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第21章 ストリーム処理の応用  
    * 21.1 基本的な終端操作  
      * 1.終端操作メソッドの概要  
      * 2.条件にマッチするか調べる（～Match）  
      * 3.存在するかどうか調べて結果を受け取る（find～）  
      * 4.ひとつの値に畳み込む（reduce）  
      * 5. 基本的な集計（count、sum、average、max、min）  
      * 6.最大、最小のオブジェクトを得る（max、min）  
    * 21.2 collectによる終端操作  
      * 1.分類（groupingBy、partitioningBy）  
      * 2.変換（toList、toSet、toMap、toCollection、toUnmodifiableXXX）  
      * 3.文字列連結（joining）  
      * 4.計算（counting、summingXXX、averagingXXX、maxBy、minBy、summarizingXXX）  
      * 5.tee型のパイプライン処理（teeing）  
    * 21.3 Optionalクラス  
      * 1.Optional型の値の作成  
      * 2.値の取り出し  
      * 3.ストリーム処理  
      * 4.プリミティブ型のOptional  
    * 21.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第22章 日付と時刻  
    * 22.1 Date and Time APIについて  
    * 22.2 日付の作り方と表示方法  
      * 1.日付の作り方  
      * 2.日付の編集  
      * 3.和暦で表示する  
    * 22.3 日付の操作  
      * 1.日付から値を取り出す  
      * 2.日付の計算  
      * 3.日付の比較  
      * 4.期間の計算  
      * 5.日付のストリーム  
      * 6.カレンダーの計算  
    * 22.4 その他のクラス  
      * 1.LocalTimeとLocalDateTime  
      * 2.時間についての期間  
    * 22.5 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第23章 文字列と正規表現  
    * 23.1 文字列  
      * 1.文字列の特徴  
      * 2.テキストブロック  
      * 3.Stringクラスの主なAPI  
      * 4.Stringクラスのメソッドの使い方  
      * 5.文字列の連結とStringBuilderクラス  
    * 23.2 正規表現  
      * 1.正規表現とは  
      * 2.正規表現の文法  
      * 3.含む、含まない、を調べる  
    * 23.3 正規表現の利用  
      * 1.文字列の置き換えと分割  
      * 2.文字列の検査  
      * 3.Scannerクラスの区切り文字  
    * 23.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第24章 列挙型  
    * 24.1 列挙型  
      * 1.列挙型の必要性  
      * 2.列挙型の作り方と特徴  
    * 24.2 列挙型の使い方  
      * 1.列挙型の値を比較する  
      * 2.switch文でcaseラベルとして使う  
      * 3.列挙型のメソッド  
    * 24.3 独自の列挙型の作成  
      * 1.列挙型を作成する  
    * 24.4 まとめとテスト  
      * 1.まとめ  
      * 2.演習問題  
  * 第25章 マルチスレッド  
    * 25.1 マルチスレッドの処理  
      * 1.マルチスレッドと非同期処理  
      * 2.スレッドの作成と実行  
    * 25.2 スレッドプールの利用  
      * 1.スレッドプールとは  
      * 2.スレッドプールの使い方  
    * 25.3 CompletableFuture  
      * 1.CompletableFutureとは  
      * 2.supplyAsync()による非同期処理の起動  
      * 3.thenAccept（）による後処理の実行  
      * 4.エラー対策  
      * 5.非同期処理を連結する  
      * 6.非同期処理を結合する  
    * 25.4 まとめ  
  * 補足資料  
    * 1.LocalTime、LocalDateTimeクラスの主なAPI  
    * 2.日付、時間の編集表示のためのパターン文字  
    * 3.printfの書式指定  
    * 4.InputクラスのAPI（jp.kwebs.Input）  
    * 5.モジュールシステム  
    * 6.URL一覧  
    * 7.用語集  

</details>

</details>

</details>



<a name="practicaluseDesignpattern"></a>
<details><summary>応用知識-デザインパターン</summary>

<details><summary>参考文献</summary>

</details>


</details>



<a name="practicaluseSpringFramework"></a>
<details><summary>応用知識-フレームワークSpring</summary>

<a name="practicaluseSpringFramework_whatissts"></a>
### SpringFrameworkとは
[ガイド](https://spring.pleiades.io/guides)  
[Spring Framework](https://spring.io/projects/spring-framework)(英語ページ)を使う目的は、変更に強いWebアプリケーションを作るため。  
[Spring Framework Documentation](https://spring.pleiades.io/spring-framework/docs/current/reference/html/overview.html)  
[Spring Initializr でプロジェクトの作成](https://spring.pleiades.io/quickstart)  
[Spring Boot アプリケーションの構築](https://spring.pleiades.io/guides/gs/spring-boot/)  
[Thymeleaf Web 画面の作成](https://spring.pleiades.io/guides/gs/serving-web-content/)  

* [必要条件](https://spring.pleiades.io/guides/gs/serving-web-content/)(最低限の環境)  
  * [Eclipse STS](https://spring.io/tools)や[IntelliJ IDEA](https://www.jetbrains.com/ja-jp/idea/download)のような任意のIDEまたは[VSCode](https://code.visualstudio.com/download)([日本語化パック](https://marketplace.visualstudio.com/items?itemName=MS-CEINTL.vscode-language-pack-ja))のようなテキストエディター  
  * [Java](https://www.oracle.com/jp/java/)1.8以降  
  * [Gradle 7.5+(英語)](https://gradle.org)または[Maven 3.5+[Apache](英語)](https://maven.apache.org/index.html)  
  * コードを直接IDEにインポートすることもできます。  
    * [Eclipse Spring Tool Suite (STS)](https://spring.pleiades.io/guides/gs/sts/)  
    * [IntelliJ IDEA](https://spring.pleiades.io/guides/gs/intellij-idea/)  
    * [VSCode](https://spring.pleiades.io/guides/gs/guides-with-vscode/)  

* 仮想環境で勉強するのがいい？  
  [Docker for Java developers lab](https://docs.docker.jp/develop/index.html)  
  [Build your Java image](https://docs.docker.com/language/java/build-images/)  
  [Eclipse Spring Tool Suite](https://spring.pleiades.io/guides/gs/sts/)  

* 開発案件  
  * [ニンテンドーアカウント刷新プロジェクトの裏側　27カ月にわたる試行錯誤、キーパーソンが語る](https://www.itmedia.co.jp/news/articles/2305/11/news048.html)  
> PerlからJavaへの書き換えは現在も進行中  

<details><summary>IDE(Spring Tools 4 for Eclipse)利用失敗。</summary>

今回は、[Spring Tools 4 for Eclipse](https://spring.io/tools)を使う。  
当たり前だが、これだけでは、
**'Import Getting Started Content' has encounterd a proble. BindException: Can't assign requested address**
と言うエラーが出る。  
<https://start.spring.io>からプロジェクトを作成できるようだが、これもエラーになる(インポートに失敗するため、どこに問題があるのか分からない)。  
これは、
> **BindException**の意味的に、SpringToolSuite4が何かしらのサーバを建てようとして、ポートが既存プロセスに使われてて、そこで止まるという現象っぽいんですよね...

通常の利用ポートは**8080**だが、今回は全く無関係な番号がログに出力された。  
ちなみに、ポート番号を任意に変更する場合、**プロジェクトディレクトリ---\>src---\>main---\>resources---\>**の**application.properties**に、`server.port=80`もしくは、**application.yml**ファイルに
```text
server:
  port: 80
```
を記載する。  

この原因は、環境整備が不十分というのが1つの原因。  
以下、SpringToolSuite4を起動している状態でポート番号が使われているかを確認する。
```terminal
$ lsof -i:62679
$
```
その結果、何も出てきていない。  
その理由は、
> ただ単に、ライブラリが足りないかバインドに失敗している

IDEだけではなく、他にもインストールする必要があるのを完全に見落としていた。
```terminal
$ brew list gradle
Error: No such keg: /opt/homebrew/Cellar/gradle
$
```

</details>

以下、事前にインストールしておくこと。  

<details><summary>グラドルインストール。</summary>

以下、[gradle](https://gradle.org)を[インストール](https://gradle.org/install/)する。
```terminal
$ brew install gradle	←☆インストール実施。
==> Fetching dependencies for gradle: openjdk@17
==> Fetching openjdk@17
==> Downloading https://ghcr.io/v2/homebrew/core/openjdk/17/manifests/17.0.6
######################################################################## 100.0%
　　　・
　　　・
　　　・
==> Running `brew cleanup gradle`...
Disable this behaviour by setting HOMEBREW_NO_INSTALL_CLEANUP.
Hide these hints with HOMEBREW_NO_ENV_HINTS (see `man brew`).
asakunotomohiro has logged off s022 from .
$ brew cleanup gradle
$ brew list gradle	←☆インストールされていることを確認。
/opt/homebrew/Cellar/gradle/8.0.2/bin/gradle
/opt/homebrew/Cellar/gradle/8.0.2/libexec/bin/gradle
/opt/homebrew/Cellar/gradle/8.0.2/libexec/docs/ (2568 files)
/opt/homebrew/Cellar/gradle/8.0.2/libexec/lib/ (238 files)
/opt/homebrew/Cellar/gradle/8.0.2/libexec/src/ (8775 files)
$
$ gradle -v	←☆バージョン確認。

Welcome to Gradle 8.0.2!

Here are the highlights of this release:
 - Improvements to the Kotlin DSL
 - Fine-grained parallelism from the first build with configuration cache
 - Configurable Gradle user home cache cleanup

For more details see https://docs.gradle.org/8.0.2/release-notes.html


------------------------------------------------------------
Gradle 8.0.2
------------------------------------------------------------

Build time:   2023-03-03 16:41:37 UTC
Revision:     7d6581558e226a580d91d399f7dfb9e3095c2b1d

Kotlin:       1.8.10
Groovy:       3.0.13
Ant:          Apache Ant(TM) version 1.10.11 compiled on July 10 2021
JVM:          17.0.6 (Homebrew 17.0.6+0)
OS:           Mac OS X 12.6 aarch64

$
```

</details>

<details><summary>メイヴンインストール。</summary>

マーヴェンと呼びそうになる。  
[Maven](https://maven.apache.org/index.html)は不要だが、また整備不良で詰まった場合困るため、都合よく今回インストールする。  
しかし、[Homebrew](https://brew.sh/index_ja)がない？  
[インストール方法](https://maven.apache.org/download.cgi)にファイルダウンロードからのインストールのみの説明しか見当たらない。  
そして、brewコマンドにて、状況を以下確認した。
```terminal
$ brew search maven	←☆コマンドの確認
Warning: Error searching on GitHub: GitHub API Error: Requires authentication	←☆何の警告？
The GitHub credentials in the macOS keychain may be invalid.
Clear them with:
  printf "protocol=https\nhost=github.com\n" | git credential-osxkeychain erase
Create a GitHub personal access token:
https://github.com/settings/tokens/new?scopes=gist,repo,workflow&description=Homebrew
echo 'export HOMEBREW_GITHUB_API_TOKEN=your_token_here' >> ~/.zshrc


==> Formulae	←☆ある。
maven       maven-completion        maven-shell     maven@3.2       maven@3.3       maven@3.5

==> Casks	←☆これらはスペル違いだが関係あるのか？
marvel      marvin      mauve       mavensmate
$
```
3.8.xが新しいはずなのに、なさそうだ？  

以下、インストール実施。
```terminal
$ brew install maven
==> Downloading https://formulae.brew.sh/api/formula.jws.json
######################################################################## 100.0%
==> Downloading https://formulae.brew.sh/api/cask.jws.json
　　　・
　　　・
　　　・
==> Running `brew cleanup maven`...
Disable this behaviour by setting HOMEBREW_NO_INSTALL_CLEANUP.
Hide these hints with HOMEBREW_NO_ENV_HINTS (see `man brew`).
$ brew cleanup maven
$ brew list maven
/opt/homebrew/Cellar/maven/3.9.1/bin/mvn
/opt/homebrew/Cellar/maven/3.9.1/bin/mvnDebug
/opt/homebrew/Cellar/maven/3.9.1/bin/mvnyjp
/opt/homebrew/Cellar/maven/3.9.1/libexec/bin/ (4 files)
/opt/homebrew/Cellar/maven/3.9.1/libexec/boot/ (2 files)
/opt/homebrew/Cellar/maven/3.9.1/libexec/conf/ (3 files)
/opt/homebrew/Cellar/maven/3.9.1/libexec/lib/ (75 files)
$
$ maven --version
zsh: command not found: maven
$ mvn --version	←☆コマンド名を省略しないでほしいね(焦るわ)。
Apache Maven 3.9.1 (2e178502fcdbffc201671fb2537d0cb4b4cc58f8)
Maven home: /opt/homebrew/Cellar/maven/3.9.1/libexec
Java version: 20, vendor: Homebrew, runtime: /opt/homebrew/Cellar/openjdk/20/libexec/openjdk.jdk/Contents/Home
Default locale: ja_JP, platform encoding: UTF-8
OS name: "mac os x", version: "12.6", arch: "aarch64", family: "mac"
$
```

</details>

<details><summary>グラドルプロセス起動方法不明。</summary>

上記インストールをするだけではエラーを解消できない。  
そして、グラドルを起動する方法も分からない。  

以下、環境変数上でのステータス確認。
```terminal
$ gradle --status
No Gradle daemons are running.
   PID STATUS   INFO
 59061 STOPPED  (after the daemon was no longer found in the daemon registry)

Only Daemons for the current Gradle version are displayed. See https://docs.gradle.org/8.0.2/userguide/gradle_daemon.html#sec:status
$
```

以下、プロジェクト上でのステータス確認。
```terminal
$ ./gradlew --status

Welcome to Gradle 7.6.1!

Here are the highlights of this release:
 - Added support for Java 19.
 - Introduced `--rerun` flag for individual task rerun.
 - Improved dependency block for test suites to be strongly typed.
 - Added a pluggable system for Java toolchains provisioning.

For more details see https://docs.gradle.org/7.6.1/release-notes.html

No Gradle daemons are running.
   PID STATUS   INFO
 59147 STOPPED  (after the daemon was no longer found in the daemon registry)

Only Daemons for the current Gradle version are displayed. See https://docs.gradle.org/7.6.1/userguide/gradle_daemon.html#sec:status
$
```
どちらもプロセスが止まっている。  
プロジェクトはSpringToolSuite4を起動した状態で確認したが、それでも動いていないという・・・。  
完全にお手上げ。  

</details>

<a name="practicaluseSpringFramework_springGuidesStart"></a>
#### 入門ガイド通りに勉強開始
Spring Tools 4 for Eclipseのメニューから「**Import Spring Getting Started Content**」を選ぶ(日本語では**Spring入門コンテンツのインポート**)。  
あとは、解説通りに、検索ボックスに**rest**と入力し、**Rest Service**を選択後、BuildType(ビルドタイプ)に**Gradle**を選び、CodeSets(コードセット)に**initial**(初期)および**complete**(完全)を選択する。  
ホームページ<https://spring.io/guides/gs/rest-service/>は、開いたまま(チェックを入れたまま)。  
**Finishi**(完了)ボタン押下。  

上記の方法ではエラーのままになっていたため、[`clone`コマンド](https://spring.pleiades.io/guides/gs/serving-web-content/)にて作業を進める。


<details><summary>エラー解消できず。</summary>

以下、ホームディレクトリの.gradleディレクトリ削除すること。
```terminal
$ ll -d ~/.gradle	←☆このディレクトリを消すことで、プロジェクト作成がうまくいく。
drwxr-xr-x  5 asakunotomohiro  staff  160  3 22 13:37 /Users/asakunotomohiro/.gradle/
$
```
駄目だった。  

以下のエラーが再発した(ポート番号変更後は中身が変わるもののエラーが出ることに変わりない)。
```text
2023-04-12T16:20:25.193+0900 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonMain] Assuming the daemon was started with following jvm opts: [--add-opens, java.base/java.util=ALL-UNNAMED, --add-opens, java.base/java.lang=ALL-UNNAMED, --add-opens, java.base/java.lang.invoke=ALL-UNNAMED, --add-opens, java.base/java.util=ALL-UNNAMED, --add-opens, java.prefs/java.util.prefs=ALL-UNNAMED, --add-opens, java.prefs/java.util.prefs=ALL-UNNAMED, --add-opens, java.base/java.nio.charset=ALL-UNNAMED, --add-opens, java.base/java.net=ALL-UNNAMED, --add-opens, java.base/java.util.concurrent.atomic=ALL-UNNAMED, -XX:MaxMetaspaceSize=256m, -XX:+HeapDumpOnOutOfMemoryError, -Xms256m, -Xmx512m, -Dfile.encoding=UTF-8, -Duser.country=JP, -Duser.language=ja, -Duser.variant]
2023-04-12T16:20:25.275+0900 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=3049c44c-404b-40b8-839a-6dcea1910bbf,javaHome=/opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home,daemonRegistryDir=/Users/asakunotomohiro/.gradle/daemon,pid=44180,idleTimeout=10800000,priority=NORMAL,daemonOpts=--add-opens,java.base/java.util=ALL-UNNAMED,--add-opens,java.base/java.lang=ALL-UNNAMED,--add-opens,java.base/java.lang.invoke=ALL-UNNAMED,--add-opens,java.base/java.util=ALL-UNNAMED,--add-opens,java.prefs/java.util.prefs=ALL-UNNAMED,--add-opens,java.prefs/java.util.prefs=ALL-UNNAMED,--add-opens,java.base/java.nio.charset=ALL-UNNAMED,--add-opens,java.base/java.net=ALL-UNNAMED,--add-opens,java.base/java.util.concurrent.atomic=ALL-UNNAMED,-XX:MaxMetaspaceSize=256m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=UTF-8,-Duser.country=JP,-Duser.language=ja,-Duser.variant]
　　　・
　　　・
　　　・
```

以下、プロセスが完全に終了後にディレクトリ削除してやり直しても駄目だった。
```terminal
$ ps -ef | grep eclipse
501 42703 42675   0  2:31PM ttys022    0:00.00 grep --color=always -EHin eclipse
$
```

</details>

<details><summary>通常のEclipseからの導入も失敗。</summary>

* インストール手順  
  1. メニュー---\>Help---\>Eclipse Marketplace...  
  1. Find---\>**Spring Tools 4**を検索。  
     最新版を選ぶ(私は[Spring Tools 4 (aka Spring Tool Suite 4) 4.18.0.RELEASE](https://marketplace.eclipse.org/content/spring-tools-4-aka-spring-tool-suite-4)を選んだ)。  
  1. よく分からないが、全部選んでインストールを継続(デフォルトでは2個ほどチェックが外れていたが、すべて付けた)。  
  1. ライセンスに同意して終了。  

* プロジェクト作成手順  
  1. メニューから新規プロジェクトを選ぶ。  
  1. Gradle---\>Gradle Projectを選ぶ。  
  1. **How to experience the best Gradle integration**画面が何か分からないが、次の画面に進む。  
  1. プロジェクト名を決める(**Working sets**が何か分からないので放置)。  
  1. オプション画面は何もしない。  
  1. プロジェクト完了するはず？  

しかし、失敗。
```text
org.gradle.tooling.GradleConnectionException: Could not execute build using connection to Gradle distribution 'https://services.gradle.org/distributions/gradle-7.4.2-bin.zip'.
　　　・
　　　・
　　　・
  log file: /Users/asakunotomohiro/.gradle/daemon/7.4.2/daemon-43259.out.log
----- Last  20 lines from daemon log file - daemon-43259.out.log -----
2023-04-12T15:05:19.644+0900 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding remote address /fe80:0:0:0:18df:e5c3:299e:5bcc%en0
　　　・
　　　・
　　　・
----- End of the daemon log -----

　　　・
　　　・
　　　・
    ... 29 more
```

</details>

以下、cloneコマンドを利用した作業。
```terminal
$ git clone https://github.com/spring-guides/gs-serving-web-content.git
Cloning into 'gs-serving-web-content'...
remote: Enumerating objects: 1242, done.
remote: Counting objects: 100% (92/92), done.
remote: Compressing objects: 100% (48/48), done.
remote: Total 1242 (delta 54), reused 78 (delta 41), pack-reused 1150
Receiving objects: 100% (1242/1242), 1.13 MiB | 4.32 MiB/s, done.
Resolving deltas: 100% (776/776), done.
$ cd gs-serving-web-content/initial
$ ll
total 88
drwxr-xr-x  4 asakunotomohiro  staff   128  4 18 18:04 src/
-rw-r--r--  1 asakunotomohiro  staff    41  4 18 18:04 settings.gradle
-rw-r--r--  1 asakunotomohiro  staff  1590  4 18 18:04 pom.xml
-rwxr-xr-x  1 asakunotomohiro  staff  6301  4 18 18:04 mvnw.cmd*
-rwxr-xr-x  1 asakunotomohiro  staff  9895  4 18 18:04 mvnw*
-rw-r--r--  1 asakunotomohiro  staff  2763  4 18 18:04 gradlew.bat
-rwxr-xr-x  1 asakunotomohiro  staff  8070  4 18 18:04 gradlew*
drwxr-xr-x  3 asakunotomohiro  staff    96  4 18 18:04 gradle/
-rw-r--r--  1 asakunotomohiro  staff   560  4 18 18:04 build.gradle
$
```
このディレクトリをEclipseで読み込む。  
そして、Eclipseの`/Users/asakunotomohiro/eclipse/eclipse-workspace/gs-serving-web-content/complete/src/main/java/com/example/servingwebcontent/GreetingController.java`に対して、コンパイルを掛ける(実際には、コンパイルというのか分からないが、javaファイルに対してなので間違ってはないだろう)。  

* コンパイル手順  
  1. メニュー---\>**Run**---\>**Run Configurations...**  
  1. 左ペイン---\>**Java Application**  
  1. **Main**タブ---\>**Project:**---\>**Browse...** クリック  
  1. **complete**ディレクトリを選び、確定。  
  1. 同画面(**Run Configurations**)---\>Mainタブ---\>**Main Class:**---\>**Search...** クリック  
  1. **Select Main Type**画面にて、**ServingWebContentApplication - com.example.servingwebcontent**を選び、確定。  
     入力後画面に**com.example.servingwebcontent.ServingWebContentApplication**が入力されていること。  
  1. **Run**ボタンクリック(コンパイル完了)。  
  1. ブラウザ上のURL欄に、<http://localhost:8080/greeting>を入力後、確定。  
  1. **Hello, World!** が表示されれば動作確認完了。  

* 別の確認手順  
  * URLの引数に任意の文字を渡し、**World**の文字を書き換える。  
  1. URLを<http://localhost:8080/greeting?name=User>とする。  
  * そうすることにより、**Hello, User!** がブラウザ上に表示される。  
  1. <http://localhost:8080/greeting?name=asakunotomohiro>であれば、**Hello, asakunotomohiro!** が表示される。  

ここまでが最低限の環境構築手順になる。  

<details><summary>Gradleのプロセス起動せず。</summary>

以下、ブラウザで**Hello, User!**が表示されている状態でプロセス確認。
```terminal
$ pwd
/Users/asakunotomohiro/eclipse/eclipse-workspace/gs-serving-web-content/complete
$ ./gradlew --status	←☆プロジェクト内での確認。

Welcome to Gradle 7.4.2!

Here are the highlights of this release:
 - Aggregated test and JaCoCo reports
 - Marking additional test source directories as tests in IntelliJ
 - Support for Adoptium JDKs in Java toolchains

For more details see https://docs.gradle.org/7.4.2/release-notes.html

No Gradle daemons are running.

Only Daemons for the current Gradle version are displayed. See https://docs.gradle.org/7.4.2/userguide/gradle_daemon.html#sec:status
$ gradle --status	←☆環境変数全般確認。
No Gradle daemons are running.

Only Daemons for the current Gradle version are displayed. See https://docs.gradle.org/8.1/userguide/gradle_daemon.html#sec:status
$
```
どちらも起動していないようだが、なぜブラウザで文字列が表示されるのか分からない。  

</details>

以下、**GreetingController.java**の中身。
```java
package com.example.servingwebcontent;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class GreetingController {

	@GetMapping("/greeting")
	public String greeting(@RequestParam(name="name", required=false, defaultValue="World") String name, Model model) {	←☆1.ここのnameタグと
		model.addAttribute("name", name);	←☆2.ここのnameタグが紐付いている。
		return "greeting";
	}

}
```

<details><summary>書き換える場所の間違い。</summary>

上記1つ目のnameタグを変更する。  
`public String greeting(@RequestParam(hoge="name", required=false, defaultValue="World") String name, Model model) {`  
**name**から**hoge**に変更。  

それにより、ブラウザにてエラーが返ってきた。
```text
Whitelabel Error Page

This application has no explicit mapping for /error, so you are seeing this as a fallback.

Wed Apr 19 09:46:01 JST 2023
There was an unexpected error (type=Internal Server Error, status=500).
Unresolved compilation problem: The attribute hoge is undefined for the annotation type RequestParam
java.lang.Error: Unresolved compilation problem:
    The attribute hoge is undefined for the annotation type RequestParam

    at com.example.servingwebcontent.GreetingController.greeting(GreetingController.java:12)
　　　・
　　　・
　　　・
    at java.base/java.lang.Thread.run(Thread.java:833)
```
javaファイルを編集保存直後に、勝手にコンパイルが走るのは便利なのか迷惑なのか・・・。  

> `GreetingController`は[`View`](https://spring.pleiades.io/spring-framework/docs/current/javadoc-api/org/springframework/web/servlet/View.html)(この場合は`greeting`)の名前を返すことにより、`/greeting`のGETリクエストを処理します。

のことだと思うのだが、何を言っているのか全く理解できない。  

今度は、上記2カ所を書き換えた(以下、変更後)。  
```java
    public String greeting(@RequestParam(hoge="name", required=false, defaultValue="World") String name, Model model) {
        model.addAttribute("name", hoge);
```
どちらも**name**タグを**hoge**に変更。  
その結果、ブラウザには、以下のエラーが表示された。
```text
Whitelabel Error Page

This application has no explicit mapping for /error, so you are seeing this as a fallback.

Wed Apr 19 09:59:44 JST 2023
There was an unexpected error (type=Internal Server Error, status=500).
Unresolved compilation problems: The attribute hoge is undefined for the annotation type RequestParam hoge cannot be resolved to a variable
java.lang.Error: Unresolved compilation problems:
    The attribute hoge is undefined for the annotation type RequestParam
    hoge cannot be resolved to a variable

    at com.example.servingwebcontent.GreetingController.greeting(GreetingController.java:12)
　　　・
　　　・
　　　・
    at java.base/java.lang.Thread.run(Thread.java:833)
```
HTMLで受け取るべき文字列がjavaから渡されないからだと思うのだが、こんなエラーになるものなのか!?  
そもそもの認識も合っているか分からないのだが・・・。  

このエラーは、
> [@RequestParam](https://spring.pleiades.io/spring-framework/docs/current/javadoc-api/org/springframework/web/bind/annotation/RequestParam.html)は、クエリ文字列パラメーター`name`の値を`greeting()`メソッドの`name`パラメーターにバインドします。

のことに紐付いているからだと思っているが・・・何を言っているのか分からない。  

以下、**/Users/asakunotomohiro/eclipse/eclipse-workspace/gs-serving-web-content/complete/src/main/resources/templates/greeting.html**のファイル。
```html
<!DOCTYPE HTML>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Getting Started: Serving Web Content</title> 
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
</head>
<body>
    <p th:text="'Hello, ' + ${name} + '!'" />
</body>
</html>
```
上記の**name**を**hoge**に変更する。  
`<p th:text="'Hello, ' + ${hoge} + '!'" />`  

編集したときに、コンパイルエラーが出ているため、**Errors in Workspace**ダイアログにて、どうするのか聞かれる。  
**Proceed**ボタンクリックにて、コンパイルが走る。  

そして、ブラウザには、エラーになったまま。
```text
Whitelabel Error Page

This application has no explicit mapping for /error, so you are seeing this as a fallback.

Wed Apr 19 10:14:40 JST 2023
There was an unexpected error (type=Internal Server Error, status=500).
Unresolved compilation problems: The attribute hoge is undefined for the annotation type RequestParam hoge cannot be resolved to a variable
java.lang.Error: Unresolved compilation problems: 
    The attribute hoge is undefined for the annotation type RequestParam
    hoge cannot be resolved to a variable

    at com.example.servingwebcontent.GreetingController.greeting(GreetingController.java:12)
　　　・
　　　・
　　　・
    at java.base/java.lang.Thread.run(Thread.java:833)
```

そして、Eclipse上でもエラーになったまま。
```text
2023-04-19T10:17:49.877+09:00 ERROR 7419 --- [nio-8080-exec-6] o.a.c.c.C.[.[.[/].[dispatcherServlet]    : Servlet.service() for servlet [dispatcherServlet] in context with path [] threw exception [Handler dispatch failed: java.lang.Error: Unresolved compilation problems:
	The attribute hoge is undefined for the annotation type RequestParam
	hoge cannot be resolved to a variable
] with root cause

java.lang.Error: Unresolved compilation problems:
    The attribute hoge is undefined for the annotation type RequestParam
    hoge cannot be resolved to a variable

    at com.example.servingwebcontent.GreetingController.greeting(GreetingController.java:12) ~[classes/:na]
　　　・
　　　・
　　　・
    at java.base/java.lang.Thread.run(Thread.java:833) ~[na:na]
```

</details>

ということで、書き換える場所を変更した。  
以下、書き換え後のjavaファイル。
```java
package com.example.servingwebcontent;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class GreetingController {

	@GetMapping("/greeting")
	public String greeting(@RequestParam(name="hoge", required=false, defaultValue="World") String name, Model model) {	←☆nameをhogeに書き換える。
		model.addAttribute("hoge", name);	←☆nameをhogeに書き換える。
		return "greeting";
	}

}
```

以下、書き換え後のhtmlファイル。
```html
<!DOCTYPE HTML>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Getting Started: Serving Web Content</title> 
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
</head>
<body>
    <p th:text="'Hello, ' + ${hoge} + '!'" />	←☆nameをhogeに書き換える。
</body>
</html>
```

上記をコンパイルした結果、ブラウザには、**Hello, World!** の表記がなされた。  
※理解できておらず。  

<details><summary>javaファイルの書き換え再挑戦。</summary>

・再挑戦1回目。  
以下、GreetingController.java
```java
package com.example.servingwebcontent;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class GreetingController {

	@GetMapping("/greeting")
	public String greeting(@RequestParam(name="hoge", required=false, defaultValue="World") String name, Model model) {	←☆ここだけnameをhogeに変更。
		model.addAttribute("name", name);
		return "greeting";
	}

}
```

以下、greeting.html
```html
<!DOCTYPE HTML>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Getting Started: Serving Web Content</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
</head>
<body>
    <p th:text="'Hello, ' + ${name} + '!'" />	←☆nameのまま。
</body>
</html>
```

しかし、普通にブラウザに**Hello, World!** の文字が表示されている。  
どのようなつながりがあるのか全く分からない。  

javaファイルでは、nameとhogeの組み合わせで、どのように紐付いているつもりなのだろう。  

・再挑戦2回目。  
以下、GreetingController.java
```java
package com.example.servingwebcontent;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class GreetingController {

	@GetMapping("/greeting")
	public String greeting(@RequestParam(name="name", required=false, defaultValue="World") String name, Model model) {
		model.addAttribute("hoge", name);	←☆ここだけnameをhogeに変更。
		return "greeting";
	}

}
```

greeting.htmlは、変更無し。  

その結果、ブラウザには、**Hello, null!** が表示された。  
意図したとおり。  
結局、どのような紐付きになっているのかまだ分からない。  

1回目で完全なエラーになった理由は、単純に引き数名とは違う名前を使っていたのが原因かもしれない(そこはjavaゆえのエラーなのだろうと推測している)。  

</details>

> `name`パラメーターの値が`[Model](https://spring.pleiades.io/spring-framework/docs/current/javadoc-api/org/springframework/ui/Model.html)`オブジェクトに追加され、最終的にビューテンプレートからアクセスできるようになります。

の説明に紐付くのだろうか。  

以下、**/Users/asakunotomohiro/eclipse/eclipse-workspace/gs-serving-web-content/complete/src/main/java/com/example/servingwebcontent/ServingWebContentApplication.java**ファイル内容。
```java
package com.example.servingwebcontent;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class ServingWebContentApplication {

    public static void main(String[] args) {
        SpringApplication.run(ServingWebContentApplication.class, args);
    }

}
```
これらについて説明はあるが、何を言っているのか分からない。  
なぜXMLファイルの話が出てきたのだろう。  

そして、**/Users/asakunotomohiro/eclipse/eclipse-workspace/gs-serving-web-content/complete/src/main/resources/static/index.html**にあるファイルが<http://localhost:8080>に紐付いており、ブラウザ上で、**Get your greeting [here](http://localhost:8080/greeting)** の文字が表示される。  
```html
<!DOCTYPE HTML>
<html>
<head>
    <title>Getting Started: Serving Web Content</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
</head>
<body>
    <p>Get your greeting <a href="/greeting">here</a></p>
</body>
</html>
```

ここまでの作業にて、[Springを使用してWebページ開発](https://spring.pleiades.io/guides/gs/serving-web-content/#initial)ができたことになる。  
何の実感もわかないが・・・。  

次の段階は[Spring Boot アプリケーションの構築](https://spring.pleiades.io/guides/gs/spring-boot/)のようだが、私が知りたかったのはBootではないため、作業はここまでとする。  


<details><summary>参考文献</summary>

#### 日本語解説サイト
[JetBrains](https://pleiades.io)では、日本語で[Spring Framework](https://spring.pleiades.io/spring-framework/docs/current/reference/html/overview.html)を解説している。  
> Spring Framework 6.0 の時点で、Spring には Java 17+ が必要です。  

以下、現時点のJavaバージョン確認作業。  
```terminal
$ javac --version
javac 19.0.2
$ java --version
openjdk 19.0.2 2023-01-17
OpenJDK Runtime Environment Homebrew (build 19.0.2)
OpenJDK 64-Bit Server VM Homebrew (build 19.0.2, mixed mode, sharing)
$
```
この確認無駄。  
Eclipse搭載のJavaを使うため、ローカル環境意味ない。  

> Spring プロジェクトを作成する場合は、[Spring Boot](https://spring.pleiades.io/projects/spring-boot) を使用しましょう。  

[Spring Tools 4 for Eclipse](https://spring.io/tools)(英語版のみ)から個別取得することで、既存のEclipseと併用することにした。  
注意点は、以下の通り、すべてが揃えられていないということ。  
> STS は Spring 公式のツールで、Eclipse ベースの IDE として単体でインストールしたり、プラグインとして Eclipse に追加することができます。  

All in One版のEclipseを使うことで、SpringToolを介さずに日本語版として使えるだろう(オブジェクト指向の勉強もしているため、いまの環境を崩したくないため、無理)。  
何より、Appleシリコン版は、日本語化できないという制約がある。  


#### 以下、挫折。  

書籍名：Hibernate入門: JPAModelGen、MetaModel、QueryDsl、Criteria API、HQL、Envers、Spring Framework、JMS/MQトランザクション対応：第２版 Javaフレームワーク入門  
    出版社：個人出版？  
    著者：小松正樹  
    発売：2015年10月30日  
Java版のフレームワーク開発勉強本はこれしか持っていない。  

・内容  
> Hibernateによるドメイン設計に関するトピックを広くカバーします。後半の章はモデルソースコードの自動生成（MetaModel）、大量の同時アクセス処理対策（JMS）についてもカバーします。  

・前提  
> SQLとRDBMS（MySQL/PostgreSQL/Oracleのいずれか）の知識と経験は必須です。Mavenは少なくともpom.xmlを編集した経験があることを前提とします。  

とりあえず安いから購入したが、前提知識がなかった。  
読みこなせないわ。  
よくよく見れば、Hibernateの解説をするための手段としてSpringを使っているのであって、Spring主体ではなかった。  
1章のみ読もう。  
1章の1ページ目に、**SpringFramework所見者向けではない**ことがかかれてある(駄目じゃん)。  
で、1章をざっと数秒間眺めた限り、新人教育でやったことがある内容だ(実務でもちょこっと触ったため、ちょこっっっっっっっっっっっと思い出してきたが・・・)。  

</details>


</details>



</details>


<details><summary>基礎知識5種類の作業手順</summary>

## 具体的な基礎知識
何はともあれ、まずは、"Hello World"を表示するプログラムを作る。  
その後で、基礎中の基礎となる制御構造(構造化プログラミング)を簡略化しながら勉強する。  
そのため、以下の手順で勉強を進めることにする。  

* 以下、手順。  
  * [x] 手順1. 勉強用のブランチに移動する。  
  * [x] 手順2. ルートディレクトリのひな形ディレクトリをコピーしてくる。  
  * [x] 手順2-0. ここまでは、上位ディレクトリにある"README.md"で作業を終えているはず。  
  * [x] 手順2-1. 当ファイル(`README.md`)の書き換えを行う。  
        ※ 開発環境を記録する。  
        ※ アルゴリズムの勉強用項目は隠しておく(`details`・`summary`)代わりに、基礎知識5種類の勉強用の項目は出しておく。  
  * [x] 手順2-2. `helloWorld.[言語用の拡張子]`のファイルを作り、おなじみ"Hello World."プログラムを作る。  
  * [x] 手順2-3. main関数不要であれば、"**実行済み**"ディレクトリを削除すること。  
  * [x] 手順2-4. コミットする。  
  * [x] 手順3. 各ディレクトリで、5種類の"絶対的に勉強する一覧"を箇条書きごとに勉強する。  
    * 以下、5種類の内訳。  
      ※そのとき、(できる限り)プログラムファイルにモードラインを記載する。  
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

<details><summary>アルゴリズム問題解決の作業手順</summary>

## 具体的なアルゴリズム問題解決前手順
基礎知識5種類を勉強するのと同じように、アルゴリズムの勉強にも以下の手順で進める。  

* 以下、手順。  
  * [x] 手順1. 勉強用のブランチに移動する(上記[目次](#algorithmTextbookLearnedinPythonContents)の1チャプター分専用ブランチとする)。  
  * [x] 手順2. 当ファイル(`README.md`)の書き換えを行う。  
    [x] アルゴリズムの勉強用に変更する。  
    [x] アルゴリズムの勉強用項目を出すが、基礎知識5種類の勉強項目は隠す(`details`・`summary`)。  
  * [x] 編集後、コミットする。  
  * [ ] 手順3. 各ディレクトリで、チャプタごとに勉強を進める。  
    ※そのとき、(できる限り)プログラムファイルに[モードライン](https://vim-jp.org/vim-users-jp/2009/06/02/Hack-20.html)を記載する。  
    ※チェックリストは上記にある。  
    Chapter 2 プログラミングの力を養う  
    Chapter 3 データ構造を学ぶ  
    Chapter 4 サーチ  
    Chapter 5 ソート  
    Chapter 6 ハッシュ  
    Chapter 7 さまざまなアルゴリズムを学ぶ  
    Chapter 8 アルゴリズムを見える化する  
  * [ ] 手順4. 1つのプログラミング言語で、手順3の勉強1種類(要は、1チャプタ分の子部分)を終えた時に、次のプログラミング言語に移る。  
  * [ ] 手順5. 1チャプタ分終了にて、"study2programming"ブランチにマージする。  

</details>


<a name="algorithmNotes"></a>
### ※注意事項
「アルゴリズムを勉強することが目的」であるということを理解すること。  
しかし、やる気を維持するためにも1冊分を読了させることも目的としており、深掘りせずに進めることも考慮すること。  
要は、深く踏み込むか、流し読み程度に抑えるかどうかはそのときに決める。  


<a name="variable変数sub"></a>
<details><summary>実際の変数の勉強</summary>

### 変数
値の格納方法について。  
※複雑な説明はしない。  

* 絶対的に勉強する一覧  
  * [変数の宣言方法](#subVariable1)  
  * [変数への代入方法及び変数の利用](#subVariable2)  
    * [x] 代入演算子(`=`)  
  * [変数値の出力方法](#subVariable3)  
  * [データ型](#subVariable4)  
    * [x] 整数(`int`)  
    * [x] 浮動小数点型(`float`)  
    * [x] 文字型(`string`)  
      Javaでは`String`クラスになる。  
      また、`char`を扱わないことにする。  
    * [x] 真偽型(`bool`)  
      Javaでは`boolean`になる。  
  * [変数値を使った計算方法](#subVariable5)  
    * [x] 算術演算子  
      * [x] 足し算(`+`)  
      * [x] 引き算(`-`)  
      * [x] 掛け算(`*`)  
      * [x] 割り算(`/`)  
      * 累乗(`**`)  
        `Math.pow`を使う。  
      * 割り算の商(`//`)  
        Javaにはない？  
      * [x] 割り算の余り(`%`)  
  * [型変換(キャスト)方法](#subVariable6)  
    * [x] 明示変換  


<a name="subVariable1"></a>
#### 変数
※使う前に宣言済みであること。  
様式：
`データ型 変数名;`  
例）
`int hoge;`  
複数同時宣言：
`int hoge, boo;`  

初期化様式：
`データ型 変数名 = 値;`  


**クラスを使ったデータ型の変数利用**  
様式：
`クラス名のデータ型 変数名`  
例）
`Integer hoge;`  
さらに値を代入するには、  
様式：`変数名 = new コンストラクタ( 引数1, 引数2, ・・・ );`  
例）
`hoge = new Integer( 20210821 );`  
※基本的に、コンストラクタは、クラス名のデータ型と同じ。  

1行にまとめる方法：
`Integer hoge = new Integer( 20210821 )`  
この生成方法では、下記で説明する演算子を使うことが出来ない。  


<a name="subVariable2"></a>
#### 変数への代入方法及び変数の利用
様式：
`変数名 = 値;`  
例）
`hoge = 20210821`  
複数同時代入：
`hoge = boo = 8484117924879`  
※この場合、全ての変数値は、全て同じになる(当たり前だが)。  


<a name="subVariable3"></a>
#### 変数値の出力方法
特に特殊な方法せずに、普通に引数に変数を渡せば出力してくれる。  

```java
class /* クラス名が日本語 */ 変数 {
	public static void main(String[] args){
		System.out.print("hello World.\n");
//		int hoge;	// error| エラー: 変数hogeは初期化されていない可能性があります
		int hoge = 1234;
		int boo = 20210821;

		System.out.println(hoge + boo );	// 20212055

	}
}
```
出力関数の引数ではあるが、変数同士を足している。  


<a name="subVariable4"></a>
#### データ型
通常のデータ型。  
|データ型|サイズ|範囲|備考|
|--------|------|----|----|
|int|4バイト|||
|char|2バイト|||
|float|4バイト|||
|string||||
|bool|1バイト||trueまたはfalse|
※`string`ではなく、`char`を使う？  
char型で文字列を扱えないのは不満なのだが、私の技術力不足ってコトだよね？  

クラスを使ったデータ型(上記のデータ型をクラスで再定義している)。  
|データ型|クラスでのデータ型|備考|
|--------|------------------|----|
|int|Integer|
|float|Float|
|char|Character|
|bool|Boolean|


<a name="subVariable5"></a>
#### 変数値を使った計算方法
※クラス名を使わない普通のデータ型で利用可能。  

|演算子|意味|備考|
|------|----|----|
|`+`|加算||
|`-`|減算||
|`*`|乗算||
|`/`|除算||
|`**`|累乗|`Math.pow`を使う。|
|`//`|除算の商|Javaにはない？|
|`%`|剰余演算||

※もし、クラス名のデータ型で生成した値を計算する場合などは、いったん普通のデータ型の変数に代入してからになる。  
例）
```java
Integer hoge = new Integer( 20210821 )
int boo = hoge.intValue();
boo = 1 + boo;
```


<a name="subVariable6"></a>
#### 型変換(キャスト)方法
様式：
`変数 = (データ型)変数名もしくは値;`  

計算結果をキャストする場合、
`int hoge = (int)(20.21/8.21);`
とするほうがいいだろう。  
※この場合の計算結果は、小数点部分が切り捨てられる。  


<a name="subVariable999"></a>
#### 変数での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* [ ] 定数  
* [ ] データ型  
  * [ ] 整数(`long`など)  
  * [ ] 浮動小数点型(`double`など)  
  * [ ] 型推論  
    `var`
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

<a name="arrangement配列sub"></a>
<details><summary>実際の配列の勉強</summary>

### 配列
変数を連ならせる格納方法。  
今回のPythonではリストを配列と呼ぶ。  
※配列とリストを分けている場合はリストの勉強を後回しにし、配列がない状態でリストがある場合はリストを勉強する。  

* 絶対的に勉強する一覧  
  * [x] [配列の宣言方法](#subArrangement1)  
        [x] 要素とは。  
        [x] 要素数とは。  
        0から始まり、後から拡張は不可。  
        [x] 添え字とは。  
  * [配列への追加方法](#subArrangement2)  
    コレクションを使わない場合の配列への追加は不可。  
    ※追加の意味は何だった？(配列拡張？配列代入のこと？)  
  * [x] [二次元配列の宣言方法](#subArrangement3)  

ゼロから分かるJavaの勉強とは言え、配列の説明をしないのは可笑しいだろう。  


<a name="subArrangement1"></a>
#### 配列
添え字は0から始まる。  
様式：
`データ型 配列名[] = new データ型[要素数]`  
例）
`int hoge[] = new int[10];`  
誤）
`int[] hoge = new int[10];`  
C言語の名残であり、この宣言方法は避ける必要がある。  
また、これは配列内がゼロクリアされている。  

※毎度のことで当たり前だが、これは配列要素数だけの宣言に留まる。  

```java
class 配列 {
	public static void main(String[] args){

		// 以下2種類の配列宣言。
		int bar[] = {
					20210918,
					20210919,
					20210920,
				};	// int型宣言
		var hoge = new int[] {
					54755032,
					64546030,
					24330271,
					bar[1]
				};	// 型推論宣言

		System.out.println( bar[0] );	// 20210918
		System.out.println( hoge[1] );	// 64546030
		System.out.println( hoge.length );	// 4
	}
}
```


<a name="subArrangement2"></a>
#### 配列への追加方法
初期化宣言のみ(配列の拡張は不可)。  
様式：
`データ型 配列名[] = { 要素1, 要素2, ・・・ };`  
例）
`int hoge[] = { 1, 2, 3, 4, };`  


<a name="subArrangement3"></a>
#### 二次元配列の宣言方法
様式：
`データ型[][] 2次元配列名 = new データ型[1次元目の配列要素数][2次元目の配列要素数];`  
例）

```java
class 二次元配列 {
	public static void main(String[] args){

		// 以下、2次元配列宣言のみ。
		int[][] hoge = new int[2][3];

		// 以下、2次元配列の初期化。
		int[][] bar = {
			{
				20210918,
				20210919,
			},
			{
				20210920,
				20210921,
			}
			};
		System.out.print(hoge[0][1]+ "\n");	// 0
		System.out.print(bar[0][0] + "\n");	// 20210918
		System.out.print(bar[1][0] + "\n");	// 20210920
	}
}
```


<a name="subArrangement999"></a>
#### 配列での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 配列の応用  
  * [ ] 3次元配列以上の宣言方法。  
    ジャグ配列宣言方法も。  
  * [ ] 配列を複製する方法。  
  * [ ] 配列からスライスを作成する方法。  

* 構造体  
  * [ ] 構造体の複製  
  * [ ] 構造体からのスライス作成  
  * [ ] 共用体  
  * [ ] 列挙体  

* コレクション(Collection)  
  * [ ] List  
    * [ ] ArrayList  
    * [ ] LinkedList  
      * 順序を持つ。  
      * 要素の重複可能。  
  * [ ] Set  
    * [ ] HashSet  
    * [ ] LinkedHashSet  
    * [ ] TreeSet  
      * 要素の重複不可。  
  * [ ] Map  
    * [ ] HashMap  
    * [ ] TreeMap  
      * キーと値の組み合わせで管理する。  
      * キーの重複不可。  
  * [ ] Queue  
    * [ ] ArrayDeque  
    * [ ] LinkedList  
      * 先頭・末尾への要素に追加・削除あり  
      * 待ち行列・スタック用途  

* 旧式のコレクション  
  * Vector  
    ArrayList  
  * Stack  
    ArrayDeque  
  * Dictionary  
    HashMap  
  * Hashtable  
    HashMap  

</details>

</details>

<a name="Conditional条件分岐sub"></a>
<details><summary>実際の条件分岐の勉強</summary>

### 条件分岐

* 絶対的に勉強する一覧  
  * [x] [単純分岐-"もし"1つ。](#subConditional1)  
    基本構造例：if  
  * [x] [多岐分岐-"もし"2つ以上。](#subConditional1)  
    基本構造例：if～else if～  
  * [x] [論理演算子(ド・モルガンの法則)](#subConditional2)  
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
様式：
```java
if ( 条件式 ) {
	処理;
}
```

多岐分岐：
```java
if ( 条件式1 ) {
	処理A;
}
else if ( 条件式2 ) {
	処理B;
}
else {
	処理C;
}
```

以下、例）
```java
class 条件分岐 {
	public static void main(String[] args){
		int boo = 19;
		int bar = 20;

		if ( boo+1 == bar ) {
			System.out.print( "20 == 20：" );
			System.out.println( boo+1 == bar );	// 20 == 20：true
		}

		if ( boo == bar ) {
			System.out.print( "19 == 20：" );
			System.out.println( boo == bar );
		}
		else {
			System.out.print( "19 != 20：" );
			System.out.println( boo != bar );	// 19 != 20：true
		}

		if ( boo == bar ) {
			System.out.print( "19 == 20：" );
			System.out.println( boo == bar );
		}
		else if ( boo+1 != bar ) {
			System.out.print( "20 != 20：" );
			System.out.println( boo+1 != bar );
		}
		else {
			System.out.print( "19 < 20：" );
			System.out.println( boo < bar );	// 19 < 20：true
		}

	}
}
```


<a name="subConditional2"></a>
#### 論理演算子(ド・モルガンの法則)

|演算子|意味|備考|
|------|----|----|
|`&&`|論理積|別表記`AND`|
|`\|\|`|論理和|別表記`OR`|


<a name="subConditional3"></a>
#### 比較演算子

|演算子|意味|備考|
|------|----|----|
|`==`|等号||
|`!=`|不等||
|`>`|より大きい||
|`<`|より小さい||
|`>=`|以上||
|`<=`|以下||


<a name="subConditional999"></a>
#### 条件分岐での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 多岐分岐-条件にて複数から選ぶ。  
  基本構造例：switch  
  ※Java12で導入されたswitch式も説明する。  
  また、**break**を使い、抜け出す方法を説明する。  

* 関係演算子  
  * [ ] 三項演算子  
    `?:`  
  * [ ] 論理演算子  
    * [ ] 排他的論理和(`XOR`・`NOT OR`・`^`)  
    * [ ] 否定(`NOT`・`!`・`~`)  
    * [ ] ビット演算子(`&`・`|`)  

* 演算子の優先順位  

* 他の話題例  
  * [ ] 変数の比較  
  * [ ] 配列の比較  
    ちょっとやってみた。  

* ジャンプ  
  * [ ] goto文  

</details>

</details>

<a name="repetition繰り返しsub"></a>
<details><summary>実際の繰り返しの勉強</summary>

### 繰り返し

* 絶対的に勉強する一覧  
  * [x] [指定回数条件での繰り返し](#subRepetition1)  
    * [x] [基本構造例：for( 条件式 )](#subRepetition2)  
    * [x] [基本構造例：拡張for命令(`in`)](#subRepetition3)  
    * [x] [`for`の入れ子。](#subRepetition4)  
  * [ジャンプ処理](#subRepetition5)  
    * [x] break  
    * [x] continue  
  * [x] [真偽条件での繰り返し](#subRepetition6)  
    * [x] [基本構造例：while( 条件式 )](#subRepetition6)  
    * [x] [無限ループ](#subRepetition7)  


<a name="subRepetition1"></a>
#### 繰り返し
様式：
```java
for ( 初期化式; 継続条件式; 増減式 ) {
	処理;
}
```


<a name="subRepetition2"></a>
##### 指定回数条件での繰り返し：for( 条件式 )
様式：

以下、例）
```java
class 繰り返しfor {
	public static void main(String[] args){
		for ( int i = 0; 3 > i; i++ ) {
			System.out.println( i );
		}
		// 出力結果：
//					0
//					1
//					2
	}
}
```


<a name="subRepetition3"></a>
##### 指定回数条件での繰り返し：拡張for命令
様式：
```java
for ( データ型 仮変数:配列 ) {
	仮変数を使った処理;
}
```

以下、例）
```java
class 拡張for文 {
	public static void main(String[] args){
		String[] stringArray = new String[]{"hoge", "bar", "boo", };

		// 以下、拡張for文
		for ( String ii:stringArray ) {
			System.out.println( ii );
		}
		// 出力結果：
//					hoge
//					bar
//					boo
	}
}
```


<a name="subRepetition4"></a>
#### `for`の入れ子。

以下、例）
```java
class forの入れ子 {
	public static void main(String[] args){
		for ( int i = 0; 3 > i; i++ ) {
			for ( int j = 0; 3 > j; j++ ) {
				System.out.println( "i == " + i + ", j == " + j );
			}
		}
		// 出力結果：
//					i == 0, j == 0
//					i == 0, j == 1
//					i == 0, j == 2
//					i == 1, j == 0
//					i == 1, j == 1
//					i == 1, j == 2
//					i == 2, j == 0
//					i == 2, j == 1
//					i == 2, j == 2
	}
}
```


<a name="subRepetition5"></a>
#### ジャンプ処理
[break](#subRepetition5break)：直近のループを抜け出る。  
[continue](#subRepetition5continue)：ループの先頭にジャンプしてループを継続する。  

<a name="subRepetition5break"></a>
`break`例）
```java
class forからのbrak {
	public static void main(String[] args){
		String[] eachfor = new String[]{"hoge", "boo", "bar", };

		int kk = 0;
		for ( String ii:eachfor ) {
			for ( String jj:eachfor ) {
					System.out.println( kk + ": ii==" + ii + ": jj==" + jj );
					kk++;
			}
			kk = 0;
			if ( ii.equals("boo") ) {
				break;
			}
		}
		// 出力結果：
//					0: ii==hoge: jj==hoge
//					1: ii==hoge: jj==boo
//					2: ii==hoge: jj==bar
//					0: ii==boo: jj==hoge
//					1: ii==boo: jj==boo
//					2: ii==boo: jj==bar
	}
}
```
1つ目のループに**break**があり、**bar**を出力前に抜け出た。  
※2つ目のループは最後まで処理をしている。  

<a name="subRepetition5continue"></a>
`continue`例）
```terminal
class forからのcontinue {
	public static void main(String[] args){
		String[] eachcontinue = new String[]{"hoge", "bar", "boo", "Array", };

		for ( String ii:eachcontinue ) {
			if ( ii.equals("bar") ) {
				continue;
			}
			System.out.println( "ii==" + ii );
		}
		// 出力結果：
//					ii==hoge
//					ii==boo
//					ii==Array
	}
}
```
**bar**を出力する手前でループの先頭に戻っている。  
その後、処理を再開しているため、**bar**が出力されていない。  


<a name="subRepetition6"></a>
#### 真偽条件での繰り返し：while( 条件式 )
様式：
```java
while ( 条件式 ) {
	処理;
	抜け出す処理(条件式);
}
```


<a name="subRepetition7"></a>
#### 無限ループ
for様式：
`for (;;) {}`  

while様式：
`while ( 真になる条件 ) {}`  


<a name="subRepetition999"></a>
#### 繰り返しでの説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* [ ] 真偽条件での繰り返し  
  基本構造例：do～while( 条件式 )  
* **break**のラベル付きで抜け出る方法。  
* **continue**のラベル付きで抜け出る方法。  

</details>

</details>

<a name="function関数sub"></a>
<details><summary>実際の関数の勉強</summary>

### 関数
今回のJavaでは、メソッドを関数とする。  

* 絶対的に勉強する一覧  
  * [x] 使い回せるようにまとめること。  
    * [x] [引数と戻り値の組み合わせ。](#subFunction1)  
      * [x] 引数無し-戻り値無し  
      * [x] 引数あり-戻り値無し  
      * [x] 引数無し-戻り値あり  
      * [x] 引数あり-戻り値あり  
    * [スコープ](#subFunction2)  
      * [x] グローバルスコープ変数  
      * [x] ローカルスコープ変数  


<a name="subFunction1"></a>
#### 関数
様式：
```java
修飾子 戻り値のデータ型 メソッド名 ( 引数のデータ型1, 引数のデータ型2, ・・・ ) 例外処理 {
	処理;

	return 戻り値用変数など;
}
```
※クラス定義ではなく、メソッド定義を説明したい。このメソッドを関数とする。  

以下、引数無し-戻り値無し。
```java
class メソッド {
	public static void nofuncno() {
		// static を付けなければ、staticを付けた関数から呼べない。
		System.out.print("引数無し-戻り値無し\n");
	}

	public static void main(String[] args){
		// 以下、引数無しの戻り値なしの関数を呼び出す。
		nofuncno();	// 引数無し-戻り値無し

	}
}
```

以下、引数あり-戻り値無し。
```java
class メソッド {
	public static void nofuncint( int hoge ) {
		// static を付けなければ、staticを付けた関数から呼べない。
		System.out.printf("引数あり(%d)-戻り値無し\n", hoge);
	}

	public static void main(String[] args){
		// 以下、引数ありの戻り値なしの関数を呼び出す。
		nofuncint( 20210920 );	// 引数あり(20210920)-戻り値無し

	}
}
```

以下、引数無し-戻り値あり。
```java
class メソッド {
	public static int intfuncno() {
		// static を付けなければ、staticを付けた関数から呼べない。
		System.out.print("引数なし-戻り値あり\n");
		return 1234;
	}

	public static void main(String[] args){
		// 以下、引数無しの戻り値ありの関数を呼び出す。
		int retfunc = intfuncno();	// 引数なし-戻り値あり
		System.out.printf("引数無しの戻り値あり(%d)\n", retfunc);	// 引数あり(20210921)-戻り値あり

	}
}
```

以下、引数あり-戻り値あり。
```java
class メソッド {
	public static int intfuncint( int hoge ) {
		// static を付けなければ、staticを付けた関数から呼べない。
		System.out.printf("引数あり(%d)-戻り値あり\n", hoge);
		return 5678;
	}

	public static void main(String[] args){
		// 以下、引数ありの戻り値ありの関数を呼び出す。
		retfunc = intfuncint( 20210921 );	// 引数あり(20210921)-戻り値あり
		System.out.printf("引数ありの戻り値あり(%d)\n", retfunc);	// 引数ありの戻り値あり(5678)

	}
}
```

Javaの関数は使いにくい。  
と言うか、メソッドを関数と呼んで良いのか？  
しかし、クラスを関数と呼ぶには仰々しいよな。  

<a name="subFunction1class"></a>
<details><summary>今回はメソッドを関数と呼ぶため、クラスのことは封印する。</summary>

クラスの定義：
```java
修飾子 class クラス名 {
	フィールド定義(広域変数宣言);
	メソッド定義;
}
```

|修飾子|概要|
|------|----|
|`public`|全てのクラスから利用可能|
|`final`|継承を許可しない。|
|`abstract`|抽象クラス|
|`strictfp`|浮動小数点を環境に依存しない方法で演算する。|

</details>


<a name="subFunction2"></a>
#### スコープ
3種類あるが、そのうちフィールドスコープは[対象外](#subFunction1class)とする。  
* スコープ  
  * ローカル変数用スコープ  
    関数(メソッド)内で宣言された変数のこと。  
  * ブロックスコープ  
    括弧`{}`内で宣言された変数のこと(括弧から出たときに消滅)。  

```java
class スコープ {
	public static void bar() {
		int bar = 0;
		System.out.printf("引数無し-戻り値無し関数内の変数：%d\n", bar);
	}

	public static void main(String[] args){
		// 以下、関数呼び出し。
		bar();	// 引数無し-戻り値無し関数内の変数：0

		{
			int boo = 20210920;
			System.out.printf("ブロック内の変数：%d\n", boo);	// ブロック内の変数：20210920
		}
	}
}
```


<a name="subFunction999"></a>
#### 関数での説明しない項目。

<details><summary>今回は勉強を見送る一覧</summary>

* 標準的な関数  
  * [ ] 可変長引数  
  * [ ] 再帰関数  
  * [ ] 高階関数  
    変数の応用部分で説明する？  
* オブジェクト指向  
  * [ ] クラスの定義  
  * [ ] フィールド  
  * [x] メソッド  
    今回これを関数とした。  
  * [ ] コンストラクタ  
  * [ ] オーバーロード  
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

</details>

</details>


<a name="algorithmTextbookLearnedinPython"></a>
#### ☆アルゴリズムの勉強チャプタ概要☆
<a name="algorithmTextbookLearnedinPythonChapter2"></a>
* [Chapter2 プログラミングの力を養う](#developProgrammingSkillsOverviewChapter2)  
  基礎的なプログラミングの力を養っていく。  
  例えば、配列利用の関数定義・繰り返し・再帰関数・条件分岐など。  
  以下、各項目(目次)。  
  * [x] [平均値を求める。](#findTheAverageValueChapter2)  
  * [x] [1からnまで足し合わせる。](#addFrom1tonChapter2)  
  * [x] [九九の式を出力する。](#outputTheMultiplicationTableChapter2)  
  * [x] [素数を求める。](#findAPrimeNumberChapter2)  
  * [x] [nの階乗を求める。](#findTheFactorialOfNChapter2)  
  * [x] [エラトステネスの篩](#eratosthenesSieveChapter2)  
  * [x] [n進法を理解する。](#understandnAryNotationChapter2)  
<a name="algorithmTextbookLearnedinPythonChapter3"></a>
* [Chapter3 データ構造を学ぶ](#learnDataStructuresOverviewChapter3)  
  今までに勉強した配列(リスト)を用いた発展を遂げる。  
  ※今回利用するリストはアルゴリズム(概念)用語であり、Pythonで用いているリスト(配列)という用語とは別物。  
  ※例外処理(`try～except～finally`)をの説明をしている(いずれ基礎知識として勉強に組み込む必要がある？)。  
  以下、各項目(目次)。  
  * [ ] [スタック](#stackChapter3)  
  * [ ] [キュー](#queueChapter3)  
  * [ ] [リスト](#listChapter3)  
  * [ ] [木](#woodChapter3)  
  * [ ] [グラフ](#graphChapter3)  
  * [ ] [データを保存する。](#saveTheDataChapter3)  
<a name="algorithmTextbookLearnedinPythonChapter4"></a>
* [Chapter4 サーチ](#searchOverviewChapter4)  
  複数データから目的地を探し出すこと。  
  ※有名な探索アルゴリズムのみに限定している。  
  以下、各項目(目次)。  
  * [ ] [線形探索](#linearSearchChapter4)  
  * [ ] [二分探索](#binarySearchChapter4)  
  * [ ] [木探索](#treeExplorationChapter4)  
  * [ ] [計算量について知る](#knowAboutComputationalComplexityChapter4)  
  * [ ] [ランダウの記号](#landauSignChapter4)  
  * [ ] [数当てゲーム](#numberGuessingGameChapter4)  
  * [ ] [ビット演算を学ぶ](#learnBitwiseOperationsChapter4)  
<a name="algorithmTextbookLearnedinPythonChapter5"></a>
* [Chapter5 ソート](#sortOverviewChapter5)  
  一定の規則に従い並び替えること。  
  ※有名な並べ替えアルゴリズムのみに限定している。  
  以下、各項目(目次)。  
  * [ ] [選択ソート](#selectionSortChapter5)  
  * [ ] [バブルソート](#bubbleSortChapter5)  
  * [ ] [挿入ソート](#insertionSortChapter5)  
  * [ ] [クイックソート](#quickSortChapter5)  
  * [ ] [マージソート](#mergeSortChapter5)  
  * [ ] [ヒープソート](#heapsortChapter5)  
  * [ ] [クイックソートの再起の過程を出力する。](#outputTheProcessOfQuicksortRecurrenceChapter5)  
  * [ ] [再帰関数を用いたマージソート。](#mergeSortUsingARecursiveFunctionChapter5)  
  * [ ] [プログラミング言語用のソート・ヒープ・キュー関数の使い方。](#howToUsePythonSortInstructionsAndHeapqModuleChapter5)  
  * [ ] [ソートの計算量と計算時間。](#sortCalculationComplexityAndCalculationTimeChapter5)  
<a name="algorithmTextbookLearnedinPythonChapter6"></a>
* [Chapter6 ハッシュ](#hashOverviewChapter6)  
  ハッシュとは、データから算出した小さな値のこと。  
  今回は、そのハッシュとしての値を算出する方法を勉強する。  
  以下、各項目(目次)。  
  * [ ] [ハッシュとは。](#whatIsAHashChapter6)  
  * [ ] [ハッシュ関数](#hashFunctionChapter6)  
  * [ ] [ハッシュテーブル](#hashTableChapter6)  
  * [ ] [衝突を回避する。](#avoidCollisionsChapter6)  
  * [ ] [暗号学的ハッシュ関数](#cryptographicHashFunctionChapter6)  
<a name="algorithmTextbookLearnedinPythonChapter7"></a>
* [Chapter7 さまざまなアルゴリズムを学ぶ](#learnVariousAlgorithmsOverviewChapter7)  
  アルゴリズムを勉強する上で必ず関わるアルゴリズムになる。  
  むしろ、ここまで勉強できてアルゴリズムを勉強したと言えるのではないだろうか。  
  以下、各項目(目次)。  
  * [ ] [ユークリッドの互除法](#euclideanAlgorithmChapter7)  
  * [ ] [文字列探索](#stringSearchChapter7)  
  * [ ] [アルゴリズムを理解するヒント(処理の過程の出力)。](#tipsForUnderstandingTheAlgorithmChapter7)  
<a name="algorithmTextbookLearnedinPythonChapter8"></a>
* [Chapter8 アルゴリズムを見える化する](#visualizeTheAlgorithmOverviewChapter8)  
  今回のアルゴリズムを勉強することで、アルゴリズム(もしくはデータ)を可視化する方法を勉強できる。  
  以下、各項目(目次)。  
  * [ ] [n次関数の曲線を描く。](#drawACurveOfTheNthOrderFunctionChapter8)  
  * [ ] [フラクタル図形を描く。](#drawAFractalFigureChapter8)  
  * [ ] [迷路を解く過程を描く。](#drawTheProcessOfSolvingTheMazeChapter8)  
  * [ ] [アルゴリズムを使い分ける。](#useDifferentAlgorithmsChapter8)  
  * [ ] [マンデルブロー集合を描こう。](#letsDrawTheMandelbrotSetChapter8)  

<a name="developProgrammingSkillsOverviewChapter2"></a>
### プログラミングの力を養う
基礎的なプログラミングの力を養っていく。  

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  


<a name="findTheAverageValueChapter2"></a>
#### 平均値を求める。
勉強内容はPythonと基本同じ。  
それをJava用に移植する。  

* ルール。  
  * 点数を配列で定義する。  
    `int[] score = { 70, 98, 92, 88, 64, };`  
    Python用配列：`score = [70, 98, 92, 88, 64]`  
    Perl用配列：`my @score = (70, 98, 92, 88, 64);`  
    vimScript9用配列：`var score = [70, 98, 92, 88, 64]`  
    C言語用配列：`int score[] = {70, 98, 92, 88, 64};`  
    Go言語用配列：`var score = [...]int {70, 98, 92, 88, 64};`  
  * `for`を用いる。  

<details><summary>展開。</summary>

以下、プログラム。
```java
class average {
	public static void main(String[] args){
		int[] score = { 70, 98, 92, 88, 64, };
		var total = 0;
		// for( int ii = 0; score.length > ii; ii++ ) {	←☆下記の方法でも問題ない(こちらのほうが古典かな)。
		// 	total += score[ii];
		// }
		for( int value:score ) {
			total += value;
		}
		//var average = total / (float)score.length;	←☆片方だけの型変換のみで問題ない。
		var average = (float)total / score.length;
		System.out.printf("合計点 %d\n", total);	// 合計点 412
		System.out.printf("平均点 %f\n", average);	// 平均点 82.400002	←☆余計な小数点部分を切り捨てるべきか？
	}
}
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  


<a name="addFrom1tonChapter2"></a>
#### 1からnまで足し合わせる。
勉強内容はPythonと基本は同じ。  
それをJava用に移植するだけのこと。  

* ルール1もPythonと同じ。  
  * `for`を用いる。  
  * 関数は定義しない。  
    私のルールは、必ず関数定義をすることに決めているため、ここだけ無視する。  

<details><summary>展開(ルール1)。</summary>

以下、プログラム。
```java
class addup1 {
	static void addup1(){
		var total = 0;
		for( int ii = 0; 10 >= ii; ii++ ) {
			total += ii;
		}
		System.out.printf("合計点 %d\n", total);	// 合計点 55
	}
	public static void main(String[] args){
		addup1();
	}
}
```

</details>

* ルール2もPythonと同じ。  
  * nまでの値を関数の引数で受け取る。  
  * 関数内で合算した結果をreturnで返す。  

<details><summary>展開(ルール2)。</summary>

以下、ルール2のプログラム。
```java
class addup2 {
	static void addup2(int number){
		var total = 0;
		for( int ii = 0; number >= ii; ii++ ) {
			total += ii;
		}
		System.out.printf("合計点 %d\n", total);	// 合計点 55
	}
	public static void main(String[] args){
		addup2(10);
	}
}
```
ルール1ができれば、ルール2も簡単にこなせる・・・よね。  
数字以外が来た場合どうするかとか、何も引数に渡さない場合どうするかとか、引数が記号の場合どうするかとか・・・。  
後半はそもそもできない(考慮不要)か。  
しかし、とんでもない天文学的数字の場合どうするかとか・・・。  

</details>

* ルール3もPythonと同じ。  
  * 工夫して計算する。  
  * (初めの数+終わりの数)*(足し合わせる個数/2)  

<details><summary>展開(ルール3)。</summary>

以下、ルール3のプログラム。
```java
class addup3 {
	static int addup3(int number){
		var total = (1 + number) * number / 2;

		return total;
	}
	public static void main(String[] args){
		var total = addup3(10);
		System.out.printf("合計点 %d\n", total);	// 合計点 55
	}
}
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  

<a name="outputTheMultiplicationTableChapter2"></a>
#### 九九の式を出力する。
Pythonでやったように、九九の式を出すのではなく、九九表を出すことにする。  
ルールはPythonと同じ。  
※二重[ループ](#repetition繰り返し)[(forの入れ子)](#subRepetition4)を使う。  

* 作業ルール。  
  * 二重ループを使う。  

<details><summary>2重ループのサンプルプログラム(for編)。</summary>

```java
class loop {
	public static void main(String[] args){
		for( int ii = 0; 3 > ii; ii++ ) {
			for( int jj = 0; 3 > jj; jj++ ) {
				System.out.printf("ii[%d], jj[%d]\n", ii, jj);
			}
		}
	}
}
```

以下、出力結果。
```terminal
ii[0], jj[0]
ii[0], jj[1]
ii[0], jj[2]
ii[1], jj[0]
ii[1], jj[1]
ii[1], jj[2]
ii[2], jj[0]
ii[2], jj[1]
ii[2], jj[2]
```

</details>

<details><summary>縦に並ぶ出力プログラム。</summary>

以下、縦に並ぶ出力プログラム。
```java
class kuku1 {
	static void kuku(){
		for( int ii = 1; 10 > ii; ii++ ) {
			for( int jj = 1; 10 > jj; jj++ ) {
				System.out.printf("%2d x%2d=%2d\n", ii, jj, ii*jj);
			}
		}
	}

	public static void main(String[] args){
		kuku();
	}
}
```

以下、出力結果。
```terminal
 1 x 1= 1
 1 x 2= 2
 1 x 3= 3
 1 x 4= 4
 1 x 5= 5
 1 x 6= 6
 1 x 7= 7
 1 x 8= 8
 1 x 9= 9
 2 x 1= 2
 2 x 2= 4
 2 x 3= 6
 2 x 4= 8
 2 x 5=10
 2 x 6=12
 2 x 7=14
 2 x 8=16
 2 x 9=18
 3 x 1= 3
 3 x 2= 6
 3 x 3= 9
 3 x 4=12
 3 x 5=15
 3 x 6=18
 3 x 7=21
 3 x 8=24
 3 x 9=27
 4 x 1= 4
 4 x 2= 8
 4 x 3=12
 4 x 4=16
 4 x 5=20
 4 x 6=24
 4 x 7=28
 4 x 8=32
 4 x 9=36
 5 x 1= 5
 5 x 2=10
 5 x 3=15
 5 x 4=20
 5 x 5=25
 5 x 6=30
 5 x 7=35
 5 x 8=40
 5 x 9=45
 6 x 1= 6
 6 x 2=12
 6 x 3=18
 6 x 4=24
 6 x 5=30
 6 x 6=36
 6 x 7=42
 6 x 8=48
 6 x 9=54
 7 x 1= 7
 7 x 2=14
 7 x 3=21
 7 x 4=28
 7 x 5=35
 7 x 6=42
 7 x 7=49
 7 x 8=56
 7 x 9=63
 8 x 1= 8
 8 x 2=16
 8 x 3=24
 8 x 4=32
 8 x 5=40
 8 x 6=48
 8 x 7=56
 8 x 8=64
 8 x 9=72
 9 x 1= 9
 9 x 2=18
 9 x 3=27
 9 x 4=36
 9 x 5=45
 9 x 6=54
 9 x 7=63
 9 x 8=72
 9 x 9=81
```

</details>

<details><summary>適度に折り返された表示形式。</summary>

以下、四角形っぽい表示に置き換えたプログラム。
```java
class kuku2 {
	static void kuku(){
		for( int ii = 1; 10 > ii; ii++ ) {
			for( int jj = 1; 10 > jj; jj++ ) {
				System.out.printf(" %dx%d=%2d", jj, ii, ii*jj);
			}
			System.out.println("");	// 改行出力
		}
	}

	public static void main(String[] args){
		kuku();
	}
}
```
まま見やすくなった。  

以下、出力結果。
```terminal
 1x1= 1 2x1= 2 3x1= 3 4x1= 4 5x1= 5 6x1= 6 7x1= 7 8x1= 8 9x1= 9
 1x2= 2 2x2= 4 3x2= 6 4x2= 8 5x2=10 6x2=12 7x2=14 8x2=16 9x2=18
 1x3= 3 2x3= 6 3x3= 9 4x3=12 5x3=15 6x3=18 7x3=21 8x3=24 9x3=27
 1x4= 4 2x4= 8 3x4=12 4x4=16 5x4=20 6x4=24 7x4=28 8x4=32 9x4=36
 1x5= 5 2x5=10 3x5=15 4x5=20 5x5=25 6x5=30 7x5=35 8x5=40 9x5=45
 1x6= 6 2x6=12 3x6=18 4x6=24 5x6=30 6x6=36 7x6=42 8x6=48 9x6=54
 1x7= 7 2x7=14 3x7=21 4x7=28 5x7=35 6x7=42 7x7=49 8x7=56 9x7=63
 1x8= 8 2x8=16 3x8=24 4x8=32 5x8=40 6x8=48 7x8=56 8x8=64 9x8=72
 1x9= 9 2x9=18 3x9=27 4x9=36 5x9=45 6x9=54 7x9=63 8x9=72 9x9=81
```

</details>

以下、学生時代から親しんできた九九表プログラム。

<details><summary>展開。</summary>

```java
class kuku {
	static void kuku(){
		for( int ii = 1; 10 > ii; ii++ ) {
			for( int jj = 1; 10 > jj; jj++ ) {
				System.out.printf("%3d", ii*jj);
			}
			System.out.println("");
		}
	}

	public static void main(String[] args){
		kuku();
	}
}
```

以下、出力結果。
```terminal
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
これぞ九九表だろう。  

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  


<a name="findAPrimeNumberChapter2"></a>
#### 素数を求める。
素数とは、1とその数以外に約数を持たない2以上の自然数のこと。  

Pythonに倣い、試す数は**2～2分のn**までの数で割ることを調べる方法をとる。  
例えば、10を調べる場合、その半分より大きい数(**6**・**7**・**8**・**9**)では、10を割ることが出来ない。  
そのことを利用した方法で素数を求める。  
後日、[エラトステネスの篩](#eratosthenesSieveChapter2)を使った効率のいいアルゴリズムを勉強する。  

* 素数を求めるルール  
  * 二重ループを使う。  
  * 2から2分のnまでの数で割る。  
    ※それらの数で割り切れなければ素数。  

<details><summary>展開。</summary>

以下、プログラム。
```java
class prime {
	public static void main(String[] args){
		for( int ii = 2; 101 > ii; ii++ ){
			int half = ii / 2;	// 商を求める。
			boolean flag = true;
			for( int jj = 2; half >= jj; jj++ ){
				if(( ii % jj ) == 0 ){
					// 剰余算にて、割り切れるならば、出力対象外にする。
					flag = false;
					break;
				}
			}
			if( flag == true ) {
				System.out.printf("%d,", ii);
			}
		}
	}
}
```

以下、出力結果。
```terminal
2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  


<a name="findTheFactorialOfNChapter2"></a>
#### nの階乗を求める。
**階乗とは**
1からnまでの全ての整数の積をnの階乗という。  

<a name="findTheFactorialOfNChapter2recursionsample"></a>
<details><summary>再帰用プログラム例。</summary>

以下、サンプルプログラム。
```java
class factorial {
	public static void main(String[] args){
		// 10の階乗を求める。
		int total = 10;
		for( int ii = 9; 0 < ii; ii-- ) {	←☆9から0になるまでデクリメントを行う。
			total *= ii;
		}
		System.out.printf("10!：%d\n", total);
		// 10!：3628800	←☆10の階乗になっている。
	}
}
```

</details>

**再帰関数とは**
関数内から自身の関数を呼び出すことを再帰処理という。
また、その呼び出す仕組みの関数を再帰関数という。  

<a name="findTheFactorialOfNChapter2factorialsample"></a>
<details><summary>再帰用プログラム例。</summary>

以下、再帰関数例）
```java
class factorial {
	static int factorialsample(int count){
		if( count > 0 ) {
			System.out.printf("再帰関数%2d回目の実行\n", count);
			factorialsample( count - 1 );
		}

		return count;
	}

	public static void main(String[] args){
		factorialsample(10);	// 再帰
	}
}
```

以下、実行結果。
```terminal
再帰関数10回目の実行
再帰関数 9回目の実行
再帰関数 8回目の実行
再帰関数 7回目の実行
再帰関数 6回目の実行
再帰関数 5回目の実行
再帰関数 4回目の実行
再帰関数 3回目の実行
再帰関数 2回目の実行
再帰関数 1回目の実行
```

</details>

* ルール1  
  再帰関数を使わない。  
  * 関数定義は行わない(私のプログラムでは行う)。  
  * `for`を使う。  

<details><summary>展開(ルール1)。</summary>

以下、ルール1のプログラム。
```java
class factorial {
	static int factorial1(final int MAX){
		// 階乗を求める関数。
		//	この関数は、サンプル関数に引数を受け取る形にしただけのもの。
		int count = 1;
		for( int ii = MAX; 0 < ii; ii-- ) {
			count *= ii;
		}

		return count;
	}

	public static void main(String[] args){
		int factorial = factorial1(10);
		System.out.printf("10!：%d\n", factorial);
	}
}
```

以下、実行結果。
```terminal
10!：3628800
```

</details>

* ルール2  
  再帰関数を使う。  
  * 再帰関数の定義ルール  
    * `n = 0`
      **n! = 1**  
    * `n > 0`
      **n! = n * (n-1) * (n-2) * ・・・ * 2 * 1**
      nから1引いた数を掛け、さらに1づつ引き続けながらnが1にまるまで続ける。  

<details><summary>展開(ルール2)。</summary>

以下、ルール2のプログラム。
```java
class factorial {
	static int factorial2(int count){
		// 階乗を求める関数。
		int total = 0;
		if( count == 0 ) {
			total = 1;
		}
		else {
			total = count * factorial2(count - 1);
		}

		return total;
	}

	public static void main(String[] args){
		int factorial2 = factorial2(10);
		System.out.printf("10!：%d\n", factorial2);
	}
}
```

以下、実行結果。
```terminal
10!：3628800
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  


<a name="eratosthenesSieveChapter2"></a>
#### エラトステネスの篩
効率よく[素数](#findAPrimeNumberChapter2)を求めることができるアルゴリズムのこと。  

<details><summary>最初の見た目。</summary>

以下、篩いにかける表プログラム。
```java
class prime_eratosthenes {
	public static void main(String[] args){
		// 表の表示。
		for( int ii = 0, count = 10; 100 > ii; ii++ ) {
			System.out.printf("%3d", ii);
			count--;
			if( count == 0 ) {
				System.out.printf("\n");
				count = 10;
			}
		}
	}
}
```
0から99までの整数から素数を識別するため、まずは、その整数を並べた。  

以下、出力結果。
```terminal
  0  1  2  3  4  5  6  7  8  9
 10 11 12 13 14 15 16 17 18 19
 20 21 22 23 24 25 26 27 28 29
 30 31 32 33 34 35 36 37 38 39
 40 41 42 43 44 45 46 47 48 49
 50 51 52 53 54 55 56 57 58 59
 60 61 62 63 64 65 66 67 68 69
 70 71 72 73 74 75 76 77 78 79
 80 81 82 83 84 85 86 87 88 89
 90 91 92 93 94 95 96 97 98 99
```

</details>

<details><summary>プログラム展開。</summary>

以下、プログラム。
```java
class prime_eratosthenes {
	static int tablecreate(int[] table) {
		// 篩いテーブル作成。
		for( int ii = 0; 100 > ii; ii++ ) {
			//table[ii] = true;
			table[ii] = ii;
		}
		table[0] = 999;	// falseのつもり。
		table[1] = 999;	// falseのつもり。
		// 篩いテーブル内容表示。
		for( int ii=0, jj=0; 100 > ii; ii++, jj++ ) {
			if( jj == 10 ) {
				System.out.printf("\n");
				jj=0;
			}
			if( table[ii] == 999 ) {
				System.out.printf("  /");
			}
			else{
				System.out.printf("%3d", table[ii]);
			}
		}

		return 0;
	}

	static int eratosthenesSieveProcess(int[] table, int start) {
		// エラトステネスの篩を処理する関数
		System.out.printf("%dの倍数をふるい落とす。\n", start);
		for( int ii = start + start; 100 > ii; ii += start ) {
			table[ii] = 999;
		}

		return 0;
	}

	static int eratosthenesSieve(int[] table) {
		// エラトステネスの篩を表示する関数。
		for( int ii=0, jj=0; 100 > ii; ii++, jj++ ) {
			if( jj == 10 ) {
				System.out.printf("\n");
				jj=0;
			}
			if( table[ii] == 999 ) {
				System.out.printf("  /");
			}
			else{
				System.out.printf("%3d", table[ii]);
			}
		}

		return 0;
	}

	public static void main(String[] args){
		int[] table = new int[10*10];	// 10x10のテーブル作成(1次元配列)。
		tablecreate(table);	// テーブル作成後に表示する。
		for( int ii = 2; 10 > ii; ii++ ) {
			if( table[ii] == 999 ) {
				continue;
			}
			System.out.printf("\n-------\n");
			eratosthenesSieveProcess(table, ii);
			eratosthenesSieve(table);
		}
	}

}
```

</details>

<details><summary>出力結果展開。</summary>

以下、出力結果。
```terminal
  /  /  2  3  4  5  6  7  8  9
 10 11 12 13 14 15 16 17 18 19
 20 21 22 23 24 25 26 27 28 29
 30 31 32 33 34 35 36 37 38 39
 40 41 42 43 44 45 46 47 48 49
 50 51 52 53 54 55 56 57 58 59
 60 61 62 63 64 65 66 67 68 69
 70 71 72 73 74 75 76 77 78 79
 80 81 82 83 84 85 86 87 88 89
 90 91 92 93 94 95 96 97 98 99
-------
2の倍数をふるい落とす。
  /  /  2  3  /  5  /  7  /  9
  / 11  / 13  / 15  / 17  / 19
  / 21  / 23  / 25  / 27  / 29
  / 31  / 33  / 35  / 37  / 39
  / 41  / 43  / 45  / 47  / 49
  / 51  / 53  / 55  / 57  / 59
  / 61  / 63  / 65  / 67  / 69
  / 71  / 73  / 75  / 77  / 79
  / 81  / 83  / 85  / 87  / 89
  / 91  / 93  / 95  / 97  / 99
-------
3の倍数をふるい落とす。
  /  /  2  3  /  5  /  7  /  /
  / 11  / 13  /  /  / 17  / 19
  /  /  / 23  / 25  /  /  / 29
  / 31  /  /  / 35  / 37  /  /
  / 41  / 43  /  /  / 47  / 49
  /  /  / 53  / 55  /  /  / 59
  / 61  /  /  / 65  / 67  /  /
  / 71  / 73  /  /  / 77  / 79
  /  /  / 83  / 85  /  /  / 89
  / 91  /  /  / 95  / 97  /  /
-------
5の倍数をふるい落とす。
  /  /  2  3  /  5  /  7  /  /
  / 11  / 13  /  /  / 17  / 19
  /  /  / 23  /  /  /  /  / 29
  / 31  /  /  /  /  / 37  /  /
  / 41  / 43  /  /  / 47  / 49
  /  /  / 53  /  /  /  /  / 59
  / 61  /  /  /  /  / 67  /  /
  / 71  / 73  /  /  / 77  / 79
  /  /  / 83  /  /  /  /  / 89
  / 91  /  /  /  /  / 97  /  /
-------
7の倍数をふるい落とす。
  /  /  2  3  /  5  /  7  /  /
  / 11  / 13  /  /  / 17  / 19
  /  /  / 23  /  /  /  /  / 29
  / 31  /  /  /  /  / 37  /  /
  / 41  / 43  /  /  / 47  /  /
  /  /  / 53  /  /  /  /  / 59
  / 61  /  /  /  /  / 67  /  /
  / 71  / 73  /  /  /  /  / 79
  /  /  / 83  /  /  /  /  / 89
  /  /  /  /  /  /  / 97  /  /
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  


<a name="understandnAryNotationChapter2"></a>
#### n進法を理解する。
**x進数**は、一般用語。  
[ビット演算(`&`・`|`・`^`・`~`)](#learnBitwiseOperationsChapter4)は、別の機会。  

<details><summary>展開。</summary>

以下、プログラム。
```java
class basenumber {
	public static void main(String[] args){
		System.out.printf("%d\n", 255);	// 255	←☆10進数。
		System.out.printf("%d\n", 0b11111111);	// 255	←☆2進数。
		System.out.printf("%d\n", 0377);	// 255	←☆8進数。
		System.out.printf("%d\n", 0xff);	// 255	←☆16進数。
	}
}
```

</details>

[メニューに戻る](#algorithmTextbookLearnedinPythonChapter2)  


<a name="learnDataStructuresOverviewChapter3"></a>
### データ構造を学ぶ

* 各項目。  
  * [スタック](#stackChapter3)  
  * [キュー](#queueChapter3)  
  * [リスト](#listChapter3)  
  * [木](#woodChapter3)  
  * [グラフ](#graphChapter3)  
  * [データを保存する。](#saveTheDataChapter3)  

<a name="stackChapter3"></a>
#### スタック

<a name="queueChapter3"></a>
#### キュー

<a name="listChapter3"></a>
#### リスト

<a name="woodChapter3"></a>
#### 木

<a name="graphChapter3"></a>
#### グラフ

<a name="saveTheDataChapter3"></a>
#### データを保存する。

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
[ヒープ](https://docs.microsoft.com/ja-jp/windows/win32/memory/heap-functions)と言うのはアルゴリズムより、コンピュータでの概念のほうが一般的なのかな。  
[C言語](https://code-reference.com/c/stdlib.h)ですら[クイックソート](https://ja.cppreference.com/w/c/algorithm)があるのだから他のプログラミング言語にはあってしかるべき。  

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
調べればすぐに出てくる。  
そもそもプログラマーがハッシュを知らないというのはあり得ない。  
[Git](https://git-scm.com/book/ja/v2/使い始める-Gitの基本)でも[履歴閲覧](https://docs.github.com/ja/github/searching-for-information-on-github/searching-on-github/searching-commits)に[コミットハッシュ値](https://git-scm.com/book/ja/v2/Git-の基本-コミット履歴の閲覧)を使う。  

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


<a name="gitmergerule"></a>
## ※Gitのマージルール
study2programmingに取り込むときのマージは、3方向マージ(`--no-ff`)を使う。  

* [x] "study2programming"にマージする時のルール。  
  * [x] 誤字脱字程度のコミットはスカッシュしたい。  
  * [ ] マージ後"study2programming"をPushする。  
    ※masterにマージすることはない。  
  * [ ] マージごとにタグ付けをする(そしてPush実施)。  

* 例外としてmasterに取り込む場合は、チェリーピッキングでピンポイントに必要最小限のコミットのみを取り込む(しつこいが、masterに取り込むことはしたくない)。  
  言いたいことは、履歴を複数にしたくないと言うこと。  

<a id="memo99999"></a>
## 個人メモ
悲しいかな。  
Springフレームワークの勉強のために、[Homebrew](https://brew.sh/index_ja)を動かしたとき、勝手にアップデートをしたようで、Ver19からVer20になってしまった。  
そのため、Ver19が削除され、Ver20用のPathになってしまった。  

以下、Eclipse起動直後のエラーメッセージ。
```txt
A Java Runtime Environment (JRE) or Java Development Kit (JDK) must be available in order to run Eclipse.
No Java virtual machine
was found after searching the following locations:
/opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home/bin
```
解決方法は、~~[homebrew管理](./homebrew管理.md#homebrewjavaverinstall)~~ 以下に記載する。  

`~/Desktop/eclipse/java-2023-03/Eclipse.app/Contents/Eclipse/eclipse.ini`ファイルのバージョンが記載されているPathを最新版に変更することで対応可能(Eclipse本体のパッケージ内容を開くことで目的のiniファイルを見つけられる)。  
以下、例）
```ini
/opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home/bin	←☆19.0.2は現在存在しないバージョン。
/opt/homebrew/Cellar/openjdk/20/libexec/openjdk.jdk/Contents/Home/bin	←☆20に置き換える(それ以外は触らない)。
```
悲しきかな。  
解決しなかったため、Eclipse本体ごと入れ直した。  

以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
