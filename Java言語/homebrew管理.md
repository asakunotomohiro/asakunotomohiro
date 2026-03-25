# Java言語
[Java言語](https://dev.java)の開発環境用に[Homebrew](https://brew.sh)を使う。  
[JDK](https://docs.oracle.com/javase/jp/7/)が欲しいとは思っているが・・・。  


<a name="javaversiongo"></a>
## brewでのJavaバージョン確認
以下、確認作業。
```terminal
$ brew search java
==> Formulae
app-engine-java           java          javacc          jslint4java             pdftk-java
google-java-format        java11        javarepl        libreadline-java
==> Casks
eclipse-java              font-noto-sans-javanese          homebrew/cask-versions/java-beta
eclipse-javascript        oracle-jdk-javadoc

If you meant "java" specifically:
It was migrated from homebrew/cask to homebrew/core.
$
```
どれをインストールすれば良いのか全く分からない。  
そもそも**java11**が最新版であるかのような感じだが、[java16](https://www.oracle.com/news/announcement/oracle-announces-java-16-031621.html)や[java17](https://www.oracle.com/java/technologies/javase-jdk17-doc-downloads.html)はどこいった？  
[オラクルのJava](https://www.oracle.com/java/technologies/downloads/)とは違う？  

**java11**の詳細(?)を確認したが、どうやら本物のJavaではないようだな。  
**openjdk@11**だと言われたぞ。  


<a name="hardwarename"></a>
## ハードウェアの名前確認
`uname`コマンドで確認できるようだ。
```terminal
$ uname -m
x86_64
$
```
**Arm 64**が何を表しているのか分からないが、[**x64 DMG**](https://www.oracle.com/java/technologies/downloads/#jdk17-mac)をインストールすれば良いようだな。  
私の環境では**x86**なんだが、関係なく**x64**でいいんだよね・・・きっと。。。他に選択肢がないので・・・いいのだろう・・・。  


<a name="oraclejavainstall"></a>
<details><summary>オラクルJavaのインストール作業。</summary>

<a name="oraclejavainstall_do"></a>
## Oracle-Java17のインストール
とりあえず[インストール](https://java.com/ja/download/help/mac_install.html)(`jdk-17_macos-x64_bin.dmg`)。  

以下、インストール前の状況
```terminal
$ javac -version
javac 13
$ java -version
java version "13" 2019-09-17
Java(TM) SE Runtime Environment (build 13+33)
Java HotSpot(TM) 64-Bit Server VM (build 13+33, mixed mode, sharing)
$
```

以下、インストール後の状況
```terminal
$ javac --version
javac 17
$ java --version
java 17 2021-09-14 LTS
Java(TM) SE Runtime Environment (build 17+35-LTS-2724)
Java HotSpot(TM) 64-Bit Server VM (build 17+35-LTS-2724, mixed mode, sharing)
$
```

</details>


<a name="homebrewjavainstall"></a>
## Homebrewでのインストール
ようやく本題。

その前に、インストール済みかどうかの確認。
```terminal
$ brew list java
Error: No available formula or cask with the name "java". Did you mean javacc?
$ brew list javac
Error: No available formula or cask with the name "javac". Did you mean javacc?
$ brew list | grep java
$
```
インストールされていない。  


まずは、brewからゴミを削除する。
```terminal
$ brew cleanup
Warning: Skipping glib: most recent version 2.70.0 not installed
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/glib--2.68.4... (6.2MB)
Warning: Skipping go: most recent version 1.17.1 not installed
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/go--1.17... (165.0MB)
Error: Permission denied @ apply2files - /usr/local/lib/docker/cli-plugins
$
```
最後のエラーは何？  
[ドッカー](../仮想環境/docker_作業メモなど何でも詰め込む.md)は削除したのだが・・・。  


以下、**java**のインストール実施。
```terminal
$ brew install java
==> Downloading https://ghcr.io/v2/homebrew/core/openjdk/manifests/16.0.2
######################################################################## 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/openjdk/blobs/sha256:d92651670572e834a36ca2af789646a28c4745930c19a3468b92834da9
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:d92651670572e834a36ca2af789646a28c4745930c1
######################################################################## 100.0%
==> Pouring openjdk--16.0.2.mojave.bottle.tar.gz
==> Caveats
For the system Java wrappers to find this JDK, symlink it with
  sudo ln -sfn /usr/local/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk

openjdk is keg-only, which means it was not symlinked into /usr/local,
because macOS provides similar software and installing this software in
parallel can cause all kinds of trouble.

If you need to have openjdk first in your PATH, run:
  echo 'export PATH="/usr/local/opt/openjdk/bin:$PATH"' >> /Users/asakunotomohiro/.bash_profile

For compilers to find openjdk you may need to set:
  export CPPFLAGS="-I/usr/local/opt/openjdk/include"

==> Summary
🍺  /usr/local/Cellar/openjdk/16.0.2: 646 files, 329.0MB
$ javac --version
javac 17
$
```
バージョンが最新の17になったままだ。  
java11がインストールされるのでは？  
ログからは16っぽいのだが・・・。  


<a name="homebrewjavainstall_after"></a>
## brewでのインストール後の状況
よく分からないが、16のバージョンがインストールされている？
```terminal
$ brew info java
openjdk: stable 16.0.2 (bottled) [keg-only]
Development kit for the Java programming language
https://openjdk.java.net/
/usr/local/Cellar/openjdk/16.0.2 (646 files, 329.0MB)
  Poured from bottle on 2021-09-19 at 01:14:15
From: https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/openjdk.rb
License: GPL-2.0-only with Classpath-exception-2.0
==> Dependencies
Build: autoconf ✔
==> Caveats
For the system Java wrappers to find this JDK, symlink it with
  sudo ln -sfn /usr/local/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk

openjdk is keg-only, which means it was not symlinked into /usr/local,
because macOS provides similar software and installing this software in
parallel can cause all kinds of trouble.

If you need to have openjdk first in your PATH, run:
  echo 'export PATH="/usr/local/opt/openjdk/bin:$PATH"' >> /Users/asakunotomohiro/.bash_profile

For compilers to find openjdk you may need to set:
  export CPPFLAGS="-I/usr/local/opt/openjdk/include"

==> Analytics
install: 177,735 (30 days), 495,227 (90 days), 1,850,848 (365 days)
install-on-request: 47,979 (30 days), 136,781 (90 days), 598,705 (365 days)
build-error: 0 (30 days)
$
```
Path通しが必要なのが分かった。  


とりあえず、以下、直接のバージョン確認。
```terminal
$ pwd
/usr/local/opt/openjdk/bin
$ ll
total 0
lrwxr-xr-x  1 asakunotomohiro  admin  46  6  8 21:25 jaotc@ -> ../libexec/openjdk.jdk/Contents/Home/bin/jaotc
　　　・
　　　・
　　　・
lrwxr-xr-x  1 asakunotomohiro  admin  50  6  8 21:25 serialver@ -> ../libexec/openjdk.jdk/Contents/Home/bin/serialver
$ ./javac --version
javac 16.0.2
$ brew list | grep java
$ brew list | grep jdk
openjdk
$
```

Path通しというか、リンクファイルの作成。
```terminal
$ ll /Library/Java/JavaVirtualMachines/openjdk.jdk
ls: /Library/Java/JavaVirtualMachines/openjdk.jdk: No such file or directory
$ ll /usr/local/opt/openjdk/libexec/openjdk.jdk
total 0
drwxr-xr-x  5 asakunotomohiro  admin  160  6  8 21:25 Contents/
$ sudo ln -sfn /usr/local/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk
Password:
$ ll /Library/Java/JavaVirtualMachines/openjdk.jdk
lrwxr-xr-x  1 root  wheel  42  9 19 01:30 /Library/Java/JavaVirtualMachines/openjdk.jdk@ -> /usr/local/opt/openjdk/libexec/openjdk.jdk
$
```

一応Path通しをしたことで、バージョンを落とせたが・・・。
```terminal
$ . _profile_common_EnvironmentVariable
$ javac --version
javac 16.0.2
$
```
ここまでする必要があるならば、普通にオラクルのJavaをインストールすれば良いように思う・・・。  
バージョン切り替えする必要は全くないのだから・・・。  

※OracleのJavaに戻す場合は、Path通しの部分をコメントアウトするだけでいい(リンクファイル作成は触らないと言うこと)。  

```terminal
$ brew list java
/usr/local/Cellar/openjdk/16.0.2/bin/jaotc
/usr/local/Cellar/openjdk/16.0.2/bin/jar
　　　・
　　　・
　　　・
/usr/local/Cellar/openjdk/16.0.2/libexec/openjdk.jdk/ (575 files)
/usr/local/Cellar/openjdk/16.0.2/share/man/ (29 files)
$
```

どうでもいいのか悪いのか分からないが、HomebrewのJavaでは、~~[minecraft](https://www.minecraft.net/ja-jp)を動かせないように思う~~。  
HomebrewJavaPath：`/opt/homebrew/opt/openjdk/bin/java`  
以下、エラー。
```text
お使いのJavaランタイムとの互換性がありません。付属のJavaランタイムを使用するように起動構成を変更してください。
```
付属していないように思うのだが、どういうこと？  
付属はしないようだ。  
~~解決方法が分からない~~。  
~~OracleのJavaを使うしかない？~~  
[Java 8 17 20 ](https://www.oracle.com/java/technologies/downloads/)  
逆に、~~[minecraft](https://formulae.brew.sh/cask/minecraft)をbrew管理？~~  

<details><summary>Java@11インストール記録(ゲーム起動失敗)。</summary>

```terminal
$ brew install java11
==> Downloading https://formulae.brew.sh/api/formula.jws.json
##O=-#    #
==> Fetching openjdk@11
==> Downloading https://ghcr.io/v2/homebrew/core/openjdk/11/manifests/11.0.19
##################################################################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/openjdk/11/blobs/sha256:bdd02ba57b1fef869bca1f123c273b34dbe1984eb8d8e95962eb90dacd5d556f
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:bdd02ba57b1fef869bca1f123c273b34dbe1984eb8d8e95962eb90dacd5d556f?se=2023-04-24T05%3A35%
##################################################################################################################################################################### 100.0%
==> Pouring openjdk@11--11.0.19.arm64_monterey.bottle.tar.gz
==> Caveats
For the system Java wrappers to find this JDK, symlink it with
  sudo ln -sfn /opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk-11.jdk

openjdk@11 is keg-only, which means it was not symlinked into /opt/homebrew,
because this is an alternate version of another formula.

If you need to have openjdk@11 first in your PATH, run:
  echo 'export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"' >> ~/.zshrc

For compilers to find openjdk@11 you may need to set:
  export CPPFLAGS="-I/opt/homebrew/opt/openjdk@11/include"
==> Summary
🍺  /opt/homebrew/Cellar/openjdk@11/11.0.19: 667 files, 296MB
==> Running `brew cleanup openjdk@11`...
Disable this behaviour by setting HOMEBREW_NO_INSTALL_CLEANUP.
Hide these hints with HOMEBREW_NO_ENV_HINTS (see `man brew`).
$
```

</details>

<details><summary>Java@17存在確認(ゲーム起動成功)。</summary>

```terminal
$ find /opt/homebrew/Cellar/ -type f -name "java"
/opt/homebrew/Cellar//openjdk@11/11.0.19/libexec/openjdk.jdk/Contents/Home/bin/java
/opt/homebrew/Cellar//openjdk@17/17.0.7/libexec/openjdk.jdk/Contents/Home/bin/java	←☆これ。
/opt/homebrew/Cellar//openjdk/20/libexec/openjdk.jdk/Contents/Home/bin/java
$ ll /opt/homebrew/Cellar//openjdk@17/17.0.7/libexec/openjdk.jdk/Contents/Home/bin/java
-rwxr-xr-x  1 asakunotomohiro  admin  69888  4 13 05:11 /opt/homebrew/Cellar//openjdk@17/17.0.7/libexec/openjdk.jdk/Contents/Home/bin/java*
$ /opt/homebrew/Cellar//openjdk@17/17.0.7/libexec/openjdk.jdk/Contents/Home/bin/java --version	←☆このバイナリファイルを「JAVAのパスの指定」欄に入力する。
openjdk 17.0.7 2023-04-18
OpenJDK Runtime Environment Homebrew (build 17.0.7+0)
OpenJDK 64-Bit Server VM Homebrew (build 17.0.7+0, mixed mode, sharing)
$
```
ゲーム起動に成功したが、インストールした記録がない。  

以下、インストールしようとしたが、そんなものないと言われてエラーになった。
```terminal
[~] $ brew install java@17
==> Downloading https://formulae.brew.sh/api/formula.jws.json
##O=-#    #
Warning: No available formula with the name "java@17". Did you mean javacc?
==> Searching for similarly named formulae and casks...
==> Downloading https://formulae.brew.sh/api/cask.jws.json
##O=-#    #
==> Formulae
javacc

To install javacc, run:
  brew install javacc
[~] $
```

</details>

<a name="homebrewjavaversion"></a>
### バージョン確認。

```terminal
$ javac --version
javac 19.0.2
$ java --version
openjdk 19.0.2 2023-01-17
OpenJDK Runtime Environment Homebrew (build 19.0.2)
OpenJDK 64-Bit Server VM Homebrew (build 19.0.2, mixed mode, sharing)
$
```


<a name="homebrewjavaverinstall"></a>
<details><summary>バージョン指定のインストール失敗。</summary>
### バージョン指定のインストール。
最新版をインストール指定した場合、新しいバージョンが出たときに、古いバージョンが削除され、新しいバージョンが導入される。  
それは、Eclipseを操作する上で非常に煩わしい。  

```terminal
$ java --version	←☆本来であれば、19のバージョンになっているはずだが、勝手にアップデートされていた。
openjdk 20 2023-03-21
OpenJDK Runtime Environment Homebrew (build 20)
OpenJDK 64-Bit Server VM Homebrew (build 20, mixed mode, sharing)
$ ll /opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home/bin	←☆そのため、古いバージョンが消えている。
ls: /opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home/bin: No such file or directory
$
$ brew list java	←☆インストール一覧を確認したが、19のバージョンが存在しない。
/opt/homebrew/Cellar/openjdk/20/bin/jar
/opt/homebrew/Cellar/openjdk/20/bin/jarsigner
/opt/homebrew/Cellar/openjdk/20/bin/java
/opt/homebrew/Cellar/openjdk/20/bin/javac
/opt/homebrew/Cellar/openjdk/20/bin/javadoc
/opt/homebrew/Cellar/openjdk/20/bin/javap
/opt/homebrew/Cellar/openjdk/20/bin/jcmd
/opt/homebrew/Cellar/openjdk/20/bin/jconsole
/opt/homebrew/Cellar/openjdk/20/bin/jdb
/opt/homebrew/Cellar/openjdk/20/bin/jdeprscan
/opt/homebrew/Cellar/openjdk/20/bin/jdeps
/opt/homebrew/Cellar/openjdk/20/bin/jfr
/opt/homebrew/Cellar/openjdk/20/bin/jhsdb
/opt/homebrew/Cellar/openjdk/20/bin/jimage
/opt/homebrew/Cellar/openjdk/20/bin/jinfo
/opt/homebrew/Cellar/openjdk/20/bin/jlink
/opt/homebrew/Cellar/openjdk/20/bin/jmap
/opt/homebrew/Cellar/openjdk/20/bin/jmod
/opt/homebrew/Cellar/openjdk/20/bin/jpackage
/opt/homebrew/Cellar/openjdk/20/bin/jps
/opt/homebrew/Cellar/openjdk/20/bin/jrunscript
/opt/homebrew/Cellar/openjdk/20/bin/jshell
/opt/homebrew/Cellar/openjdk/20/bin/jstack
/opt/homebrew/Cellar/openjdk/20/bin/jstat
/opt/homebrew/Cellar/openjdk/20/bin/jstatd
/opt/homebrew/Cellar/openjdk/20/bin/jwebserver
/opt/homebrew/Cellar/openjdk/20/bin/keytool
/opt/homebrew/Cellar/openjdk/20/bin/rmiregistry
/opt/homebrew/Cellar/openjdk/20/bin/serialver
/opt/homebrew/Cellar/openjdk/20/include/ (8 files)
/opt/homebrew/Cellar/openjdk/20/libexec/openjdk.jdk/ (568 files)	←☆このディレクトリが重要そうだ。
/opt/homebrew/Cellar/openjdk/20/share/man/ (28 files)
$
```
このままでは、Eclipseを起動できない。  

厳密に言えば、Eclipse側の設定を変更することで最新版のJavaに追随できるのだろうが、変更箇所が分からない。  
以下、バージョン指定が記入されたファイルの一部。
```terminal
$ pwd
/Users/asakunotomohiro/.eclipse/org.eclipse.oomph.jreinfo
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff  151  3 22 15:08 defaults.properties
-rw-r--r--  1 asakunotomohiro  staff  107  3 22 15:07 infos.txt
$ cat defaults.properties	←☆このファイルだけではないため、書き換えるファイル全般を探すのが大変。
64/*=/opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home
64/17=/opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home
$
```

以下、Javaのバージョン確認。
```terminal
$ java --version	←☆現時点のローカルバージョン。
openjdk 20 2023-03-21
OpenJDK Runtime Environment Homebrew (build 20)
OpenJDK 64-Bit Server VM Homebrew (build 20, mixed mode, sharing)
$ brew search java	←☆homebrewで管理しているJavaのバージョン一覧。
Warning: Error searching on GitHub: GitHub API Error: Requires authentication
The GitHub credentials in the macOS keychain may be invalid.
Clear them with:
  printf "protocol=https\nhost=github.com\n" | git credential-osxkeychain erase
Create a GitHub personal access token:
https://github.com/settings/tokens/new?scopes=gist,repo,workflow&description=Homebrew
echo 'export HOMEBREW_GITHUB_API_TOKEN=your_token_here' >> ~/.zshrc


==> Formulae
app-engine-java                     java ✔                              java11                              javarepl                            libreadline-java
google-java-format                  java-service-wrapper                javacc                              jslint4java                         pdftk-java

==> Casks
eclipse-java                                                 eclipse-javascript                                           oracle-jdk-javadoc
$ brew search openjdk	←☆homebrewで管理しているopenjdkのバージョン一覧。
Warning: Error searching on GitHub: GitHub API Error: Requires authentication
The GitHub credentials in the macOS keychain may be invalid.
Clear them with:
  printf "protocol=https\nhost=github.com\n" | git credential-osxkeychain erase
Create a GitHub personal access token:
https://github.com/settings/tokens/new?scopes=gist,repo,workflow&description=Homebrew
echo 'export HOMEBREW_GITHUB_API_TOKEN=your_token_here' >> ~/.zshrc


==> Formulae
openjdk ✔                     openjdk@11                    openjdk@17 ✔                  openjdk@8                     openj9                        openvdb

==> Casks
adoptopenjdk                                                 microsoft-openjdk                                            openttd
$
```
バージョン19や20はどこいった？  
あぁ分からない。  
ということで、Eclipse本体が読み込んでいるJavaバージョンファイルを変更することにした(間抜けか)。  

以下、その作業。
```terminal
$ ll /Users/asakunotomohiro/Desktop/eclipse/java-2023-03/Eclipse.app/Contents/Eclipse/eclipse.ini
-rw-r--r--  1 asakunotomohiro  staff  1193  4 14 13:59 /Users/asakunotomohiro/Desktop/eclipse/java-2023-03/Eclipse.app/Contents/Eclipse/eclipse.ini
$ cat /Users/asakunotomohiro/Desktop/eclipse/java-2023-03/Eclipse.app/Contents/Eclipse/eclipse.ini
-startup
../Eclipse/plugins/org.eclipse.equinox.launcher_1.6.400.v20210924-0641.jar
--launcher.library
/Users/asakunotomohiro/.p2/pool/plugins/org.eclipse.equinox.launcher.cocoa.macosx.aarch64_1.2.700.v20221108-1024
-product
org.eclipse.epp.package.java.product
-showsplash
/Users/asakunotomohiro/.p2/pool/plugins/org.eclipse.epp.package.common_4.27.0.20230309-1200
--launcher.defaultAction
openFile
--launcher.appendVmargs
-vm
/opt/homebrew/Cellar/openjdk/19.0.2/libexec/openjdk.jdk/Contents/Home/bin	←☆古いため消す。
/opt/homebrew/Cellar/openjdk/20/libexec/openjdk.jdk/Contents/Home/bin	←☆これに置き換える。
-vmargs
-Dosgi.requiredJavaVersion=17
-Dosgi.instance.area.default=@user.home/eclipse-workspace
-Dosgi.dataAreaRequiresExplicitInit=true
-Dorg.eclipse.swt.graphics.Resource.reportNonDisposed=true
-Dsun.java.command=Eclipse
-Xms256m
-Xmx2048m
-XX:+UseG1GC
-XX:+UseStringDeduplication
--add-modules=ALL-SYSTEM
-XstartOnFirstThread
-Dorg.eclipse.swt.internal.carbon.smallFonts
-Xdock:icon=../Resources/Eclipse.icns
-Declipse.p2.max.threads=10
-Doomph.update.url=https://download.eclipse.org/oomph/updates/milestone/latest
-Doomph.redirection.index.redirection=index:/->http://git.eclipse.org/c/oomph/org.eclipse.oomph.git/plain/setups/
$
```

</details>

以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
