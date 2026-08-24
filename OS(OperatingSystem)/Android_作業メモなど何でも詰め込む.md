# Android操作作業で得た知見全てをここに記録する。
私の持っている[AndroidOS](https://www.android.com)は、全て携帯電話になる。  
そのため、携帯電話を触ったときの操作が主になることだろう。  
※[Android開発](https://developer.android.com)は、別で記録する。  
※[日本Androidの会](https://www.android-group.jp)があることを始めて知ったよ([@Twitter](https://twitter.com/androidgroup_jp))。  

[個人メモ(総合的な優先度の高いメモ)](#memo99999)  

---
<a id="androidOperatingSystem"></a>
## Android
一応は五苦九苦しながら八転九倒したことを記録しているが、環境構築は別リポジトリに存在しているため、そちらを見ておけば何かしらの参考になる・・・だろう。  

* 必須設定。  
  * GooglePlayアプリの設定。  
    * ネットワーク設定：「**アプリの自動更新しない**」を選ぶ。  
      更新があることは通知で出せるため、帰宅後に更新すること。  
    * アプリ購入時の生体認証不可。  
    * アプリ購入時は常に認証を求める。  
  * 個々のアプリ設定。  
    * 基本的に、WiFiのみで接続するように見直す。  
    * Digital Wellbeingツールでのアプリ使用時間設置(以下のは全て0分)  
      * アシスタント  
      * Go Compiler  
      * Google TV  
      * YouTube  
      * YT Music  

* microSDカード  
  * フォーマット形式  
    exFAT一択。  

* バージョン別解説。  
  もしかしたら端末固有かもしれないが、、、  
  * [Android8](#android8peratingSystem)  
  * [Android10](#android10OperatingSystem)  
  * [Android11](#android11OperatingSystem)  

* アプリケーション別解説。  
  * [Termux](#softwareTermux)  
    現在のGooglePlay版では利用できない。  
    その代わりに[F-Droid](https://f-droid.org)と言うGooglePlayの無法地帯版を導入後に、[Termux](https://f-droid.org/packages/com.termux/)をインストールする。  
  * [DroidVim](#softwareDroidvim)  
    現在のGooglePlay版に存在する。  
  * [QuickEditプロ](#softwareQuickeditpro)  
    テキストエディタ  
  * [AquaMozc](#softwareAquamozcrimtitan)  
    IME。  
  * [FUTO Keyboard](#softwareFUTOkeyboard)  
    IME。  
  * [threema](#softwareThreemagmbh)  
    メッセンジャ。  


<a id="android8peratingSystem"></a>
## Android8
いま持っている携帯電話のバージョンは、8.1.0になる。  
古いが、未だに使っている。  
家から持ち出さず、しかもWiFi運用のみであるため、あまり使っているとは言いがたいが・・・。  


<a id="android10OperatingSystem"></a>
## Android10
microSDカードの[認識が変わる](#android10peratingsystem2microsdcard4adb)ようだ。  

[Unihertz](https://www.unihertz.com/ja-jp/collections/titan-series)が壊れてしまった。  
そのため、[修理](https://www.atom-denshi.co.jp/repair-guide.html)を出す必要がある。  
しかし、めんどくさい。  


<a name="android10peratingsystem2microsdcard4adb"></a>
### microSDカードの内部ストレージ化
この対応不要。  
外部ストレージだけで、ソフトウェアの保存先をMicroSDカードにできる。  

※当時の状況を覚えていないのだが、microSDカードを挿したままOSバージョンを上げてしまったため、壊れたと思っている(9/17)。  
今まで普通に使えていたmicroSDカードが認識しなくなった。  
壊れたのかと思ったが、OSバージョンを上げたことで認識しなくなったため、仕様変更が入ったと思い、調べた。  
む〜ん。  
外部ストレージのみ対応になったようだ？  
調べた割に、よく分からない。  
しかし、`adb`と言うコマンドを使うことで、強制的にできるようだ(きっと・・・)。  

当たり前だが、パソコン(Mac・Windows・Linux)及び携帯電話に接続できるUSBケーブルがあること。  

<details><summary>作業記録(無駄な作業だった)。</summary>

今となっては不要作業であり、無駄な記録になってしまったはずだが、消すのも面倒くさいので残すことにした。  

* Mac端末側の操作　その1  
  * [**Android SDK**](https://developer.android.com/studio)を入手する。  
    もしかしたらこれだけでは動かないかもしれない。  
    ※私の環境は、ある程度整っているため、これだけの入手で動く。  
    そのなかでもadbだけが欲しい。  
  * OSに合わせて入手する。  
    私は、[SDK Platform-Tools for Mac](https://developer.android.com/studio/releases/platform-tools)を入手。  
    現時点でのバージョンは、**31.0.3(2021年8月)** とのこと。  

* Android10端末側の操作　その1  
  1. **設定**を開く。  
  1. **デバイス情報**を開く。  
  1. **ビルド番号**を複数回タップする。  
     この操作により、**開発者向けオプション**が有効になる。  

* Android10端末側の操作　その2  
  1. **設定**を開く。  
  1. **システム**を開く。  
  1. **詳細設定**を開く。  
  1. **開発者向けオプション**を開く。  
  1. **デバッグ**項目の**USBデバッグ**を有効化する。  
     ※パソコンと携帯電話間でのデータコピーなどが可能になる。  
     * **モバイルデータを常にONにする**  
       OFFにしてみた(そもそもこれ何？)。  
     * **デザリング時のハードウェア アクセラレーション**  
       OFFにしてみた(そもそもこれ何？)。  
     * **外部ストレージへのアプリの書き込みを許可**  
       機会があればOnにしたい(そもそもこれ何？)。  

* Android10端末側の操作　その3  
  * パソコンと接続する。  
    **USBデバッグを許可しますか？** に、**許可**をタップ。  

* Mac端末側の操作　その2  
  * 以下のコマンドを打ち込む。  

```terminal
$ ./adb shell	←☆Pathを通していないため、カレントディレクトリにあることを示して実行。
Titan:/ $ sm list-disks	←☆マイクロSDカード容量の確認。
disk:179,128
Titan:/ $ sm partition disk:179,128 private	←☆その全容量を内部ストレージとして割り当てる。
Titan:/ $ exit	←☆無事に抜け出る。
$
```

* Android10端末側の操作　その4  
  * 無事にmicroSDカードを認識したかどうかを確認する。  
    私の場合は、512GB用を認識しているのだが、なぜか20.43GBが使用されている状態で認識されている。  
    そのうち15GBは、システムとして割り当てられており、アプリとキャッシュデータには0GBだ。  
    おかしいだろう・・・。  
    20GB以上の使用もおかしいことだが、15GBの割り当てのうち5GBが未割り当てなのに割り当て済みって・・・。  
  1. **設定**を開く。  
  1. **システム**を開く。  
  1. **詳細設定**を開く。  
  1. **開発者向けオプション**を開く。  
  1. **開発者向けオプション**を**Off**に切り替える。  
  1. **設定**⇒**システム**⇒**開発者向けオプション**が消えていることを確認すること。  

* Android10端末側の操作　その5  
  あとは好みでmicroSDカードを使い倒していけば良い。  
  例えば、**Kindle**アプリケーションのユーザデータが**72GB**使用しているため、移動するとか・・・。  
  んで、移動後のサイズを確認したらほぼ変わらず・・・何でだよ。  
  内部ストレージに72GB近くが残ったままで、microSDカードには、300MB近くが移動しただけ・・・何のために何時間も掛けてmicroSDカードの認識方法を調べたと思っているよ・・・悲しい。  
  そもそもキンドルアプリの設定項目に**SDカードにダウンロード**がない。  
  ⇒原因は、フォーマット形式にあった。  
  AndroidOSが認識できるMicroSDカードのフォーマット形式があるようだ。  
  どれが正しいのか分からないが、AndroidOSでのフォーマットでの(今回の開発者向けオプション有効化)作業は認識しなかった。  
  正確には認識したのだが、使える認識方法では無かった。目の前にあるのにないという現象だ。  
  次に試したのが**exFAT**形式フォーマットのアロケーションユニットサイズが**128KB**だ。  
  駄目だった。  
  ⇒原因は、フォーマット形式にあった。  
  次に試したのが**FAT**形式フォーマットのアロケーションユニットサイズが**512バイト**だ。  
  駄目だった。  
  ⇒原因は、フォーマット形式にあった。  
  次に試したのが**exFAT**形式フォーマットかつ、内部ストレージ化ではなく、普通に外部ストレージとして認識させた。  
  駄目だった。  
  ⇒原因は、フォーマット形式にあった。  
  次に試したのが他のAndroid端末でのフォーマットだ。  
  フォーマット形式は不明だが、何とかなった。  
  駄目だった。  
  ⇒原因不明。  
  解決策が分からない。  
  しかし、どのフォーマット形式にも共通なのは、最初のダウンロードは問題ないこと。  
  大量にダウンロードすることで、それまで問題なくダウロードしたキンドル本が全て消えてしまう現象に遭遇する。  
  逆に言えば、欲張らず、必要分すら我慢して数冊分のみダウンロードすれば問題ないと言うこと。  
  ダウンロード環境には問題あるが、とりあえず生活に問題ないぐらいの書籍を取得しておけばいいだろう。  
  きっとね。  
  Kindleソフトウェアに問題があると思うが、どうしようもない。  
  それとも本当にMicroSDカードに問題があるか・・・物理的に問題があるように思えないのだがな・・・。  
  Kindleソフトウェアへの対応を諦め、GoogleBookソフトウェアの本をダウンロードすることにした。  
  そして、Android10端末が固まり、勝手に再起動することになり、そして、起動中の画面から先に進まないという・・・何でだよ。  
  仕方なく、MicroSDカードをWindows端末に接続させた。  
  要は、Android開発からMicroSDカードを抜き取ったと言うことなので、正常に起動した(MicroSDカードが原因と言うことか)。  
  そして、Windows端末では、MicroSDカードを認識できず、固まるという・・・。  


* ちなみに、**adb**は、[Homebrew](https://brew.sh/index_ja)にはない。  

以下、その作業。
```terminal
$ brew install adb
Updating Homebrew...
Warning: No available formula or cask with the name "adb". Did you mean arb, gdb, cdb or sdb?
==> Searching for similarly named formulae...
These similarly named formulae were found:
mariadb                     mariadb@10.2                qt-mariadb                  sdb
mariadb-connector-c         mariadb@10.3                arb
mariadb-connector-odbc      mariadb@10.4                gdb
mariadb@10.1                mariadb@10.5                cdb
To install one of them, run (for example):
  brew install mariadb
==> Searching for a previously deleted formula (in the last month)...
Error: No previously deleted formula found.
==> Searching taps on GitHub...
Error: No formulae found in taps.
$
$ ./adb --version
Android Debug Bridge version 1.0.41
Version 31.0.3-7562133
Installed as /Users/asakunotomohiro/Desktop/platform-tools/./adb
$
```
そもそも**adb**単体でのインストール指定が問題だったのかもな。  

</details>


<a id="android11OperatingSystem"></a>
## Android11
いま持っている携帯電話の最新OSとして使っているバージョンが11になる。  


<a id="android11OperatingSystemosreinstall"></a>
### 端末再インストール
以下のメモはすべてお釈迦になった(復元した場合、本当に復元される)。  
まさか、復元したくないものまで復元されるとは・・・別途取捨選択させて欲しい。  

* Googleアカウントログイン直後にインストーするアプリ一覧。  
  * 既存アプリの更新  
  * BlackBerry ランチャー  

* 手順  
  1. ~~上記アプリ導入後、全て起動する。~~  
     ~~利用規約に同意するのも目的のひとつ。~~  
  1. ~~端末再起動。~~  
  1. ~~「アプリとデータのコピー」実施。~~  
     1. ~~「データの引き継ぎ-クラウドのバックアップ」~~  
     1. ~~同端末の当時の最新版のバックアップを選ぶ。~~  
     1. ~~復元対象の選択。~~  
        * ~~「アプリ」のみ。~~  
        * ~~「連絡先・SMSメッセージ・通話履歴・デバイスの設定」不要。~~  

* 既存のアプリ一覧。  
  * IME  
    * [~~AquaMozc for Titan~~](https://play.google.com/store/apps/details?id=jp.gr.aqua.mozc.titan)  
    * [ATOK(買い切り版)](https://play.google.com/store/apps/details?id=com.justsystems.atokmobile.service)  
      現在配布が終わっており、サブスクリプションのみになっている(2026年でサブスク契約継続中)。  
    * [FUTO Keyboard](https://play.google.com/store/apps/details?id=org.futo.inputmethod.latin.playstore)  
    * [FUTO Voice Input](https://play.google.com/store/apps/details?id=org.futo.voiceinput)  
  * エディタ  
    * [QuickEditプロ](https://play.google.com/store/apps/details?id=com.rhmsoft.edit.pro)  
    * [Jota+](https://play.google.com/store/apps/details?id=jp.sblo.pandora.jota.plus)  
    * [DroidVim](https://play.google.com/store/apps/details?id=com.droidvim)  
    * [ezPDF Reader(PDF閲覧/編集)](https://play.google.com/store/apps/details?id=udk.android.reader)  
  * 通信  
    * [Firefox(ブラウザ)](https://play.google.com/store/apps/details?id=org.mozilla.firefox)  
    * [torbrowser(ブラウザ)](https://play.google.com/store/apps/details?id=org.torproject.torbrowser)  
    * [Orbot(暗号化)](https://play.google.com/store/apps/details?id=org.torproject.android)  
    * [Signal(チャット)](https://play.google.com/store/apps/details?id=org.thoughtcrime.securesms)  
    * [Telegram(チャット)](https://play.google.com/store/apps/details?id=org.telegram.messenger)  
      [whatsApp](https://play.google.com/store/apps/details?id=com.whatsapp)より貧弱な暗号通信(だが、[whatsApp](https://www.whatsapp.com/legal/privacy-policy)とは違い個人情報収集はしない)。  
      [WeChat](https://play.google.com/store/apps/details?id=com.tencent.mm)は[中国産](https://www.wechat.com/)であるため、論外。  
      [カカオトーク](https://play.google.com/store/apps/details?id=com.kakao.talk)も[韓国産](https://www.kakaocorp.com/page/?lang=ENG)であるため、論外。  
    * [Zoho Mail](https://play.google.com/store/apps/details?id=com.zoho.mail)  
    * [AOL(メールソフト)](https://play.google.com/store/apps/details?id=com.aol.mobile.aolapp)  
      個人情報ダダ漏れのサービス。  
    * [GitHub(ソースコード管理)](https://play.google.com/store/apps/details?id=com.github.android)  
    * [Box](https://play.google.com/store/apps/details?id=com.box.android)  
    * [pCloud](https://play.google.com/store/apps/details?id=com.pcloud.pcloud)  
  * 生活補助  
    * [~~To Do~~](https://play.google.com/store/apps/details?id=com.microsoft.todos)  
      現在使っていない(2026年)。  
    * [Toggl Track](https://play.google.com/store/apps/details?id=com.toggl.giskard)  
    * [ループ習慣トラッカー](https://play.google.com/store/apps/details?id=org.isoron.uhabits)  
    * [Y!天気](https://play.google.com/store/apps/details?id=jp.co.yahoo.android.weather.type1)  
    * [スマートアラーム](https://play.google.com/store/apps/details?id=jp.tanyu.SmartAlarm)  
    * [Starbucks](https://play.google.com/store/apps/details?id=com.starbucks.jp)  
      アプリ起動すらできない([2026年](./README.md#grapheneoperatingsystemQuestions))。  
    * [Kindle](https://play.google.com/store/apps/details?id=com.amazon.kindle)  
      辞書をダウンロードできない([2026年](./README.md#grapheneoperatingsystemQuestions))。  
    * [cryptomator](https://play.google.com/store/apps/details?id=org.cryptomator)  
    * [passwordkeeper](https://play.google.com/store/apps/details?id=com.blackberry.passwordkeeper)  
      2022年に完全[配布終了](https://www.blackberry.com/en/secure-communications/support/smartphones-tablets-applications)。  
    * [Google Book](https://play.google.com/store/apps/details?id=com.google.android.apps.books)  
    * [Google レンズ](https://play.google.com/store/apps/details?id=com.google.ar.lens)  
    * [Google 翻訳](https://play.google.com/store/apps/details?id=com.google.android.apps.translate)  
  * SNS  
    SNS全体で使わない生活になってきた(アプリはインストールしたままだが・・・)。  
    * [Reddit](https://play.google.com/store/apps/details?id=com.reddit.frontpage)  
    * [Slack](https://play.google.com/store/apps/details?id=com.Slack)  
    * [Discord](https://play.google.com/store/apps/details?id=com.discord)  
    * [Twitter](https://play.google.com/store/apps/details?id=com.twitter.android)  
    * [Instagram](https://play.google.com/store/apps/details?id=com.instagram.android)  
    * [mixi2](https://play.google.com/store/apps/details?id=social.mixi)  
  * ゲーム  
    * [Steam](https://play.google.com/store/apps/details?id=com.valvesoftware.android.steam.community)  
    * [Shredder Chess](https://play.google.com/store/apps/details?id=com.shredderchess.android)  
  * 娯楽(3種類とも電子漫画)  
    * マンガUP!  
    * サンデーうぇぶり  
    * マガポケ  
  * その他  
    * [ファイルマネージャ](https://play.google.com/store/apps/details?id=com.alphainventor.filemanager)  
    * [BlackBerry ランチャ](https://play.google.com/store/apps/details?id=com.blackberry.blackberrylauncher)  
      [BlackBerry Hub+サービス](https://play.google.com/store/apps/details?id=com.blackberry.infrastructure)も自動でインストールされるようだ。  
      現在どちらも使っていない(2026年)。  

<a id="softwareTermux"></a>
## [Termux](https://termux.com)
AndroidOSで、Linux環境を擬似的に作れるというアプリケーションのひとつ。  
しかも、結構有名になっているため、探せばすぐに見つかる。  
使い方もすぐに見つかる。  

> [!IMPORTANT]
:::note warn  
2026年6月に確認したとき、[F-Droid](#softwareTermuxinstallok)では以下のメッセージが表示されている。  
`このアプリは古いバージョンのAndroid向けにビルドされたため、自動更新はできません。`  
[GooglePlayアプリ](https://play.google.com/store/apps/details?id=com.termux)を利用するのが最適解？  
:::  


<a name="softwareTermuxstorage"></a>
### ストレージへの可視化
他のディレクトリへの接続方法として、以下のコマンドにより、可能になる。  
`termux-setup-storage`


<a name="softwareTermuxpackage"></a>
### パッケージ管理
現在のGooglePlayからのバージョンでは利用できなくなっている。  


<details><summary>GooglePlay版の操作。</summary>

完全にゴミ記録。  

・アップグレード
```terminal
$ pkg upgrade
Testing the available mirrors:
[*] https://dl.bintray.com/termux/termux-packages-24: bad
[*] https://grimler.se/termux-packages-24: ok
[*] https://main.termux-mirror.ml: ok
[*] https://termux.mentality.rip/termux-packages-24: ok
Picking mirror: https://main.termux-mirror.ml
Ign:1 https://dl.bintray.com/grimler/game-packages-24 games InRelease
Ign:2 https://dl.bintray.com/grimler/science-packages-24 science InRelease
Err:3 https://dl.bintray.com/grimler/game-packages-24 games Release
  403  Forbidden
Ign:4 https://main.termux-mirror.ml stable InRelease
Err:5 https://dl.bintray.com/grimler/science-packages-24 science Release
  403  Forbidden
Err:6 https://main.termux-mirror.ml stable Release
  Redirection from https to 'http://ww38.main.termux-mirror.ml/dists/stable/Release' is forbidden
Reading package lists... Done
E: The repository 'https://dl.bintray.com/grimler/game-packages-24 games Release' does not have a Release file.
N: Metadata integrity can't be verified, repository is disabled now.
N: Possible cause: repository is under maintenance or down (wrong sources.list URL?).
E: The repository 'https://dl.bintray.com/grimler/science-packages-24 science Release' does not have a Release file.
N: Metadata integrity can't be verified, repository is disabled now.
N: Possible cause: repository is under maintenance or down (wrong sources.list URL?).
E: The repository 'https://main.termux-mirror.ml stable Release' does not have a Release file.
N: Metadata integrity can't be verified, repository is disabled now.
N: Possible cause: repository is under maintenance or down (wrong sources.list URL?).
$
```

・アップデート
```terminal
$ pkg update
Checking availability of current mirror: ok
Ign:1 https://dl.bintray.com/grimler/game-packages-24 games InRelease
Ign:2 https://dl.bintray.com/grimler/science-packages-24 science InRelease
Err:3 https://dl.bintray.com/grimler/game-packages-24 games Release
403  Forbidden
Ign:4 https://main.termux-mirror.ml stable InRelease
Err:5 https://dl.bintray.com/grimler/science-packages-24 science Release
403  Forbidden
Err:6 https://main.termux-mirror.ml stable Release
Redirection from https to 'http://ww38.main.termux-mirror.ml/dists/stable/Release' is forbidden
Reading package lists... Done
E: The repository 'https://dl.bintray.com/grimler/game-packages-24 games Release' does not have a Release file.
N: Metadata integrity can't be verified, repository is disabled now.
N: Possible cause: repository is under maintenance or down (wrong sources.list URL?).
E: The repository 'https://dl.bintray.com/grimler/science-packages-24 science Release' does not have a Release file.
N: Metadata integrity can't be verified, repository is disabled now.
N: Possible cause: repository is under maintenance or down (wrong sources.list URL?).
E: The repository 'https://main.termux-mirror.ml stable Release' does not have a Release file.
N: Metadata integrity can't be verified, repository is disabled now.
N: Possible cause: repository is under maintenance or down (wrong sources.list URL?).
$
```

・ソフトウェアインストール失敗
```terminal
$ pkg install openssh
Checking availability of current mirror: ok
Reading package lists... Done
Building dependency tree... Done
E: Unable to locate package openssh
$ pkg install git
Checking availability of current mirror: ok
Reading package lists... Done
Building dependency tree... Done
E: Unable to locate package git
$
```
どうやら、Adroid10向けに対応できないのが原因で、今後はGooglePlayからインストールしたTermuxは使い物にならないそうだ。  
残念だ。  

</details>


<a name="softwareTermuxinstallok"></a>
### インストール可能にする対応
野良(?)[ソフトウェア](https://f-droid.org)をインストールすることで、利用可能な[Termux](https://f-droid.org/packages/com.termux/)もインストールできる。  
野良とは言え、公式ページ(?)のはずなので、利用には問題ないと思う。  
それでも無法地帯は変わらないため、あるからという理由でバカチョン導入したらえらい目に遭うだろう。  
そして、[GooglePlay](https://play.google.com)の場所にあるソフトウェアも安全が保証されているわけでは無いため、どっこいどっこいとも言える。  
欲しいのは自己責任で手に入れる必要があり、自己責任で使う必要がある。  

とりあえずインストール方法はインターネット上にあるため、それを参考にインストールすること。  

インストールを間違えた場合は、パッケージのアップデートなどで気づく。  

<details><summary>エラーメッセージ。</summary>

以下、**apt update**を実行後の内容。
```text
Get:1 https://deb.kcubeterm.me/termux-main stable InRelease [507 B]
Err:1 https://deb.kcubeterm.me/termux-main stable InRelease
  Clearsigned file isn't valid, got 'NOSPLIT' (does the network require authentication?)
Reading package lists... Done
E: Failed to fetch https://deb.kcubeterm.me/termux-main/dists/stable/InRelease  Clearsigned file isn't valid, got 'NOSPLIT' (does the network require authentication?)
E: The repository 'https://deb.kcubeterm.me/termux-main stable InRelease' is not signed.
N: Metadata integrity can't be verified, repository is disabled now.
N: Possible causes: unstable or tampered Internet connection, wrong sources.list, outdated keyring or host is down currently.
N: Please note that all hosting problems or other serious issues we announce on our social media pages.
N: Use termux-change-repo for switching to a mirror.
```

</details>

<details><summary>正常メッセージ。</summary>

上記コマンド。
```text
Get:1 https://packages.termux.dev/apt/termux-main stable InRelease [14.0 kB]
Get:2 https://packages.termux.dev/apt/termux-main stable/main aarch64 Packages [436 kB]
Fetched 450 kB in 3s (174 kB/s)
Reading package lists... Done
Building dependency tree... Done
49 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

</details>

何が原因か分からないが、ダウンロードディレクトリからのインストールではなく、FDroidアプリからインストールをする必要があるようだな。  


<a name="softwareTermuxshortcutkey"></a>
### ショートカットキー
[公式(?)wikiページ](https://wiki.termux.com/wiki/Touch_Keyboard)に記載あり。

* 私が必須で使いたいキー  
  むしろ、他のショートカットキーも知っておくべきだろう。  
  以下、ボリューム上げキーとの組み合わせ。  
  * **+Q**：メニューバーの表示トグル  
    正確にはツールバーというようだ。  
  * **+E**：Escキー。  
  * **+T**：Tabキー。  
  * **+A**：←矢印キー。  
  * **+S**：↓矢印キー。  
  * **+W**：↑矢印キー。  
  * **+D**：→矢印キー。  
  * **+L**：パイプキー(`|`)。  
  * **+H**：チルダキー(`~`)。  
  * **+U**：アンダースコアキー(`_`)。  


<a id="softwareDroidvim"></a>
## [DroidVim](https://play.google.com/store/apps/details?id=com.droidvim)
AndroidOSで、Vim環境を擬似的に作れるというアプリケーションのひとつ。  
しかも、結構有名になっているため、探せばすぐに見つかる。  
使い方もすぐに見つかる。  

シェルも使えるが、当然のように[**BusyBox**](https://busybox.net)であるため、出来ることは少ない。  


<a name="softwareDroidvimstorage"></a>
### ストレージへの可視化
他のディレクトリへの接続方法として、以下のボタン押下により、可能になる。  
`MANAGE_EXTERNAL_STORAGES`  
※[設定]画面-[シェル]画面にある。  
今見返したのだが、**v9.0.0363**では、このボタンが無くなっている。  

そして、内蔵ではなく、外部SDカード(microSD)などに対して有効なのかもしれない。  
内蔵だけの場合、ドキュメントディレクトリやダウンロードディレクトリなどに接続できない。  


<a name="softwareDroidvimime"></a>
### 日本語入力方法。
ATOKでは文節区切りの変換が出来ないため、利用は論外(買い切り版)。  
[AquaMozc](https://play.google.com/store/apps/details?id=jp.gr.aqua.mozc)であれば可能だが、1回目の入出力では英字入力のみになるため、何度かの入力を試みる必要が発生する(1回目の入力で出来ないからという理由で諦めるな)。  
また、全てのOS向けに対応しているかも不明([KeyOne](http://foxinc.jp/blackberry/device/keyone)・[無印Titan](https://www.kickstarter.com/projects/jellyphone/titan-unihertz-rugged-qwerty-smartphone)は問題なく利用できた)。  


<a name="softwareDroidvimpackage"></a>
### パッケージ管理
現在のGooglePlayからでも利用できる。  
[追加メニュー]画面-[Git/Python]を選ぶ。  
もしくは、[Markdown to Html]を選ぶ。  
通常は全て取得すれば良い(どれも有料)。  

* 一覧  
  どれもGooglePlayから取得する。  
  * Git - arm64  
    **curl**も利用可能になるそうだ。  
    現時点でのバージョンは、**2.29.2**。  
  * Python - arm64  
    現時点でのバージョンは、**3.8.7**。  
  * Md2Html - arm64  
    **[Markdown to Html]**メニューを選んだときにインストールされる。  

せっかくならば、Perlを使えるようにして欲しかったぞ。  

<details><summary>curlを使ったPerlインストール？</summary>

curlが使えるため、Perlをインストールできると思ったのだが、出来なかった。  

```terminal
$ curl -fsSL https://git.io/perl-install | bash -s perl
Installing perl 5.36.0.1 to /data/user/0/com.droidvim/files/home/perl, this may take a while...
Successfully installed perl 5.36.0.1.
To use this perl, add the following line to ~/.bash_profile or ~/.zshrc:

  export PATH=/data/user/0/com.droidvim/files/perl/bin:$PATH

$
```
圧縮されたURLのようで、中身はbashからcurlを実行するプログラムになっている。  
中身を見ずに実行してしまったよ・・・悪意あるサイトで無くて良かった(と思っておこう)。  
よく見ていないが、きっと大丈夫だろう。  

</details>


<a id="softwareQuickeditpro"></a>
## [QuickEdit](https://play.google.com/store/apps/details?id=com.rhmsoft.edit)
素晴らしいエディタ。  
そして、設定変更はない。  
すべてデフォルトで問題ない。  

* 設定  
  * フォルダの引き出し：On  
  * オートインデント：On  
  * ファイルフィルター：On  
  * セッションをレジューム：On  
  * 行番号：On  
  * 以下、Off。  
    * ワードラップ  
    * 戻るボタンで元に戻す  
    * 自動大文字変換  
    * アクセサリー表示  
    * 自動保存  
    * 全画面表示  


<a id="softwareAquamozcrimtitan"></a>
## [AquaMozc](https://play.google.com/store/apps/details?id=jp.gr.aqua.mozc)
素晴らしいIMEだった(現在は[FUTO Keyboard](#softwareFUTOkeyboard)を使う)。  
ノーマルのAquaMozcはBlackBerry用だが、[Titan](https://play.google.com/store/apps/details?id=jp.gr.aqua.mozc.titan)もある。  

> [!NOTE]
:::note info  
※現在利用していない(2026年)。  
:::  

* BlackBerry用の設定  
  * キーマップの設定  
    システム配列  
  * 変換候補の表示位置  
    入力文字列直下：Key2  
    画面最下端：KeyOne  
  * チェックボックスOn  
    * 英数字直接入力  
    * symキーをスペースキーとして使用  
    * キー押下時ポップアップ  
  * 入力キーボード  
    QWERTY  
  * フルスクリーンモード  
    横画面で有効にする  
  * キーボードテーマの選択  
    マテリアル デザイン(ライト)  

* Titanシリーズ用の設定  
  * キーマップの設定  
    設定項目自体なし。  
    システム配列  
  * 変換候補の表示位置  
    入力文字列直下  
  * チェックボックスOn  
    * 英数字直接入力  
    * キー押下時ポップアップ  
    * シフトとCtrlキーを交換：Slim  

なぜに設定をファイルに出力できないのだろう。  
しかし、辞書はできる。  


<a id="softwareFUTOkeyboard"></a>
## [FUTO Keyboard](https://play.google.com/store/apps/details?id=org.futo.inputmethod.latin.playstore)
[音声入力アプリ](./GrapheneOS_作業メモなど何でも詰め込む.md#grapheneOSaplManagerVoiceinputFutovoiceinput)との組み合わせように使っている。  
西洋人作成品なためか、当然のように変換効率はよくない。  
音声入力として使う場合は、誤変換が多く、使い物にならない。  
しかし、オフラインで使えるため重宝することだろう。  

ということで、有料版を買った。  
　　1,880円  
　　1,500円  
音声入力とキーボードどちらも(どっちがどっちの金額が忘れた)。  

変換効率で言えば、[Gboard](https://play.google.com/store/apps/details?id=com.google.android.inputmethod.latin)だよな・・・。  


<a id="softwareThreemagmbh"></a>
## [threema](https://play.google.com/store/apps/details?id=ch.threema.app)
余計な機能が付いていないチャットに限定したメッセンジャ。  
チャット限定という表現をしたが、通話なども可能。  
要は、広告などが一切なく、個人情報収集されることも無く、純粋に交流だけを楽しむアプリケーションソフトウェアのこと。  
そして、有料版ではあるが、買い切り型であり、600円ほどで手に入ることを考えれば、無茶苦茶安い。  
そう思っていたが、現在は値上がっている。  
私が購入したときも値上がっており、高いと思っていたのに、さらに高くなっている。  

現在自前のサーバを構築しているため、[Threema OnPrem](https://play.google.com/store/apps/details?id=ch.threema.app.onprem&hl=ja)を使うのもありかもしれない。  
<https://threema.com/en/products/onprem>  
使う相手がいればの話だけど。  
確認したら問い合わせをしなければ使えないようだ(何とも残念)。  


<a id="memo99999"></a>
## 個人メモ(総合的な優先度の高いメモ)


---
ーーー 最終行 ーーー
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
