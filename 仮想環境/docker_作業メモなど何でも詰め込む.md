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


<a id="dockerCloudInfrastructure100004"></a>
### Dockerの基本操作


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

起動コマンド例）
`docker run -dit --name my-apache-app -p 8080:80 -v "$PWD":/usr/local/apache2/htdocs/ httpd:2.4`  
**run**と言うのは、`docker image pull`・`docker container create`・`docker container start`の3種類コマンドをまとめたコマンドのこと。  

プロセス確認コマンド：
`docker ps`  

<details><summary>コンテナ取得及び起動</summary>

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

ちなみに、<http://localhost:8080>でブラウザ確認したときに、
```html
Index of /

.DS_Store
.git/
Godotè¨€èªž/
README.md
Rustè¨€èªž/
vimScriptè¨€èªž/
ã²ãªå½¢/
ä»®æƒ³ç’°å¢ƒ/
```
が表示された。  
やばいよね・・・。  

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


---
## 書籍：2冊目

<a id=""></a>
### 目次

<a id="memo1999"></a>
### 個人メモ


---
ーーー 最終行 ーーー
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
