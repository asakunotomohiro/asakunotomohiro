# GrapheneOS操作作業で得た知見全てをここに記録する。
私の持っている[GrapheneOS](https://grapheneos.org)は、全て携帯電話になる。  
そのため、携帯電話を触ったときの操作が主になることだろう。  

[個人メモ(総合的な優先度の高いメモ)](#memo99999)  

---
<a id="grapheneoperatingsystem"></a>
## GrapheneOS

* 目次  
  * [インストール方法](#grapheneOSInstall)。
  * [アプリ管理f-droid.org](#grapheneOSaplManagerfdroid)。
  * [アプリ管理Obtainium](#grapheneOSaplManagerObtainium)。
  * [音声入力方法](#grapheneOSaplManagerVoiceinput)。

<a id="grapheneOSaplManagerVoiceinput"></a>
### 音声入力方法

オフライン利用をする場合、[FUTOアプリシリーズ](#grapheneOSaplManagerVoiceinputFutovoiceinput)を使うのがいいようだ。  
しかし、計測していないが、電池消費量が多そうに思う。  
音声入力してから結果が出てくるまで時間が掛かるため、エンジン部分に結構な電力が掛かっていると思う。  


<a id="grapheneOSaplManagerVoiceinputGooglevoiceinput"></a>
#### Google音声入力
最低限の組み合わせ：[Gboard](https://play.google.com/store/apps/details?id=com.google.android.inputmethod.latin) + [Google 音声認識と音声合成サービス](https://play.google.com/store/apps/details?id=com.google.android.tts) + [Google Play ストア](https://play.google.com/store/apps) + [Google Play 開発者サービス](https://play.google.com/store/apps/details?id=com.google.android.gms)  
Google Play ストアは不要か？  
何にせよ、私の環境ではできなかった。  

Google音声入力は、私の環境でオフライン利用できなかった。  
<https://discuss.grapheneos.org/d/20534-advice-for-using-voice-to-text-on-gboard-google-keyboard>  
掲示板に掲載している内容通りにしたのだが、駄目だった。  

* オフライン利用手順。
  * 設定-->システム-->キーボード-->画面キーボード-->Gboard-->音声入力-->高度な機能-->On。  
    [https://support.google.com/gboard/answer/11197787](https://support.google.com/gboard/answer/11197787#update_to_use&zippy=%2C高度な音声入力を利用するにはアップデートが必要ですwi-fi-に接続すると自動的にダウンロードされます)  
    一晩経過することでオフラインでも利用できそうな書き方なのだが、私の環境では実現できない。  


<a id="grapheneOSaplManagerVoiceinputFutovoiceinput"></a>
#### Futo音声入力
<https://play.google.com/store/apps/details?id=org.futo.voiceinput>  
ある程度の音声入力をオフラインで利用可能になる。  
前提として、[FUTO Keyboard](https://play.google.com/store/apps/details?id=org.futo.inputmethod.latin.playstore)をインストールしなければ使えない。  
そして、音声入力用エンジンを取得し、設定する。  
エンジンの取得はホームページ上から直接ダウンロードして、読み込む形になるため、準備作業はアプリで完結しない。  
それでも一度の設定により、それ以降はネット通信の権限を外しても使えるようになることは利点だろう(オフライン利用できるということ)。  


<a id="grapheneOSaplManagerObtainium"></a>
### アプリ管理Obtainium
<https://f-droid.org/ja/packages/dev.imranr.obtainium.fdroid/>  
<https://obtainium.imranr.dev>  

GithubサービスのURLからアプリインストールが可能なアプリ管理なのだが、私が求めたもの(microG)がインストールできないため、[利用を諦めた](#grapheneOSaplManagerfdroid)。  


<a id="grapheneOSaplManagerfdroid"></a>
### アプリ管理f-droid.org
<https://f-droid.org/>  

F-Droidアプリをインストールすることにより、ある程度好きなアプリをインストール管理できる。  
しかし、オープンソースになっているアプリ限定であり、配布されている数もそこまで多くない。  
そのため、**Aurora Store** アプリをインストールすることを目的として、F-Droidアプリをインストールした。  
この[Aurora Storeアプリ](https://f-droid.org/ja/packages/com.aurora.store/)は、GooglePlayアプリを匿名で使えるという利点がある。  
難点は、Googleから(不正利用と見なされ？)利用拒否されることがままあると言うこと(インストールボタンタップでエラーが発生する)。  
それも何度か試せば問題なく使えるため、許容できることだろう。  
許容できない難点は、本物のGooglePlayアプリを求めるアプリが存在すること。  
その場合、~~対応策がない~~(プライベート領域にGooglePlayアプリをインストールすることで回避するしかない)。  
~~もしくは、別途[microG Services](https://github.com/microg/GmsCore)をインストールする？~~  
公式ページ？**--->**<https://www.apkmirror.com/apk/microg-team/fakestore/>  
~~**Obtainium**にて、Githubからアプリとして**microG**などをインストール可能になる~~　⇒　インストールできない(すでにインストール済みであるため)。  
不思議なことに私が使っているパスワード管理アプリは**Google Play services**がなければ思った動きをしてくれない。  
あぁこのOSを使う意味が全くない。  

<a id="grapheneOSInstall"></a>
### GrapheneOSインストール方法。

* 目次。  
  * [準備物](#grapheneOSInstallPreparations)  
  * [準備作業](#grapheneOSInstallPreparationwork)  
  * [最終準備作業](#grapheneOSInstallFinalpreparationwork)  
  * [Chromiumブラウザインストール](#grapheneOSInstallChromiumbrowserinstall)  
  * [ブラウザ操作](#grapheneOSInstallBrowseroperation)  
  * [懸念点](#grapheneOSInstallConcerns)  

<a id="grapheneOSInstallPreparations"></a>
#### 準備物
当たり前だが、携帯電話端末必須だ。
そして、USBケーブルが必要だ。
物理的に用意するのは2種類だが、携帯電話端末に必須の性能は、複数ある。

* 携帯電話端末の性能一覧
  * SIMロック解除済み。
  * ブートローダ解除済み。
  * 2GB RAM
  * 32GB 容量
  * [Chromiumブラウザ](https://www.chromium.org/chromium-projects/)

<a id="grapheneOSInstallPreparationwork"></a>
#### 準備作業。
* 以下、2種類作業。  
  * 設定画面->デバイス情報->ビルド番号->数回タップ->デベロッパ設定を有効化  
  * 設定画面->システム->開発者向けオプション->OEMロック解除(通信接続必須のようだ)。  

<a id="grapheneOSInstallFinalpreparationwork"></a>
#### 最終準備作業
音量下げボタンを押したまま端末再起動->黒い画面に何かしらの文字が出ている状態にする。
そして、ケーブルを接続する。

<a id="grapheneOSInstallChromiumbrowserinstall"></a>
#### Chromiumブラウザインストール。
ブラウザをGUIインストールする方法がわからない。  
そのため、Homebrewを使ってインストールすることにした。  

<https://www.chromium.org/chromium-projects/>  
<https://chromium.googlesource.com/chromium/src/+/main/docs/mac_build_instructions.md>  

以下、作業。
```terminal
$ brew install --cask chromium
==> Fetching downloads for: chromium
Warning: chromium has been deprecated because it does not pass the macOS Gatekeeper check! It will be disabled on 2026-09-01.
==> Downloading https://raw.githubusercontent.com/Homebrew/homebrew-cask/c2d66c7f298998fd1c25b54fdc763ab94ea02c/Casks/c/chromium.rb
############################################################################################################################ 100.0%
✔︎ Cask chromium (latest)                                                                                Verifying   162.4MB/162.4MB
Warning: chromium has been deprecated because it does not pass the macOS Gatekeeper check! It will be disabled on 2026-09-01.
==> Installing Cask chromium
==> Moving App 'Chromium.app' to '/Applications/Chromium.app'
==> Linking Binary 'chromium.wrapper.sh' to '/opt/homebrew/bin/chromium'
🍺  chromium was successfully installed!
$ echo $?
0
$ chromium --version
Chromium 150.0.7850.0
$
```

<a id="grapheneOSInstallBrowseroperation"></a>
#### ブラウザ操作。
<https://grapheneos.org/install/web>
ここのURLからブートローダ解除を行う。

* ブラウザ操作。
  1. [Unlocking the bootloader](https://grapheneos.org/install/web#unlocking-the-bootloader)(ブラウザから探す)  
    **Unlock bootloader** ボタンクリック。  
    ブートローダを解除した場合、不正アクセスに合う可能性が発生するとのこと。  
    まぁ(被害に遭う可能性は限りなく低いため)問題ないだろう。  

  1. 音量下げボタンからアンロックを選び、電源ボタンを押す。  
    この作業により、ロックが解除される。  

  1. [Obtaining factory images](https://grapheneos.org/install/web#obtaining-factory-images)(ブラウザから探す)  
    **Download release** ボタンクリック。  
    この作業により、OSがダウンロードされる。  

  1. [Flashing factory images](https://grapheneos.org/install/web#flashing-factory-images)(ブラウザから探す)  
    **Flash release** ボタンクリック。  
    この作業により、ダウンロードしたOSが端末に書き込まれる。  

  1. [Locking the bootloader](https://grapheneos.org/install/web#locking-the-bootloader)(ブラウザから探す)  
    **Lock bootloader** ボタンクリック。  
    この作業により、ブートローダを再び施錠する。  

  1. OSが起動する。  
    ここ以降は、OSが普通に起動するため、AndroidOS起動時と同じように自分の好きな操作をすればいい。  

<a id="grapheneOSInstallConcerns"></a>
#### 懸念点
**不明なアプリのインストール** を許可していないのに、なぜかF-Droidをインストールできてしまったぞ。  
どういうこと？


インストール説明は、ここまで。


<a id="memo99999"></a>
## 個人メモ(総合的な優先度の高いメモ)


---
ーーー 最終行 ーーー
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
