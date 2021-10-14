# Docker作成作業で得た知見全てをここに記録する。

[個人メモ(総合的な優先度の高いメモ)](#memo99999)  


---
## 参考URL
公式ページ：
[docker](https://www.docker.com)  
[ドッカーイメージ](https://hub.docker.com)  
※[フ](https://twitter.com/search?q=%23フリーガイ)[リ](https://www.youtube.com/watch?v=OB3JeOMlB2s)[ー](https://eiga.com/movie/91247/)[ガ](https://www.20thcenturystudios.jp/movie/Freeguy.html)[イ](https://twitter.com/20thcenturyjp/status/1422391780671205397)が活躍できる場所を作るために、[アカウント](https://hub.docker.com/u/asakunotomohiro)を作成した。  


---
## 参考書籍(1冊目)。
書籍：[さわって学ぶクラウドインフラ　docker基礎からのコンテナ構築](#nikkeibpDocker9784296106424contents)  
ISBN：978-4296106424  
ASIN：B089VZXX63  
著者：大澤 文孝  
著者：浅居 尚  
発行：2020/6/11 発売日  
出版社：日経BP  
関連先URL：<https://shop.nikkeibp.co.jp/front/commodity/0000/279230/>  
形式：単行本  

以下、私の環境。
```terminal
$ docker --version
Docker version 20.10.8, build 3967b7d
$
```

<!-- 目次部分(リンクになるところ) -->
<a id="nikkeibpDocker9784296106424contents"></a>
## [目次](#nikkeibpDocker9784296106424)
1. [コンテナの仕組みと利点](#dockerCloudInfrastructure100001)  
1. [Dockerを利用できるサーバーを作る](#dockerCloudInfrastructure100002)  
   概要：AWS-EC2インスタンスでのDockerEngine環境構築  
1. [5分でWebサーバーを起動する](#dockerCloudInfrastructure100003)  
   概要：ckerコンテナの基本操作  
1. [Dockerの基本操作](#dockerCloudInfrastructure100004)  
   概要：Dockerコンテナの基本操作  
1. [コンテナ内のファイルと永続化](#dockerCloudInfrastructure100005)  
   概要：Dockerコンテナにおけるデータの扱い方について。  
1. [コンテナのネットワーク](#dockerCloudInfrastructure100006)  
   概要：ネットワークの基礎について。  
1. [複数コンテナをまとめて起動するDocker Compose](#dockerCloudInfrastructure100007)  
   概要：WordPressサーバ作成及びそのサーバとDBサーバとの通信方法について。
1. [イメージを自作する](#dockerCloudInfrastructure100008)  
   概要：Dockerイメージの作成方法について。  
1. [Kubernetesを用いたコンテナ運用](#dockerCloudInfrastructure100009)  
   概要：オーケストレーションツールであるKubernetesを用いた運用基礎の説明。  
1. [個人メモ](#memo1999)  

---
## 参考書籍(2冊目)。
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
1. [個人メモ](#memo2999)  

---
<!-- リンク先(目次部分のリンクの飛び先) -->
## ーーー　上位、後ろの章になり、下側に若い章が来る。  

<a id="memo99999"></a>
## 個人メモ(総合的な優先度の高いメモ)


### Windows用の環境構築
WSL2(Windows Subsystem for Linux 2)をWindows10に導入することで、Dockerを使いやすくする。  
それ以前は、処理が遅い環境を使うことを強いられていたようだ。  

* 必要要件  
  * CPUの仮想支援機能の有効化  
    BIOSをいじる必要があるようだ。  
  * [WSL2](https://docs.microsoft.com/ja-jp/windows/wsl/install)のインストール  
    * Windowsの機能画面での2種類を変更する。  
      [x] Linux用Windowsサブシステム  
      [x] 仮想マシンプラットフォーム  
    * PowerShellによる標準利用をWSL2に変更する。  
      `wsl --install`  
      ※デフォルトのディストリビューション：**Ubuntu**  

他の要件は、当然**Docker Desktop**のインストール。  

現在のPowerShellバージョン。
```powershell
> wsl --list -v
  NAME      STATE           VERSION
* Legacy    Stopped         1
  Ubuntu    Stopped         1
>
```
やばくね？  
※上記のチェック項目にチェックを入れたらだめな奴・・・Windowsに環境構築する気が無いのでどうでもいいけど。  
バージョンを2に変更する場合`wsl --set-default-version 2`にて切り替える。  
バージョン確認時の2行目に表示された**Ubuntu**を使う場合、`wsl --set-version Ubuntu 2`とするようだ。  


---
<a id="nikkeibpDocker9784296106424"></a>
## 書籍：1冊目


<a id="dockerCloudInfrastructure100009"></a>
### Kubernetesを用いたコンテナ運用


<a id="dockerCloudInfrastructure100008"></a>
### イメージを自作する


<a id="dockerCloudInfrastructure100007"></a>
### 複数コンテナをまとめて起動するDocker Compose


<a id="dockerCloudInfrastructure100006"></a>
### コンテナのネットワーク


<a id="dockerCloudInfrastructure100005"></a>
### コンテナ内のファイルと永続化

以下、2つのコンテナ間での通信準備
```terminal
$ docker run -dit --name web01 -p 8080:80 httpd:2.4	←☆1つ目の起動。
0896bb67a76531443df7a3ed8686321025aa1206d363ae1a4b38d712b2e13872
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
0896bb67a765   httpd:2.4   "httpd-foreground"   54 seconds ago   Up 54 seconds   0.0.0.0:8080->80/tcp   web01
$ docker run -dit --name web02 -p 8081:80 httpd:2.4	←☆2つ目の起動。
8f58dc66d0efa610397e00f18b5d8f0a78e584da9d6b3183498b53bd78a6545e
$ docker container ls	←☆2つのコンテナ起動を確認(どちらもUpになっている)。
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   6 seconds ago        Up 4 seconds        0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8080->80/tcp   web01
$
```
ブラウザ確認用URL1つ目：<http://localhost:8080>  
ブラウザ確認用URL2つ目：<http://localhost:8081>  


DockerホストとDockerコンテナ間でのファイルコピー様式：  
ホスト⇒コンテナの向きにファイルをコピー：
`docer cp オプション コピー元のPath名 コンテナ名またはコンテナID:コピー先のPath名`  

コンテナ⇒ホストの向きにファイルをコピー：
`docer cp オプション コンテナ名またはコンテナID:コピー元のPath名 コピー先のPath名`  

|オプション|説明|
|----------|----|
|`-a`・`--archive`|ユーザIDとグループIDを保ったままコピーする|
|`-L`・`--follow-link`|コピー元のシンボリックリンクをたどる|
※システムファイルのコピーはできないため、標準入出力経由などの回避が必要。  

<a name="dockerCloudInfrastructure100005containerindependencefile"></a>
#### ホストとコンテナ間のファイルコピー

以下、ファイルのコピー作業など。
```terminal
$ vi index.html	←☆ローカル(ホスト)上
$ docker cp /tmp/index.html web01:/usr/local/aaaaa/htdocs/	←☆コンテナに存在しないディレクトリにコピーしたが、エラーになった。
no such directory
$ docker cp /tmp/index.html web01:/usr/local/apache2/htdocs/	←☆改めてコンテナにファイルコピー実施。
$ docker exec -it web01 /bin/bash	←☆コンテナに入る。
root@0896bb67a765:/usr/local/apache2# cd htdocs/
root@0896bb67a765:/usr/local/apache2/htdocs# ls -al
total 16
drwxr-xr-x 1 root     root     4096 Oct 11 14:06 .
drwxr-xr-x 1 www-data www-data 4096 Oct  7 19:27 ..
-rw-r--r-- 1      501 root       53 Oct 11 14:05 index.html	←☆コピー先にコピーされているのが確認できた。
root@0896bb67a765:/usr/local/apache2/htdocs# cat index.html
<html>
<body>
<div>It's web01!</dev>
</body>
</html>
root@0896bb67a765:/usr/local/apache2/htdocs# exit	←☆コンテナを抜ける。
exit
$ docker container ls -a	←☆コンテナを抜けてもバックグラウンドで動いている。
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   17 minutes ago   Up 17 minutes   0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   18 minutes ago   Up 18 minutes   0.0.0.0:8080->80/tcp   web01
$
```

<details><summary>ファイルスコープ確認作業</summary>

以下、Web02にも同様にホスト側のファイルをコンテナ側に送る。
```terminal
$ vi index.html
$ cat index.html
<html>
<body>
<div>It's web02!</dev>
</body>
</html>
$ docker cp index.html web02:/usr/local/apache2/htdocs/
$ docker exec -it web02 /bin/bash
root@8f58dc66d0ef:/usr/local/apache2# cd htdocs/
root@8f58dc66d0ef:/usr/local/apache2/htdocs# ls -al
total 16
drwxr-xr-x 1 root     root     4096 Oct 11 14:12 .
drwxr-xr-x 1 www-data www-data 4096 Oct  7 19:27 ..
-rw-r--r-- 1      501 root       53 Oct 11 14:11 index.html
root@8f58dc66d0ef:/usr/local/apache2/htdocs# cat index.html	←☆ファイルが送られているのが分かる。
<html>
<body>
<div>It's web02!</dev>
</body>
</html>
root@8f58dc66d0ef:/usr/local/apache2/htdocs# exit
exit
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   22 minutes ago   Up 22 minutes   0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   23 minutes ago   Up 23 minutes   0.0.0.0:8080->80/tcp   web01
$
```

以下、Web01のコンテナを再起動する。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   22 minutes ago   Up 22 minutes   0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   23 minutes ago   Up 23 minutes   0.0.0.0:8080->80/tcp   web01
$ docker restart web01	←☆再起動。
web01
$ docker container ls	←☆起動時間が変化している。
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   25 minutes ago   Up 25 minutes   0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   26 minutes ago   Up 12 seconds   0.0.0.0:8080->80/tcp   web01
$ docker exec -it web01 /bin/bash	←☆ファイルはある。
root@0896bb67a765:/usr/local/apache2# cd htdocs/
root@0896bb67a765:/usr/local/apache2/htdocs# ls -al
total 16
drwxr-xr-x 1 root     root     4096 Oct 11 14:06 .
drwxr-xr-x 1 www-data www-data 4096 Oct  7 19:27 ..
-rw-r--r-- 1      501 root       53 Oct 11 14:05 index.html
root@0896bb67a765:/usr/local/apache2/htdocs# cat index.html
<html>
<body>
<div>It's web01!</dev>
</body>
</html>
root@0896bb67a765:/usr/local/apache2/htdocs# exit
exit
$
```

以下、Web01のコンテナを停止後に起動する。
```terminal
$ docker container stop web01
web01
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   28 minutes ago   Up 28 minutes   0.0.0.0:8081->80/tcp   web02
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS                      PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   28 minutes ago   Up 28 minutes               0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   29 minutes ago   Exited (0) 10 seconds ago                          web01
$ docker container start web01
web01
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   28 minutes ago   Up 28 minutes   0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   29 minutes ago   Up 4 seconds    0.0.0.0:8080->80/tcp   web01
$ docker exec -it web01 /bin/bash
root@0896bb67a765:/usr/local/apache2# cd htdocs/
root@0896bb67a765:/usr/local/apache2/htdocs# ls -al
total 16
drwxr-xr-x 1 root     root     4096 Oct 11 14:06 .
drwxr-xr-x 1 www-data www-data 4096 Oct  7 19:27 ..
-rw-r--r-- 1      501 root       53 Oct 11 14:05 index.html
root@0896bb67a765:/usr/local/apache2/htdocs# exit
exit
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   29 minutes ago   Up 29 minutes   0.0.0.0:8081->80/tcp   web02
0896bb67a765   httpd:2.4   "httpd-foreground"   30 minutes ago   Up 36 seconds   0.0.0.0:8080->80/tcp   web01

$
```
特に問題なくファイル確認できる。  
書籍の説明では「コンテナを起動し直すとファイルが失われる」とある。  
誤解を生むよね。  

</details>

以下、コンテナを削除後、再度作成し、確認する(常識的に考えてあるわけないのだが)。
```terminal
$ docker container stop web01
web01
$ docker container rm web01
web01
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   30 minutes ago   Up 30 minutes   0.0.0.0:8081->80/tcp   web02
$ docker run -dit --name web01 -p 8080:80 httpd:2.4
22a163673667b5809e8373c0bf71e1d2ab66828d36a74c906aae4f0aade18e97
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
22a163673667   httpd:2.4   "httpd-foreground"   6 seconds ago    Up 5 seconds    0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   31 minutes ago   Up 31 minutes   0.0.0.0:8081->80/tcp   web02
$ docker exec -it web01 /bin/bash
root@22a163673667:/usr/local/apache2# cd htdocs/
root@22a163673667:/usr/local/apache2/htdocs# ls -al
total 16
drwxr-xr-x 2 root     root     4096 Oct  7 19:27 .
drwxr-xr-x 1 www-data www-data 4096 Oct  7 19:27 ..
-rw-r--r-- 1      504 staff      45 Jun 11  2007 index.html
root@22a163673667:/usr/local/apache2/htdocs# cat index.html
<html><body><h1>It works!</h1></body></html>
root@22a163673667:/usr/local/apache2/htdocs# exit
exit
$
```
ファイル名が同じであるのかと思ったが、中身が異なる(驚くほど心臓に悪い)。
そもそもファイル作成日付が2007年って・・・(なぜに既存と名前を同じにしたのか)。  


<a name="dockerCloudInfrastructure100005dataseparation"></a>
#### データを独立させる(コンテナとファイルを切り離す)
[Dockerコンテナ起動](#dockerCloudInfrastructure100003containerrun)のオプションに**-v**を付けて起動したが、このオプションこそがコンテナからデータを切り離す手順だった。  

以下、コンテナ側の手順
```terminal
$ pwd
/tmp/container
$ vi index.html
$ cat index.html	←☆ローカル(ホスト)側でファイル作成。
<html>
<body>
<div>mount test</div>
</body>
</html>
$ ll index.html
-rw-r--r--  1 asakunotomohiro  wheel  52 10 11 23:44 index.html
$ cd ../
$ docker run -dit --name web01 -v /tmp/container/:/usr/local/apache2/htdocs -p 8080:80 httpd:2.4	←☆新たにコンテナを作成する(オプションv付き)。
b004c97980b856c126ac5db5947d56751343c517af04c953114414bb4d2cf3bc
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
b004c97980b8   httpd:2.4   "httpd-foreground"   8 seconds ago    Up 7 seconds    0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   55 minutes ago   Up 55 minutes   0.0.0.0:8081->80/tcp   web02
$
```
ホスト側のディレクトリをコンテナ側に紐付けているのだろう。  
ブラウザ<http://localhost:8080>にて、`mount test`の文字列表示を確認した。  

以下、上記のコンテナを削除後に作り直す(常識を考えれば、ローカルPathを指定しているのだからあるのは当たり前だよね)。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED             STATUS             PORTS                  NAMES
b004c97980b8   httpd:2.4   "httpd-foreground"   4 minutes ago       Up 4 minutes       0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   About an hour ago   Up About an hour   0.0.0.0:8081->80/tcp   web02
$ docker container rm -f web01	←☆コンテナ削除。
web01
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED             STATUS             PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   About an hour ago   Up About an hour   0.0.0.0:8081->80/tcp   web02
$ docker run -dit --name web01 -v /tmp/container/:/usr/local/apache2/htdocs -p 8080:80 httpd:2.4	←☆同じ名前のコンテナを新規作成。
57d246d5189b8e2b3944b01b9f725532028f2681390846e8df871789982e57fc
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED             STATUS             PORTS                  NAMES
57d246d5189b   httpd:2.4   "httpd-foreground"   3 seconds ago       Up 2 seconds       0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   About an hour ago   Up About an hour   0.0.0.0:8081->80/tcp   web02
$ docker exec -it web01 /bin/bash
root@57d246d5189b:/usr/local/apache2# cd htdocs/
root@57d246d5189b:/usr/local/apache2/htdocs# ls -al
total 12
drwxr-xr-x 3 root     root       96 Oct 11 14:44 .
drwxr-xr-x 1 www-data www-data 4096 Oct  7 19:27 ..
-rw-r--r-- 1 root     root       52 Oct 11 14:44 index.html	←☆コンテナ側から目的のファイル確認。
root@57d246d5189b:/usr/local/apache2/htdocs# cat index.html
<html>
<body>
<div>mount test</div>
</body>
</html>
root@57d246d5189b:/usr/local/apache2/htdocs# vi index.html
bash: vi: command not found
root@57d246d5189b:/usr/local/apache2/htdocs# echo "test" >> index.html	←☆そのファイルに追記。
root@57d246d5189b:/usr/local/apache2/htdocs# cat index.html
<html>
<body>
<div>mount test</div>
</body>
</html>
test
root@57d246d5189b:/usr/local/apache2/htdocs# exit
exit
$ cat /tmp/container/index.html	←☆コンテナ側で追記した内容をホスト側で確認する。
<html>
<body>
<div>mount test</div>
</body>
</html>
test
$ ll /tmp/container/index.html
-rw-r--r--  1 asakunotomohiro  wheel  57 10 11 23:52 /tmp/container/index.html
$
```
逆に言えば、AWSなどの一般公開サーバで、うまい具合にPath指定しなければ虚弱性を生むことになるということかな。  
また、イメージの作成者がイメージを変更した場合も最新版として現在のコンテナを破棄し、最新のイメージを取得し、コンテナを作り直した場合もファイルはホスト側にあるため、問題なく最新版を保てると言うことになる。  
しかし、最新版にするには、必ずその手順が必要になると言うこと。  
アップデートコマンドはないようだ。  

何より、上記のコンテナでファイルを書き換えるときに**vi**エディタを立ち上げようとしたが、インストールされていなかった。  
それもあり、1コンテナ1ソフトウェアというのは貫かれていると言うことであり、余計なソフトウェアはホスト側で対応しろと言うことでもあるのだろう。  

**設定ファイルの受け渡し**  
httpdイメージなどの設定はデフォルトファイルとしてコンテナに格納されている。  
その設定ファイルを事前に作成しておく場合は、`docker create`⇒`docker cp`⇒`docker start`と言う手順を踏むか、もしくは、`docker cp`・`docker exec`などの対応をする。  
```terminal
$ docker exec -it web01 /bin/bash
root@57d246d5189b:/usr/local/apache2# cd conf/
root@57d246d5189b:/usr/local/apache2/conf# ls -al	←☆デフォルトのファイル群。
total 120
drwxr-xr-x 4 root     root      4096 Oct  7 19:27 .
drwxr-xr-x 1 www-data www-data  4096 Oct  7 19:27 ..
drwxr-xr-x 2 root     root      4096 Oct  7 19:27 extra
-rw-r--r-- 1 root     root     20823 Oct  7 19:27 httpd.conf
-rw-r--r-- 1 root     root     13064 Oct  7 19:27 magic
-rw-r--r-- 1 root     root     60847 Oct  7 19:27 mime.types
drwxr-xr-x 3 root     root      4096 Oct  7 19:27 original
root@57d246d5189b:/usr/local/apache2/conf# exit
exit
$
$ pwd	←☆コンテナを作り直すためにホスト側の現在地確認。
/tmp/container/conf
$ cd ..
$ ls -R
conf        index.html

./conf:
httpd.conf
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED             STATUS             PORTS                  NAMES
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   About an hour ago   Up About an hour   0.0.0.0:8081->80/tcp   web02
$ docker run -dit --name web01 -v /tmp/container/:/usr/local/apache2/htdocs -p 8080:80 httpd:2.4	←☆作り直す。
397157b5bbaf4531f9b8b8747c425185abf721e394619ba1104c8752f32fc2f2
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS         PORTS                  NAMES
397157b5bbaf   httpd:2.4   "httpd-foreground"   3 seconds ago   Up 2 seconds   0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   2 hours ago     Up 2 hours     0.0.0.0:8081->80/tcp   web02
$ docker exec -it web01 /bin/bash
root@397157b5bbaf:/usr/local/apache2# cd htdocs/conf/
root@397157b5bbaf:/usr/local/apache2/htdocs/conf# ls -al
total 4
drwxr-xr-x 3 root root  96 Oct 11 15:19 .
drwxr-xr-x 4 root root 128 Oct 11 15:18 ..
-rw-r--r-- 1 root root  48 Oct 11 15:19 httpd.conf	←☆今回私が作成した設定ファイル。
root@397157b5bbaf:/usr/local/apache2/htdocs/conf# cd ..
root@397157b5bbaf:/usr/local/apache2/htdocs# ls -la
total 12
drwxr-xr-x 4 root     root      128 Oct 11 15:18 .
drwxr-xr-x 1 www-data www-data 4096 Oct  7 19:27 ..
drwxr-xr-x 3 root     root       96 Oct 11 15:19 conf
-rw-r--r-- 1 root     root       57 Oct 11 14:52 index.html
root@397157b5bbaf:/usr/local/apache2/htdocs# cat index.html
<html>
<body>
<div>mount test</div>
</body>
</html>
test
root@397157b5bbaf:/usr/local/apache2/htdocs# cat conf/httpd.conf
Docker Host配置の"httpd.conf"ファイル。
root@397157b5bbaf:/usr/local/apache2/htdocs# exit
exit
$ cat conf/httpd.conf	←☆今回私が作成した設定ファイル。
Docker Host配置の"httpd.conf"ファイル。
$
```
設定ファイルの配置場所さえ分かっていれば、何とかなりそうな感じだな・・・そのPath調査がめんどくさいのだろうが・・・(一度判明すれば、気にすることはないだろうけど)。  


<a id="dockerCloudInfrastructure100005bindVolumemount"></a>
#### バインドマウントとボリュームマウント
ボリュームとは、2種類あるが、一般的にはボリュームマウントを指すことが多いようだ。  
また、ボリュームマウントは、ディレクトリ構造を意識することなく汎用的に使い回せる(ユーザが無意識で使える構造になる)。  

* 用語
  * バインドマウント  
    ホスト側のディレクトリをコンテナ側で使うこと。  
    設定ファイルや運用ファイルなどの配置に使う(コンテナ破棄でもファイルを残す場合に使う)。  
  * ボリュームマウント  
    **Docker Engine**が管理(確保)しているディレクトリのこと。  
    ディレクトリ構造を意識せずに使えるのが利点(ホスト側から編集したくない場合に使う)。  
    ※ボリュームプラグインにより、AWSのS3ストレージ・NFSなどを用いることもできる。  


<a name="dockerCloudInfrastructure100005mysqlcontainer"></a>
##### [MySQLコンテナ](https://hub.docker.com/_/mysql)使用例
他の会社から[Oracle](https://hub.docker.com/_/mysql-enterprise-server)・[ubuntu](https://hub.docker.com/r/ubuntu/mysql)・[Google](https://hub.docker.com/r/google/mysql)・[IBM](https://hub.docker.com/r/ibmcom/mysql-s390x)など出ている。
[MySQL](https://www.mysql.com/jp/)のバージョン7と8では認証方法が異なるそうだ。  
現在取得できるバージョンが5と8の2種類しかない・・・どういうこと!?  
とりあえず、英語だらけで何を説明しているのか全く分からないと言うことは分かった。  

**Environment Variables**にヒントがある？  
ヒントと言うより、答えか。  

* 説明書きに記載済みのもの。  
  * マウントすべきディレクトリ  
    `/var/lib/mysql`  
  * rootユーザ名  
    オプション：MYSQL_USER  
  * rootパスワード  
    必須：MYSQL_ROOT_PASSWORD  
    オプション：MYSQL_PASSWORD  
  * 規定のデータベース名  
    MYSQL_DATABASE  

設定例）
`docker run --name some-mysql -e MYSQL_ROOT_PASSWORD=my-secret-pw -d mysql:tag --character-set-server=utf8mb4 --collation-server=utf8mb4_unicode_ci`  

ボリュームの作成
```terminal
$ docker volume create mysqlvolumeTest
mysqlvolumeTest
$ docker volume ls
DRIVER    VOLUME NAME
local     mysqlvolumeTest
$
```

コンテナ起動(イメージ取得・起動)
```terminal
$ docker image ls -a
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
golang       1.17      8e64853afe20   5 days ago      941MB
httpd        2.4       be1298ceb0ad   5 days ago      138MB
httpd        latest    be1298ceb0ad   5 days ago      138MB
golang       1.13      d6f3656320fe   14 months ago   803MB
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS        PORTS                  NAMES
397157b5bbaf   httpd:2.4   "httpd-foreground"   47 hours ago   Up 47 hours   0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   2 days ago     Up 2 days     0.0.0.0:8081->80/tcp   web02
$ docker run --name testMysql -dit -v mysqlvolumeTest:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=testPass mysql:5.7
Unable to find image 'mysql:5.7' locally
5.7: Pulling from library/mysql
b380bbd43752: Pull complete
f23cbf2ecc5d: Pull complete
30cfc6c29c0a: Pull complete
b38609286cbe: Pull complete
8211d9e66cd6: Pull complete
2313f9eeca4a: Pull complete
7eb487d00da0: Pull complete
bb9cc5c700e7: Pull complete
88676eb32344: Pull complete
8fea0b38a348: Pull complete
3dc585bfc693: Pull complete
Digest: sha256:b8814059bbd9c80b78fe4b2b0b70cd70fe3772b3c5d8ee1edfa46791db3224f9
Status: Downloaded newer image for mysql:5.7
e4e05c3d352ab7117a9646dde87973af247c510c2d35471f6447c2903e9b9927
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS         PORTS                  NAMES
e4e05c3d352a   mysql:5.7   "docker-entrypoint.s…"   3 minutes ago   Up 3 minutes   3306/tcp, 33060/tcp    testMysql	←☆コンテナ起動確認
397157b5bbaf   httpd:2.4   "httpd-foreground"       47 hours ago    Up 47 hours    0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago      Up 2 days      0.0.0.0:8081->80/tcp   web02
$ docker image ls -a
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
mysql        5.7       8a8a506ccfdc   22 hours ago    448MB	←☆イメージ取得。
golang       1.17      8e64853afe20   5 days ago      941MB
httpd        2.4       be1298ceb0ad   5 days ago      138MB
httpd        latest    be1298ceb0ad   5 days ago      138MB
golang       1.13      d6f3656320fe   14 months ago   803MB
$ docker ps
CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS         PORTS                  NAMES
e4e05c3d352a   mysql:5.7   "docker-entrypoint.s…"   4 minutes ago   Up 4 minutes   3306/tcp, 33060/tcp    testMysql	←☆これ。
397157b5bbaf   httpd:2.4   "httpd-foreground"       47 hours ago    Up 47 hours    0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago      Up 2 days      0.0.0.0:8081->80/tcp   web02
$
```

以下、コンテナに侵入。
```terminal
$ docker exec -it testMysql /bin/bash
root@e4e05c3d352a:/# mysql -p
Enter password:	←☆上記run時に設定した"testPass"を入力する。
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 2
Server version: 5.7.35 MySQL Community Server (GPL)

Copyright (c) 2000, 2021, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> CREATE DATABASE hogeMySql;
Query OK, 1 row affected (0.01 sec)

mysql> use hogeMySql;	←☆データベース作成。
Database changed
mysql> create table hogeTable ( id Int not null AUTO_INCREMENT, name varchar(50), primary key(id));	←☆テーブル作成。
Query OK, 0 rows affected (0.03 sec)

mysql> insert into hogeTable (name) values ('hogeUser01');	←☆レコード1件目追加。
Query OK, 1 row affected (0.01 sec)

mysql> insert into hogeTable (name) values ('hogeUser02');	←☆レコード2件目追加。
Query OK, 1 row affected (0.01 sec)

mysql> select * from hogeTable;	←☆追加したデータベースの追加テーブルから追加したレコード2件を表示する。
+----+------------+
| id | name       |
+----+------------+
|  1 | hogeUser01 |
|  2 | hogeUser02 |
+----+------------+
2 rows in set (0.00 sec)

mysql> \q	←☆MySQLを抜ける。
Bye
root@e4e05c3d352a:/# exit
exit
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
e4e05c3d352a   mysql:5.7   "docker-entrypoint.s…"   14 minutes ago   Up 14 minutes   3306/tcp, 33060/tcp    testMysql
397157b5bbaf   httpd:2.4   "httpd-foreground"       47 hours ago     Up 47 hours     0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago       Up 2 days       0.0.0.0:8081->80/tcp   web02
$
```

以下、コンテナ削除。
```terminal
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
e4e05c3d352a   mysql:5.7   "docker-entrypoint.s…"   22 minutes ago   Up 22 minutes   3306/tcp, 33060/tcp    testMysql
397157b5bbaf   httpd:2.4   "httpd-foreground"       47 hours ago     Up 47 hours     0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago       Up 2 days       0.0.0.0:8081->80/tcp   web02
$ docker stop testMysql
testMysql
$ docker container rm testMysql
testMysql
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS        PORTS                  NAMES
397157b5bbaf   httpd:2.4   "httpd-foreground"   47 hours ago   Up 47 hours   0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"   2 days ago     Up 2 days     0.0.0.0:8081->80/tcp   web02
$
```

以下、データベース用ディレクトリのマウントせずにコンテナ作成(起動)
```terminal
$ docker run --name testMysql -dit -e MYSQL_ROOT_PASSWORD=testPass mysql:5.7	←☆ボリュームをマウントしない。
69c0e124efeb8b5f206bef880513c5dd0084bbc21cd0b371eca2bee209908626
$ docker exec -it testMysql /bin/bash
root@69c0e124efeb:/# mysql -p
Enter password: testPass
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 2
Server version: 5.7.35 MySQL Community Server (GPL)

Copyright (c) 2000, 2021, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> use hogeMySql;	←☆上記で作成したデータベースが存在しない。
ERROR 1049 (42000): Unknown database 'hogeMySql'
mysql> \q
Bye
root@69c0e124efeb:/# exit
exit
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED              STATUS              PORTS                  NAMES
69c0e124efeb   mysql:5.7   "docker-entrypoint.s…"   About a minute ago   Up About a minute   3306/tcp, 33060/tcp    testMysql
397157b5bbaf   httpd:2.4   "httpd-foreground"       47 hours ago         Up 47 hours         0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago           Up 2 days           0.0.0.0:8081->80/tcp   web02
$
```

以下、データベースボリュームをマウント実施。
```terminal
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS         PORTS                  NAMES
69c0e124efeb   mysql:5.7   "docker-entrypoint.s…"   7 minutes ago   Up 7 minutes   3306/tcp, 33060/tcp    testMysql
397157b5bbaf   httpd:2.4   "httpd-foreground"       2 days ago      Up 2 days      0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago      Up 2 days      0.0.0.0:8081->80/tcp   web02
$ docker run --name mysqlHoge2 -dit -v mysqlvolumeTest:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=hogepass mysql:5.7	←☆作成時は、上記とは異なり、コンテナ名の変更及びパスワードの変更。
d3575c49c17aad359f9db7dd294e106ae1bc76e3f772182bdafa8e520dfd1612
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
d3575c49c17a   mysql:5.7   "docker-entrypoint.s…"   11 seconds ago   Up 10 seconds   3306/tcp, 33060/tcp    mysqlHoge2	←☆今回の作成コンテナ。
69c0e124efeb   mysql:5.7   "docker-entrypoint.s…"   8 minutes ago    Up 8 minutes    3306/tcp, 33060/tcp    testMysql
397157b5bbaf   httpd:2.4   "httpd-foreground"       2 days ago       Up 2 days       0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago       Up 2 days       0.0.0.0:8081->80/tcp   web02
$ docker exec -it mysqlHoge2 /bin/bash	←☆コンテナに入る。
root@d3575c49c17a:/# mysql -p
Enter password: hogepass	←☆今回新たに付けたパスワードではログインできなかった。
ERROR 1045 (28000): Access denied for user 'root'@'localhost' (using password: YES)
root@d3575c49c17a:/# mysql -p
Enter password: testPass	←☆既存のパスワードでログインできた。
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 3
Server version: 5.7.35 MySQL Community Server (GPL)

Copyright (c) 2000, 2021, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> use hogeMySql;	←☆データベースに接続。
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> select * from hogeTable;	←☆上記で投入したレコードの取得。
+----+------------+
| id | name       |
+----+------------+
|  1 | hogeUser01 |
|  2 | hogeUser02 |
+----+------------+
2 rows in set (0.00 sec)

mysql> \q
Bye
root@d3575c49c17a:/# exit
exit
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED              STATUS              PORTS                  NAMES
d3575c49c17a   mysql:5.7   "docker-entrypoint.s…"   About a minute ago   Up About a minute   3306/tcp, 33060/tcp    mysqlHoge2
69c0e124efeb   mysql:5.7   "docker-entrypoint.s…"   9 minutes ago        Up 9 minutes        3306/tcp, 33060/tcp    testMysql
397157b5bbaf   httpd:2.4   "httpd-foreground"       2 days ago           Up 2 days           0.0.0.0:8080->80/tcp   web01
8f58dc66d0ef   httpd:2.4   "httpd-foreground"       2 days ago           Up 2 days           0.0.0.0:8081->80/tcp   web02
$
```


<a name="dockerCloudInfrastructure100005backup"></a>
#### データのバックアップ
バインドマウントの場合は、Dockerホスト側にファイルがあるため、勝手に保存すれば良い。  
ボリュームマウントの場合は、適当なコンテナに割り当て、そのコンテナからバックアップを取る。  

以下、ボリュームの詳細情報
```terminal
$ docker container ls
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
Display detailed information on one or more volumes
$ docker volume ls
DRIVER    VOLUME NAME
local     24fcc42b3027d28c2478a00adf5dc9996eedf0729f9f1df570cd01e400c239dc
local     mysqlvolumeTest
$ docker volume inspect mysqlvolumeTest	←☆ボリュームの詳細情報。
[
    {
        "CreatedAt": "2021-10-13T14:51:47Z",
        "Driver": "local",
        "Labels": {},
        "Mountpoint": "/var/lib/docker/volumes/mysqlvolumeTest/_data",
        "Name": "mysqlvolumeTest",
        "Options": {},
        "Scope": "local"
    }
]
$
```

* バックアップ手順  
  1. Linuxシステムありのコンテナを用意する。  
  1. そのコンテナの`/tmp`などにバックアップ対象のコンテナをマウントする。  
  1. そして、**tar**でバックアップを作成する。  
     `tar czf backup.tar.gz /tmp`  
  1. そのバックアップファイルをDockerホストで取り出す。  
     `backup.tar.gz`  

<a name="dockerCloudInfrastructure100005backupwork"></a>
以下、実際のバックアップ作業
```terminal
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ ll backup.tar.gz
ls: backup.tar.gz: No such file or directory
$ docker run --rm -v mysqlvolumeTest:/src -v "$PWD":/dest busybox tar czvf /dest/backup.tar.gz -C /src .	←☆実行したディレクトリに作成される(実行後はコンテナが削除される)。
Unable to find image 'busybox:latest' locally
latest: Pulling from library/busybox
24fb2886d6f6: Pull complete
Digest: sha256:f7ca5a32c10d51aeda3b4d01c61c6061f497893d7f6628b92f822f7117182a57
Status: Downloaded newer image for busybox:latest
./
./ib_logfile1
./ca.pem
./ib_buffer_pool
./performance_schema/
./performance_schema/global_status.frm
./performance_schema/events_waits_summary_global_by_event_name.frm
./performance_schema/events_waits_summary_by_account_by_event_name.frm
./performance_schema/session_variables.frm
./performance_schema/status_by_thread.frm
./performance_schema/events_waits_history.frm
./performance_schema/objects_summary_global_by_type.frm
./performance_schema/file_instances.frm
./performance_schema/events_transactions_summary_by_user_by_event_name.frm
./performance_schema/setup_timers.frm
./performance_schema/table_handles.frm
./performance_schema/replication_connection_configuration.frm
./performance_schema/events_transactions_current.frm
./performance_schema/events_stages_summary_by_host_by_event_name.frm
./performance_schema/events_waits_summary_by_host_by_event_name.frm
./performance_schema/memory_summary_by_host_by_event_name.frm
./performance_schema/events_stages_summary_by_user_by_event_name.frm
./performance_schema/accounts.frm
./performance_schema/session_account_connect_attrs.frm
./performance_schema/events_stages_summary_by_thread_by_event_name.frm
./performance_schema/rwlock_instances.frm
./performance_schema/threads.frm
./performance_schema/hosts.frm
./performance_schema/events_stages_summary_global_by_event_name.frm
./performance_schema/metadata_locks.frm
./performance_schema/users.frm
./performance_schema/file_summary_by_event_name.frm
./performance_schema/replication_applier_status.frm
./performance_schema/events_statements_summary_by_host_by_event_name.frm
./performance_schema/replication_group_member_stats.frm
./performance_schema/replication_group_members.frm
./performance_schema/events_transactions_history.frm
./performance_schema/memory_summary_by_user_by_event_name.frm
./performance_schema/events_transactions_summary_by_account_by_event_name.frm
./performance_schema/setup_objects.frm
./performance_schema/events_statements_current.frm
./performance_schema/user_variables_by_thread.frm
./performance_schema/session_status.frm
./performance_schema/file_summary_by_instance.frm
./performance_schema/replication_connection_status.frm
./performance_schema/memory_summary_by_thread_by_event_name.frm
./performance_schema/events_transactions_summary_by_host_by_event_name.frm
./performance_schema/events_waits_summary_by_user_by_event_name.frm
./performance_schema/host_cache.frm
./performance_schema/cond_instances.frm
./performance_schema/events_statements_summary_by_digest.frm
./performance_schema/events_statements_history.frm
./performance_schema/global_variables.frm
./performance_schema/setup_consumers.frm
./performance_schema/status_by_account.frm
./performance_schema/mutex_instances.frm
./performance_schema/replication_applier_status_by_coordinator.frm
./performance_schema/setup_actors.frm
./performance_schema/table_io_waits_summary_by_index_usage.frm
./performance_schema/events_waits_summary_by_thread_by_event_name.frm
./performance_schema/events_waits_summary_by_instance.frm
./performance_schema/table_io_waits_summary_by_table.frm
./performance_schema/events_transactions_history_long.frm
./performance_schema/setup_instruments.frm
./performance_schema/replication_applier_configuration.frm
./performance_schema/events_statements_summary_global_by_event_name.frm
./performance_schema/db.opt
./performance_schema/events_waits_history_long.frm
./performance_schema/events_transactions_summary_global_by_event_name.frm
./performance_schema/socket_instances.frm
./performance_schema/events_waits_current.frm
./performance_schema/status_by_host.frm
./performance_schema/variables_by_thread.frm
./performance_schema/table_lock_waits_summary_by_table.frm
./performance_schema/session_connect_attrs.frm
./performance_schema/socket_summary_by_instance.frm
./performance_schema/events_transactions_summary_by_thread_by_event_name.frm
./performance_schema/prepared_statements_instances.frm
./performance_schema/events_stages_history_long.frm
./performance_schema/performance_timers.frm
./performance_schema/memory_summary_global_by_event_name.frm
./performance_schema/events_statements_summary_by_user_by_event_name.frm
./performance_schema/memory_summary_by_account_by_event_name.frm
./performance_schema/socket_summary_by_event_name.frm
./performance_schema/status_by_user.frm
./performance_schema/events_stages_current.frm
./performance_schema/events_statements_summary_by_account_by_event_name.frm
./performance_schema/events_stages_history.frm
./performance_schema/events_statements_history_long.frm
./performance_schema/events_statements_summary_by_program.frm
./performance_schema/replication_applier_status_by_worker.frm
./performance_schema/events_stages_summary_by_account_by_event_name.frm
./performance_schema/events_statements_summary_by_thread_by_event_name.frm
./server-cert.pem
./hogeMySql/
./hogeMySql/hogeTable.frm
./hogeMySql/hogeTable.ibd
./hogeMySql/db.opt
./client-key.pem
./client-cert.pem
./ibtmp1
./mysql/
./mysql/time_zone_transition_type.ibd
./mysql/procs_priv.MYD
./mysql/db.MYI
./mysql/general_log.frm
./mysql/time_zone_transition_type.frm
./mysql/gtid_executed.frm
./mysql/innodb_index_stats.ibd
./mysql/server_cost.ibd
./mysql/slave_master_info.ibd
./mysql/server_cost.frm
./mysql/time_zone.frm
./mysql/ndb_binlog_index.MYI
./mysql/help_topic.frm
./mysql/proxies_priv.frm
./mysql/plugin.ibd
./mysql/user.MYI
./mysql/event.frm
./mysql/help_relation.ibd
./mysql/slave_worker_info.ibd
./mysql/user.MYD
./mysql/help_category.ibd
./mysql/engine_cost.ibd
./mysql/slave_master_info.frm
./mysql/ndb_binlog_index.frm
./mysql/time_zone_leap_second.ibd
./mysql/time_zone.ibd
./mysql/columns_priv.frm
./mysql/time_zone_transition.frm
./mysql/slave_worker_info.frm
./mysql/help_keyword.ibd
./mysql/time_zone_name.frm
./mysql/help_topic.ibd
./mysql/general_log.CSM
./mysql/engine_cost.frm
./mysql/general_log.CSV
./mysql/tables_priv.frm
./mysql/time_zone_name.ibd
./mysql/db.frm
./mysql/db.MYD
./mysql/time_zone_leap_second.frm
./mysql/proc.frm
./mysql/proc.MYD
./mysql/help_keyword.frm
./mysql/slow_log.frm
./mysql/user.frm
./mysql/innodb_table_stats.frm
./mysql/tables_priv.MYD
./mysql/plugin.frm
./mysql/help_category.frm
./mysql/func.frm
./mysql/columns_priv.MYD
./mysql/db.opt
./mysql/slow_log.CSV
./mysql/slow_log.CSM
./mysql/time_zone_transition.ibd
./mysql/innodb_table_stats.ibd
./mysql/help_relation.frm
./mysql/procs_priv.MYI
./mysql/func.MYD
./mysql/proxies_priv.MYI
./mysql/ndb_binlog_index.MYD
./mysql/slave_relay_log_info.frm
./mysql/procs_priv.frm
./mysql/event.MYI
./mysql/innodb_index_stats.frm
./mysql/proc.MYI
./mysql/servers.frm
./mysql/tables_priv.MYI
./mysql/proxies_priv.MYD
./mysql/servers.ibd
./mysql/func.MYI
./mysql/columns_priv.MYI
./mysql/event.MYD
./mysql/slave_relay_log_info.ibd
./mysql/gtid_executed.ibd
./ibdata1
./private_key.pem
./ib_logfile0
./auto.cnf
./sys/
./sys/x@0024host_summary_by_file_io.frm
./sys/x@0024user_summary_by_statement_type.frm
./sys/x@0024memory_by_thread_by_current_bytes.frm
./sys/io_by_thread_by_latency.frm
./sys/host_summary_by_file_io.frm
./sys/x@0024innodb_buffer_stats_by_table.frm
./sys/session.frm
./sys/x@0024statement_analysis.frm
./sys/x@0024memory_by_user_by_current_bytes.frm
./sys/x@0024memory_global_total.frm
./sys/ps_check_lost_instrumentation.frm
./sys/sys_config.TRG
./sys/statements_with_temp_tables.frm
./sys/user_summary.frm
./sys/metrics.frm
./sys/x@0024host_summary_by_statement_latency.frm
./sys/user_summary_by_file_io.frm
./sys/io_global_by_wait_by_latency.frm
./sys/x@0024io_global_by_wait_by_latency.frm
./sys/x@0024host_summary.frm
./sys/host_summary_by_statement_latency.frm
./sys/x@0024innodb_lock_waits.frm
./sys/host_summary_by_stages.frm
./sys/statements_with_sorting.frm
./sys/x@0024processlist.frm
./sys/x@0024host_summary_by_file_io_type.frm
./sys/sys_config_update_set_user.TRN
./sys/x@0024host_summary_by_stages.frm
./sys/version.frm
./sys/schema_table_lock_waits.frm
./sys/x@0024user_summary_by_stages.frm
./sys/host_summary_by_statement_type.frm
./sys/x@0024user_summary_by_file_io_type.frm
./sys/x@0024memory_by_host_by_current_bytes.frm
./sys/memory_by_thread_by_current_bytes.frm
./sys/x@0024statements_with_runtimes_in_95th_percentile.frm
./sys/statements_with_errors_or_warnings.frm
./sys/innodb_buffer_stats_by_schema.frm
./sys/innodb_lock_waits.frm
./sys/x@0024wait_classes_global_by_latency.frm
./sys/sys_config_insert_set_user.TRN
./sys/wait_classes_global_by_latency.frm
./sys/schema_tables_with_full_table_scans.frm
./sys/x@0024latest_file_io.frm
./sys/x@0024user_summary.frm
./sys/x@0024user_summary_by_statement_latency.frm
./sys/x@0024io_global_by_wait_by_bytes.frm
./sys/waits_by_host_by_latency.frm
./sys/schema_table_statistics.frm
./sys/statements_with_runtimes_in_95th_percentile.frm
./sys/schema_table_statistics_with_buffer.frm
./sys/statement_analysis.frm
./sys/x@0024schema_table_statistics.frm
./sys/waits_global_by_latency.frm
./sys/x@0024io_global_by_file_by_bytes.frm
./sys/x@0024io_global_by_file_by_latency.frm
./sys/sys_config.frm
./sys/x@0024ps_digest_95th_percentile_by_avg_us.frm
./sys/x@0024schema_table_lock_waits.frm
./sys/latest_file_io.frm
./sys/schema_auto_increment_columns.frm
./sys/x@0024ps_schema_table_statistics_io.frm
./sys/x@0024schema_table_statistics_with_buffer.frm
./sys/schema_index_statistics.frm
./sys/memory_by_user_by_current_bytes.frm
./sys/x@0024waits_by_user_by_latency.frm
./sys/io_global_by_wait_by_bytes.frm
./sys/host_summary.frm
./sys/memory_global_total.frm
./sys/waits_by_user_by_latency.frm
./sys/x@0024waits_global_by_latency.frm
./sys/x@0024statements_with_errors_or_warnings.frm
./sys/x@0024statements_with_full_table_scans.frm
./sys/x@0024io_by_thread_by_latency.frm
./sys/schema_redundant_indexes.frm
./sys/user_summary_by_stages.frm
./sys/db.opt
./sys/user_summary_by_file_io_type.frm
./sys/session_ssl_status.frm
./sys/x@0024waits_by_host_by_latency.frm
./sys/wait_classes_global_by_avg_latency.frm
./sys/x@0024schema_flattened_keys.frm
./sys/memory_global_by_current_bytes.frm
./sys/x@0024schema_index_statistics.frm
./sys/user_summary_by_statement_latency.frm
./sys/memory_by_host_by_current_bytes.frm
./sys/innodb_buffer_stats_by_table.frm
./sys/x@0024statements_with_temp_tables.frm
./sys/x@0024wait_classes_global_by_avg_latency.frm
./sys/processlist.frm
./sys/user_summary_by_statement_type.frm
./sys/x@0024host_summary_by_statement_type.frm
./sys/x@0024session.frm
./sys/x@0024schema_tables_with_full_table_scans.frm
./sys/io_global_by_file_by_latency.frm
./sys/x@0024ps_digest_avg_latency_distribution.frm
./sys/io_global_by_file_by_bytes.frm
./sys/schema_object_overview.frm
./sys/x@0024memory_global_by_current_bytes.frm
./sys/sys_config.ibd
./sys/x@0024statements_with_sorting.frm
./sys/x@0024innodb_buffer_stats_by_schema.frm
./sys/statements_with_full_table_scans.frm
./sys/x@0024user_summary_by_file_io.frm
./sys/schema_unused_indexes.frm
./sys/host_summary_by_file_io_type.frm
./ca-key.pem
./server-key.pem
./public_key.pem
$ ll backup.tar.gz
-rw-r--r--  1 asakunotomohiro  staff  7267832 10 14 23:03 backup.tar.gz
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$
```

以下、バックアップファイルの確認
```terminal
$ ll backup.tar.gz
-rw-r--r--  1 asakunotomohiro  staff  7267832 10 14 23:03 backup.tar.gz
$ tar tzvf backup.tar.gz
drwxrwxrwt  0 999    999         0 10 13 23:51 ./
-rw-r-----  0 999    999  50331648 10 13 23:19 ./ib_logfile1
-rw-r--r--  0 999    999      1112 10 13 23:19 ./ca.pem
-rw-r-----  0 999    999       668 10 13 23:42 ./ib_buffer_pool
drwxr-x---  0 999    999         0 10 13 23:19 ./performance_schema/
-rw-r-----  0 999    999      8628 10 13 23:19 ./performance_schema/global_status.frm
-rw-r-----  0 999    999      8814 10 13 23:19 ./performance_schema/events_waits_summary_global_by_event_name.frm
-rw-r-----  0 999    999      8874 10 13 23:19 ./performance_schema/events_waits_summary_by_account_by_event_name.frm
-rw-r-----  0 999    999      8628 10 13 23:19 ./performance_schema/session_variables.frm
-rw-r-----  0 999    999      8668 10 13 23:19 ./performance_schema/status_by_thread.frm
-rw-r-----  0 999    999      9401 10 13 23:19 ./performance_schema/events_waits_history.frm
-rw-r-----  0 999    999      8908 10 13 23:19 ./performance_schema/objects_summary_global_by_type.frm
-rw-r-----  0 999    999      8654 10 13 23:19 ./performance_schema/file_instances.frm
-rw-r-----  0 999    999      9438 10 13 23:19 ./performance_schema/events_transactions_summary_by_user_by_event_name.frm
-rw-r-----  0 999    999      8650 10 13 23:19 ./performance_schema/setup_timers.frm
-rw-r-----  0 999    999      8928 10 13 23:19 ./performance_schema/table_handles.frm
-rw-r-----  0 999    999     17724 10 13 23:19 ./performance_schema/replication_connection_configuration.frm
-rw-r-----  0 999    999      9800 10 13 23:19 ./performance_schema/events_transactions_current.frm
-rw-r-----  0 999    999      8844 10 13 23:19 ./performance_schema/events_stages_summary_by_host_by_event_name.frm
-rw-r-----  0 999    999      8844 10 13 23:19 ./performance_schema/events_waits_summary_by_host_by_event_name.frm
-rw-r-----  0 999    999      9210 10 13 23:19 ./performance_schema/memory_summary_by_host_by_event_name.frm
-rw-r-----  0 999    999      8844 10 13 23:19 ./performance_schema/events_stages_summary_by_user_by_event_name.frm
-rw-r-----  0 999    999      8706 10 13 23:19 ./performance_schema/accounts.frm
-rw-r-----  0 999    999      8716 10 13 23:19 ./performance_schema/session_account_connect_attrs.frm
-rw-r-----  0 999    999      8854 10 13 23:19 ./performance_schema/events_stages_summary_by_thread_by_event_name.frm
-rw-r-----  0 999    999      8758 10 13 23:19 ./performance_schema/rwlock_instances.frm
-rw-r-----  0 999    999      9335 10 13 23:19 ./performance_schema/threads.frm
-rw-r-----  0 999    999      8676 10 13 23:19 ./performance_schema/hosts.frm
-rw-r-----  0 999    999      8814 10 13 23:19 ./performance_schema/events_stages_summary_global_by_event_name.frm
-rw-r-----  0 999    999      8998 10 13 23:19 ./performance_schema/metadata_locks.frm
-rw-r-----  0 999    999      8676 10 13 23:19 ./performance_schema/users.frm
-rw-r-----  0 999    999      9740 10 13 23:19 ./performance_schema/file_summary_by_event_name.frm
-rw-r-----  0 999    999      8759 10 13 23:19 ./performance_schema/replication_applier_status.frm
-rw-r-----  0 999    999      9970 10 13 23:19 ./performance_schema/events_statements_summary_by_host_by_event_name.frm
-rw-r-----  0 999    999      9134 10 13 23:19 ./performance_schema/replication_group_member_stats.frm
-rw-r-----  0 999    999      8750 10 13 23:19 ./performance_schema/replication_group_members.frm
-rw-r-----  0 999    999      9800 10 13 23:19 ./performance_schema/events_transactions_history.frm
-rw-r-----  0 999    999      9210 10 13 23:19 ./performance_schema/memory_summary_by_user_by_event_name.frm
-rw-r-----  0 999    999      9468 10 13 23:19 ./performance_schema/events_transactions_summary_by_account_by_event_name.frm
-rw-r-----  0 999    999      8784 10 13 23:19 ./performance_schema/setup_objects.frm
-rw-r-----  0 999    999     10597 10 13 23:19 ./performance_schema/events_statements_current.frm
-rw-r-----  0 999    999      8668 10 13 23:19 ./performance_schema/user_variables_by_thread.frm
-rw-r-----  0 999    999      8628 10 13 23:19 ./performance_schema/session_status.frm
-rw-r-----  0 999    999      9844 10 13 23:19 ./performance_schema/file_summary_by_instance.frm
-rw-r-----  0 999    999      9215 10 13 23:19 ./performance_schema/replication_connection_status.frm
-rw-r-----  0 999    999      9220 10 13 23:19 ./performance_schema/memory_summary_by_thread_by_event_name.frm
-rw-r-----  0 999    999      9438 10 13 23:19 ./performance_schema/events_transactions_summary_by_host_by_event_name.frm
-rw-r-----  0 999    999      8844 10 13 23:19 ./performance_schema/events_waits_summary_by_user_by_event_name.frm
-rw-r-----  0 999    999     10483 10 13 23:19 ./performance_schema/host_cache.frm
-rw-r-----  0 999    999      8624 10 13 23:19 ./performance_schema/cond_instances.frm
-rw-r-----  0 999    999     10102 10 13 23:19 ./performance_schema/events_statements_summary_by_digest.frm
-rw-r-----  0 999    999     10597 10 13 23:19 ./performance_schema/events_statements_history.frm
-rw-r-----  0 999    999      8628 10 13 23:19 ./performance_schema/global_variables.frm
-rw-r-----  0 999    999      8605 10 13 23:19 ./performance_schema/setup_consumers.frm
-rw-r-----  0 999    999      8688 10 13 23:19 ./performance_schema/status_by_account.frm
-rw-r-----  0 999    999      8684 10 13 23:19 ./performance_schema/mutex_instances.frm
-rw-r-----  0 999    999      8849 10 13 23:19 ./performance_schema/replication_applier_status_by_coordinator.frm
-rw-r-----  0 999    999      8701 10 13 23:19 ./performance_schema/setup_actors.frm
-rw-r-----  0 999    999     10578 10 13 23:19 ./performance_schema/table_io_waits_summary_by_index_usage.frm
-rw-r-----  0 999    999      8854 10 13 23:19 ./performance_schema/events_waits_summary_by_thread_by_event_name.frm
-rw-r-----  0 999    999      8878 10 13 23:19 ./performance_schema/events_waits_summary_by_instance.frm
-rw-r-----  0 999    999     10488 10 13 23:19 ./performance_schema/table_io_waits_summary_by_table.frm
-rw-r-----  0 999    999      9800 10 13 23:19 ./performance_schema/events_transactions_history_long.frm
-rw-r-----  0 999    999      8637 10 13 23:19 ./performance_schema/setup_instruments.frm
-rw-r-----  0 999    999      8624 10 13 23:19 ./performance_schema/replication_applier_configuration.frm
-rw-r-----  0 999    999      9940 10 13 23:19 ./performance_schema/events_statements_summary_global_by_event_name.frm
-rw-r-----  0 999    999        61 10 13 23:19 ./performance_schema/db.opt
-rw-r-----  0 999    999      9401 10 13 23:19 ./performance_schema/events_waits_history_long.frm
-rw-r-----  0 999    999      9408 10 13 23:19 ./performance_schema/events_transactions_summary_global_by_event_name.frm
-rw-r-----  0 999    999      8818 10 13 23:19 ./performance_schema/socket_instances.frm
-rw-r-----  0 999    999      9401 10 13 23:19 ./performance_schema/events_waits_current.frm
-rw-r-----  0 999    999      8658 10 13 23:19 ./performance_schema/status_by_host.frm
-rw-r-----  0 999    999      8668 10 13 23:19 ./performance_schema/variables_by_thread.frm
-rw-r-----  0 999    999     13186 10 13 23:19 ./performance_schema/table_lock_waits_summary_by_table.frm
-rw-r-----  0 999    999      8716 10 13 23:19 ./performance_schema/session_connect_attrs.frm
-rw-r-----  0 999    999      9804 10 13 23:19 ./performance_schema/socket_summary_by_instance.frm
-rw-r-----  0 999    999      9448 10 13 23:19 ./performance_schema/events_transactions_summary_by_thread_by_event_name.frm
-rw-r-----  0 999    999     10541 10 13 23:19 ./performance_schema/prepared_statements_instances.frm
-rw-r-----  0 999    999      9103 10 13 23:19 ./performance_schema/events_stages_history_long.frm
-rw-r-----  0 999    999      8776 10 13 23:19 ./performance_schema/performance_timers.frm
-rw-r-----  0 999    999      9180 10 13 23:19 ./performance_schema/memory_summary_global_by_event_name.frm
-rw-r-----  0 999    999      9970 10 13 23:19 ./performance_schema/events_statements_summary_by_user_by_event_name.frm
-rw-r-----  0 999    999      9240 10 13 23:19 ./performance_schema/memory_summary_by_account_by_event_name.frm
-rw-r-----  0 999    999      9740 10 13 23:19 ./performance_schema/socket_summary_by_event_name.frm
-rw-r-----  0 999    999      8658 10 13 23:19 ./performance_schema/status_by_user.frm
-rw-r-----  0 999    999      9103 10 13 23:19 ./performance_schema/events_stages_current.frm
-rw-r-----  0 999    999     10000 10 13 23:19 ./performance_schema/events_statements_summary_by_account_by_event_name.frm
-rw-r-----  0 999    999      9103 10 13 23:19 ./performance_schema/events_stages_history.frm
-rw-r-----  0 999    999     10597 10 13 23:19 ./performance_schema/events_statements_history_long.frm
-rw-r-----  0 999    999     10369 10 13 23:19 ./performance_schema/events_statements_summary_by_program.frm
-rw-r-----  0 999    999      8953 10 13 23:19 ./performance_schema/replication_applier_status_by_worker.frm
-rw-r-----  0 999    999      8874 10 13 23:19 ./performance_schema/events_stages_summary_by_account_by_event_name.frm
-rw-r-----  0 999    999      9980 10 13 23:19 ./performance_schema/events_statements_summary_by_thread_by_event_name.frm
-rw-r--r--  0 999    999      1112 10 13 23:19 ./server-cert.pem
drwxr-x---  0 999    999         0 10 13 23:30 ./hogeMySql/
-rw-r-----  0 999    999      8586 10 13 23:30 ./hogeMySql/hogeTable.frm
-rw-r-----  0 999    999     98304 10 13 23:32 ./hogeMySql/hogeTable.ibd
-rw-r-----  0 999    999        65 10 13 23:27 ./hogeMySql/db.opt
-rw-------  0 999    999      1676 10 13 23:19 ./client-key.pem
-rw-r--r--  0 999    999      1112 10 13 23:19 ./client-cert.pem
-rw-r-----  0 999    999  12582912 10 13 23:51 ./ibtmp1
drwxr-x---  0 999    999         0 10 13 23:19 ./mysql/
-rw-r-----  0 999    999    524288 10 13 23:19 ./mysql/time_zone_transition_type.ibd
-rw-r-----  0 999    999         0 10 13 23:19 ./mysql/procs_priv.MYD
-rw-r-----  0 999    999      5120 10 13 23:19 ./mysql/db.MYI
-rw-r-----  0 999    999      8776 10 13 23:19 ./mysql/general_log.frm
-rw-r-----  0 999    999      8748 10 13 23:19 ./mysql/time_zone_transition_type.frm
-rw-r-----  0 999    999      8784 10 13 23:19 ./mysql/gtid_executed.frm
-rw-r-----  0 999    999     98304 10 13 23:32 ./mysql/innodb_index_stats.ibd
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/server_cost.ibd
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/slave_master_info.ibd
-rw-r-----  0 999    999      8692 10 13 23:19 ./mysql/server_cost.frm
-rw-r-----  0 999    999      8636 10 13 23:19 ./mysql/time_zone.frm
-rw-r-----  0 999    999      1024 10 13 23:19 ./mysql/ndb_binlog_index.MYI
-rw-r-----  0 999    999      8770 10 13 23:19 ./mysql/help_topic.frm
-rw-r-----  0 999    999      8800 10 13 23:19 ./mysql/proxies_priv.frm
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/plugin.ibd
-rw-r-----  0 999    999      4096 10 13 23:19 ./mysql/user.MYI
-rw-r-----  0 999    999     10223 10 13 23:19 ./mysql/event.frm
-rw-r-----  0 999    999    163840 10 13 23:19 ./mysql/help_relation.ibd
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/slave_worker_info.ibd
-rw-r-----  0 999    999       512 10 13 23:19 ./mysql/user.MYD
-rw-r-----  0 999    999    114688 10 13 23:19 ./mysql/help_category.ibd
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/engine_cost.ibd
-rw-r-----  0 999    999     10908 10 13 23:19 ./mysql/slave_master_info.frm
-rw-r-----  0 999    999      8986 10 13 23:19 ./mysql/ndb_binlog_index.frm
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/time_zone_leap_second.ibd
-rw-r-----  0 999    999    147456 10 13 23:19 ./mysql/time_zone.ibd
-rw-r-----  0 999    999      8820 10 13 23:19 ./mysql/columns_priv.frm
-rw-r-----  0 999    999      8686 10 13 23:19 ./mysql/time_zone_transition.frm
-rw-r-----  0 999    999      9364 10 13 23:19 ./mysql/slave_worker_info.frm
-rw-r-----  0 999    999    294912 10 13 23:19 ./mysql/help_keyword.ibd
-rw-r-----  0 999    999      8606 10 13 23:19 ./mysql/time_zone_name.frm
-rw-r-----  0 999    999   9437184 10 13 23:19 ./mysql/help_topic.ibd
-rw-r-----  0 999    999        35 10 13 23:19 ./mysql/general_log.CSM
-rw-r-----  0 999    999      8780 10 13 23:19 ./mysql/engine_cost.frm
-rw-r-----  0 999    999         0 10 13 23:19 ./mysql/general_log.CSV
-rw-r-----  0 999    999      8955 10 13 23:19 ./mysql/tables_priv.frm
-rw-r-----  0 999    999    327680 10 13 23:19 ./mysql/time_zone_name.ibd
-rw-r-----  0 999    999      9582 10 13 23:19 ./mysql/db.frm
-rw-r-----  0 999    999       976 10 13 23:19 ./mysql/db.MYD
-rw-r-----  0 999    999      8624 10 13 23:19 ./mysql/time_zone_leap_second.frm
-rw-r-----  0 999    999      9996 10 13 23:19 ./mysql/proc.frm
-rw-r-----  0 999    999    301304 10 13 23:19 ./mysql/proc.MYD
-rw-r-----  0 999    999      8612 10 13 23:19 ./mysql/help_keyword.frm
-rw-r-----  0 999    999      9016 10 13 23:19 ./mysql/slow_log.frm
-rw-r-----  0 999    999     10816 10 13 23:19 ./mysql/user.frm
-rw-r-----  0 999    999      8830 10 13 23:19 ./mysql/innodb_table_stats.frm
-rw-r-----  0 999    999      1894 10 13 23:19 ./mysql/tables_priv.MYD
-rw-r-----  0 999    999      8586 10 13 23:19 ./mysql/plugin.frm
-rw-r-----  0 999    999      8700 10 13 23:19 ./mysql/help_category.frm
-rw-r-----  0 999    999      8665 10 13 23:19 ./mysql/func.frm
-rw-r-----  0 999    999         0 10 13 23:19 ./mysql/columns_priv.MYD
-rw-r-----  0 999    999        65 10 13 23:19 ./mysql/db.opt
-rw-r-----  0 999    999         0 10 13 23:19 ./mysql/slow_log.CSV
-rw-r-----  0 999    999        35 10 13 23:19 ./mysql/slow_log.CSM
-rw-r-----  0 999    999  12582912 10 13 23:19 ./mysql/time_zone_transition.ibd
-rw-r-----  0 999    999     98304 10 13 23:32 ./mysql/innodb_table_stats.ibd
-rw-r-----  0 999    999      8630 10 13 23:19 ./mysql/help_relation.frm
-rw-r-----  0 999    999      4096 10 13 23:19 ./mysql/procs_priv.MYI
-rw-r-----  0 999    999         0 10 13 23:19 ./mysql/func.MYD
-rw-r-----  0 999    999      9216 10 13 23:19 ./mysql/proxies_priv.MYI
-rw-r-----  0 999    999         0 10 13 23:19 ./mysql/ndb_binlog_index.MYD
-rw-r-----  0 999    999      9468 10 13 23:19 ./mysql/slave_relay_log_info.frm
-rw-r-----  0 999    999      8875 10 13 23:19 ./mysql/procs_priv.frm
-rw-r-----  0 999    999      2048 10 13 23:19 ./mysql/event.MYI
-rw-r-----  0 999    999     12982 10 13 23:19 ./mysql/innodb_index_stats.frm
-rw-r-----  0 999    999      4096 10 13 23:19 ./mysql/proc.MYI
-rw-r-----  0 999    999      8838 10 13 23:19 ./mysql/servers.frm
-rw-r-----  0 999    999      9216 10 13 23:19 ./mysql/tables_priv.MYI
-rw-r-----  0 999    999       837 10 13 23:19 ./mysql/proxies_priv.MYD
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/servers.ibd
-rw-r-----  0 999    999      1024 10 13 23:19 ./mysql/func.MYI
-rw-r-----  0 999    999      4096 10 13 23:19 ./mysql/columns_priv.MYI
-rw-r-----  0 999    999         0 10 13 23:19 ./mysql/event.MYD
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/slave_relay_log_info.ibd
-rw-r-----  0 999    999     98304 10 13 23:19 ./mysql/gtid_executed.ibd
-rw-r-----  0 999    999  79691776 10 13 23:51 ./ibdata1
-rw-------  0 999    999      1676 10 13 23:19 ./private_key.pem
-rw-r-----  0 999    999  50331648 10 13 23:51 ./ib_logfile0
-rw-r-----  0 999    999        56 10 13 23:19 ./auto.cnf
drwxr-x---  0 999    999         0 10 13 23:19 ./sys/
-rw-r-----  0 999    999      2284 10 13 23:19 ./sys/x@0024host_summary_by_file_io.frm
-rw-r-----  0 999    999      4248 10 13 23:19 ./sys/x@0024user_summary_by_statement_type.frm
-rw-r-----  0 999    999      2967 10 13 23:19 ./sys/x@0024memory_by_thread_by_current_bytes.frm
-rw-r-----  0 999    999      4390 10 13 23:19 ./sys/io_by_thread_by_latency.frm
-rw-r-----  0 999    999      2343 10 13 23:19 ./sys/host_summary_by_file_io.frm
-rw-r-----  0 999    999      2720 10 13 23:19 ./sys/x@0024innodb_buffer_stats_by_table.frm
-rw-r-----  0 999    999      3044 10 13 23:19 ./sys/session.frm
-rw-r-----  0 999    999      6738 10 13 23:19 ./sys/x@0024statement_analysis.frm
-rw-r-----  0 999    999      3227 10 13 23:19 ./sys/x@0024memory_by_user_by_current_bytes.frm
-rw-r-----  0 999    999       765 10 13 23:19 ./sys/x@0024memory_global_total.frm
-rw-r-----  0 999    999      1093 10 13 23:19 ./sys/ps_check_lost_instrumentation.frm
-rw-r-----  0 999    999       720 10 13 23:19 ./sys/sys_config.TRG
-rw-r-----  0 999    999      4325 10 13 23:19 ./sys/statements_with_temp_tables.frm
-rw-r-----  0 999    999      4697 10 13 23:19 ./sys/user_summary.frm
-rw-r-----  0 999    999     10208 10 13 23:19 ./sys/metrics.frm
-rw-r-----  0 999    999      3923 10 13 23:19 ./sys/x@0024host_summary_by_statement_latency.frm
-rw-r-----  0 999    999      2343 10 13 23:19 ./sys/user_summary_by_file_io.frm
-rw-r-----  0 999    999      4983 10 13 23:19 ./sys/io_global_by_wait_by_latency.frm
-rw-r-----  0 999    999      4381 10 13 23:19 ./sys/x@0024io_global_by_wait_by_latency.frm
-rw-r-----  0 999    999      3651 10 13 23:19 ./sys/x@0024host_summary.frm
-rw-r-----  0 999    999      4100 10 13 23:19 ./sys/host_summary_by_statement_latency.frm
-rw-r-----  0 999    999      5116 10 13 23:19 ./sys/x@0024innodb_lock_waits.frm
-rw-r-----  0 999    999      2758 10 13 23:19 ./sys/host_summary_by_stages.frm
-rw-r-----  0 999    999      4305 10 13 23:19 ./sys/statements_with_sorting.frm
-rw-r-----  0 999    999      7812 10 13 23:19 ./sys/x@0024processlist.frm
-rw-r-----  0 999    999      2858 10 13 23:19 ./sys/x@0024host_summary_by_file_io_type.frm
-rw-r-----  0 999    999        42 10 13 23:19 ./sys/sys_config_update_set_user.TRN
-rw-r-----  0 999    999      2640 10 13 23:19 ./sys/x@0024host_summary_by_stages.frm
-rw-r-----  0 999    999       460 10 13 23:19 ./sys/version.frm
-rw-r-----  0 999    999      5103 10 13 23:19 ./sys/schema_table_lock_waits.frm
-rw-r-----  0 999    999      2607 10 13 23:19 ./sys/x@0024user_summary_by_stages.frm
-rw-r-----  0 999    999      4459 10 13 23:19 ./sys/host_summary_by_statement_type.frm
-rw-r-----  0 999    999      2806 10 13 23:19 ./sys/x@0024user_summary_by_file_io_type.frm
-rw-r-----  0 999    999      3227 10 13 23:19 ./sys/x@0024memory_by_host_by_current_bytes.frm
-rw-r-----  0 999    999      3214 10 13 23:19 ./sys/memory_by_thread_by_current_bytes.frm
-rw-r-----  0 999    999      3228 10 13 23:19 ./sys/x@0024statements_with_runtimes_in_95th_percentile.frm
-rw-r-----  0 999    999      3758 10 13 23:19 ./sys/statements_with_errors_or_warnings.frm
-rw-r-----  0 999    999      2492 10 13 23:19 ./sys/innodb_buffer_stats_by_schema.frm
-rw-r-----  0 999    999      5264 10 13 23:19 ./sys/innodb_lock_waits.frm
-rw-r-----  0 999    999      3187 10 13 23:19 ./sys/x@0024wait_classes_global_by_latency.frm
-rw-r-----  0 999    999        42 10 13 23:19 ./sys/sys_config_insert_set_user.TRN
-rw-r-----  0 999    999      3420 10 13 23:19 ./sys/wait_classes_global_by_latency.frm
-rw-r-----  0 999    999      1982 10 13 23:19 ./sys/schema_tables_with_full_table_scans.frm
-rw-r-----  0 999    999      3261 10 13 23:19 ./sys/x@0024latest_file_io.frm
-rw-r-----  0 999    999      4396 10 13 23:19 ./sys/x@0024user_summary.frm
-rw-r-----  0 999    999      3923 10 13 23:19 ./sys/x@0024user_summary_by_statement_latency.frm
-rw-r-----  0 999    999      4623 10 13 23:19 ./sys/x@0024io_global_by_wait_by_bytes.frm
-rw-r-----  0 999    999      3210 10 13 23:19 ./sys/waits_by_host_by_latency.frm
-rw-r-----  0 999    999      3987 10 13 23:19 ./sys/schema_table_statistics.frm
-rw-r-----  0 999    999      3479 10 13 23:19 ./sys/statements_with_runtimes_in_95th_percentile.frm
-rw-r-----  0 999    999      5400 10 13 23:19 ./sys/schema_table_statistics_with_buffer.frm
-rw-r-----  0 999    999      7048 10 13 23:19 ./sys/statement_analysis.frm
-rw-r-----  0 999    999      3391 10 13 23:19 ./sys/x@0024schema_table_statistics.frm
-rw-r-----  0 999    999      2427 10 13 23:19 ./sys/waits_global_by_latency.frm
-rw-r-----  0 999    999      3800 10 13 23:19 ./sys/x@0024io_global_by_file_by_bytes.frm
-rw-r-----  0 999    999      2266 10 13 23:19 ./sys/x@0024io_global_by_file_by_latency.frm
-rw-r-----  0 999    999      8672 10 13 23:19 ./sys/sys_config.frm
-rw-r-----  0 999    999      1747 10 13 23:19 ./sys/x@0024ps_digest_95th_percentile_by_avg_us.frm
-rw-r-----  0 999    999      5029 10 13 23:19 ./sys/x@0024schema_table_lock_waits.frm
-rw-r-----  0 999    999      3441 10 13 23:19 ./sys/latest_file_io.frm
-rw-r-----  0 999    999      6163 10 13 23:19 ./sys/schema_auto_increment_columns.frm
-rw-r-----  0 999    999      2926 10 13 23:19 ./sys/x@0024ps_schema_table_statistics_io.frm
-rw-r-----  0 999    999      4679 10 13 23:19 ./sys/x@0024schema_table_statistics_with_buffer.frm
-rw-r-----  0 999    999      3606 10 13 23:19 ./sys/schema_index_statistics.frm
-rw-r-----  0 999    999      3475 10 13 23:19 ./sys/memory_by_user_by_current_bytes.frm
-rw-r-----  0 999    999      3236 10 13 23:19 ./sys/x@0024waits_by_user_by_latency.frm
-rw-r-----  0 999    999      5166 10 13 23:19 ./sys/io_global_by_wait_by_bytes.frm
-rw-r-----  0 999    999      4005 10 13 23:19 ./sys/host_summary.frm
-rw-r-----  0 999    999       827 10 13 23:19 ./sys/memory_global_total.frm
-rw-r-----  0 999    999      3413 10 13 23:19 ./sys/waits_by_user_by_latency.frm
-rw-r-----  0 999    999      2250 10 13 23:19 ./sys/x@0024waits_global_by_latency.frm
-rw-r-----  0 999    999      3684 10 13 23:19 ./sys/x@0024statements_with_errors_or_warnings.frm
-rw-r-----  0 999    999      5481 10 13 23:19 ./sys/x@0024statements_with_full_table_scans.frm
-rw-r-----  0 999    999      4154 10 13 23:19 ./sys/x@0024io_by_thread_by_latency.frm
-rw-r-----  0 999    999      5226 10 13 23:19 ./sys/schema_redundant_indexes.frm
-rw-r-----  0 999    999      2725 10 13 23:19 ./sys/user_summary_by_stages.frm
-rw-r-----  0 999    999        61 10 13 23:19 ./sys/db.opt
-rw-r-----  0 999    999      2924 10 13 23:19 ./sys/user_summary_by_file_io_type.frm
-rw-r-----  0 999    999      2034 10 13 23:19 ./sys/session_ssl_status.frm
-rw-r-----  0 999    999      3033 10 13 23:19 ./sys/x@0024waits_by_host_by_latency.frm
-rw-r-----  0 999    999      3580 10 13 23:19 ./sys/wait_classes_global_by_avg_latency.frm
-rw-r-----  0 999    999      2469 10 13 23:19 ./sys/x@0024schema_flattened_keys.frm
-rw-r-----  0 999    999      3405 10 13 23:19 ./sys/memory_global_by_current_bytes.frm
-rw-r-----  0 999    999      3370 10 13 23:19 ./sys/x@0024schema_index_statistics.frm
-rw-r-----  0 999    999      4100 10 13 23:19 ./sys/user_summary_by_statement_latency.frm
-rw-r-----  0 999    999      3475 10 13 23:19 ./sys/memory_by_host_by_current_bytes.frm
-rw-r-----  0 999    999      2782 10 13 23:19 ./sys/innodb_buffer_stats_by_table.frm
-rw-r-----  0 999    999      4192 10 13 23:19 ./sys/x@0024statements_with_temp_tables.frm
-rw-r-----  0 999    999      3236 10 13 23:19 ./sys/x@0024wait_classes_global_by_avg_latency.frm
-rw-r-----  0 999    999      8316 10 13 23:19 ./sys/processlist.frm
-rw-r-----  0 999    999      4425 10 13 23:19 ./sys/user_summary_by_statement_type.frm
-rw-r-----  0 999    999      4282 10 13 23:19 ./sys/x@0024host_summary_by_statement_type.frm
-rw-r-----  0 999    999      3170 10 13 23:19 ./sys/x@0024session.frm
-rw-r-----  0 999    999      1923 10 13 23:19 ./sys/x@0024schema_tables_with_full_table_scans.frm
-rw-r-----  0 999    999      2561 10 13 23:19 ./sys/io_global_by_file_by_latency.frm
-rw-r-----  0 999    999       844 10 13 23:19 ./sys/x@0024ps_digest_avg_latency_distribution.frm
-rw-r-----  0 999    999      4169 10 13 23:19 ./sys/io_global_by_file_by_bytes.frm
-rw-r-----  0 999    999      3725 10 13 23:19 ./sys/schema_object_overview.frm
-rw-r-----  0 999    999      3157 10 13 23:19 ./sys/x@0024memory_global_by_current_bytes.frm
-rw-r-----  0 999    999     98304 10 13 23:19 ./sys/sys_config.ibd
-rw-r-----  0 999    999      4172 10 13 23:19 ./sys/x@0024statements_with_sorting.frm
-rw-r-----  0 999    999      2430 10 13 23:19 ./sys/x@0024innodb_buffer_stats_by_schema.frm
-rw-r-----  0 999    999      5656 10 13 23:19 ./sys/statements_with_full_table_scans.frm
-rw-r-----  0 999    999      2284 10 13 23:19 ./sys/x@0024user_summary_by_file_io.frm
-rw-r-----  0 999    999      1949 10 13 23:19 ./sys/schema_unused_indexes.frm
-rw-r-----  0 999    999      2976 10 13 23:19 ./sys/host_summary_by_file_io_type.frm
-rw-------  0 999    999      1676 10 13 23:19 ./ca-key.pem
-rw-------  0 999    999      1680 10 13 23:19 ./server-key.pem
-rw-r--r--  0 999    999       452 10 13 23:19 ./public_key.pem
$
```
※これを確認するのはめんどくさいため、省略する。  


<a id="dockerCloudInfrastructure100004"></a>
### Dockerの基本操作

<a name="dockerCloudInfrastructure100004commaandlinereference"></a>
`docker コマンド 操作 オプション`  
第1引数のコマンド部分に使う解説を以下の表に示す([公式サイト](https://docs.docker.com/engine/reference/commandline/docker/)からのコピペ)。  
|コマンド|概要|
|--------|----|
|`attach`|Attach local standard input, output, and error streams to a running container|
|`build`|Build an image from a Dockerfile|
|`builder`|Manage builds|
|`checkpoint`|Manage checkpoints|
|`commit`|Create a new image from a container’s changes|
|`config`|Manage Docker configs|
|`container`|Manage containers|
|`context`|Manage contexts|
|`cp`|Copy files/folders between a container and the local filesystem|
|`create`|Create a new container|
|`diff`|Inspect changes to files or directories on a container’s filesystem|
|`events`|Get real time events from the server|
|`exec`|Run a command in a running container|
|`export`|Export a container’s filesystem as a tar archive|
|`history`|Show the history of an image|
|`image`|Manage images|
|`images`|List images|
|`import`|Import the contents from a tarball to create a filesystem image|
|`info`|Display system-wide information|
|`inspect`|Return low-level information on Docker objects|
|`kill`|Kill one or more running containers|
|`load`|Load an image from a tar archive or STDIN|
|`login`|Log in to a Docker registry|
|`logout`|Log out from a Docker registry|
|`logs`|Fetch the logs of a container|
|`manifest`|Manage Docker image manifests and manifest lists|
|`network`|Manage networks|
|`node`|Manage Swarm nodes|
|`pause`|Pause all processes within one or more containers|
|`plugin`|Manage plugins|
|`port`|List port mappings or a specific mapping for the container|
|`ps`|List containers|
|`pull`|Pull an image or a repository from a registry|
|`push`|Push an image or a repository to a registry|
|`rename`|Rename a container|
|`restart`|Restart one or more containers|
|`rm`|Remove one or more containers|
|`rmi`|Remove one or more images|
|`run`|Run a command in a new container|
|`save`|Save one or more images to a tar archive (streamed to STDOUT by default)|
|`search`|Search the Docker Hub for images|
|`secret`|Manage Docker secrets|
|`service`|Manage services|
|`stack`|Manage Docker stacks|
|`start`|Start one or more stopped containers|
|`stats`|Display a live stream of container(s) resource usage statistics|
|`stop`|Stop one or more running containers|
|`swarm`|Manage Swarm|
|`system`|Manage Docker|
|`tag`|Create a tag TARGET\_IMAGE that refers to SOURCE\_IMAGE|
|`top`|Display the running processes of a container|
|`trust`|Manage trust on Docker images|
|`unpause`|Unpause all processes within one or more containers|
|`update`|Update configuration of one or more containers|
|`version`|Show the Docker version information|
|`volume`|Manage volumes|
|`wait`|Block until one or more containers stop, then print their exit codes|

Dockerイメージ取得コマンド様式：
`docker pull イメージ名またはイメージID`  
Dockerコンテナ作成コマンド様式：
`docker create オプション Dockerイメージ名またはイメージID 実行したいコマンド`  

<a name="dockerCloudInfrastructure100004commaandlinereference"></a>
`docker コマンド 操作 オプション`  
第3引数のオプション部分に使う解説を以下の表に示す([公式サイト](https://docs.docker.com/engine/reference/commandline/create/)からのコピペ)。  
|オプション|デフォルト|概要|
|----------|----------|----|
|`--add-host`||Add a custom host-to-IP mapping (host:ip)|
|`--attach`, `-a`||Attach to STDIN, STDOUT or STDERR|
|`--blkio-weight`||Block IO (relative weight), between 10 and 1000, or 0 to disable (default 0)|
|`--blkio-weight-device`||Block IO weight (relative device weight)|
|`--cap-add`||Add Linux capabilities|
|`--cap-drop`||Drop Linux capabilities|
|`--cgroup-parent`||Optional parent cgroup for the container|
|`--cgroupns`||API 1.41+<br>Cgroup namespace to use (host\|private) 'host': Run the container in the Docker host's cgroup namespace 'private': Run the container in its own private cgroup namespace '': Use the cgroup namespace as configured by the default-cgroupns-mode option on the daemon (default)|
|`--cidfile`||Write the container ID to the file|
|`--cpu-count`||CPU count (Windows only)|
|`--cpu-percent`||CPU percent (Windows only)|
|`--cpu-period`||Limit CPU CFS (Completely Fair Scheduler) period|
|`--cpu-quota`||Limit CPU CFS (Completely Fair Scheduler) quota|
|`--cpu-rt-period`||API 1.25+<br>Limit CPU real-time period in microseconds|
|`--cpu-rt-runtime`||API 1.25+<br>Limit CPU real-time runtime in microseconds|
|`--cpu-shares , -c`||CPU shares (relative weight)|
|`--cpus`||API 1.25+<br>Number of CPUs|
|`--cpuset-cpus`||CPUs in which to allow execution (0-3, 0,1)|
|`--cpuset-mems`||MEMs in which to allow execution (0-3, 0,1)|
|`--device`||Add a host device to the container|
|`--device-cgroup-rule`||Add a rule to the cgroup allowed devices list|
|`--device-read-bps`||Limit read rate (bytes per second) from a device|
|`--device-read-iops`||Limit read rate (IO per second) from a device|
|`--device-write-bps`||Limit write rate (bytes per second) to a device|
|`--device-write-iops`||Limit write rate (IO per second) to a device|
|`--disable-content-trust`|true|Skip image verification|
|`--dns`||Set custom DNS servers|
|`--dns-opt`||Set DNS options|
|`--dns-option`||Set DNS options|
|`--dns-search`||Set custom DNS search domains|
|`--domainname`||Container NIS domain name|
|`--entrypoint`||Overwrite the default ENTRYPOINT of the image|
|`--env , -e`||Set environment variables|
|`--env-file`||Read in a file of environment variables|
|`--expose`||Expose a port or a range of ports|
|`--gpus`||API 1.40+<br>GPU devices to add to the container ('all' to pass all GPUs)|
|`--group-add`||Add additional groups to join|
|`--health-cmd`||Command to run to check health|
|`--health-interval`||Time between running the check (ms\|s\|m\|h) (default 0s)|
|`--health-retries`||Consecutive failures needed to report unhealthy|
|`--health-start-period`||API 1.29+<br>Start period for the container to initialize before starting health-retries countdown (ms\|s\|m\|h) (default 0s)|
|`--health-timeout`||Maximum time to allow one check to run (ms\|s\|m\|h) (default 0s)|
|`--help`||Print usage|
|`--hostname , -h`||Container host name|
|`--init`||API 1.25+<br>Run an init inside the container that forwards signals and reaps processes|
|`--interactive , -i`||Keep STDIN open even if not attached|
|`--io-maxbandwidth`||Maximum IO bandwidth limit for the system drive (Windows only)|
|`--io-maxiops`||Maximum IOps limit for the system drive (Windows only)|
|`--ip`||IPv4 address (e.g., 172.30.100.104)|
|`--ip6`||IPv6 address (e.g., 2001:db8::33)|
|`--ipc`||IPC mode to use|
|`--isolation`||Container isolation technology|
|`--kernel-memory`||Kernel memory limit|
|`--label , -l`||Set meta data on a container|
|`--label-file`||Read in a line delimited file of labels|
|`--link`||Add link to another container|
|`--link-local-ip`||Container IPv4/IPv6 link-local addresses|
|`--log-driver`||Logging driver for the container|
|`--log-opt`||Log driver options|
|`--mac-address`||Container MAC address (e.g., 92:d0:c6:0a:29:33)|
|`--memory , -m`||Memory limit|
|`--memory-reservation`||Memory soft limit|
|`--memory-swap`||Swap limit equal to memory plus swap: '-1' to enable unlimited swap|
|`--memory-swappiness`|-1|Tune container memory swappiness (0 to 100)|
|`--mount`||Attach a filesystem mount to the container|
|`--name`||Assign a name to the container|
|`--net`||Connect a container to a network|
|`--net-alias`||Add network-scoped alias for the container|
|`--network`||Connect a container to a network|
|`--network-alias`||Add network-scoped alias for the container|
|`--no-healthcheck`||Disable any container-specified HEALTHCHECK|
|`--oom-kill-disable`||Disable OOM Killer|
|`--oom-score-adj`||Tune host's OOM preferences (-1000 to 1000)|
|`--pid`||PID namespace to use|
|`--pids-limit`||Tune container pids limit (set -1 for unlimited)|
|`--platform`||API 1.32+<br>Set platform if server is multi-platform capable|
|`--privileged`||Give extended privileges to this container|
|`--publish , -p`||Publish a container's port(s) to the host|
|`--publish-all , -P`||Publish all exposed ports to random ports|
|`--pull`|missing|Pull image before creating ("always"\|"missing"\|"never")|
|`--read-only`||Mount the container's root filesystem as read only|
|`--restart`|no|Restart policy to apply when a container exits|
|`--rm`||Automatically remove the container when it exits|
|`--runtime`||Runtime to use for this container|
|`--security-opt`||Security Options|
|`--shm-size`||Size of /dev/shm|
|`--stop-signal`|SIGTERM|Signal to stop a container|
|`--stop-timeout`||API 1.25+<br>Timeout (in seconds) to stop a container|
|`--storage-opt`||Storage driver options for the container|
|`--sysctl`||Sysctl options|
|`--tmpfs`||Mount a tmpfs directory|
|`--tty , -t`||Allocate a pseudo-TTY|
|`--ulimit`||Ulimit options|
|`--user , -u`||Username or UID (format: \<name\|uid\>[:\<group\|gid\>])|
|`--userns`||User namespace to use|
|`--uts`||UTS namespace to use|
|`--volume , -v`||Bind mount a volume|
|`--volume-driver`||Optional volume driver for the container|
|`--volumes-from`||Mount volumes from the specified container(s)|
|`--workdir , -w`||Working directory inside the container|

[起動例のなかの作成コマンド](#dockerCloudInfrastructure100003containerrun)：
`docker create --name my-apache-app -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4`  
* オプション  
  * `--name`  
    * 様式：
      `--name コンテナ名`  
    コンテナ名を付けることで、任意の名前のコンテナ名が作成される。  
    ※付けない場合、ランダムな名前が割り振られる。  
  * `-p`  
    * 様式：
      `-p ホストのポート番号:コンテナのポート番号`  
      ※付けない場合、通信できない。  
    ポート番号のマッピング。  
  * `-v`  
    * 様式：
      `-v ホストのディレクトリ:コンテナのディレクトリ`  
    コンテナの特定ディレクトリに、ホストのディレクトリをマウントする設定。  
    ※ボリュームをマウントする場合、`-v`ではなく、`--mount`オプション利用を推奨する。  


<a name="dockerCloudInfrastructure100004containerstartandstop"></a>
#### Dockerコンテナの開始と停止
コンテナの作成コマンド：
`docker create オプション Dockerイメージ名またはイメージID 実行したいコマンド`  
コンテナを作成するだけでは動いていないため、動かす必要がある。  

コンテナ稼働開始コマンド：
`docker start Dockerコンテナ名またはコンテナID`  
これだけの場合、バックグラウンドで動かしていないため、コマンド実行後、コンテナ稼働が終了する。  
コンテナの作成内容により、無条件でバックグラウンド稼働継続可能になる。  

コンテナ稼働終了コマンド：
`docker stop Dockerコンテナ名またはコンテナID`  
※`stop`により、コンテナ内で動いているコマンドが終了し、コンテナも終了する。  
`stop`コマンドが効かない場合、`docker kill`コマンドにより停止する。  

過去説明でもあった`pull`・`create`・`start`の3種類とひとまとめにしたのが`run`コマンドになる。  
通常は、この**run**コマンドを使う。  


<a name="dockerCloudInfrastructure100004containerdetachandattach"></a>
#### デタッチとアタッチ
バックグラウンド稼働オプション：
`-dit`  

* オプション  
  オプションを付けることでメモリ消費が発生するようだ。  
  * `-d`(デタッチモード)  
    バックグラウンド実行オプション  
  * `-i`(インタラクティブモード)  
    コンテナを実行端末から操作するオプション  
  * `-t`(疑似端末割り当て)  
    コンテナを実行端末から操作するオプション  

以下、コンテナ状況確認
```terminal
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   37 hours ago   138MB
httpd        latest    be1298ceb0ad   37 hours ago   138MB
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS       PORTS                  NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   5 hours ago   Up 5 hours   0.0.0.0:8080->80/tcp   my-apache-app
$
```
コンテナ状況の3項目目(COMMAND)では、フォアグラウンドになっている。  
これは、バックグラウンドオプションを付けない限り、前面で動くことを意味する。  
前面で動いているため、端末操作がそのままコンテナに流れる(接続されていると言うこと)。  
接続されていることをアタッチ(attach)と言う。  
このアタッチ状態で**Ctrl+P**押下かつ**Ctrl+Q**押下により、デタッチに切り替えられる。  
デタッチからアタッチへの切り替えは、`docker attach`コマンドを入力する(切り替わらないぞ？)。  

<details><summary>オプションなしの起動</summary>

バックグラウンドオプションなしでの実行でバックグラウンド稼働はどういうこと？
```terminal
$ docker container ls --all	←☆終了済み。
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS                     PORTS     NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago   Exited (0) 8 seconds ago             my-apache-app
$ docker start my-apache-app	←☆起動するが、オプションなし。
my-apache-app
$ docker container ls --all	←☆なぜかバックグラウンドで動いている。
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS         PORTS                  NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago   Up 3 seconds   0.0.0.0:8080->80/tcp   my-apache-app
$
```

アタッチへのオプションはないのね。
```terminal
$ docker attach -ti my-apache-app
unknown shorthand flag: 't' in -ti
See 'docker attach --help'.
$
```

</details>

<details><summary>フォアグラウンド起動</summary>

`docker run my-apache-app`ではフォアグラウンド起動になった。  
終了は、\<C-c\>で終了する(コンテナ稼働も終了する)。  
また、オプション`-it`を付けていないため、\<C-p\>\<C-q\>キー押下は受け付けてくれない。  
```terminal
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS                     PORTS     NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago   Exited (0) 7 seconds ago             my-apache-app
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   37 hours ago   138MB
httpd        latest    be1298ceb0ad   37 hours ago   138MB
$ docker run my-apache-app
Unable to find image 'my-apache-app:latest' locally
docker: Error response from daemon: Get "https://registry-1.docker.io/v2/": Service Unavailable.
See 'docker run --help'.
$ docker run httpd:2.4AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
[Sat Oct 09 08:50:35.717589 2021] [mpm_event:notice] [pid 1:tid 139860207834240] AH00489: Apache/2.4.51 (Unix) configured -- resuming normal operations
[Sat Oct 09 08:50:35.717997 2021] [core:notice] [pid 1:tid 139860207834240] AH00094: Command line: 'httpd -D FOREGROUND'


^C[Sat Oct 09 08:50:41.066617 2021] [mpm_event:notice] [pid 1:tid 139860207834240] AH00491: caught SIGTERM, shutting down
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   37 hours ago   138MB
httpd        latest    be1298ceb0ad   37 hours ago   138MB
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS                          PORTS     NAMES
a2ded19cdd3c   httpd:2.4   "httpd-foreground"   20 seconds ago   Exited (0) 13 seconds ago                 admiring_kepler
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago      Exited (0) About a minute ago             my-apache-app
$
```

</details>

以下、フォアグラウンド起動からのバックグラウンド稼働に切り替えた。
```terminal
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   37 hours ago   138MB
httpd        latest    be1298ceb0ad   37 hours ago   138MB
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS                     PORTS     NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago   Exited (0) 4 minutes ago             my-apache-app
$ docker run -it httpd:2.4	←☆オプション付きでのフォアグラウンド起動。
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
[Sat Oct 09 08:54:38.697183 2021] [mpm_event:notice] [pid 1:tid 139689451230336] AH00489: Apache/2.4.51 (Unix) configured -- resuming normal operations
[Sat Oct 09 08:54:38.700007 2021] [core:notice] [pid 1:tid 139689451230336] AH00094: Command line: 'httpd -D FOREGROUND'
$ docker container ls --all	←☆<C-p><C-q>により、zen_ritchieコンテナがバックグラウンド起動した。
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS                     PORTS     NAMES
49c19d845846   httpd:2.4   "httpd-foreground"   15 seconds ago   Up 13 seconds              80/tcp    zen_ritchie
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago      Exited (0) 5 minutes ago             my-apache-app
$
```

バックグラウンド稼働中のコンテナをフォアグラウンドに切り替える(アタッチ作業)。
```terminal
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS                      PORTS     NAMES
49c19d845846   httpd:2.4   "httpd-foreground"   9 minutes ago   Up 9 minutes                80/tcp    zen_ritchie
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago     Exited (0) 14 minutes ago             my-apache-app
$ docker attach zen_ritchie	←☆アタッチ実施。
[Sat Oct 09 09:04:57.183591 2021] [mpm_event:notice] [pid 1:tid 139689451230336] AH00492: caught SIGWINCH, shutting down gracefully
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS                      PORTS     NAMES
49c19d845846   httpd:2.4   "httpd-foreground"   10 minutes ago   Exited (0) 18 seconds ago             zen_ritchie
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 hours ago      Exited (0) 15 minutes ago             my-apache-app
$
```
失敗した。  
なぜか、終了した・・・なぜ？  
※もし成功した場合もバックグラウンドにできないため、結局は終了してしまう(httpdコンテナの場合)。  

<a name="dockerCloudInfrastructure100004containermaintenance"></a>
#### コンテナのメンテナンス
コンテナ内での作業を行うには、シェル操作を前提にした接続をする。  

イメージから新規作成と同時にシェルに入る(シェルが動いているかどうかとは別問題)。
```terminal
$ docker container ls --all	←☆コンテナがない。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   42 hours ago   138MB
httpd        latest    be1298ceb0ad   42 hours ago   138MB
$ docker container run --name my-apache-app -it httpd:2.4 /bin/bash	←☆コンテナ作成及びシェルコマンド実行。
root@c4f45db074a1:/usr/local/apache2# pwd
/usr/local/apache2
root@c4f45db074a1:/usr/local/apache2# ls
bin  build  cgi-bin  conf  error  htdocs  icons  include  logs	modules
root@c4f45db074a1:/usr/local/apache2# date
Sat Oct  9 13:12:48 UTC 2021
root@c4f45db074a1:/usr/local/apache2# exit	←☆シェルを抜ける。
exit
$ docker container ls --all	←☆コンテナ停止。
CONTAINER ID   IMAGE       COMMAND       CREATED          STATUS                     PORTS     NAMES
c4f45db074a1   httpd:2.4   "/bin/bash"   18 seconds ago   Exited (0) 5 seconds ago             my-apache-app
$
```

以下、コンテナ作成及びバックグラウンド実行かつシェルコマンド実行。
```terminal
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker container run --name my-apache-app -dit httpd:2.4 /bin/bash	←☆コンテナ作成をバックグラウンド実行と組み合わせた場合、シェルコマンド実行ができず、はじき出された。
bf0d07a963df878dcaa4b4c8cfeb52e8d77886cbe845f23503d03a0a60217863
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND       CREATED         STATUS         PORTS     NAMES
bf0d07a963df   httpd:2.4   "/bin/bash"   4 seconds ago   Up 3 seconds   80/tcp    my-apache-app
$
```

<details><summary>おまけ：runによる新規コンテナ作成及びシェルコマンド実行</summary>

```terminal
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS                   PORTS     NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   10 hours ago   Exited (0) 4 hours ago             my-apache-app
$ docker container run --name my-apache-app -it httpd:2.4 /bin/bash	←☆イメージから新規作成する解釈をされたようで、エラーになった。
docker: Error response from daemon: Conflict. The container name "/my-apache-app" is already in use by container "d6c4785fa6b6ed3798e3ce1710146fdde430c120e91b9987cb6f708284f8fd57". You have to remove (or rename) that container to be able to reuse that name.
See 'docker run --help'.
$ docker container run -it httpd:2.4 /bin/bash	←☆新規作成及びシェルコマンドの実行。
root@089a74840cb7:/usr/local/apache2# date
Sat Oct  9 12:47:43 UTC 2021
root@089a74840cb7:/usr/local/apache2# pwd
/usr/local/apache2
root@089a74840cb7:/usr/local/apache2# ls
bin  build  cgi-bin  conf  error  htdocs  icons  include  logs  modules
root@089a74840cb7:/usr/local/apache2# whoami
root
root@089a74840cb7:/usr/local/apache2# exit
exit
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS                      PORTS     NAMES
089a74840cb7   httpd:2.4   "/bin/bash"          50 seconds ago   Exited (0) 23 seconds ago             amazing_meitner
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   10 hours ago     Exited (0) 4 hours ago                my-apache-app
$
```

既存のコンテナ名でのシェルコマンド実行ははじかれた。
```terminal
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS                   PORTS     NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   10 hours ago   Exited (0) 4 hours ago             my-apache-app
$ docker container run my-apache-app -it httpd:2.4 /bin/bash
Unable to find image 'my-apache-app:latest' locally
docker: Error response from daemon: pull access denied for my-apache-app, repository does not exist or may require 'docker login': denied: requested access to the resource is denied.
See 'docker run --help'.
$
```
エラーの内容も可笑しいな。  
my-apache-appと言う名前のイメージがあるかのようになっている。  
書籍では、"停止中のコンテナでシェルを実行する"とあるが、コンテナが存在しない状態を停止中というようだな・・・。  

</details>

以下、存在するコンテナ稼働中へのシェルコマンド実行(わかりやすく例えるならば、シェルへのログイン)。
```terminal
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS                   PORTS     NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   10 hours ago   Exited (0) 4 hours ago             my-apache-app
$ docker exec -it my-apache-app /bin/bash	←☆コンテナが停止しているためシェルコマンド実行拒否された(この状態では絶対不可？)。
Error response from daemon: Container d6c4785fa6b6ed3798e3ce1710146fdde430c120e91b9987cb6f708284f8fd57 is not running
$ docker container start my-apache-app	←☆コンテナを動かす。
my-apache-app
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS         PORTS                  NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   10 hours ago   Up 5 seconds   0.0.0.0:8080->80/tcp   my-apache-app
$ docker exec -it my-apache-app /bin/bash	←☆シェルコマンド実行成功。
root@d6c4785fa6b6:/usr/local/apache2# pwd
/usr/local/apache2
root@d6c4785fa6b6:/usr/local/apache2# ls
bin  build  cgi-bin  conf  error  htdocs  icons  include  logs	modules
root@d6c4785fa6b6:/usr/local/apache2# exit
exit
$ docker container ls --all	←☆シェルを抜けた場合もコンテナはバックグラウンドで稼働継続している。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS          PORTS                  NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   10 hours ago   Up 32 seconds   0.0.0.0:8080->80/tcp   my-apache-app
$
```

以下、稼働中のコンテナを強制削除。
```terminal
$ docker container ls --all	←☆コンテナが動いている。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS         PORTS                  NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   10 hours ago   Up 7 minutes   0.0.0.0:8080->80/tcp   my-apache-app
$ docker container rm my-apache-app	←☆通常削除するが、エラーになる。
Error response from daemon: You cannot remove a running container d6c4785fa6b6ed3798e3ce1710146fdde430c120e91b9987cb6f708284f8fd57. Stop the container before attempting removal or force remove
$ docker container rm -f my-apache-app	←☆強制削除実施。
my-apache-app
$ docker container ls --all	←☆コンテナ消滅。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$
```

<a name="dockerCloudInfrastructure100004containeronenightonlywoman"></a>
#### 1回限り動かすコンテナの使い方
例えば、リリース用にコンパイルを行う場合に使い捨て用のコンテナを用意するというもの。  
今回[Go言語](https://golang.org)を例に、[イメージ](https://hub.docker.com/_/golang)取得及びそのコンテナを用いる。  

説明書
> $ docker run --rm -v "$PWD":/usr/src/myapp -w /usr/src/myapp golang:1.17 go build -v  
> $ docker run --rm -v "$PWD":/usr/src/myapp -w /usr/src/myapp golang:1.17 make  
> $ docker run --rm -v "$PWD":/usr/src/myapp -w /usr/src/myapp -e GOOS=windows -e GOARCH=386 golang:1.17 go build -v  

他にも作成方法がある。  
とりあえず、以下1つ目のを実行する。  
```terminal
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   42 hours ago   138MB
httpd        latest    be1298ceb0ad   42 hours ago   138MB
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run --rm -v "$PWD":/usr/src/myapp -w /usr/src/myapp golang:1.17 go build -v
Unable to find image 'golang:1.17' locally
1.17: Pulling from library/golang
df5590a8898b: Pull complete
705bb4cb554e: Pull complete
519df5fceacd: Pull complete
ccc287cbeddc: Pull complete
488a7bb840e0: Pull complete
220955445d29: Pull complete
529cb2bb9db3: Pull complete
Digest: sha256:45d45a39258425b0386643efc863b3b3c1481173d64ec6151b18d48b565df9a0
Status: Downloaded newer image for golang:1.17
go: cannot find main module, but found .git/config in /usr/src/myapp
    to create a module there, run:
    go mod init
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
golang       1.17      8e64853afe20   37 hours ago   941MB
httpd        2.4       be1298ceb0ad   42 hours ago   138MB
httpd        latest    be1298ceb0ad   42 hours ago   138MB
$ docker run --rm -v "$PWD":/usr/src/myapp -w /usr/src/myapp golang:1.13 go build -v
Unable to find image 'golang:1.13' locally
1.13: Pulling from library/golang
d6ff36c9ec48: Pull complete
c958d65b3090: Pull complete
edaf0a6b092f: Pull complete
80931cf68816: Pull complete
813643441356: Pull complete
799f41bb59c9: Pull complete
16b5038bccc8: Pull complete
Digest: sha256:8ebb6d5a48deef738381b56b1d4cd33d99a5d608e0d03c5fe8dfa3f68d41a1f8
Status: Downloaded newer image for golang:1.13
can't load package: package .: no Go files in /usr/src/myapp
$
```
ダウンロードが途中で止まることが何度もあるため、そのつど中断させて、再度コマンドを打っている。  
何なの!?  
しかも、コンパイルに失敗するという・・・。
どういうこと!?  

* オプション  
  * **golang:1.17**
    Go言語コンパイラのバージョン1.17コンテナを作成する。
  * `--rm`
    実行完了後にコンテナを消す。
  * `-v "$PWD":/usr/src/myapp`
    ディレクトリのマウント設定。
  * `go build -v`
    **-v**は、Dockerではなく、**go build**のオプション(詳細情報表示)。
  * `-w /usr/src/myapp`
    今回で言う"go build"を実行する作業ディレクトリの指定。

以下、存在するコンテナ一括削除。
```terminal
$ docker container ls --all	←☆コンテナ2種類ある。
CONTAINER ID   IMAGE         COMMAND         CREATED              STATUS                          PORTS     NAMES
dc6675aed3d7   golang:1.17   "go build -v"   5 seconds ago        Exited (1) 3 seconds ago                  great_jones
3251e1af0d2a   golang:1.13   "go build -v"   About a minute ago   Exited (1) About a minute ago             affectionate_maxwell
$ docker image prune	←☆間違えてイメージを消してしまったが、コンテナがあるため、消せなかった。
WARNING! This will remove all dangling images.
Are you sure you want to continue? [y/N] y
Total reclaimed space: 0B
$ docker container prune	←☆コンテナの一括削除実施。
WARNING! This will remove all stopped containers.
Are you sure you want to continue? [y/N] y
Deleted Containers:
dc6675aed3d7081ba8a39b58b1f449721662228308b3664c59bf6a17e12466f9
3251e1af0d2ab59662c3911923648670ebfaac7d697df44f74201952297ca7c2

Total reclaimed space: 0B
$ docker container ls --all	←☆消えている。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker image ls --all	←☆イメージは残ったまま。
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
golang       1.17      8e64853afe20   38 hours ago    941MB
httpd        2.4       be1298ceb0ad   43 hours ago    138MB
httpd        latest    be1298ceb0ad   43 hours ago    138MB
golang       1.13      d6f3656320fe   14 months ago   803MB
$
```

コンパイルできない理由は、そもそもコンパイル対象がないからだった。
```terminal
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
golang       1.17      8e64853afe20   38 hours ago    941MB
httpd        2.4       be1298ceb0ad   43 hours ago    138MB
httpd        latest    be1298ceb0ad   43 hours ago    138MB
golang       1.13      d6f3656320fe   14 months ago   803MB
$ vi hello.go
$ cat hello.go
package main
import "fmt"
func main() {
    fmt.Printf("Hello World.")
    }
$ gofmt -w hello.go
$ cat hello.go
package main

import "fmt"

func main() {
	fmt.Printf("Hello World.")
}
$ docker run --rm -v "$PWD":/usr/src/myapp -w /usr/src/myapp golang:1.17 go build -v	←☆設定ファイルがないからコンパイルに失敗する？
go: cannot find main module, but found .git/config in /usr/src/myapp
    to create a module there, run:
    go mod init
$ ll	←☆なぜかプログラムが作られない。
total 24
-rw-r--r--  1 asakunotomohiro  staff    72 10  9 23:37 hello.go
$ go run hello.go
Hello World.$
$ docker run --rm -v "$PWD":/usr/src/myapp -w /usr/src/myapp golang:1.13 go build -v
_/usr/src/myapp
$ ll
total 3984
-rwxr-xr-x  1 asakunotomohiro  staff  2025601 10  9 23:43 myapp*
-rw-r--r--  1 asakunotomohiro  staff       72 10  9 23:37 hello.go
$ ./myapp	←☆コンパイラのバージョンを落とすことでコンパイルできたが、実行できない。
-bash: ./myapp: cannot execute binary file
$
```


<a id="dockerCloudInfrastructure100003"></a>
### 5分でWebサーバーを起動する

コマンド一覧

以下、コンテナ(`docker container コマンド`)操作コマンド
|コマンド|概要|
|--------|----|
|`start`|コンテナ起動|
|`stop`|コンテナ停止|
|`create`|イメージからコンテナ作成実施。|
|`run`|イメージのダウンロードからのコンテナ作成及びコンテナ起動実施。|
|`rm`|コンテナ削除|
|`exec`|コンテナ内でプログラム実行|
|`ls`|作成コンテナの一覧表示|
|`cp`|コンテナとホスト端末間でファイルコピー|
|`commit`|コンテナをイメージに変換実施。|
Dockerコンテナ起動コマンド：
`docker コマンド 操作 オプション`  
例）
`docker container run -dit --name my-apacheapp -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4`  
※**--name**は、コンテナに名前を付けられるが、重複できない。  
また、`run`コマンドによるイメージ取得は、1回目のみ**Docker Hub**から取得する(2回目以降はダウンロード済みのイメージを取得する？)。  
※第2引数の*container**は省略できる(`docker run -dit 〜`)。  


以下、イメージ(`docker image コマンド`)操作のコマンド
|コマンド|概要|
|--------|----|
|`pull`|[**Docker Hub**](https://hub.docker.com)からイメージのダウンロード|
|`rm`|イメージの削除|
|`ls`|ダウンロードしたイメージ一覧の表示|
|`build`|イメージ作成|


以下、ボリューム(コンテナからマウントするストレージ：`docker volume コマンド`)操作のコマンド
|コマンド|概要|
|--------|----|
|`create`|ボリューム作成|
|`inspect`|ボリューム情報表示|
|`ls`|作成したボリューム一覧の表示|
|`prune`|未マウントボリューム削除|
|`rm`|ボリューム削除|
コマンド例）
`docker create オプション`  
※本来ならば`docker volume create オプション`になる。  
例）
`docker volume create --name testHoge`  
**testHoge**がボリューム名になる。  

<a name="dockerCloudInfrastructure100003volumeoptionmount"></a>
mountオプション様式：
`--mount type=マウント種類.src=マウント元.dst=マウント先`  

ボリューム作成後の[利用](https://matsuand.github.io/docs.docker.jp.onthefly/storage/bind-mounts/)(取り込み)例）
バインドマウント：`--mount type=bind,src=/home/ubuntu/web01data,dst=/usr/local/apache2/htdocs`  
上記と等価：`-v /home/ubuntu/web01data:/usr/local/apache2/htdocs:/usr/local/apache2/htdocs`  

ボリュームマウント：`-v mysqlvolume:/var/lib/mysql`  
上記と等価：`--mount type=volume,src=mysqlvolume,dst=/var/lib/mysql`  

揮発性マウント様式：
`--tmpfs マウント先`  
例）
`--mount type=tmpfs,dst=マウント先`  
※コンテナ破棄により、マウント内容も破棄される(むしろ、端末再起動で消えるように思うが・・・)。  


以下、ネットワーク(`docker network コマンド`)操作のコマンド
|コマンド|概要|
|--------|----|
|`connect`|コンテナをネットワークに接続実施。|
|`disconnect`|コンテナをネットワークから切断実施。|
|`create`|ネットワーク作成|
|`inspect`|ネットワーク情報の表示|
|`ls`|作成済みのネットワーク一覧表示|
|`prune`|コンテナ未接続のネットワーク削除|
|`rm`|ネットワーク削除|

以下、その他コマンド。
|コマンド|概要|
|--------|----|
|`login`|Dockerレジストリログイン|
|`logout`|Dockerレジストリログアウト|
|`search`|Dockerレジストリ検索|
|`version`|Docker関連モジュール群のバージョン情報表示|


<a name="dockerCloudInfrastructure100003containerrun"></a>
#### Dockerコンテナ起動
書式：
`docker コマンド 操作 オプション`  
コマンドの詳細は、[4章](#dockerCloudInfrastructure100004commaandlinereference)で説明。  

起動コマンド例）
`docker run -dit --name my-apache-app -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4`  
**run**と言うのは、`docker image pull`・`docker container create`・`docker container start`の3種類コマンドをまとめたコマンドのこと。  

プロセス確認コマンド：
`docker ps`  

<details><summary>コンテナ取得及び起動</summary>

<details><summary>runコマンドの分解(pull・create・start)</summary>

`docker run -dit --name my-apache-app -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4`  
を分解する。  

```terminal
$ docker container ls --all	←☆コンテナには何もない。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker image ls --all	←☆目的のバージョンのhttpdはない。
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        latest    be1298ceb0ad   31 hours ago   138MB
$ docker pull httpd:2.4	←☆プルにて取得。
2.4: Pulling from library/httpd
Digest: sha256:73d23836348e4cb69d4312abcbd7d951532c935c62d8780ebd25434138794a57
Status: Downloaded newer image for httpd:2.4
docker.io/library/httpd:2.4
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker image ls --all	←☆イメージが取得されている。
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   31 hours ago   138MB	←☆これ。
httpd        latest    be1298ceb0ad   31 hours ago   138MB
$ docker create --name my-apache-app -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4	←☆イメージからコンテナを作成する。
d6c4785fa6b6ed3798e3ce1710146fdde430c120e91b9987cb6f708284f8fd57
$ docker container ls --all	←☆コンテナ作成確認。
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS    PORTS     NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   6 seconds ago   Created             my-apache-app
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   31 hours ago   138MB
httpd        latest    be1298ceb0ad   31 hours ago   138MB
$ docker start my-apache-app	←☆コンテナを走らせる。
my-apache-app
$ docker container ls --all	←☆コンテナの起動が確認できた。
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS         PORTS                  NAMES
d6c4785fa6b6   httpd:2.4   "httpd-foreground"   30 seconds ago   Up 6 seconds   0.0.0.0:8080->80/tcp   my-apache-app
$ docker image ls --all
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        2.4       be1298ceb0ad   31 hours ago   138MB
httpd        latest    be1298ceb0ad   31 hours ago   138MB
$
```

<details><summary>イメージの詳細情報</summary>

保存先は都度変わるようだ。  

```terminal
$ docker image inspect httpd:2.4
[
    {
        "Id": "sha256:be1298ceb0ada15f3e792ca82f1c22564497f2a90747104d821edef0f4c5ec04",
        "RepoTags": [
            "httpd:2.4",
            "httpd:latest"
        ],
        "RepoDigests": [
            "httpd@sha256:73d23836348e4cb69d4312abcbd7d951532c935c62d8780ebd25434138794a57"
        ],
        "Parent": "",
        "Comment": "",
        "Created": "2021-10-07T19:28:01.4677068Z",
        "Container": "65059bcea5dc6bb07c80db5350962f7ffa0e169b884178c1fe9d3f6163a35982",
        "ContainerConfig": {
            "Hostname": "65059bcea5dc",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Tty": false,
            "OpenStdin": false,
            "StdinOnce": false,
            "Env": [
                "PATH=/usr/local/apache2/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "HTTPD_PREFIX=/usr/local/apache2",
                "HTTPD_VERSION=2.4.51",
                "HTTPD_SHA256=20e01d81fecf077690a4439e3969a9b22a09a8d43c525356e863407741b838f4",
                "HTTPD_PATCHES="
            ],
            "Cmd": [
                "/bin/sh",
                "-c",
                "#(nop) ",
                "CMD [\"httpd-foreground\"]"
            ],
            "Image": "sha256:dcf77383a288e9185f1239e4fca77088562f64a973e2c5cdf300194c386b22bd",
            "Volumes": null,
            "WorkingDir": "/usr/local/apache2",
            "Entrypoint": null,
            "OnBuild": null,
            "Labels": {},
            "StopSignal": "SIGWINCH"
        },
        "DockerVersion": "20.10.7",
        "Author": "",
        "Config": {
            "Hostname": "",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Tty": false,
            "OpenStdin": false,
            "StdinOnce": false,
            "Env": [
                "PATH=/usr/local/apache2/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "HTTPD_PREFIX=/usr/local/apache2",
                "HTTPD_VERSION=2.4.51",
                "HTTPD_SHA256=20e01d81fecf077690a4439e3969a9b22a09a8d43c525356e863407741b838f4",
                "HTTPD_PATCHES="
            ],
            "Cmd": [
                "httpd-foreground"
            ],
            "Image": "sha256:dcf77383a288e9185f1239e4fca77088562f64a973e2c5cdf300194c386b22bd",
            "Volumes": null,
            "WorkingDir": "/usr/local/apache2",
            "Entrypoint": null,
            "OnBuild": null,
            "Labels": null,
            "StopSignal": "SIGWINCH"
        },
        "Architecture": "amd64",
        "Os": "linux",
        "Size": 137976250,
        "VirtualSize": 137976250,
        "GraphDriver": {
            "Data": {
                "LowerDir": "/var/lib/docker/overlay2/e04a916d32ebcc1ce0d144f95d56c2154a7ecd1ff01017b009702d9855e774ff/diff:/var/lib/docker/overlay2/53c33a0cc3e660ce0b94fe0855719fe99628d20e29d969d69c4ffdfa8d5fac82/diff:/var/lib/docker/overlay2/1f71a9c177917cb707a11bb5e1d4e5689c90b730cddadc614b023cab1fa12bd4/diff:/var/lib/docker/overlay2/8974b259b6c004b5ffd5f6e7aaea7f2cd4a1a608a5b54cebad1b558bb8d43f4e/diff",
                "MergedDir": "/var/lib/docker/overlay2/a0e058774883b9c4006fe65e1cc5ae5caa24019855e098b89034ec5947f026a4/merged",
                "UpperDir": "/var/lib/docker/overlay2/a0e058774883b9c4006fe65e1cc5ae5caa24019855e098b89034ec5947f026a4/diff",
                "WorkDir": "/var/lib/docker/overlay2/a0e058774883b9c4006fe65e1cc5ae5caa24019855e098b89034ec5947f026a4/work"
            },
            "Name": "overlay2"
        },
        "RootFS": {
            "Type": "layers",
            "Layers": [
                "sha256:476baebdfbf7a68c50e979971fcd47d799d1b194bcf1f03c1c979e9262bcd364",
                "sha256:f78c692f3e8a56b7c25ed2f812d99807c74a0e0bbe70e167d265676def264e3a",
                "sha256:5a4dfe5de0fd98040778ff8feaeef07fc875a3de432e734610a1d030b11a1d89",
                "sha256:7324f7395c47bde307fcfd851add992f92373ec355238d203192e84cf78eb2dc",
                "sha256:06ddac1e4749bee37bc20cae9e911ef07130fb58bf97946e0f6a20e577ce0ba4"
            ]
        },
        "Metadata": {
            "LastTagTime": "0001-01-01T00:00:00Z"
        }
    }
]
$
```

以下、**Docker Engine**をインストールした場合にキャッシュされるPath。
```terminal
$ ll /var/lib/
total 0
drwx------  2 _postfix  wheel  64  8 18  2018 postfix/
$
```
今回の環境構築で私が利用したのは[Docker Desktop](#dockerCloudInfrastructure100001)なので、ここにキャッシュはない。  
ならば、どこにある？  

</details>

</details>

[イメージ](https://hub.docker.com/_/httpd)の取得は、**Docker Hub**などのレジストリから取得する。  

イメージを取得後に、コンテナとして作成し、それを起動するという認識で合っているのだろうか。  
要は、イメージが大本であり、取得しているため、変更することが出来ず、変更する場合は、新たなイメージを作成することになり、イメージを起動することは出来ないと言う感じなのかな。  
イメージを使う場合、コンテナという実体化に変換する必要があるのだろう。  
要は、普通に使う分にはイメージに手が入ることはなく、コンテナをいじくることで、他に影響を及ばさないようにしているってことだな。  
そして、イメージは不変と言うことで、そのイメージを元にコンテナを複数作成できるとも言えるわけか。  

1回本を読んだだけでは理解できないな。  
**イメージ**って・・・もう少し言葉があっただろうに・・・なぜに、想像することが実体として使うことになり、しかも、イメージをそのまま実体化させることが出来ずにイメージとして使うことになるという・・・混乱するよ。  
しかも、私の持っている本ではAWSを使うため、**index.html**をAWS上で作るようで、どうやってローカル上で作って配置すれば良いのか分からない。  
困った。  

```terminal
$ docker ps --all	←☆何もコンテナがない確認。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run -dit --name my-apacheapp -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4	←☆コンテナ取得・起動。
Unable to find image 'httpd:2.4' locally
2.4: Pulling from library/httpd
07aded7c29c6: Pull complete
05bb40c8f148: Pull complete
0827b74117da: Pull complete
6fdb4ffeaccd: Pull complete
91182adb0e79: Pull complete
Digest: sha256:b73a8591d3f1f170568b501ce645dc900f8f1c4c697fbc2420cae3502ab5e02c
Status: Downloaded newer image for httpd:2.4
8c672719db67afe50f8bb0b581dffbd7b825dc823448bd187eda2b990cf5f8a6
$ docker ps	←☆コンテナ起動完了(**STATUS**が**Up**になっている)。
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8080->80/tcp   my-apacheapp
$ docker ps --all
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8080->80/tcp   my-apacheapp
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8080->80/tcp   my-apacheapp
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8080->80/tcp   my-apacheapp
$
```
ステータス確認は上記どのコマンドでも問題ない。  

</details>

<a name="dockerCloudInfrastructure100003containerexec"></a>
自作ファイルの配置
置き場所確認コマンド例）
`docker exec -it コンテナ名 /bin/bash`  
これでコンテナにログインできるようだ。  
**bash**を変更できるという予想をしているのだが、あっているか？  

アパッチに限定されることではあるが、
コンテナへの配置コマンド例）
`docker container cp 配置したいファイル名 コンテナ名:/usr/local/apache2/htdocs`  

<details><summary>コンテナへのファイル配置</summary>

```terminal
$ docker ps
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS        PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   22 hours ago   Up 22 hours   0.0.0.0:8080->80/tcp   my-apacheapp
$ vi index.html	←☆配置ファイルの作成。
$ ls -1 /usr/local/	←☆ローカル上には配置した居場所がない。
ActivePerl-5.26
Caskroom
Cellar
Frameworks
Homebrew
bin
etc
go
include
lib
opt
sbin
share
var
$ docker exec -it my-apacheapp /bin/bash	←☆配置場所の確認。
root@8c672719db67:/usr/local/apache2# pwd
/usr/local/apache2
root@8c672719db67:/usr/local/apache2# ls
bin  build  cgi-bin  conf  error  htdocs  icons  include  logs  modules
root@8c672719db67:/usr/local/apache2# cd htdocs/
root@8c672719db67:/usr/local/apache2/htdocs# pwd
/usr/local/apache2/htdocs
root@8c672719db67:/usr/local/apache2/htdocs# ls -1
'Godot'$'\350\250\200\350\252\236'
README.md
'Rust'$'\350\250\200\350\252\236'
index.html
'vimScript'$'\350\250\200\350\252\236'
''$'\343\201\262\343\201\252\345\275\242'
''$'\344\273\256\346\203\263\347\222\260\345\242\203'
root@8c672719db67:/usr/local/apache2/htdocs# exit
exit
$ docker container cp index.html my-apacheapp:/usr/local/apache2/htdocs	←☆配置実行。
$ docker exec -it my-apacheapp /bin/bash	←☆コピーされている。
root@8c672719db67:/usr/local/apache2# cd htdocs/
root@8c672719db67:/usr/local/apache2/htdocs# ls -1
'Godot'$'\350\250\200\350\252\236'
README.md
'Rust'$'\350\250\200\350\252\236'
index.html	←☆これ。
'vimScript'$'\350\250\200\350\252\236'
''$'\343\201\262\343\201\252\345\275\242'
''$'\344\273\256\346\203\263\347\222\260\345\242\203'
root@8c672719db67:/usr/local/apache2/htdocs# cat index.html
<html>
<body>
<div>Hello Container</div>
</body>
</html>
root@8c672719db67:/usr/local/apache2/htdocs# exit
exit
$
```

</details>

コンテナへの配置完了後、<http://localhost:8080>をブラウザで開くことにより、ファイル内容が表示される。  


<a name="dockerCloudInfrastructure100003containerstop"></a>
停止コマンド様式：
`docker stop [コンテナID]`  

<details><summary>コンテナの停止</summary>

停止コマンド例）
`docker stop my-apache-app`  
※コンテナIDには、上記プロセスコマンドで確認したプロセスID(コンテナID)を当てはめることもできる。  
停止した後は、もう一度プロセス確認を行い、本当にプロセスが止まっているかを確かめる必要がある。  

```terminaal
$ docker container ls --all	←☆ステータス確認(**Up**)。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS        PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   23 hours ago   Up 23 hours   0.0.0.0:8080->80/tcp   my-apacheapp
$ docker stop my-apacheapp	←☆停止。
my-apacheapp
$ docker container ls --all	←☆ステータス確認(**Exited**)。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS                     PORTS     NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   23 hours ago   Exited (0) 4 seconds ago             my-apacheapp
$
```

</details>

<a name="dockerCloudInfrastructure100003containerstart"></a>
コンテナ再開例）
`docker start my-apache-app`  
<details><summary>コンテナの再開(起動)</summary>

```terminal
$ docker container ls --all	←☆プロセス確認(Exited：停止している)。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS                      PORTS     NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   23 hours ago   Exited (0) 36 minutes ago             my-apacheapp
$ docker container start my-apacheapp	←☆コンテナ起動実施。
my-apacheapp
$ docker container ls --all	←☆プロセス確認(Up：動いている)。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS         PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   23 hours ago   Up 3 seconds   0.0.0.0:8080->80/tcp   my-apacheapp
$
```

</details>

<a name="dockerCloudInfrastructure100003containerlogs"></a>
ログの確認例）
`docker logs my-apache-app`  
<details><summary>実行ログの表示</summary>

今回の場合、アパッチのアクセスログが表示される。  
そんなものらしい(httpdイメージの構成上の問題のようだ)。  

```terminal
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS          PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   24 hours ago   Up 17 minutes   0.0.0.0:8080->80/tcp   my-apacheapp
$ docker container logs my-apacheapp	←☆ログの確認。
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
[Thu Oct 07 14:51:11.463370 2021] [mpm_event:notice] [pid 1:tid 140057066185856] AH00489: Apache/2.4.50 (Unix) configured -- resuming normal operations
[Thu Oct 07 14:51:11.463873 2021] [core:notice] [pid 1:tid 140057066185856] AH00094: Command line: 'httpd -D FOREGROUND'
172.17.0.1 - - [08/Oct/2021:13:15:36 +0000] "GET / HTTP/1.1" 200 57
[Fri Oct 08 13:43:43.418007 2021] [mpm_event:notice] [pid 1:tid 140057066185856] AH00492: caught SIGWINCH, shutting down gracefully
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
[Fri Oct 08 14:20:57.954158 2021] [mpm_event:notice] [pid 1:tid 140338510853248] AH00489: Apache/2.4.50 (Unix) configured -- resuming normal operations
[Fri Oct 08 14:20:57.955698 2021] [core:notice] [pid 1:tid 140338510853248] AH00094: Command line: 'httpd -D FOREGROUND'
172.17.0.1 - - [08/Oct/2021:14:21:08 +0000] "GET / HTTP/1.1" 200 617
172.17.0.1 - - [08/Oct/2021:14:21:20 +0000] "GET / HTTP/1.1" 200 617
$
```
このログは見せて良い物なのか!?  

ちなみに、コンテナの起動有無は関係ない。  
```terminal
$ docker container stop my-apacheapp
my-apacheapp
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS                     PORTS     NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   24 hours ago   Exited (0) 3 seconds ago             my-apacheapp
$ docker container logs my-apacheapp
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
[Thu Oct 07 14:51:11.463370 2021] [mpm_event:notice] [pid 1:tid 140057066185856] AH00489: Apache/2.4.50 (Unix) configured -- resuming normal operations
[Thu Oct 07 14:51:11.463873 2021] [core:notice] [pid 1:tid 140057066185856] AH00094: Command line: 'httpd -D FOREGROUND'
172.17.0.1 - - [08/Oct/2021:13:15:36 +0000] "GET / HTTP/1.1" 200 57
[Fri Oct 08 13:43:43.418007 2021] [mpm_event:notice] [pid 1:tid 140057066185856] AH00492: caught SIGWINCH, shutting down gracefully
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
AH00558: httpd: Could not reliably determine the server's fully qualified domain name, using 172.17.0.2. Set the 'ServerName' directive globally to suppress this message
[Fri Oct 08 14:20:57.954158 2021] [mpm_event:notice] [pid 1:tid 140338510853248] AH00489: Apache/2.4.50 (Unix) configured -- resuming normal operations
[Fri Oct 08 14:20:57.955698 2021] [core:notice] [pid 1:tid 140338510853248] AH00094: Command line: 'httpd -D FOREGROUND'
172.17.0.1 - - [08/Oct/2021:14:21:08 +0000] "GET / HTTP/1.1" 200 617
172.17.0.1 - - [08/Oct/2021:14:21:20 +0000] "GET / HTTP/1.1" 200 617
[Fri Oct 08 14:43:41.621243 2021] [mpm_event:notice] [pid 1:tid 140338510853248] AH00492: caught SIGWINCH, shutting down gracefully
$
```

</details>

<a name="dockerCloudInfrastructure100003containerrm"></a>
コンテナ破棄(削除)例）
`docker stop my-apache-app`  
`docker rm my-apache-app`  
`docker ps -a`  
流れとして、
1. コンテナを止める。
1. コンテナを消す。
1. コンテナ存在確認(オプション`-a`を付けることで停止コンテナも確認できる)。
をすることで、物理的に消すことができる。  
<details><summary>コンテナの削除(破棄)</summary>

今回はコンテナの削除を行う([イメージ削除](#dockerCloudInfrastructure100003imagerm)ではない)。  

```terminal
$ docker container ls --all	←☆起動している。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS         PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   24 hours ago   Up 8 seconds   0.0.0.0:8080->80/tcp   my-apacheapp
$ docker container rm my-apacheapp	←☆起動している状態で削除するが、エラーになる。
Error response from daemon: You cannot remove a running container 8c672719db67afe50f8bb0b581dffbd7b825dc823448bd187eda2b990cf5f8a6. Stop the container before attempting removal or force remove
$ docker container ls --all	←☆起動中・・・。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS          PORTS                  NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   24 hours ago   Up 23 seconds   0.0.0.0:8080->80/tcp   my-apacheapp
$ docker container stop my-apacheapp	←☆コンテナ稼働停止。
my-apacheapp
$ docker container ls --all	←☆停止を確認する。
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS                     PORTS     NAMES
8c672719db67   httpd:2.4   "httpd-foreground"   24 hours ago   Exited (0) 5 seconds ago             my-apacheapp
$ docker container rm my-apacheapp	←☆削除実施(成功)。
my-apacheapp
$ docker container ls --all	←☆コンテナがなくなっている。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$
```
コンテナが無くなった場合もイメージは消えていないため、いつでもいくらでも作成できる(設定などはイチからになるが・・・)。  

</details>

<a name="dockerCloudInfrastructure100003imagerm"></a>
#### イメージ破棄
コンテナの削除ではなく、コンテナに入っているイメージを消す。  

[上記](#dockerCloudInfrastructure100003containerrun)でコンテナを起動したが、このときの末尾に付けている`httpd:2.4`は、**httpd**というイメージの**2.4**と言うバージョンでコンテナを起動していると言うこと。  
`docker run -dit --name my-apache-app -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4`  
この末尾を`rm`コマンドの引数に渡す。  

個々のイメージ確認コマンド：
`docker image ls`  

イメージの削除コマンド：
`docker image rm`  
上記起動時に使う例をイメージ削除例に使う。  
`docker image rm httpd:2.4`  

<details><summary>イメージの削除(破棄)</summary>

今回は[コンテナ](#dockerCloudInfrastructure100003containerrm)ではなくイメージなので気をつけること。  

```terminal
$ docker container ls --all	←☆コンテナが動いている。
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS     NAMES
9ab3f91b380a   httpd:2.4   "httpd-foreground"   13 seconds ago   Up 12 seconds   80/tcp    charming_mendeleev
$ docker image ls	←☆取得したイメージの確認。
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        latest    be1298ceb0ad   20 hours ago   138MB
httpd        2.4       bc9d3c5a7455   2 days ago     138MB	←☆これを削除予定(Tagに数字があるのはバージョンを示している)。
$ docker image rm httpd:2.4	←☆イメージの削除(TAG部分に"latest"の記載をしていれば、`rm httpd`のみで消える)。
Error response from daemon: conflict: unable to remove repository reference "httpd:2.4" (must force) - container 9ab3f91b380a is using its referenced image bc9d3c5a7455
$ docker container stop charming_mendeleev	←☆イメージ削除失敗により、稼働コンテナを停止する。
charming_mendeleev
$ docker container ls --all
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS                     PORTS     NAMES
9ab3f91b380a   httpd:2.4   "httpd-foreground"   2 minutes ago   Exited (0) 5 seconds ago             charming_mendeleev
$ docker image rm httpd:2.4	←☆改めてイメージを削除する(それでもエラーになる)。
Error response from daemon: conflict: unable to remove repository reference "httpd:2.4" (must force) - container 9ab3f91b380a is using its referenced image bc9d3c5a7455
$ docker container rm charming_mendeleev	←☆動いていないコンテナだったが、削除する。
charming_mendeleev
$ docker container ls --all	←☆コンテナはローカル上にない。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker image ls	←☆改めてイメージ確認。
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        latest    be1298ceb0ad   20 hours ago   138MB
httpd        2.4       bc9d3c5a7455   2 days ago     138MB
$ docker image rm httpd:2.4	←☆再度イメージの削除実施。
Untagged: httpd:2.4
Untagged: httpd@sha256:b73a8591d3f1f170568b501ce645dc900f8f1c4c697fbc2420cae3502ab5e02c
Deleted: sha256:bc9d3c5a7455df2d13d9093f31aaeda04adf4726b2f8a462f4669e9b67330c79
Deleted: sha256:27ce2d39825feffcf3315487df9c45ef1e6e6f8f9c7734de9735ceca500fb0e7
Deleted: sha256:205cf7fc9d6e372526f5c1af849678eebeb423a9cf201d092b481b36f677622b
$ docker image ls	←☆目的のイメージが消えていることを確認。
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
httpd        latest    be1298ceb0ad   20 hours ago   138MB
$
```

</details>

また、起動時の末尾に`httpd:2.4`を付けたが、`httpd`だけの場合、削除も`httpd`になる。  
`docker run -dit --name my-apache-app -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd`  
`docker image rm httpd`  



<a id="dockerCloudInfrastructure100002"></a>
### Dockerを利用できるサーバーを作る
AWS([アマゾン ウェブ サービス](https://aws.amazon.com/jp/what-is-aws/?nc1=f_cc))を利用する必要があるようだ。  
[金かかる](https://aws.amazon.com/jp/free/?all-free-tier.sort-by=item.additionalFields.SortRank&all-free-tier.sort-order=asc&awsf.Free%20Tier%20Types=*all&awsf.Free%20Tier%20Categories=*all)よね・・・。  
怖くて利用できないよ。  


<details><summary>ハローワールド試運転</summary>

再度インストールしたときに、ソフトウェア画面に`docker run -d -p 80:80 docker/getting-started`のコマンドが表示されたため、実行した。
```terminal
$ docker run -d -p 80:80 docker/getting-started
Unable to find image 'docker/getting-started:latest' locally
latest: Pulling from docker/getting-started
540db60ca938: Pull complete
0ae30075c5da: Pull complete
9da81141e74e: Pull complete
b2e41dd2ded0: Pull complete
7f40e809fb2d: Pull complete
758848c48411: Pull complete
23ded5c3e3fe: Pull complete
38a847d4d941: Pull complete
Digest: sha256:10555bb0c50e13fc4dd965ddb5f00e948ffa53c13ff15dcdc85b7ab65e1f240b
Status: Downloaded newer image for docker/getting-started:latest
fd6eccf949f1200940e4bd39f6bc959ece69f0cb3d907616923ef7a60a733e6c
$ echo $?
0
$ docker --version
Docker version 20.10.8, build 3967b7d
$ docker-compose --version
docker-compose version 1.29.2, build 5becea4c
$ docker-machine --version	←☆なぜにない？
-bash: docker-machine: command not found
$ docker ps --all	←☆コンテナ起動確認。
CONTAINER ID   IMAGE                    COMMAND                  CREATED         STATUS         PORTS                               NAMES
fd6eccf949f1   docker/getting-started   "/docker-entrypoint.…"   7 minutes ago   Up 7 minutes   0.0.0.0:80->80/tcp, :::80->80/tcp   interesting_lewin
$
```
これでコンテナが立ち上がったとのことだが、どういう意味？  

一応ブラウザで<http://localhost/>を打ち込むことで、チュートリアルなるものが開いた。  

#### Hello World取得及び起動。
よく分からないが、チュートリアル通りに取得した。
```terminal
$ docker run hello-world
Unable to find image 'hello-world:latest' locally
latest: Pulling from library/hello-world
2db29710123e: Pull complete
Digest: sha256:9ade9cc2e26189a19c2e8854b9c8f1e14829b51c55a630ee675a5a9540ef6ccf
Status: Downloaded newer image for hello-world:latest

Hello from Docker!
This message shows that your installation appears to be working correctly.

To generate this message, Docker took the following steps:
 1. The Docker client contacted the Docker daemon.
 2. The Docker daemon pulled the "hello-world" image from the Docker Hub.
    (amd64)
 3. The Docker daemon created a new container from that image which runs the
    executable that produces the output you are currently reading.
 4. The Docker daemon streamed that output to the Docker client, which sent it
    to your terminal.

To try something more ambitious, you can run an Ubuntu container with:
 $ docker run -it ubuntu bash

Share images, automate workflows, and more with a free Docker ID:
 https://hub.docker.com/

For more examples and ideas, visit:
 https://docs.docker.com/get-started/

$ docker container ls --all
CONTAINER ID   IMAGE         COMMAND    CREATED              STATUS                          PORTS     NAMES
96ec0971940e   hello-world   "/hello"   About a minute ago   Exited (0) About a minute ago             practical_wescoff
$ docker ps --all
CONTAINER ID   IMAGE         COMMAND    CREATED          STATUS                      PORTS     NAMES
96ec0971940e   hello-world   "/hello"   29 seconds ago   Exited (0) 28 seconds ago             practical_wescoff
$
```
取り合えず、**hello-world**のプロセスが立ち上がっているのは確認できた。  

コンテナの確認。
```terminal
$ docker container ls --all	←☆コンテナの起動確認。
CONTAINER ID   IMAGE         COMMAND    CREATED         STATUS                     PORTS     NAMES
96ec0971940e   hello-world   "/hello"   2 minutes ago   Exited (0) 2 minutes ago             practical_wescoff
$ docker ps --all	←☆プロセス確認だが、コンテナの起動確認と同じ。
CONTAINER ID   IMAGE         COMMAND    CREATED         STATUS                     PORTS     NAMES
96ec0971940e   hello-world   "/hello"   2 minutes ago   Exited (0) 2 minutes ago             practical_wescoff
$
```
コンテナの起動確認。  


#### Hello World終了。
なぜか終了できない。
```terminal
$ docker container stop practical_wescoff	←☆停止。
practical_wescoff
$ docker ps --all
CONTAINER ID   IMAGE         COMMAND    CREATED         STATUS                     PORTS     NAMES
96ec0971940e   hello-world   "/hello"   4 minutes ago   Exited (0) 4 minutes ago             practical_wescoff
$ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$
```
終了したのだが、**--all**オプションを付けた場合、判断できない。  


#### Hello World削除
削除は成功したが、終了させるたびに削除するのでは、効率が悪いというか何というか・・・起動するたびに取得する必要がでてくるわけで、使い物にならないぞ、ドッカー。
```terminal
$ docker ps --all
CONTAINER ID   IMAGE                    COMMAND                  CREATED          STATUS                     PORTS                               NAMES
af896539e832   hello-world              "/hello"                 6 minutes ago    Exited (0) 6 minutes ago                                       competent_tereshkova
fd6eccf949f1   docker/getting-started   "/docker-entrypoint.…"   32 minutes ago   Up 32 minutes              0.0.0.0:80->80/tcp, :::80->80/tcp   interesting_lewin
$ docker rm af896539e832
af896539e832
$ docker ps --all	←☆ハローワールドが消えている。
CONTAINER ID   IMAGE                    COMMAND                  CREATED          STATUS          PORTS                               NAMES
fd6eccf949f1   docker/getting-started   "/docker-entrypoint.…"   32 minutes ago   Up 32 minutes   0.0.0.0:80->80/tcp, :::80->80/tcp   interesting_lewin
$
```
もしかして、常駐するものではないからそもそも起動していないとか？  
だからステータスがエグジットになっていた？  

</details>


#### 公式の解説
[導入ガイドのPDF](http://docker.jp/PDF/docker-getting-started-guide-for-mac.pdf)  


<a id="dockerCloudInfrastructure100001"></a>
### コンテナの仕組みと利点
コンテナ単位で仮想環境を作成する。  
コンテナに入っているのがコンテナになる元ネタになる。  
その元ネタというのがイメージと呼ばれる基本コマンドやライブラリ構成になる。  

例えば、イメージには、アプリケーション・フレームワーク・ライブラリなどをひとかたまりにした環境がある。  
その環境をコンテナに格納することで、仮想環境ができあがる。  
ってこと？  

このイメージは、Docker社が運営している[**Docker Hub**](https://docs.docker.jp/docker-hub/overview.html)から取得できる。  
また、このイメージを管理しているサーバを[**Docker レジストリ**](https://github.com/distribution/distribution)と言う。  

* 環境構築までの流れ  
  ※Docker Engine上でコンテナが動く。  
  1. Dockerレジストリ(Docker Hub)からイメージ取得  
  1. 取得したイメージからDockerコンテナを作成する。  
     運用しているときにコンテナを消すことはあるかもしれないが、それでイメージが消えることはない。  
  1. ※ここ以降、手を加える前提になる(アプリケーション入りとなしがあり、手を加える前提ならばなしから始める)。  
  1. 作成したコンテナに手を加える。  
  1. 手を加えたコンテナからイメージを作成する。  
     ※イメージ作成には、**Dockerfile**を修正するのであり、コンテナ(?)に直接手を加えるのではない。  
  1. 手を入れた後のイメージを配布などする。  

※基本的に、DockerはLinux上で動く(**Docker Engine**導入済み)。  
Linuxが存在しないOSでは動かせないが、**Docker Desktop**の導入により、動かすことが出来るようになる。  
その理由は、その内部にLinuxカーネルが含まれているため。  
そのため、Linuxアプリケーションを動かすための仕組みであり、LinuxOS以外でしか動かないソフトウェアは当然動かせない。  
また、古いWindowsの場合は、**Docker Toolbox**のみサポートしている(Hyper-Vが必要なため、Docker Desktopが動かない)。  
この問題は、時間が解決するようだ(Windows側が対応する)。  


<a id="memo1999"></a>
### 個人メモ


* 金銭  
DockerHubに登録する場合、公開と非公開を選べる。  
このとき、非公開の登録が2個目以降の場合、有料になる。  

* 通常利用  
  1コンテナに1アプリケーション運用が基本になる。  
  そのときの繰り替えに[**Docker Compose**](https://docs.docker.jp/compose/toc.html)を使う？  
  * 思惑。  
    個人的には、1コンテナのに、私がやりたいことを実現するアプリケーションをすべて詰め込もうと思い、一足飛びにイメージ作成方法を調べていたのだが・・・思惑とズレた？  
    それともイメージとコンテナは違う？  
    そんなわけないよね。  


---
## 書籍：2冊目

<a id=""></a>
### 目次

<a id="memo1999"></a>
### 個人メモ


---
ーーー 最終行 ーーー
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
