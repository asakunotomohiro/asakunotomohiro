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


<a name="memo99999maxconcurrentdownloads"></a>
### Pullなどのイメージ取得が途中で止まるのを解消したい。

以下、失敗。
```terminal
$ pwd
/Applications/Docker.app/Contents/Resources
$ ll
total 15216
-rw-r--r--   1 asakunotomohiro  admin    30125 10 14 22:24 NPSWindow.nib
-rw-r--r--   1 asakunotomohiro  admin  1891248 10 14 22:24 Assets.car
drwxr-xr-x   5 asakunotomohiro  admin      160  9 29 15:29 cli-plugins/
drwxr-xr-x   8 asakunotomohiro  admin      256  9 29 15:29 etc/
drwxr-xr-x   4 asakunotomohiro  admin      128  9 29 15:29 lib/
-rw-r--r--@  1 asakunotomohiro  admin     2237  9 29 15:29 linux-daemon-options.json	←☆これ。
drwxr-xr-x   7 asakunotomohiro  admin      224  9 29 15:29 linuxkit/
drwxr-xr-x   3 asakunotomohiro  admin       96  9 29 15:29 snyk/
-rw-r--r--   1 asakunotomohiro  admin   239807  9 29 15:29 AppIcon.icns
drwxr-xr-x   5 asakunotomohiro  admin      160  9 29 15:29 Base.lproj/
-rw-r--r--   1 asakunotomohiro  admin    35895  9 29 15:29 LICENSE.rtf
-rw-r--r--   1 asakunotomohiro  admin    15037  9 29 15:29 Login2FAWindow.nib
-rw-r--r--   1 asakunotomohiro  admin    13343  9 29 15:29 LoginWindow.nib
-rw-r--r--   1 asakunotomohiro  admin  5260326  9 29 15:29 OSS-LICENSES
-rw-r--r--   1 asakunotomohiro  admin     8403  9 29 15:29 WizardMessageGeneric.nib
-rw-r--r--   1 asakunotomohiro  admin     2160  9 29 15:29 WizardWindow.nib
drwxr-xr-x  13 asakunotomohiro  admin      416  9 29 15:29 bin/
$ cat linux-daemon-options.json | grep max-concurrent-downloads
    "max-concurrent-downloads": 3,
$ vi linux-daemon-options.json
$ cat linux-daemon-options.json | grep max-concurrent-downloads
    "max-concurrent-downloads": 1,
$
```
失敗した。
設定が反映されない。  

Mac用DockerDesktop上からの設定
以下、変更前。
```text
{
  "features": {
    "buildkit": true
  },
  "experimental": false,
  "builder": {
    "gc": {
      "enabled": true,
      "defaultKeepStorage": "20GB"
    }
  }
}
```

以下、変更後。
```text
{
  "features": {
    "buildkit": true
  },
  "max-concurrent-downloads": 1,	←☆この行を追加した。
  "experimental": false,
  "builder": {
    "gc": {
      "enabled": true,
      "defaultKeepStorage": "20GB"
    }
  }
}
```
その結果、同時ダウンロード数は1になって、反映されているのを確認したが、相変わらずダウンロードが途中で止まるため、他のことが原因で、今回のことは意味の無いことだった。  
ぬぅ。  
逆に`"max-concurrent-downloads": 50,`にした・・・だめだった。  

唯一の解決方法は、ウィルス対策ソフトを無効化したら成功したと言うこと・・・この数時間を返して欲しい。  
[busybox](https://hub.docker.com/_/busybox)
[centos](https://hub.docker.com/_/centos)
[debian](https://hub.docker.com/_/debian)
[gcc](https://hub.docker.com/_/gcc)
[golang](https://hub.docker.com/_/golang)
[httpd](https://hub.docker.com/_/httpd)
[mariadb](https://hub.docker.com/_/mariadb)
[mongo](https://hub.docker.com/_/mongo)
[mysql](https://hub.docker.com/_/mysql)
[openjdk](https://hub.docker.com/_/openjdk)
[perl](https://hub.docker.com/_/perl)
[postgres](https://hub.docker.com/_/postgres)
[python](https://hub.docker.com/_/python)
[ruby](https://hub.docker.com/_/ruby)
[rust](https://hub.docker.com/_/rust)
[tomcat](https://hub.docker.com/_/tomcat)
[ubuntu](https://hub.docker.com/_/ubuntu)
~~[opensuse](https://hub.docker.com/_/opensuse)~~

```terminal
$ docker pull wordpress	←☆ワードプレス。
Using default tag: latest
latest: Pulling from library/wordpress
7d63c13d9b9b: Pull complete
24b15dfd3cfa: Pull complete
64625c2e355f: Pull complete
275a8dd8f358: Pull complete
eb1c8ccc797a: Pull complete
0aaf98f0c33a: Pull complete
e6e7c544c3e3: Pull complete
6049112f6ab8: Pull complete
cb4370ac6241: Pull complete
94b9953d7180: Pull complete
82cadcac0b61: Pull complete
bbffe31ba123: Pull complete
79a925de8e81: Pull complete
ca5ebfc3add0: Pull complete
e2e96c952e5e: Pull complete
1ba5d4264b43: Pull complete
984a9b538f60: Pull complete
a6c1c45892e9: Pull complete
f68efc5b47ce: Pull complete
d8d859969c01: Pull complete
65ca59e39a7e: Pull complete
Digest: sha256:a80cbb45d7ced22564434104439b721bf41c20e54c05db5308a8c78ee34d5a66
Status: Downloaded newer image for wordpress:latest
docker.io/library/wordpress:latest
$ docker pull python	←☆パイソン
Using default tag: latest
latest: Pulling from library/python
bb7d5a84853b: Pull complete
f02b617c6a8c: Pull complete
d32e17419b7e: Pull complete
c9d2d81226a4: Pull complete
3c24ae8b6604: Pull complete
8a4322d1621d: Pull complete
2412fd0e5000: Pull complete
0c700e8025db: Pull complete
6e1cb03c0153: Pull complete
Digest: sha256:d0075399d5663b0d8619d0260dddccee7b2ee8e6c66be441ba088607d3cc7e05
Status: Downloaded newer image for python:latest
docker.io/library/python:latest
$ docker pull golang	←☆ゴー
Using default tag: latest
latest: Pulling from library/golang
bb7d5a84853b: Already exists
f02b617c6a8c: Already exists
d32e17419b7e: Already exists
c9d2d81226a4: Already exists
7bd370e02e50: Pull complete
d51542c3a854: Pull complete
a7be4545b9d7: Pull complete
Digest: sha256:124966f5d54a41317ee81ccfe5f849d4f0deef4ed3c5c32c20be855c51c15027
Status: Downloaded newer image for golang:latest
docker.io/library/golang:latest
$ docker pull perl	←☆パール
Using default tag: latest
latest: Pulling from library/perl
07471e81507f: Pull complete
c6cef1aa2170: Pull complete
13a51f13be8e: Pull complete
def39d67a1a7: Pull complete
a8367252e08e: Pull complete
2e88f25c42fc: Pull complete
d0d8acbb95eb: Pull complete
Digest: sha256:5a36534ad4ee3229500ee17639db2b546f3dbf48dfdbd56b553447b63fb3a33b
Status: Downloaded newer image for perl:latest
docker.io/library/perl:latest
$ docker pull openjdk	←☆オープンジャバ
Using default tag: latest
latest: Pulling from library/openjdk
58c4eaffce77: Pull complete
e6a22c806ee8: Pull complete
4a88e5590ad1: Pull complete
Digest: sha256:26ba405e50bea674fcab934c209e001c28e3da22a8678eabc73544655ff26734
Status: Downloaded newer image for openjdk:latest
docker.io/library/openjdk:latest
$ docker pull rust	←☆ラスト
Using default tag: latest
latest: Pulling from library/rust
bb7d5a84853b: Already exists
f02b617c6a8c: Already exists
d32e17419b7e: Already exists
c9d2d81226a4: Already exists
3c24ae8b6604: Already exists
f64e18715287: Pull complete
Digest: sha256:ad035009b0e1633dc85e7bdd5dc0a761f7f1bd93730b0c4027c5c9cec33ee693
Status: Downloaded newer image for rust:latest
docker.io/library/rust:latest
$ docker pull ruby	←☆ルビー
Using default tag: latest
latest: Pulling from library/ruby
bb7d5a84853b: Already exists
f02b617c6a8c: Already exists
d32e17419b7e: Already exists
c9d2d81226a4: Already exists
3c24ae8b6604: Already exists
0746d5733312: Pull complete
2cfcc1a5f148: Pull complete
192717d51e95: Pull complete
Digest: sha256:179ae4287b6bb0b9f03d09cd1f10c2aba7e34c60183c838b2ea00bcdd85c43d7
Status: Downloaded newer image for ruby:latest
docker.io/library/ruby:latest
$ docker pull postgres	←☆ポスグレス
Using default tag: latest
latest: Pulling from library/postgres
7d63c13d9b9b: Already exists
cad0f9d5f5fe: Pull complete
ff74a7a559cb: Pull complete
c43dfd845683: Pull complete
e554331369f5: Pull complete
d25d54a3ac3a: Pull complete
bbc6df00588c: Pull complete
d4deb2e86480: Pull complete
cb59c7cc00aa: Pull complete
80c65de48730: Pull complete
1525521889be: Pull complete
38df9e245e81: Pull complete
380030b85e81: Pull complete
Digest: sha256:eb83331cc518946d8ee1b52e6d9e97d0cdef6195b7bf25323004f2968e91a825
Status: Downloaded newer image for postgres:latest
docker.io/library/postgres:latest
$ docker pull mysql	←☆マイエスキューエル
Using default tag: latest
latest: Pulling from library/mysql
b380bbd43752: Pull complete
f23cbf2ecc5d: Pull complete
30cfc6c29c0a: Pull complete
b38609286cbe: Pull complete
8211d9e66cd6: Pull complete
2313f9eeca4a: Pull complete
7eb487d00da0: Pull complete
a5d2b117a938: Pull complete
1f6cb474cd1c: Pull complete
896b3fd2ab07: Pull complete
532e67ebb376: Pull complete
233c7958b33f: Pull complete
Digest: sha256:5d52dc010398db422949f079c76e98f6b62230e5b59c0bf7582409d2c85abacb
Status: Downloaded newer image for mysql:latest
docker.io/library/mysql:latest
$ docker pull busybox	←☆ビジーボックス
Using default tag: latest
latest: Pulling from library/busybox
24fb2886d6f6: Pull complete
Digest: sha256:f7ca5a32c10d51aeda3b4d01c61c6061f497893d7f6628b92f822f7117182a57
Status: Downloaded newer image for busybox:latest
docker.io/library/busybox:latest
$ docker pull ubuntu	←☆ウブンチュ
Using default tag: latest
latest: Pulling from library/ubuntu
7b1a6ab2e44d: Pull complete
Digest: sha256:626ffe58f6e7566e00254b638eb7e0f3b11d4da9675088f4781a50ae288f3322
Status: Downloaded newer image for ubuntu:latest
docker.io/library/ubuntu:latest
$ docker pull centos	←☆セントオ
Using default tag: latest
latest: Pulling from library/centos
a1d0c7532777: Pull complete
Digest: sha256:a27fd8080b517143cbbbab9dfb7c8571c40d67d534bbdee55bd6c473f432b177
Status: Downloaded newer image for centos:latest
docker.io/library/centos:latest
$ docker pull debian	←☆デビアン
Using default tag: latest
latest: Pulling from library/debian
bb7d5a84853b: Already exists
Digest: sha256:4d6ab716de467aad58e91b1b720f0badd7478847ec7a18f66027d0f8a329a43c
Status: Downloaded newer image for debian:latest
docker.io/library/debian:latest
$ docker pull mongo	←☆マンゴ
Using default tag: latest
latest: Pulling from library/mongo
7b1a6ab2e44d: Already exists
90eb44ebc60b: Pull complete
5085b59f2efb: Pull complete
c7499923d022: Pull complete
019496b6c44a: Pull complete
c0df4f407f69: Pull complete
351daa315b6c: Pull complete
557b07ecd9d7: Pull complete
a2dff157a5e3: Pull complete
07d83e88231b: Pull complete
Digest: sha256:07212fb304ea36b8c5a9e5694527f16deeb0b99f87fc60162dc15ab260bf8a2a
Status: Downloaded newer image for mongo:latest
docker.io/library/mongo:latest
$ docker pull opensuse	←☆オープンスース
Using default tag: latest
Error response from daemon: manifest for opensuse:latest not found: manifest unknown: manifest unknown
$ docker pull tomcat	←☆トムキャット
Using default tag: latest
latest: Pulling from library/tomcat
bb7d5a84853b: Already exists
f02b617c6a8c: Already exists
d32e17419b7e: Already exists
c9d2d81226a4: Already exists
fab4960f9cd2: Pull complete
da1c1e7baf6d: Pull complete
79b231561270: Pull complete
7d337880d8b4: Pull complete
2df65a31be06: Pull complete
10cbf519de23: Pull complete
Digest: sha256:7c30d3c92b191ec2b84f64be99326f9c83a4a4e079c899ee4d0a9a41abca8406
Status: Downloaded newer image for tomcat:latest
docker.io/library/tomcat:latest
$ docker pull httpd	←☆エイチティティピーデ
Using default tag: latest
latest: Pulling from library/httpd
b380bbd43752: Already exists
d0c6942edac3: Pull complete
d027638c026c: Pull complete
17082a2122d5: Pull complete
0b7d42e498cc: Pull complete
Digest: sha256:f03a63735d3653045a3b1f5490367415e9534d8abfe0b21252454dc85ca09800
Status: Downloaded newer image for httpd:latest
docker.io/library/httpd:latest
$ docker pull gcc	←☆ジーシーシー
Using default tag: latest
latest: Pulling from library/gcc
bb7d5a84853b: Already exists
f02b617c6a8c: Already exists
d32e17419b7e: Already exists
c9d2d81226a4: Already exists
3c24ae8b6604: Already exists
27d9ffa07330: Pull complete
3f4a0482d464: Pull complete
36d8a24726e6: Pull complete
859b1e8aa414: Pull complete
Digest: sha256:1709f76ec05f8c5399569d93de6754451423d092c2044422df6f405936cee207
Status: Downloaded newer image for gcc:latest
docker.io/library/gcc:latest
$ docker pull mariadb	←☆マリアデービー
Using default tag: latest
latest: Pulling from library/mariadb
7b1a6ab2e44d: Already exists
034655750c88: Pull complete
f0b757a2a0f0: Pull complete
5c37daf8b6b5: Pull complete
b4cd9409b0f6: Pull complete
dbcda06785eb: Pull complete
a34cd90f184c: Pull complete
fd6cef4ce489: Pull complete
3cb89a1550ea: Pull complete
df9f153bd930: Pull complete
Digest: sha256:c014ba1efc5dbd711d0520c7762d57807f35549de3414eb31e942a420c8a2ed2
Status: Downloaded newer image for mariadb:latest
docker.io/library/mariadb:latest
$
$ docker image ls
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
mariadb      latest    12e05d5da3c5   2 days ago    409MB
mongo        latest    fefd78e9381a   2 days ago    699MB
ubuntu       latest    ba6acccedd29   2 days ago    72.8MB
openjdk      latest    744cf265878b   4 days ago    471MB
tomcat       latest    4ce9babdd885   4 days ago    680MB
ruby         latest    090e42145ec2   5 days ago    881MB
python       latest    c05c608cfa20   5 days ago    915MB
perl         latest    54c85145592c   5 days ago    860MB
golang       latest    9f8b89ee4475   5 days ago    941MB
gcc          latest    5ea684dc9701   5 days ago    1.23GB
wordpress    latest    078a5bda8e50   5 days ago    618MB
mysql        5.7       8a8a506ccfdc   5 days ago    448MB
mysql        latest    9da615fced53   5 days ago    514MB
rust         latest    85a8e7ff6b81   5 days ago    1.25GB
httpd        latest    d54056386fbb   5 days ago    138MB
postgres     latest    d191afba1bb1   6 days ago    374MB
debian       latest    f776cfb21b5e   6 days ago    124MB
centos       latest    5d0da3dc9764   4 weeks ago   231MB
busybox      latest    16ea53ea7c65   4 weeks ago   1.24MB
$ docker container ls
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$
```

残念なのは、~~C言語・C++言語~~・C#言語・sphinxなどがないことだった。  
C言語はそもそも検索できない(よく考えたらgccがあった)。  
最低でも2文字以上で検索する必要があるため、**clang**の単語が正しいかも分からず、見つけられないだけなのかもしれないし・・・。  
困る。  
opensuseは、そもそも何も用意されていないという・・・版権の問題か!?  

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

* 2種類の方法がある。  
  * [コンテナから作る。](#dockerCloudInfrastructure100008containercreate2image)  
    1. イメージ取得。  
    1. コンテナ起動。  
       このコンテナに手を入れる。  
       1. `docker exec`  
       1. `docker cp`  
       1. `docker commit`  
          このコマンドでイメージ化を行う。  
  * [Dockerfileから作る。](#dockerCloudInfrastructure100008imagecreate4dockerfile)  
    1. dockerfileの作成。  
       以降は、dockerfileが動く流れ。  
       1. イメージ取得。  
       1. コンテナ作成。  
       1. コンテナ修正。  
       1. イメージ作成。  
          `docker build`コマンド実施(手動で？)。  

基礎となるイメージ元
|イメージ名|ディストリビューション|説明|
|----------|----------------------|----|
|[busybox](https://hub.docker.com/_/busybox)|[BusyBox](https://busybox.net)|必要最小限のLinux|
|[alpine](https://hub.docker.com/_/alpine)|[Alpine Linux](https://www.alpinelinux.org)|[musl](https://musl.libc.org)とBusyBoxを組み合わせたLinux|
|[debian](https://hub.docker.com/_/debian)|[Debian](https://www.debian.org)|Dockerfileの作成時に、基礎に使うことが推奨されているようだ。|
|[ubuntu](https://hub.docker.com/_/ubuntu)|[Ubuntu](https://jp.ubuntu.com)|Ubuntuの完全版|
|[centos](https://hub.docker.com/_/centos)|[CentOS](https://www.centos.org)|開発終了するそうだ。今後は[CentOS Stream](https://www.centos.org/centos-stream/)？|
|[fedora](https://hub.docker.com/_/fedora)|[Fedora](https://getfedora.org/ja/)|[Red Hat Linux](https://hub.docker.com/r/redhat/ubi8-minimal)の後継？|
|[amazonlinux](https://hub.docker.com/_/amazonlinux)|[Amazon Web Services](https://docs.aws.amazon.com/AmazonECR/latest/userguide/amazon_linux_container_image.html)|[Amazon](https://aws.amazon.com/jp/)が関与しているのであれば、AWSと相性良いのだろうね。|
|[oraclelinux](https://hub.docker.com/_/oraclelinux)|[Oracle](https://opensource.oracle.com)|[Database](https://github.com/oracle/oracle-db-examples)で有名な会社がLinuxを出している？|

例えば、[httpdのタグ](https://hub.docker.com/_/httpd?tab=tags)に、[2.4-alpine](https://github.com/docker-library/httpd/blob/4d89a55e9e5742bebd10fddf83ffb07f2df4d7a0/2.4/alpine/Dockerfile)のイメージは、Alpineをベースに作られたことになっている。  
そのため、[httpd](https://httpd.apache.org/docs/2.2/ja/programs/httpd.html)以外のコマンドを使いたいときに利用するようだ。  
※そもそもLinuxカーネルを動かしているのは、Dockerホスト側のようで、Linuxコマンドを扱えるAlpineイメージは、そのDockerホスト側のコマンドを叩けるようにしただけなのか？  


<a name="dockerCloudInfrastructure100008layer"></a>
#### コンテナのレイヤ確認
元のイメージに追加された部分を階層(レイヤ)として、別名のイメージで保存する。  

以下、レイヤ確認。
```terminal
$ docker pull alpine	←☆レイヤが1層しかない。
Using default tag: latest
latest: Pulling from library/alpine
a0d0a0d46f8b: Pull complete
Digest: sha256:e1c082e3d3c45cccac829840a25941e679c25d438cc8412c2fa221cf1a824e6a
Status: Downloaded newer image for alpine:latest
docker.io/library/alpine:latest
$ docker pull fedora	←☆レイヤが1層しかない。
Using default tag: latest
latest: Pulling from library/fedora
70fb9965a23f: Pull complete
Digest: sha256:9d71386ce04de67b68519d55ca3926cb960a7768d631e6d215eca69b6bb7c2a3
Status: Downloaded newer image for fedora:latest
docker.io/library/fedora:latest
$ docker pull bash
Using default tag: latest
latest: Pulling from library/bash
a0d0a0d46f8b: Already exists	←☆レイヤ
ae2d64a5f3ef: Pull complete	←☆レイヤ
1e5367194cc8: Pull complete	←☆レイヤ
Digest: sha256:91767623eb341f1717bb37b059e77e8de439c8044064808f6f9bfdc942e8d30c
Status: Downloaded newer image for bash:latest
docker.io/library/bash:latest
$
$ docker image ls | grep jdk
openjdk      latest    744cf265878b   6 days ago     471MB
$ docker pull openjdk
Using default tag: latest
latest: Pulling from library/openjdk
58c4eaffce77: Already exists
e6a22c806ee8: Already exists
e24190594061: Pull complete
Digest: sha256:c841c22e8f9de75a637f9850952ea89a931bdb437af6c2d943ab337cdb299a5e
Status: Downloaded newer image for openjdk:latest
docker.io/library/openjdk:latest
$ docker image ls | grep jdk	←☆どういう意味？
openjdk      latest    655a64be4fd7   16 hours ago   471MB
openjdk      <none>    744cf265878b   6 days ago     471MB	←☆個別に消す必要がある？
$
```
Linuxはさすがに最小限のレイヤしかないようだ。  

以下、レイヤの詳細
```terminal
$ docker history bash
IMAGE          CREATED       CREATED BY                                      SIZE      COMMENT
8856ae160078   7 weeks ago   /bin/sh -c #(nop)  CMD ["bash"]                 0B
<missing>      7 weeks ago   /bin/sh -c #(nop)  ENTRYPOINT ["docker-entry…   0B
<missing>      7 weeks ago   /bin/sh -c #(nop) COPY file:651b3bebeba8be91…   212B
<missing>      7 weeks ago   /bin/sh -c set -eux;   apk add --no-cache --…   7.32MB
<missing>      7 weeks ago   /bin/sh -c #(nop)  ENV _BASH_LATEST_PATCH=8     0B
<missing>      7 weeks ago   /bin/sh -c #(nop)  ENV _BASH_BASELINE_PATCH=8   0B
<missing>      7 weeks ago   /bin/sh -c #(nop)  ENV _BASH_BASELINE=5.1.8     0B
<missing>      7 weeks ago   /bin/sh -c #(nop)  ENV _BASH_VERSION=5.1.8      0B
<missing>      7 weeks ago   /bin/sh -c #(nop)  CMD ["/bin/sh"]              0B
<missing>      7 weeks ago   /bin/sh -c #(nop) ADD file:aad4290d27580cc1a…   5.6MB
$ docker history --no-trunc bash	←☆オプションを付けることで、省略表記から完全表記にできる。
　　　・
　　　・
　　　・
$
```


<a name="dockerCloudInfrastructure100008style"></a>
#### イメージ作成の流儀(スタイル)

* イメージ作成スタイル
  * 1つのコンテナには1つの処理のみ。  
    組み合わせなければ動かせない場合は例外(**Apache+PHP**など)。  
  * 利用ポートを明確化  
    外部から接続されるポートを明記するってこと？  
  * 永続化用ボリュームマウント場所の明確化
  * 環境変数での設定変更
    環境変数での変更を許容すること。  
  * ログは標準出力への書き出し。  
    `docker log`で確認できるようにすること。  
  * 処理終了をコンテナ終了に紐付く。  
    上記で言う主に動く処理が終了することでコンテナも終了することを意識する。  
    そのため、終了したくないならば、その仕組みを付けておく必要がある。  


<a name="dockerCloudInfrastructure100008containercreate2image"></a>
#### コンテナからイメージ作成
コンテナにファイルをコピーする方法は[コンテナ内のファイルと永続化](#dockerCloudInfrastructure100005)で説明済み。  
そのため、ここでは簡易的に説明する。  

以下、コンテナ作成後にファイルをコピーする。
```terminal
$ docker run -dit --name imagecreate -p 8080:80 httpd:2.4	←☆コンテナ作成。
222b6857610e6921bc65182e9ff800020bbc662c681fc5ff64e66fd4772ce0c0
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS         PORTS                  NAMES
222b6857610e   httpd:2.4   "httpd-foreground"   6 seconds ago   Up 4 seconds   0.0.0.0:8080->80/tcp   imagecreate
$ cd /tmp
$ vi index.html
$ cat index.html
<html>
<body>
<div>Docker Contents</div>
</body>
</html>
$ docker cp /tmp/index.html imagecreate:/usr/local/apache2/htdocs	←☆コンテナにローカルで作成したファイルをコピーする。
$
```
<http://localhost:8080>にて、**Docker Contents**がブラウザに表示される。  

このコンテナからイメージを作成する。  
作成コマンド：
`docker commit`  

以下、イメージ作成実施。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS         PORTS                  NAMES
222b6857610e   httpd:2.4   "httpd-foreground"   4 minutes ago   Up 4 minutes   0.0.0.0:8080->80/tcp   imagecreate
$ docker commit imagecreate mycustome:1.0	←☆タグ付きでイメージ作成実行。
sha256:92e2af6deec276169b163d78a0f75a8af06258d674e0e58fd1ac2abca84ec7b1
$ docker image ls | grep custome
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
mycustome    1.0       92e2af6deec2   4 seconds ago   138MB	←☆作成したイメージ。
$
```

以下、イメージの履歴確認。
```terminal
$ docker image ls | grep custome
mycustome    1.0       92e2af6deec2   2 minutes ago   138MB
$ docker image history mycustome
Error response from daemon: No such image: mycustome:latest
$ docker image history mycustome:1.0	←☆タグ付きで作成したのであれば、今後の利用もタグ付き必須。
IMAGE          CREATED         CREATED BY                                      SIZE      COMMENT
92e2af6deec2   3 minutes ago   httpd-foreground                                59B
d54056386fbb   8 days ago      /bin/sh -c #(nop)  CMD ["httpd-foreground"]     0B
<missing>      8 days ago      /bin/sh -c #(nop)  EXPOSE 80                    0B
<missing>      8 days ago      /bin/sh -c #(nop) COPY file:c432ff61c4993ecd…   138B
<missing>      8 days ago      /bin/sh -c #(nop)  STOPSIGNAL SIGWINCH          0B
<missing>      8 days ago      /bin/sh -c set -eux;   savedAptMark="$(apt-m…   61.3MB
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_PATCHES=           0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_SHA256=20e01d81…   0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_VERSION=2.4.51     0B
<missing>      8 days ago      /bin/sh -c set -eux;  apt-get update;  apt-g…   7.38MB
<missing>      8 days ago      /bin/sh -c #(nop) WORKDIR /usr/local/apache2    0B
<missing>      8 days ago      /bin/sh -c mkdir -p "$HTTPD_PREFIX"  && chow…   0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV PATH=/usr/local/apach…   0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_PREFIX=/usr/loc…   0B
<missing>      9 days ago      /bin/sh -c #(nop)  CMD ["bash"]                 0B
<missing>      9 days ago      /bin/sh -c #(nop) ADD file:910392427fdf089bc…   69.3MB
$
```

以下、今回作成のイメージからコンテナを作成する。
```terminal
$ docker image ls | grep custome
mycustome    1.0       92e2af6deec2   5 minutes ago   138MB
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
222b6857610e   httpd:2.4   "httpd-foreground"   11 minutes ago   Up 11 minutes   0.0.0.0:8080->80/tcp   imagecreate
$ docker run -dit --name hoge -p 8081:80 mycustome:1.0
fc5d0d899ca27b858887b050aae8a7e5361e317f41f9914315e022a69c89f1dd
$ docker container stop imagecreate
imagecreate
$ docker container ls -a
CONTAINER ID   IMAGE           COMMAND              CREATED          STATUS                     PORTS                  NAMES
fc5d0d899ca2   mycustome:1.0   "httpd-foreground"   28 seconds ago   Up 27 seconds              0.0.0.0:8081->80/tcp   hoge
222b6857610e   httpd:2.4       "httpd-foreground"   12 minutes ago   Exited (0) 2 seconds ago                          imagecreate
$
$ docker exec -it hoge /bin/bash
root@fc5d0d899ca2:/usr/local/apache2# cat /usr/local/apache2/htdocs/index.html
<html>
<body>
<div>Docker Contents</div>
</body>
</html>
root@fc5d0d899ca2:/usr/local/apache2# exit
exit
$
```
<http://localhost:8081>にて、起動確認できた。  

簡単に作成できたが、これは、一般公開しても誰も使ってくれない方法。  


<a name="dockerCloudInfrastructure100008imagecreate4dockerfile"></a>
#### Dockerfileからイメージ作成
作成方法が明確なDockerfileを用いたイメージであれば、一般公開した場合、使ってくれる可能性が万が一にも出てくる。  

* イメージ作成  
  * [簡単な作成方法](#dockerCloudInfrastructure100008imagecreate4dockerfileabridgededition)  
    1. イメージに含めたいファイルを用意する。  
    1. **Dockerfile**を用意する。  
    1. 上記2種類のファイルを1つのディレクトリに配置する。  
       このディレクトリに入るファイルを全てイメージに埋め込む。  
       **.dockerignore**ファイルに除外ファイルを記載できる。  
    1. そのディレクトリで`docker build`する。  
  * [複雑な作成方法](#dockerCloudInfrastructure100008imagecreate4dockerfilecomplication)  
    1. イメージに含めたいファイル(**index.php**)を用意する。  
    1. **Dockerfile**を用意する。  
       1. debianイメージの用意。  
       1. Apacheインストール。  
       1. PHPインストール。  
       1. index.phpの配置。
       1. Apacheのフォアグラウンド起動設定。  


<a name="dockerCloudInfrastructure100008imagecreate4dockerfileabridgededition"></a>
#### Dockerfileからお手軽イメージ作成

以下、準備。
```terminal
$ pwd
/Users/asakunotomohiro/study勉強用Githubリポジトリ/仮想環境/dockerfile_Abridgededition
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff  54 10 21 22:50 Dockerfile
-rw-r--r--  1 asakunotomohiro  staff  57 10 21 22:18 index.html
$ cat Dockerfile	←☆ファイル名の大小文字は大事。
FROM httpd
COPY index.html /usr/local/apache2/htdocs/
$ cat index.html
<html>
<body>
<div>Docker Contents</div>
</body>
</html>
$
```

以下、イメージ作成実施。
```terminal
$ docker build -t myTest20211021:9.9 .	←☆全て小文字でイメージ名を付ける。
invalid argument "myTest20211021:9.9" for "-t, --tag" flag: invalid reference format: repository name must be lowercase
See 'docker build --help'.
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff  54 10 21 22:50 Dockerfile
-rw-r--r--  1 asakunotomohiro  staff  57 10 21 22:18 index.html
$ docker build -t mytest20211021:9.9 .	←☆イメージ作成実施。
[+] Building 0.5s (7/7) FINISHED
 => [internal] load build definition from Dockerfile                                                                        0.2s
 => => transferring dockerfile: 96B                                                                                         0.0s
 => [internal] load .dockerignore                                                                                           0.0s
 => => transferring context: 2B                                                                                             0.0s
 => [internal] load metadata for docker.io/library/httpd:latest                                                             0.0s
 => [1/2] FROM docker.io/library/httpd                                                                                      0.1s
 => [internal] load build context                                                                                           0.1s
 => => transferring context: 94B                                                                                            0.0s
 => [2/2] COPY index.html /usr/local/apache2/htdocs/                                                                        0.0s
 => exporting to image                                                                                                      0.1s
 => => exporting layers                                                                                                     0.0s
 => => writing image sha256:389361eadd161d6031357fe33b40edc020d651514a430d7158cf8158f706dfdf                                0.0s
 => => naming to docker.io/library/mytest20211021:9.9                                                                       0.0s

Use 'docker scan' to run Snyk tests against images to find vulnerabilities and learn how to fix them
$ docker image ls | grep 20211021
REPOSITORY       TAG       IMAGE ID       CREATED          SIZE
mytest20211021   9.9       389361eadd16   14 seconds ago   138MB	←☆作成できた。
$
```

以下、履歴確認。
```terminal
$ docker image ls | grep 20211021
mytest20211021   9.9       389361eadd16   3 minutes ago    138MB
$ docker history mytest20211021:9.9
IMAGE          CREATED         CREATED BY                                      SIZE      COMMENT
389361eadd16   4 minutes ago   COPY index.html /usr/local/apache2/htdocs/ #…   57B       buildkit.dockerfile.v0
<missing>      8 days ago      /bin/sh -c #(nop)  CMD ["httpd-foreground"]     0B
<missing>      8 days ago      /bin/sh -c #(nop)  EXPOSE 80                    0B
<missing>      8 days ago      /bin/sh -c #(nop) COPY file:c432ff61c4993ecd…   138B	←☆index.htmlをコピーしているとのこと。
<missing>      8 days ago      /bin/sh -c #(nop)  STOPSIGNAL SIGWINCH          0B
<missing>      8 days ago      /bin/sh -c set -eux;   savedAptMark="$(apt-m…   61.3MB
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_PATCHES=           0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_SHA256=20e01d81…   0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_VERSION=2.4.51     0B
<missing>      8 days ago      /bin/sh -c set -eux;  apt-get update;  apt-g…   7.38MB
<missing>      8 days ago      /bin/sh -c #(nop) WORKDIR /usr/local/apache2    0B
<missing>      8 days ago      /bin/sh -c mkdir -p "$HTTPD_PREFIX"  && chow…   0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV PATH=/usr/local/apach…   0B
<missing>      8 days ago      /bin/sh -c #(nop)  ENV HTTPD_PREFIX=/usr/loc…   0B
<missing>      9 days ago      /bin/sh -c #(nop)  CMD ["bash"]                 0B
<missing>      9 days ago      /bin/sh -c #(nop) ADD file:910392427fdf089bc…   69.3MB
$
```
この履歴が残ることで、使いたい人は安心できる。  

以下、上記で作成したイメージを使う。
```terminal
$ docker image ls | grep 20211021
mytest20211021   9.9       389361eadd16   13 minutes ago   138MB
$ docker container ls -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run -dit --name hoge20211021 -p 8080:80 mytest20211021	←☆タグを付け忘れる。
Unable to find image 'mytest20211021:latest' locally
docker: Error response from daemon: pull access denied for mytest20211021, repository does not exist or may require 'docker login': denied: requested access to the resource is denied.
See 'docker run --help'.
$ docker run -dit --name hoge20211021 -p 8080:80 mytest20211021:9.9	←☆作成及び起動実施。
f33272a2b078aba698c7fa9fa561621172b8e5b688776e7f583f6a7466355a56
$ docker container ls -a	←☆ブラウザにて、起動確認完了。
CONTAINER ID   IMAGE                COMMAND              CREATED         STATUS         PORTS                  NAMES
f33272a2b078   mytest20211021:9.9   "httpd-foreground"   7 seconds ago   Up 5 seconds   0.0.0.0:8080->80/tcp   hoge20211021
$
```
<http://localhost:8080>


<a name="dockerCloudInfrastructure100008dockerfileformat"></a>
#### Dockerfileの書式
公式解説：[Dockerfile リファレンス](https://docs.docker.jp/engine/reference/builder.html)

```terminal
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff  54 10 21 22:50 Dockerfile
-rw-r--r--  1 asakunotomohiro  staff  57 10 21 22:18 index.html
$ cat Dockerfile
FROM httpd	←☆基準にするイメージ。
COPY index.html /usr/local/apache2/htdocs/	←☆処理部分。
$
```
処理部分は、
`命令 引数`
となる。  

* フォーマット  
  * 1行に1処理記述する。  
    * コメント：`#`  
    * 行またぎ：`\`(末尾に付ける)  
    * 環境変数：`${環境変数名}`  
  * 1行目から順に処理が行われる。  

<a name="dockerCloudInfrastructure100008commandtable"></a>
以下、命令一覧。
|命令|説明|
|----|----|
|FROM|ベースイメージ|	←☆これは1行目に記述する。
|ADD|イメージにファイル・フォルダを追加する(どこにあるかに関わらず指定可能・圧縮ファイルは展開される)。|
|COPY|イメージにファイル・フォルダを追加する(同ディレクトリ内のみ有効・圧縮ファイルはそのままコピーされる)。|
|RUN|イメージをビルドするときに使う。|
|CMD|コンテナ起動時の既定実行コマンド|
|ENTRYPOINT|イメージ実行時に強要実行する。|
|ONBUILD|ビルド完了後に行う命令|
|EXPOSE|通信用ポートを利用者に伝える。|
|VOLUME|永続データ保存場所を利用者に伝える。|
|ENV|環境変数を定義する。|
|WORKDIR|RUN・CMD・ENTRYPOINT・ADD・COPY時の作業ディレクトリ指定|
|SHELL|ビルド時のシェル指定|
|LABEL|名前・バージョン番号・制作者情報などを設定する。|
|USER|RUN・CMD・ENTRYPOINTで指定するコマンドを実行するユーザ・グループを指定する。|
|ARG|`docker build`時の指定引数宣言|
|STOPSIGNAL|`docker stop`時の送信シグナル指定|
|HEALTHCHECK|コンテナの死活確認するヘルスチェック方法のカスタマイズ|

<a name="dockerCloudInfrastructure100008brackets"></a>
`[]`で囲む。  
使用例）
`COPY ["コピー元ファイル", "コピー 元 ファイル", ・・・, "コピー先ディレクトリ"]`  
のようにすることで、複数ファイルをコピー先ディレクトリにコピーできる。  
また、ファイル名に空白文字が含まれる場合にも対応している。  
そして、`ADD`でもコピーできるが、`COPY`の利用を[推奨](https://docs.docker.jp/engine/userguide/eng-image/dockerfile_best-practice.html#add-copy)している。  

<a name="dockerCloudInfrastructure100008commandrun"></a>
* コマンド実行  
  以下、2系統ある。  
  * `RUN`  
    イメージ作成(`docker build`)時に使う。  
    ※1行に1コマンドの場合、それが[レイヤ](#dockerCloudInfrastructure100008layer)として履歴に1行づつ記録される(複数行を1行にまとめる場合`RUN コマンド1 && コマンド2 && ・・・`とする)。  
    シェル(経由)様式：`RUN 実行コマンド 引数 ・・・`  
    exec様式(直接実行)：`RUN ["コマンド", "引数", ・・・]`  
  * `CMD`・`ENTRYPOINT`  
    コンテナ実行時に実行される。  
    ※シェル形式・exec形式どちらも利用可能。  

<a name="dockerCloudInfrastructure100008expose"></a>
* 公開するポート番号  
  様式：`EXPOSE ポート番号, ポート番号, ・・・`  
  この設定後にコンテナ作成時のオプションで`-p`を付けるがポート番号なしの場合、設定したポート番号が使われる。  
  ※このオプションを付けなければポート番号は付かない。  

<a name="dockerCloudInfrastructure100008volume"></a>
* ボリューム指定  
  様式：`VOLUME ["Path名", "Path名", ・・・]`  
  ※このオプションを付けなければ永続化されない。  

<a name="dockerCloudInfrastructure100008imagecreate4dockerfilecomplication"></a>
#### Dockerfileから複雑なイメージ作成

以下、準備。
```terminal
$ vi index.php
$ cat index.php
<html>
<body>
Your IP <?php echo $_SERVER['REMOTE_ADDR'] ?>
</body>
</html>
$ vi Dockerfile
$ cat Dockerfile
FROM debian	# デビアンイメージを使う。	←☆コマンド直後にコメントを付けたら動かないようだ。
EXPOSE 80	# ポート80番を使って通信する。
RUN apt update \	# aptパッケージのアップデート
        # 以下、ApacheとPHPをインストール。
    && apt install -y apache2 php libapache2-mod-php \
        # 以下、パッケージの削除。
    && apt clean \
        # 以下、パッケージの削除(中間ファイルの削除)。
    && rm -rf /var/lib/apt/lists/* \
        # 以下、自前で用意する*.phpファイルを優先するため、既存ファイルを削除する。
    && rm /var/www/html/index.html
COPY index.php /var/www/html/	# 用意したPHPファイルを配置する。
CMD /usr/sbin/apachect1 -DFOREGROUND	# フォアグラウンド実行指示。
$
```

<details><summary>イメージ作成失敗</summary>

以下、イメージ作成実施(失敗)。
```terminal
$ docker build . -t debian_php_apache_image
[+] Building 0.2s (2/2) FINISHED
 => [internal] load build definition from Dockerfile                                                                        0.0s
 => => transferring dockerfile: 772B                                                                                        0.0s
 => [internal] load .dockerignore                                                                                           0.0s
 => => transferring context: 2B                                                                                             0.0s
failed to solve with frontend dockerfile.v0: failed to create LLB definition: dockerfile parse error line 1: FROM requires either one or three arguments
$
```

以下、やり直し。
```terminal
$ vi Dockerfile
$ cat Dockerfile
    # デビアンイメージを使う。
FROM debian
    # ポート80番を使って通信する。
EXPOSE 80
    # 以下、5つのコマンドを1行にまとめて実行する。
RUN \
        # aptパッケージのアップデート
    apt update \
        # 以下、ApacheとPHPをインストール。
    && apt install -y apache2 php libapache2-mod-php \
        # 以下、パッケージの削除。
    && apt clean \
        # 以下、パッケージの削除(中間ファイルの削除)。
    && rm -rf /var/lib/apt/lists/* \
        # 以下、自前で用意する*.phpファイルを優先するため、既存ファイルを削除する。
    && rm /var/www/html/index.html
# 用意したPHPファイルを配置する。
COPY index.php /var/www/html/
    # フォアグラウンド実行指示。
CMD /usr/sbin/apachect1 -DFOREGROUND
$ docker build . -t debian_php_apache_image
[+] Building 47.1s (8/8) FINISHED
 => [internal] load build definition from Dockerfile                                                                        0.0s
 => => transferring dockerfile: 780B                                                                                        0.0s
 => [internal] load .dockerignore                                                                                           0.0s
 => => transferring context: 2B                                                                                             0.0s
 => [internal] load metadata for docker.io/library/debian:latest                                                            0.0s
 => [internal] load build context                                                                                           0.0s
 => => transferring context: 30B                                                                                            0.0s
 => CACHED [1/3] FROM docker.io/library/debian                                                                              0.0s
 => [2/3] RUN  apt update  && apt install -y apache2 php libapache2-mod-php  && apt clean  && rm -rf /var/lib/apt/lists/*  44.9s
 => [3/3] COPY index.php /var/www/html/                                                                                     0.1s
 => exporting to image                                                                                                      1.9s
 => => exporting layers                                                                                                     1.9s
 => => writing image sha256:99a2639e478939f8a6604725647ff7aa09a99c0dce0e71eaa69a25c8a75301a8                                0.0s
 => => naming to docker.io/library/debian_php_apache_image                                                                  0.0s
Use 'docker scan' to run Snyk tests against images to find vulnerabilities and learn how to fix them
$
```

以下、イメージ作成後の確認。
```terminal
$ docker image ls | grep debian
REPOSITORY                TAG       IMAGE ID       CREATED          SIZE
debian_php_apache_image   latest    99a2639e4789   15 minutes ago   254MB
debian                    latest    f776cfb21b5e   10 days ago      124MB
$ docker history debian_php_apache_image
IMAGE          CREATED          CREATED BY                                      SIZE      COMMENT
99a2639e4789   16 minutes ago   CMD ["/bin/sh" "-c" "/usr/sbin/apachect1 -DF…   0B        buildkit.dockerfile.v0
<missing>      16 minutes ago   COPY index.php /var/www/html/ # buildkit        76B       buildkit.dockerfile.v0
<missing>      16 minutes ago   RUN /bin/sh -c apt update  && apt install -y…   130MB     buildkit.dockerfile.v0
<missing>      16 minutes ago   EXPOSE map[80/tcp:{}]                           0B        buildkit.dockerfile.v0
<missing>      10 days ago      /bin/sh -c #(nop)  CMD ["bash"]                 0B
<missing>      10 days ago      /bin/sh -c #(nop) ADD file:aea313ae50ce6474a…   124MB
$
```
フォアグラウンド起動していないように思うのだが・・・コンテナ実行時に動くものだったな。  
実際は動いていないけど・・・何故だろう。  

以下、今回作成したイメージを使ってコンテナを作る。
```terminal
$ docker run -dit --name test20211022 -p debian_php_apache_image	←☆ポート番号指定しない場合、規定値を使うのでは？
"docker run" requires at least 1 argument.
See 'docker run --help'.

Usage:  docker run [OPTIONS] IMAGE [COMMAND] [ARG...]

Run a command in a new container
$ docker run -dit --name test20211022 -p 8080:80 debian_php_apache_image
a8a1c87ae0b554247c2ec8c6a2b8173c9f9ed9d27b8812ad52391cd71047eb08
$ docker container ls -a
CONTAINER ID   IMAGE                     COMMAND                  CREATED         STATUS                       PORTS     NAMES
a8a1c87ae0b5   debian_php_apache_image   "/bin/sh -c '/usr/sb…"   4 seconds ago   Exited (127) 3 seconds ago             test20211022
$
```
起動に失敗した。  
常駐するはずが、終了している。  

```terminal
$ docker container start test20211022
test20211022
$ docker container ls -a
CONTAINER ID   IMAGE                     COMMAND                  CREATED         STATUS                       PORTS     NAMES
a8a1c87ae0b5   debian_php_apache_image   "/bin/sh -c '/usr/sb…"   4 minutes ago   Exited (127) 3 seconds ago             test20211022
$
```
悲しい。  

以下、`RUN`を分割したがだめだった。
```terminal
$ cat Dockerfile
# 以下、デビアンイメージを使う。
FROM debian

# 以下、ポート80番を使って通信する。
EXPOSE 80

    # 以下、5つのコマンドを1行にまとめて実行する。
        # aptパッケージのアップデート
        # ApacheとPHPをインストール。
        # パッケージの削除。
        # パッケージの削除(中間ファイルの削除)。
        # 自前で用意する*.phpファイルを優先するため、既存ファイルを削除する。
RUN apt update
RUN apt install -y apache2 php libapache2-mod-php
RUN apt clean
RUN rm -rf /var/lib/apt/lists/*
RUN rm /var/www/html/index.html

    # 用意したPHPファイルを配置する。
COPY index.php /var/www/html/

    # フォアグラウンド実行指示。
CMD /usr/sbin/apachect1 -DFOREGROUND
$ docker build . -t debian_php_apache_image3
[+] Building 89.1s (12/12) FINISHED
 => [internal] load build definition from Dockerfile                                                                        0.1s
 => => transferring dockerfile: 824B                                                                                        0.0s
 => [internal] load .dockerignore                                                                                           0.0s
 => => transferring context: 2B                                                                                             0.0s
 => [internal] load metadata for docker.io/library/debian:latest                                                            0.0s
 => CACHED [1/7] FROM docker.io/library/debian                                                                              0.0s
 => [internal] load build context                                                                                           0.0s
 => => transferring context: 30B                                                                                            0.0s
 => [2/7] RUN apt update                                                                                                    4.2s
 => [3/7] RUN apt install -y apache2 php libapache2-mod-php                                                                78.4s
 => [4/7] RUN apt clean                                                                                                     0.5s
 => [5/7] RUN rm -rf /var/lib/apt/lists/*                                                                                   0.5s
 => [6/7] RUN rm /var/www/html/index.html                                                                                   0.6s
 => [7/7] COPY index.php /var/www/html/                                                                                     0.1s
 => exporting to image                                                                                                      4.4s
 => => exporting layers                                                                                                     4.4s
 => => writing image sha256:92af1556bda98446a9ae8e856ccde8cab984130cbde9f5356de240d286ea533f                                0.0s
 => => naming to docker.io/library/debian_php_apache_image3                                                                 0.0s

Use 'docker scan' to run Snyk tests against images to find vulnerabilities and learn how to fix them
$ docker run -dit --name test20211022 -p 8080:80 debian_php_apache_image3
1bfd4a19bcd6bc84db409653b4fce21a8c1245efbd310166c7b17b5d7de8779c
$ docker container ls -a
CONTAINER ID   IMAGE                      COMMAND                  CREATED          STATUS                        PORTS     NAMES
1bfd4a19bcd6   debian_php_apache_image3   "/bin/sh -c '/usr/sb…"   12 seconds ago   Exited (127) 11 seconds ago             test20211022
$
$ cat Dockerfile
FROM debian
EXPOSE 80
RUN apt update
RUN apt install -y apache2 php libapache2-mod-php
RUN apt clean
RUN rm -rf /var/lib/apt/lists/*
RUN rm /var/www/html/index.html
COPY index.php /var/www/html/
CMD /usr/sbin/apachect1 -DFOREGROUND
$ docker build . -t debian_php_apache_image4
[+] Building 0.2s (12/12) FINISHED
 => [internal] load build definition from Dockerfile                                                                        0.0s
 => => transferring dockerfile: 276B                                                                                        0.0s
 => [internal] load .dockerignore                                                                                           0.0s
 => => transferring context: 2B                                                                                             0.0s
 => [internal] load metadata for docker.io/library/debian:latest                                                            0.0s
 => [1/7] FROM docker.io/library/debian                                                                                     0.0s
 => [internal] load build context                                                                                           0.0s
 => => transferring context: 30B                                                                                            0.0s
 => CACHED [2/7] RUN apt update                                                                                             0.0s
 => CACHED [3/7] RUN apt install -y apache2 php libapache2-mod-php                                                          0.0s
 => CACHED [4/7] RUN apt clean                                                                                              0.0s
 => CACHED [5/7] RUN rm -rf /var/lib/apt/lists/*                                                                            0.0s
 => CACHED [6/7] RUN rm /var/www/html/index.html                                                                            0.0s
 => CACHED [7/7] COPY index.php /var/www/html/                                                                              0.0s
 => exporting to image                                                                                                      0.0s
 => => exporting layers                                                                                                     0.0s
 => => writing image sha256:92af1556bda98446a9ae8e856ccde8cab984130cbde9f5356de240d286ea533f                                0.0s
 => => naming to docker.io/library/debian_php_apache_image4                                                                 0.0s

Use 'docker scan' to run Snyk tests against images to find vulnerabilities and learn how to fix them
$ docker run -dit --name test20211022 -p 8080:80 debian_php_apache_image4
9a9f646a5ee2b2cbb6de5497eaa8bfd0a690c8eb3879b4b56cf838c5a0c5c07d
$ docker container ls -a
CONTAINER ID   IMAGE                      COMMAND                  CREATED         STATUS                       PORTS     NAMES
9a9f646a5ee2   debian_php_apache_image4   "/bin/sh -c '/usr/sb…"   7 seconds ago   Exited (127) 6 seconds ago             test20211022
$
```

</details>


<a name="dockerCloudInfrastructure100008imagesaveload"></a>
#### イメージの保存と読み込み。
イメージをファイル化することで別のコンピュータに移動できるとのこと。  
ファイル化方法：`docker save`  
戻す方法　　　：`docker load`  

上記で作成したイメージを今回使うとのことだが、失敗したままなので消したんだよな・・・。  

以下、とりあえずコンテナからイメージを作成し、そのイメージをセーブすることにした。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE     COMMAND     CREATED        STATUS        PORTS                  NAMES
608fc0d18721   alpine    "/bin/sh"   35 hours ago   Up 35 hours   0.0.0.0:8080->80/tcp   miniContainer
$ docker commit miniContainer mycustome
sha256:894638b0e4d0148a68f5d399fd47628ced2fc19df0b94220b53e8b6ad4a7c0ec
$ docker image ls | grep mycustome
mycustome    latest    894638b0e4d0   14 seconds ago   7.78MB
$ docker save -o saved.tar mycustome	←☆セーブ実施。
$ ll
total 15856
-rw-------  1 asakunotomohiro  staff  8109568 10 24 23:45 saved.tar	←☆これ。
drwxr-xr-x  9 asakunotomohiro  staff      288 10 24 23:27 仮想環境/
drwxr-xr-x  8 asakunotomohiro  staff      256 10 19 22:15 ひな形/
drwxr-xr-x  6 asakunotomohiro  staff      192  8 23 16:01 vimScript言語/
drwxr-xr-x  3 asakunotomohiro  staff       96  8 23 16:01 Rust言語/
-rw-r--r--@ 1 asakunotomohiro  staff     7002  8 23 16:01 README.md
drwxr-xr-x  3 asakunotomohiro  staff       96  8 23 16:01 Godot言語/
$ tarview saved.tar	←☆中身確認。
drwxr-xr-x  0 0      0           0 10 24 23:27 304e424bc2d24962ebf3497697c15f6c58bb58a8bf58832fa5286f30d0d36285/
-rw-r--r--  0 0      0           3 10 24 23:27 304e424bc2d24962ebf3497697c15f6c58bb58a8bf58832fa5286f30d0d36285/VERSION
-rw-r--r--  0 0      0         401 10 24 23:27 304e424bc2d24962ebf3497697c15f6c58bb58a8bf58832fa5286f30d0d36285/json
-rw-r--r--  0 0      0     5865472 10 24 23:27 304e424bc2d24962ebf3497697c15f6c58bb58a8bf58832fa5286f30d0d36285/layer.tar
-rw-r--r--  0 0      0        1508 10 24 23:27 894638b0e4d0148a68f5d399fd47628ced2fc19df0b94220b53e8b6ad4a7c0ec.json
drwxr-xr-x  0 0      0           0 10 24 23:27 ae5c81a766fb03a29e2916b2acc8b813226f68f5735567e5ce3b2dacc7960fa0/
-rw-r--r--  0 0      0           3 10 24 23:27 ae5c81a766fb03a29e2916b2acc8b813226f68f5735567e5ce3b2dacc7960fa0/VERSION
-rw-r--r--  0 0      0        1116 10 24 23:27 ae5c81a766fb03a29e2916b2acc8b813226f68f5735567e5ce3b2dacc7960fa0/json
-rw-r--r--  0 0      0     2231808 10 24 23:27 ae5c81a766fb03a29e2916b2acc8b813226f68f5735567e5ce3b2dacc7960fa0/layer.tar
-rw-r--r--  0 0      0         282  1  1  1970 manifest.json
-rw-r--r--  0 0      0          92  1  1  1970 repositories
$
```

以下、上記のセーブファイルを復元する。
```terminal
$ docker image ls | grep my
mycustome    latest    894638b0e4d0   21 minutes ago   7.78MB	←☆今回セーブしたイメージ元。
mysql        5.7       8a8a506ccfdc   11 days ago      448MB
mysql        latest    9da615fced53   11 days ago      514MB
$ docker image rm mycustome	←☆既存イメージの削除。
Untagged: mycustome:latest
Deleted: sha256:894638b0e4d0148a68f5d399fd47628ced2fc19df0b94220b53e8b6ad4a7c0ec
Deleted: sha256:5b934ece76c0fc1d1454ed00672a79932eee11c0371f93d4757bfa39c086c74e
$ docker image ls | grep my	←☆イメージが消えている。
mysql        5.7       8a8a506ccfdc   11 days ago   448MB
mysql        latest    9da615fced53   11 days ago   514MB
$ ll saved.tar
-rw-------  1 asakunotomohiro  staff  8109568 10 24 23:45 saved.tar	←☆これから復元する。
$ docker load -i saved.tar	←☆ロード実施。
87b17f8d6205: Loading layer [==================================================>]  2.232MB/2.232MB
Loaded image: mycustome:latest
$ docker image ls | grep my
mycustome    latest    894638b0e4d0   22 minutes ago   7.78MB	←☆復元できた。
mysql        5.7       8a8a506ccfdc   11 days ago      448MB
mysql        latest    9da615fced53   11 days ago      514MB
$ docker container ls -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run -dit --name myhoge20211024 -p 8080:80 mycustome	←☆イメージからコンテナ作成。
e4952cc1f8d9a9a9a61d2423633527c52c5fca8f82034b063dac5e5f7654611e
$ docker container ls -a	←☆起動確認。
CONTAINER ID   IMAGE       COMMAND     CREATED         STATUS         PORTS                  NAMES
e4952cc1f8d9   mycustome   "/bin/sh"   4 seconds ago   Up 3 seconds   0.0.0.0:8080->80/tcp   myhoge20211024
$
```
残念ながら急遽作ったコンテナになるため、ブラウザ確認できず・・・普通にhttpdから作れば良かったと思った。  


<a name="dockerCloudInfrastructure100008exportimport"></a>
##### **export/import**によるファイル化
セーブ・ロードでのファイル化以外に、エクスポート・インポートによるファイル化も存在する。  
今回の特徴は、ファイルだけをファイル化する。  
そのため、イメージからファイルからするのではなく、コンテナからファイル化することになる(どう違うのか分からない)。  

以下、エクスポート作業実施。
```terminal
$ docker image ls | grep my
mycustome    latest    894638b0e4d0   31 minutes ago   7.78MB	←☆またこれを使う。
mysql        5.7       8a8a506ccfdc   11 days ago      448MB
mysql        latest    9da615fced53   11 days ago      514MB
$ docker run -dit --name myhoge -p 8080:80 mycustome	←☆いったんコンテナ化。
5ae79a7823ecb6299b968d492ddeaca054188bff9fd6ec50419222db2c666e10
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND     CREATED          STATUS         PORTS                  NAMES
5ae79a7823ec   mycustome   "/bin/sh"   10 seconds ago   Up 9 seconds   0.0.0.0:8080->80/tcp   myhoge	←☆これをエクスポートする。
$ docker export -o exported.tar myhoge	←☆エクスポート実施。
$ ll
total 31560
-rw-------  1 asakunotomohiro  staff  8040448 10 25 00:00 exported.tar	←☆これが今回のエクスポートファイル。
drwxr-xr-x  9 asakunotomohiro  staff      288 10 24 23:59 仮想環境/
-rw-------  1 asakunotomohiro  staff  8109568 10 24 23:45 saved.tar	←☆前回のセーブファイル。
drwxr-xr-x  8 asakunotomohiro  staff      256 10 19 22:15 ひな形/
drwxr-xr-x  6 asakunotomohiro  staff      192  8 23 16:01 vimScript言語/
drwxr-xr-x  3 asakunotomohiro  staff       96  8 23 16:01 Rust言語/
-rw-r--r--@ 1 asakunotomohiro  staff     7002  8 23 16:01 README.md
drwxr-xr-x  3 asakunotomohiro  staff       96  8 23 16:01 Godot言語/
$ tarview exported.tar	←☆中身の確認。
-rwxr-xr-x  0 0      0           0 10 24 23:59 .dockerenv
drwxr-xr-x  0 0      0           0  8 27 20:05 bin/
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/arch -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ash -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/base64 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/bbconfig -> /bin/busybox
-rwxr-xr-x  0 0      0      829000  6 30 01:21 bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/cat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/chgrp -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/chmod -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/chown -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/cp -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/date -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/dd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/df -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/dmesg -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/dnsdomainname -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/dumpkmap -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/echo -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ed -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/egrep -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/false -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/fatattr -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/fdflush -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/fgrep -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/fsync -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/getopt -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/grep -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/gunzip -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/gzip -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/hostname -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ionice -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/iostat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ipcalc -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/kbd_mode -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/kill -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/link -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/linux32 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/linux64 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ln -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/login -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ls -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/lzop -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/makemime -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/mkdir -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/mknod -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/mktemp -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/more -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/mount -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/mountpoint -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/mpstat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/mv -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/netstat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/nice -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/pidof -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ping -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ping6 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/pipe_progress -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/printenv -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/ps -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/pwd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/reformime -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/rev -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/rm -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/rmdir -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/run-parts -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/sed -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/setpriv -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/setserial -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/sh -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/sleep -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/stat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/stty -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/su -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/sync -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/tar -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/touch -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/true -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/umount -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/uname -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/usleep -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/watch -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 bin/zcat -> /bin/busybox
drwxr-xr-x  0 0      0           0 10 24 23:59 dev/
-rwxr-xr-x  0 0      0           0 10 24 23:59 dev/console
drwxr-xr-x  0 0      0           0 10 24 23:59 dev/pts/
drwxr-xr-x  0 0      0           0 10 24 23:59 dev/shm/
drwxr-xr-x  0 0      0           0 10 24 23:59 etc/
-rw-r--r--  0 0      0           7  8 27 20:05 etc/alpine-release
drwxr-xr-x  0 0      0           0 10 23 12:20 etc/apk/
-rw-r--r--  0 0      0           7  8 27 20:05 etc/apk/arch
drwxr-xr-x  0 0      0           0 10 23 12:20 etc/apk/keys/
-rw-r--r--  0 0      0         451 10 19 02:55 etc/apk/keys/alpine-devel@lists.alpinelinux.org-4a6a0840.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 etc/apk/keys/alpine-devel@lists.alpinelinux.org-5243ef4b.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 etc/apk/keys/alpine-devel@lists.alpinelinux.org-5261cecb.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 etc/apk/keys/alpine-devel@lists.alpinelinux.org-6165ee59.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 etc/apk/keys/alpine-devel@lists.alpinelinux.org-61666e3f.rsa.pub
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/apk/protected_paths.d/
-rw-r--r--  0 0      0         103  8 27 20:05 etc/apk/repositories
-rw-r--r--  0 0      0          59 10 23 12:20 etc/apk/world
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/conf.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/crontabs/
-rw-------  0 0      0         283  7 10 21:36 etc/crontabs/root
-rw-r--r--  0 0      0          89  7 10 21:36 etc/fstab
-rw-r--r--  0 0      0         697  7 10 21:36 etc/group
-rwxr-xr-x  0 0      0           0 10 24 23:59 etc/hostname
-rwxr-xr-x  0 0      0           0 10 24 23:59 etc/hosts
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/init.d/
-rw-r--r--  0 0      0         570  7 10 21:36 etc/inittab
-rw-r--r--  0 0      0          54  8 27 20:05 etc/issue
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/logrotate.d/
-rw-r--r--  0 0      0         140  6 30 01:21 etc/logrotate.d/acpid
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/modprobe.d/
-rw-r--r--  0 0      0        1545  7 10 21:36 etc/modprobe.d/aliases.conf
-rw-r--r--  0 0      0        1998  7 10 21:36 etc/modprobe.d/blacklist.conf
-rw-r--r--  0 0      0         122  7 10 21:36 etc/modprobe.d/i386.conf
-rw-r--r--  0 0      0          91  7 10 21:36 etc/modprobe.d/kms.conf
-rw-r--r--  0 0      0          15  7 10 21:36 etc/modules
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/modules-load.d/
-rw-r--r--  0 0      0         283  7 10 21:36 etc/motd
lrwxrwxrwx  0 0      0           0 10 24 23:59 etc/mtab -> /proc/mounts
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/network/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/network/if-down.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/network/if-post-down.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/network/if-post-up.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/network/if-pre-down.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/network/if-pre-up.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/network/if-up.d/
-rwxrwxr-x  0 0      0         265  6 30 01:21 etc/network/if-up.d/dad
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/opt/
-rw-r--r--  0 0      0         164  8 27 20:05 etc/os-release
-rw-r--r--  0 0      0        1172  7 10 21:36 etc/passwd
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/periodic/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/periodic/15min/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/periodic/daily/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/periodic/hourly/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/periodic/monthly/
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/periodic/weekly/
-rw-r--r--  0 0      0         877  7 10 21:36 etc/profile
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/profile.d/
-rw-r--r--  0 0      0         249  7 10 21:36 etc/profile.d/README
-rw-r--r--  0 0      0         295  7 10 21:36 etc/profile.d/color_prompt.sh.disabled
-rw-r--r--  0 0      0          61  7 10 21:36 etc/profile.d/locale.sh
-rw-r--r--  0 0      0        2932  7 10 21:36 etc/protocols
-rwxr-xr-x  0 0      0           0 10 24 23:59 etc/resolv.conf
-rw-r--r--  0 0      0          98  6 30 01:21 etc/securetty
-rw-r--r--  0 0      0       12966  7 10 21:36 etc/services
-rw-r-----  0 0      42        422  8 27 20:05 etc/shadow
-rw-r--r--  0 0      0          38  7 10 21:36 etc/shells
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/ssl/
lrwxrwxrwx  0 0      0           0  8 27 20:05 etc/ssl/cert.pem -> certs/ca-certificates.crt
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/ssl/certs/
-rw-r--r--  0 0      0      214057 10 25  2020 etc/ssl/certs/ca-certificates.crt
-rw-r--r--  0 0      0         412  8 25 00:52 etc/ssl/ct_log_list.cnf
-rw-r--r--  0 0      0         412  8 25 00:52 etc/ssl/ct_log_list.cnf.dist
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/ssl/misc/
-rwxr-xr-x  0 0      0        7598  8 25 00:52 etc/ssl/misc/CA.pl
lrwxrwxrwx  0 0      0           0  8 27 20:05 etc/ssl/misc/tsget -> tsget.pl
-rwxr-xr-x  0 0      0        6579  8 25 00:52 etc/ssl/misc/tsget.pl
-rw-r--r--  0 0      0       10909  8 25 00:52 etc/ssl/openssl.cnf
-rw-r--r--  0 0      0       10909  8 25 00:52 etc/ssl/openssl.cnf.dist
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/ssl/private/
-rw-r--r--  0 0      0          53  7 10 21:36 etc/sysctl.conf
drwxr-xr-x  0 0      0           0  8 27 20:05 etc/sysctl.d/
-rw-r--r--  0 0      0        5306  6 30 01:21 etc/udhcpd.conf
drwxr-xr-x  0 0      0           0  8 27 20:05 home/
drwxr-xr-x  0 0      0           0  8 27 20:05 lib/
drwxr-xr-x  0 0      0           0  8 27 20:05 lib/apk/
drwxr-xr-x  0 0      0           0 10 23 12:20 lib/apk/db/
-rw-r--r--  0 0      0       14047 10 23 12:20 lib/apk/db/installed
-rw-------  0 0      0           0  8 27 20:05 lib/apk/db/lock
-rw-r--r--  0 0      0       11264 10 23 12:20 lib/apk/db/scripts.tar
-rw-r--r--  0 0      0          76 10 23 12:20 lib/apk/db/triggers
drwxr-xr-x  0 0      0           0  8 27 20:05 lib/firmware/
-rwxr-xr-x  0 0      0      604744  5  9 23:35 lib/ld-musl-x86_64.so.1
-rwxr-xr-x  0 0      0      183936  8  4 03:40 lib/libapk.so.3.12.0
lrwxrwxrwx  0 0      0           0  8 27 20:05 lib/libc.musl-x86_64.so.1 -> ld-musl-x86_64.so.1
-rwxr-xr-x  0 0      0     2605752  8 25 00:52 lib/libcrypto.so.1.1
-rwxr-xr-x  0 0      0      523752  8 25 00:52 lib/libssl.so.1.1
lrwxrwxrwx  0 0      0           0  8 27 20:05 lib/libz.so.1 -> libz.so.1.2.11
-rwxr-xr-x  0 0      0      100168  8 26  2019 lib/libz.so.1.2.11
drwxr-xr-x  0 0      0           0  8 27 20:05 lib/mdev/
drwxr-xr-x  0 0      0           0  8 27 20:05 lib/modules-load.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 lib/sysctl.d/
-rw-r--r--  0 0      0        1278  7 10 21:36 lib/sysctl.d/00-alpine.conf
drwxr-xr-x  0 0      0           0  8 27 20:05 media/
drwxr-xr-x  0 0      0           0  8 27 20:05 media/cdrom/
drwxr-xr-x  0 0      0           0  8 27 20:05 media/floppy/
drwxr-xr-x  0 0      0           0  8 27 20:05 media/usb/
drwxr-xr-x  0 0      0           0  8 27 20:05 mnt/
drwxr-xr-x  0 0      0           0  8 27 20:05 opt/
dr-xr-xr-x  0 0      0           0  8 27 20:05 proc/
drwx------  0 0      0           0 10 23 12:19 root/
-rw-------  0 0      0         160 10 23 12:23 root/.ash_history
drwxr-xr-x  0 0      0           0  8 27 20:05 run/
drwxr-xr-x  0 0      0           0  8 27 20:05 sbin/
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/acpid -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/adjtimex -> /bin/busybox
-rwxr-xr-x  0 0      0       69712  8  4 03:40 sbin/apk
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/arp -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/blkid -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/blockdev -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/depmod -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/fbsplash -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/fdisk -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/findfs -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/fsck -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/fstrim -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/getty -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/halt -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/hwclock -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/ifconfig -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/ifdown -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/ifenslave -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/ifup -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/init -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/inotifyd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/insmod -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/ip -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/ipaddr -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/iplink -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/ipneigh -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/iproute -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/iprule -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/iptunnel -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/klogd -> /bin/busybox
-rwxr-xr-x  0 0      0         393  5  9 23:35 sbin/ldconfig
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/loadkmap -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/logread -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/losetup -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/lsmod -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/mdev -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/mkdosfs -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/mkfs.vfat -> /bin/busybox
-rwxr-xr-x  0 0      0       13984  7 10 21:36 sbin/mkmntdirs
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/mkswap -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/modinfo -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/modprobe -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/nameif -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/nologin -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/pivot_root -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/poweroff -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/raidautorun -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/reboot -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/rmmod -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/route -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/setconsole -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/slattach -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/swapoff -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/swapon -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/switch_root -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/sysctl -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/syslogd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/tunctl -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/udhcpc -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/vconfig -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 sbin/watchdog -> /bin/busybox
drwxr-xr-x  0 0      0           0  8 27 20:05 srv/
drwxr-xr-x  0 0      0           0  8 27 20:05 sys/
drwxrwxrwt  0 0      0           0  8 27 20:05 tmp/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/bin/
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/[ -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/[[ -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/awk -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/basename -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/bc -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/beep -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/blkdiscard -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/bunzip2 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/bzcat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/bzip2 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/cal -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/chvt -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/cksum -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/clear -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/cmp -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/comm -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/cpio -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/crontab -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/cryptpw -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/cut -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/dc -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/deallocvt -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/diff -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/dirname -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/dos2unix -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/du -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/eject -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/env -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/expand -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/expr -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/factor -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/fallocate -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/find -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/flock -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/fold -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/free -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/fuser -> /bin/busybox
-rwxr-xr-x  0 0      0       36504  5  9 23:35 usr/bin/getconf
-rwxr-xr-x  0 0      0       53408  5  9 23:35 usr/bin/getent
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/groups -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/hd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/head -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/hexdump -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/hostid -> /bin/busybox
-rwxr-xr-x  0 0      0       25240  5  9 23:35 usr/bin/iconv
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/id -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/install -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/ipcrm -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/ipcs -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/killall -> /bin/busybox
-rwxr-xr-x  0 0      0          52  5  9 23:35 usr/bin/ldd
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/less -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/logger -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/lsof -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/lsusb -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/lzcat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/lzma -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/lzopcat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/md5sum -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/mesg -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/microcom -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/mkfifo -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/mkpasswd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/nc -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/nl -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/nmeter -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/nohup -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/nproc -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/nsenter -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/nslookup -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/od -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/openvt -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/passwd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/paste -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/pgrep -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/pkill -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/pmap -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/printf -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/pscan -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/pstree -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/pwdx -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/readlink -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/realpath -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/renice -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/reset -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/resize -> /bin/busybox
-rwxr-xr-x  0 0      0       79648  6 11 17:11 usr/bin/scanelf
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/seq -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/setkeycodes -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/setsid -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/sha1sum -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/sha256sum -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/sha3sum -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/sha512sum -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/showkey -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/shred -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/shuf -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/sort -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/split -> /bin/busybox
-rwxr-xr-x  0 0      0       13984  6 30 01:21 usr/bin/ssl_client
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/strings -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/sum -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/tac -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/tail -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/tee -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/test -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/time -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/timeout -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/top -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/tr -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/traceroute -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/traceroute6 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/truncate -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/tty -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/ttysize -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/udhcpc6 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unexpand -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/uniq -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unix2dos -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unlink -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unlzma -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unlzop -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unshare -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unxz -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/unzip -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/uptime -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/uudecode -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/uuencode -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/vi -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/vlock -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/volname -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/wc -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/wget -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/which -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/whoami -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/whois -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/xargs -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/xxd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/xzcat -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/bin/yes -> /bin/busybox
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/lib/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/lib/engines-1.1/
-rwxr-xr-x  0 0      0       22792  8 25 00:52 usr/lib/engines-1.1/afalg.so
-rwxr-xr-x  0 0      0       13880  8 25 00:52 usr/lib/engines-1.1/capi.so
-rwxr-xr-x  0 0      0       26536  8 25 00:52 usr/lib/engines-1.1/padlock.so
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/lib/libcrypto.so.1.1 -> ../../lib/libcrypto.so.1.1
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/lib/libssl.so.1.1 -> ../../lib/libssl.so.1.1
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/lib/libtls.so.2 -> libtls.so.2.0.3
-rwxr-xr-x  0 0      0       71416  8  5 20:05 usr/lib/libtls.so.2.0.3
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/lib/modules-load.d/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/local/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/local/bin/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/local/lib/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/local/share/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/sbin/
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/add-shell -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/addgroup -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/adduser -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/arping -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/brctl -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/chpasswd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/chroot -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/crond -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/delgroup -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/deluser -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/ether-wake -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/fbset -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/killall5 -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/loadfont -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/nanddump -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/nandwrite -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/nbd-client -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/ntpd -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/partprobe -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/rdate -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/rdev -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/readahead -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/remove-shell -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/rfkill -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/sendmail -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/setfont -> /bin/busybox
lrwxrwxrwx  0 0      0           0  8 27 20:05 usr/sbin/setlogcons -> /bin/busybox
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/share/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/share/apk/
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/aarch64/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/aarch64/alpine-devel@lists.alpinelinux.org-58199dcc.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-58199dcc.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/aarch64/alpine-devel@lists.alpinelinux.org-616ae350.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-616ae350.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-4a6a0840.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-5243ef4b.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-524d27bb.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-5261cecb.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-58199dcc.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-58cbb476.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-58e4f17d.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-5e69ca50.rsa.pub
-rw-r--r--  0 0      0         451 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-60ac2099.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-6165ee59.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-61666e3f.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-616a9724.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-616abc23.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-616ac3bc.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-616adfeb.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-616ae350.rsa.pub
-rw-r--r--  0 0      0         800 10 19 02:55 usr/share/apk/keys/alpine-devel@lists.alpinelinux.org-616db30d.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/armhf/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/armhf/alpine-devel@lists.alpinelinux.org-524d27bb.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-524d27bb.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/armhf/alpine-devel@lists.alpinelinux.org-616a9724.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-616a9724.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/armv7/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/armv7/alpine-devel@lists.alpinelinux.org-524d27bb.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-524d27bb.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/armv7/alpine-devel@lists.alpinelinux.org-616adfeb.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-616adfeb.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/mips64/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/mips64/alpine-devel@lists.alpinelinux.org-5e69ca50.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-5e69ca50.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/ppc64le/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/ppc64le/alpine-devel@lists.alpinelinux.org-58cbb476.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-58cbb476.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/ppc64le/alpine-devel@lists.alpinelinux.org-616abc23.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-616abc23.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/riscv64/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/riscv64/alpine-devel@lists.alpinelinux.org-60ac2099.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-60ac2099.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/riscv64/alpine-devel@lists.alpinelinux.org-616db30d.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-616db30d.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/s390x/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/s390x/alpine-devel@lists.alpinelinux.org-58e4f17d.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-58e4f17d.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/s390x/alpine-devel@lists.alpinelinux.org-616ac3bc.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-616ac3bc.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86/alpine-devel@lists.alpinelinux.org-4a6a0840.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-4a6a0840.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86/alpine-devel@lists.alpinelinux.org-5243ef4b.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-5243ef4b.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86/alpine-devel@lists.alpinelinux.org-61666e3f.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-61666e3f.rsa.pub
drwxr-xr-x  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86_64/
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86_64/alpine-devel@lists.alpinelinux.org-4a6a0840.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-4a6a0840.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86_64/alpine-devel@lists.alpinelinux.org-5261cecb.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-5261cecb.rsa.pub
lrwxrwxrwx  0 0      0           0 10 23 12:20 usr/share/apk/keys/x86_64/alpine-devel@lists.alpinelinux.org-6165ee59.rsa.pub -> ../alpine-devel@lists.alpinelinux.org-6165ee59.rsa.pub
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/share/man/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/share/misc/
drwxr-xr-x  0 0      0           0  8 27 20:05 usr/share/udhcpc/
-rwxr-xr-x  0 0      0        3685  6 30 01:21 usr/share/udhcpc/default.script
drwxr-xr-x  0 0      0           0  8 27 20:05 var/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/cache/
drwxr-xr-x  0 0      0           0 10 23 12:20 var/cache/apk/
-rw-r--r--  0 0      0      636942 10 23 12:20 var/cache/apk/APKINDEX.406b1341.tar.gz
-rw-r--r--  0 0      0     1512654 10 23 12:20 var/cache/apk/APKINDEX.a251b1f2.tar.gz
drwxr-xr-x  0 0      0           0  8 27 20:05 var/cache/misc/
dr-xr-xr-x  0 0      0           0  8 27 20:05 var/empty/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/lib/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/lib/apk/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/lib/misc/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/lib/udhcpd/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/local/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/lock/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/lock/subsys/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/log/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/mail/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/opt/
lrwxrwxrwx  0 0      0           0  8 27 20:05 var/run -> /run
drwxr-xr-x  0 0      0           0  8 27 20:05 var/spool/
drwxr-xr-x  0 0      0           0  8 27 20:05 var/spool/cron/
lrwxrwxrwx  0 0      0           0  8 27 20:05 var/spool/cron/crontabs -> /etc/crontabs
lrwxrwxrwx  0 0      0           0  8 27 20:05 var/spool/mail -> /var/mail
drwxrwxrwt  0 0      0           0  8 27 20:05 var/tmp/
$ alias | grep tar
alias tarview='tar tvf '
$
```
無茶苦茶長い。  
これを元にインポートすれば復元できるようだが、`docker run`できないとのことで、使われない技術だそうだ。  
ファイルを取り出すときに使うそうで、コンテナやイメージとして使いたいためでは無いのだろう。  


<a id="dockerCloudInfrastructure100007"></a>
### 複数コンテナをまとめて起動するDocker Compose
複数コンテナを組み合わせたシステムの構成し、それを一度に起動・停止できる仕組みが「Docker Compose」になる。  

WordPressイメージとMySQLイメージが別になっているため、それを組み合わせなければWordPressとして体を成さないとのこと。  
MySQLのコンテナは、破棄されても[データが残る](#dockerCloudInfrastructure100005backup)ようにボリュームマウント(もしくはバインドマウント)して永続化する必要がある。  
※ただし、今回のWordPressでのアップロード画像の永続化は考慮対象外。  

* 今回行う手順  
  * [Dockerネットワークの作成](#dockerCloudInfrastructure100007networkcreate)  
  * [ボリュームマウント作成](#dockerCloudInfrastructure100007volumecreate)  
  * [MySQLコンテナの作成](#dockerCloudInfrastructure100007mysqlcontainercreate)  
  * [WordPressコンテナの作成](#dockerCloudInfrastructure100007wordpresscreate)  

<a name="dockerCloudInfrastructure100007networkcreate"></a>
以下、ネットワークの作成
```terminal
$ docker network ls
NETWORK ID     NAME               DRIVER    SCOPE
ab02a40dbd9a   bridge             bridge    local
ab52e2cc92d6   host               host      local
9216c43cc357   none               null      local
$ docker network create wordpressnetwork	←☆ネットワーク作成。
2d95bab1fd88b3ea6d13803eb4a0e81f701a8d52a8282dc27c4be2d7d2fb497e
$ docker network ls
NETWORK ID     NAME               DRIVER    SCOPE
ab02a40dbd9a   bridge             bridge    local
ab52e2cc92d6   host               host      local
9216c43cc357   none               null      local
2d95bab1fd88   wordpressnetwork   bridge    local
$
```

<a name="dockerCloudInfrastructure100007volumecreate"></a>
以下、ボリュームマウントの作成
```terminal
$ docker volume ls
DRIVER    VOLUME NAME
local     myVolumeMysql
$ docker volume create wordpressvolume	←☆ボリュームマウント作成。
wordpressvolume
$ docker volume ls
DRIVER    VOLUME NAME
local     myVolumeMysql
local     wordpressvolume
$
```

<a name="dockerCloudInfrastructure100007mysqlcontainercreate"></a>
MySQLコンテナの作成
コンテナ名：wordpressdatabase

|環境変数名|意味|今回の設定値|
|----------|----|------------|
|MYSQL\_ROOT\_PASSWORD|管理者パスワード|pass|
|MYSQL\_DATABASE|起動時に作成するデータベース名|wordpressdatabase|
|MYSQL\_USER|データベース接続者名|wpuser|
|MYSQL\_PASSWORD|接続者名に紐付くパスワード|wpass|

以下、その作業。
```terminal
$ docker image ls
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
ubuntu       latest    ba6acccedd29   32 hours ago    72.8MB
mysql        5.7       8a8a506ccfdc   4 days ago      448MB	←☆これを使う。
golang       1.17      8e64853afe20   9 days ago      941MB
httpd        2.4       be1298ceb0ad   9 days ago      138MB
httpd        latest    be1298ceb0ad   9 days ago      138MB
busybox      latest    16ea53ea7c65   4 weeks ago     1.24MB
golang       1.13      d6f3656320fe   14 months ago   803MB
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED        STATUS        PORTS                  NAMES
21c010411866   httpd:2.4   "httpd-foreground"   18 hours ago   Up 18 hours   80/tcp                 networkNone
86241e4526c7   httpd:2.4   "httpd-foreground"   26 hours ago   Up 26 hours   0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker run --name wordpressdatabase -dit --mount type=volume,src=wordpressvolume,dst=/var/lib/mysql -e MYSQL_ROOT_PASSWORD=pass -e MYSQL_DATABASE=wordpressdatabase -e MYSQL_USER=wpuser -e MYSQL_PASSWORD=wpass --net wordpressnetwork mysql:5.7	←☆コンテナ作成。
556b004b76d0815fddc8cef35eaa59fd7559ef243d5e7c643599f409303b0d90
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS         PORTS                  NAMES
556b004b76d0   mysql:5.7   "docker-entrypoint.s…"   6 seconds ago   Up 4 seconds   3306/tcp, 33060/tcp    wordpressdatabase	←☆作成成功。
21c010411866   httpd:2.4   "httpd-foreground"       18 hours ago    Up 18 hours    80/tcp                 networkNone
86241e4526c7   httpd:2.4   "httpd-foreground"       26 hours ago    Up 26 hours    0.0.0.0:8080->80/tcp   bridgeContainer001
$
```

<a name="dockerCloudInfrastructure100007wordpresscreate"></a>
WordPressコンテナの作成(コンテナ名：**wordpress-app**)  
[イメージ](https://hub.docker.com/_/wordpress)の説明確認後に利用する必要がある。  

|環境変数名|意味|今回の設定値|
|----------|----|------------|
|WORDPRESS\_DB\_HOST|接続データベースのホスト名|wordpressdatabase|	←☆これは、MySQLコンテナ名を指定する。
|WORDPRESS\_DB\_NAME|接続データベース名|databaseWordpress|
|WORDPRESS\_DB\_USER|データベース接続者名|[MySqlのユーザ名](#dockerCloudInfrastructure100007mysqlcontainercreate)|
|WORDPRESS\_DB\_PASSWORD|接続者名に紐付くパスワード|[MySqlのパスワード](#dockerCloudInfrastructure100007mysqlcontainercreate)|
※書籍のMySQLコンテナ名間違っているよね(解説部分)。  
正字：wordpress\_db  
誤字：wordpress-db  
どちらが正しいのか分からないが、~~最初の設定を正にするよね・・・きっと。~~
後者を使うのが正しい。  

ここでのワードプレスコンテナ作成時のDBホストに、MySQLコンテナ名を割り当てる必要がある。  
その名前が後者で使っている。  
※要は、ワードプレスコンテナ作成時のDBホスト名は、MySQLコンテナ作成時の名前・ユーザ名・パスワードを一致させる必要があると言うこと。  

<details><summary>展開内容は失敗作業。</summary>

```terminal
$ docker pull wordpress
Using default tag: latest
latest: Pulling from library/wordpress
7d63c13d9b9b: Pull complete
24b15dfd3cfa: Pull complete
64625c2e355f: Pull complete
275a8dd8f358: Pull complete
eb1c8ccc797a: Pull complete
0aaf98f0c33a: Pull complete
e6e7c544c3e3: Pull complete
6049112f6ab8: Pull complete
cb4370ac6241: Pull complete
94b9953d7180: Pull complete
82cadcac0b61: Pull complete
bbffe31ba123: Pull complete
79a925de8e81: Pull complete
ca5ebfc3add0: Pull complete
e2e96c952e5e: Pull complete
1ba5d4264b43: Pull complete
984a9b538f60: Pull complete
a6c1c45892e9: Pull complete
f68efc5b47ce: Pull complete
d8d859969c01: Pull complete
65ca59e39a7e: Pull complete
Digest: sha256:a80cbb45d7ced22564434104439b721bf41c20e54c05db5308a8c78ee34d5a66
Status: Downloaded newer image for wordpress:latest
docker.io/library/wordpress:latest
$
```
頻繁に更新されるイメージのひとつだろう。  

以下、起動一連をまとめてある。
```terminal
$ docker network create wordpressnetwork
2bc85085d5507688e3b1a032df0150ae619303a74d1deebf136c733a42927955
$ docker volume create wordpressvolume
wordpressvolume
$ docker run --name wordpressdatabase -dit --mount type=volume,src=wordpressvolume,dst=/var/lib/mysql -e MYSQL_ROOT_PASSWORD=pass -e MYSQL_DATABASE=wordpressdatabase -e MYSQL_USER=wpuser -e MYSQL_PASSWORD=wpass --net wordpressnetwork mysql:5.7
Unable to find image 'mysql:5.7' locally
5.7: Pulling from library/mysql
b380bbd43752: Already exists
f23cbf2ecc5d: Already exists
30cfc6c29c0a: Already exists
b38609286cbe: Already exists
8211d9e66cd6: Already exists
2313f9eeca4a: Already exists
7eb487d00da0: Already exists
bb9cc5c700e7: Pull complete
88676eb32344: Pull complete
8fea0b38a348: Pull complete
3dc585bfc693: Pull complete
Digest: sha256:b8814059bbd9c80b78fe4b2b0b70cd70fe3772b3c5d8ee1edfa46791db3224f9
Status: Downloaded newer image for mysql:5.7
afde5d3f4c5d6a69504bab338c23a2792654c9ca109fa57d762ef5d8ddebda8c
$ docker run --name wordpresscontainer -dit -p 8080:80 -e WORDPRESS_DB_HOST=wordpressdatabase -e WORDPRESS_DB_NAME=wordpresscontainer -e WORDPRESS_DB_USER=u -e WORDPRESS_DB_PASSWORD=p --net wordpressnetwork wordpress	←☆起動実施。
285ba28ae057cda01d4ea8d9233590db4cb157d65da4faf0a9509a45d77776d5
$ docker container ps
CONTAINER ID   IMAGE       COMMAND                  CREATED              STATUS              PORTS                  NAMES
285ba28ae057   wordpress   "docker-entrypoint.s…"   15 seconds ago       Up 14 seconds       0.0.0.0:8080->80/tcp   wordpresscontainer	←☆起動できた。
afde5d3f4c5d   mysql:5.7   "docker-entrypoint.s…"   About a minute ago   Up About a minute   3306/tcp, 33060/tcp    wordpressdatabase
$ docker image ls
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
mongo        latest    fefd78e9381a   35 hours ago   699MB
ubuntu       latest    ba6acccedd29   38 hours ago   72.8MB
openjdk      latest    744cf265878b   3 days ago     471MB
tomcat       latest    4ce9babdd885   4 days ago     680MB
ruby         latest    090e42145ec2   4 days ago     881MB
python       latest    c05c608cfa20   4 days ago     915MB
perl         latest    54c85145592c   4 days ago     860MB
golang       latest    9f8b89ee4475   4 days ago     941MB
gcc          latest    5ea684dc9701   4 days ago     1.23GB
wordpress    latest    078a5bda8e50   4 days ago     618MB
mysql        5.7       8a8a506ccfdc   4 days ago     448MB	←☆このTagを使うため、新しく取得した。
mysql        latest    9da615fced53   4 days ago     514MB
rust         latest    85a8e7ff6b81   4 days ago     1.25GB
httpd        latest    d54056386fbb   4 days ago     138MB
postgres     latest    d191afba1bb1   5 days ago     374MB
debian       latest    f776cfb21b5e   5 days ago     124MB
centos       latest    5d0da3dc9764   4 weeks ago    231MB
busybox      latest    16ea53ea7c65   4 weeks ago    1.24MB
$
```
上記起動が確認できたことで、ブラウザ確認を行う。  
URL：<http://localhost:8080>  
表示して出てきた文言：Error establishing a database connection  
何でだよ。  

以下、ログ表示。
```terminal
$ docker logs wordpresscontainer
WordPress not found in /var/www/html - copying now...
Complete! WordPress has been successfully copied to /var/www/html
No 'wp-config.php' found in /var/www/html, but 'WORDPRESS_...' variables supplied; copying 'wp-config-docker.php' (WORDPRESS_DB_HOST WORDPRESS_DB_NAME WORDPRESS_DB_PASSWORD WORDPRESS_DB_USER)
AH00558: apache2: Could not reliably determine the server's fully qualified domain name, using 172.18.0.3. Set the 'ServerName' directive globally to suppress this message
AH00558: apache2: Could not reliably determine the server's fully qualified domain name, using 172.18.0.3. Set the 'ServerName' directive globally to suppress this message
[Sun Oct 17 14:15:46.528974 2021] [mpm_prefork:notice] [pid 1] AH00163: Apache/2.4.51 (Debian) PHP/7.4.24 configured -- resuming normal operations
[Sun Oct 17 14:15:46.529242 2021] [core:notice] [pid 1] AH00094: Command line: 'apache2 -D FOREGROUND'
172.18.0.1 - - [17/Oct/2021:14:18:39 +0000] "GET / HTTP/1.1" 500 2834 "-" "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_14_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Safari/605.1.15"
172.18.0.1 - - [17/Oct/2021:14:18:39 +0000] "GET /favicon.ico HTTP/1.1" 500 2834 "http://localhost:8080/" "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_14_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Safari/605.1.15"
$
```
~~何が原因なのか全く分からない。~~  
とりあえず、環境変数に問題がありそうだ。  
MySQLコンテナ作成時のユーザ名・パスワードをワードプレスコンテナ作成時に使用する。  

</details>

以下、その作業(細かい作業省略)。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
285ba28ae057   wordpress   "docker-entrypoint.s…"   10 minutes ago   Up 10 minutes   0.0.0.0:8080->80/tcp   wordpresscontainer
afde5d3f4c5d   mysql:5.7   "docker-entrypoint.s…"   11 minutes ago   Up 10 minutes   3306/tcp, 33060/tcp    wordpressdatabase
$ docker container rm -f wordpressdatabase wordpresscontainer
wordpressdatabase
wordpresscontainer
$
$ docker network rm wordpressnetwork
wordpressnetwork
$ docker volume rm wordpressvolume
wordpressvolume
$ docker container ls
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
0ca790e35c7f   bridge    bridge    local
5d44e57d05ed   host      host      local
e42e539a73e9   none      null      local
$ docker volume ls
DRIVER    VOLUME NAME
local     74b917e780ff66d0ad95e087e9dcbab459c2af783b464b1a246ce81cd8c1e0eb
local     5432fb39b6730465c842b12020b9054cbc81e6dfb44c67f7b19d0f665df9535a
$
$ docker network create wordpressnetwork	←☆ネットワーク作成。
54deb36a765ccb1165350331a17001a5534a44e15f1546db4f810a8d63d5ddb3
$ docker volume create wordpressvolume	←☆ボリュームマウント作成。
wordpressvolume
$ docker run --name wordpressdatabase -dit -v wordpressvolume:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=pass -e MYSQL_DATABASE=databaseWordpress -e MYSQL_USER=wpuser -e MYSQL_PASSWORD=wpass --net wordpressnetwork mysql:5.7	←☆MySQLコンテナ作成。
fbf1de3e681a6a6b64fa85ad93beaf565d9caa387066ede43f3d16a92f481d1c
$ docker run --name wordpress-app -dit -p 8080:80 -e WORDPRESS_DB_HOST=wordpressdatabase -e WORDPRESS_DB_NAME=databaseWordpress -e WORDPRESS_DB_USER=wpuser -e WORDPRESS_DB_PASSWORD=wpass --net wordpressnetwork wordpress	←☆ワードプレスコンテナ作成。
cae41491b2682eb544f619fa5a78266a8868608ca9341d1b0568bddeb40ba9fe
$ docker container ls	←☆2つのコンテナ作成。
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
cae41491b268   wordpress   "docker-entrypoint.s…"   3 minutes ago    Up 3 minutes    0.0.0.0:8080->80/tcp   wordpress-app
fbf1de3e681a   mysql:5.7   "docker-entrypoint.s…"   14 minutes ago   Up 14 minutes   3306/tcp, 33060/tcp    wordpressdatabase
$
```
成功した。  

ブラウザ確認(URL)：
<http://localhost:8080>  
成功画面：
<http://localhost:8080/wp-admin/install.php>  

失敗理由：まさか、MySQLコンテナ作成時のユーザ名・パスワードまで一致させる必要があるとは思わなかった。  
それらしいことは、書籍に記載してあったけどね・・・。  

Safariブラウザの場合以下のエラーになった。  
> パスワードが一致しません。もう一度お試しください。  

Google Chromeでは成功した。  



<details><summary>後始末(上記作成物を全て削除)作業</summary>

```terminal
$ docker network ls
NETWORK ID     NAME               DRIVER    SCOPE
0ca790e35c7f   bridge             bridge    local
5d44e57d05ed   host               host      local
e42e539a73e9   none               null      local
54deb36a765c   wordpressnetwork   bridge    local	←☆これ消す対象。
$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
cae41491b268   wordpress   "docker-entrypoint.s…"   36 minutes ago   Up 36 minutes   0.0.0.0:8080->80/tcp   wordpress-app	←☆これ消す対象。
fbf1de3e681a   mysql:5.7   "docker-entrypoint.s…"   47 minutes ago   Up 47 minutes   3306/tcp, 33060/tcp    wordpressdatabase	←☆これ消す対象。
$ docker volume ls
DRIVER    VOLUME NAME
local     06a5cb0e4578a1ac21f84522daffac62d8d36926b63532a33ed10b0824374925
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
local     74b917e780ff66d0ad95e087e9dcbab459c2af783b464b1a246ce81cd8c1e0eb
local     5432fb39b6730465c842b12020b9054cbc81e6dfb44c67f7b19d0f665df9535a
local     wordpressvolume	←☆これ消す対象。
$ docker container stop wordpressdatabase wordpress-app	←☆コンテナ停止。
wordpressdatabase
wordpress-app
$ docker volume prune	←☆ボリュームマウントすべて削除。
WARNING! This will remove all local volumes not used by at least one container.
Are you sure you want to continue? [y/N] y
Deleted Volumes:
06a5cb0e4578a1ac21f84522daffac62d8d36926b63532a33ed10b0824374925
74b917e780ff66d0ad95e087e9dcbab459c2af783b464b1a246ce81cd8c1e0eb
5432fb39b6730465c842b12020b9054cbc81e6dfb44c67f7b19d0f665df9535a

Total reclaimed space: 158.6MB
$ docker network rm wordpressnetwork	←☆ネットワーク削除。
wordpressnetwork
$ docker container prune	←☆コンテナすべて削除。
WARNING! This will remove all stopped containers.
Are you sure you want to continue? [y/N] y
Deleted Containers:
cae41491b2682eb544f619fa5a78266a8868608ca9341d1b0568bddeb40ba9fe
fbf1de3e681a6a6b64fa85ad93beaf565d9caa387066ede43f3d16a92f481d1c

Total reclaimed space: 0B
$ docker container ls -a	←☆コンテナ削除確認。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker volume ls
DRIVER    VOLUME NAME
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
local     wordpressvolume	←☆なぜ消えていない？
$ docker volume rm wordpressvolume	←☆ボリュームマウント削除。
wordpressvolume
$ docker volume ls	←☆消えている。
DRIVER    VOLUME NAME
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
$ docker network ls	←☆ネットワーク削除確認。
NETWORK ID     NAME      DRIVER    SCOPE
0ca790e35c7f   bridge    bridge    local
5d44e57d05ed   host      host      local
e42e539a73e9   none      null      local
$
```

</details>


<a name="dockerCloudInfrastructure100007dockercompose"></a>
#### Docker Compose
定義ファイルを事前に用意し、起動コンテナ時にコマンド実行させることができる。  
それが「**Composeファイル**」と呼ばれる。  

* 特徴  
  * `docker run`の引数指定  
  * `docker exec`のコマンド実行  

これらが[**docker-compose.yml**](https://docs.docker.jp/compose/compose-file.html)の設定ファイルにまとめることができる。  

* 具体的には  
  * 長い引数からの解法。  
  * 複数コンテナの連動。  
  * まとめて停止・破棄。  
  * コンテナ起動時の初期化・ファイルコピー。  

使うためには、別途[インストール](https://docs.docker.jp/compose/install.html)作業が必要になる。  


<a name="dockerCloudInfrastructure100007install"></a>
#### Docker Composeの環境構築
Python
```terminal
$ pip --version
pip 21.2.4 from /usr/local/lib/python3.9/site-packages/pip (python 3.9)
$ pip3 --version	←☆pipとpip3はどう違う？
pip 21.2.4 from /usr/local/lib/python3.9/site-packages/pip (python 3.9)
$ python3 --version
Python 3.9.7
$
```
すでに導入済み。  

<details><summary>インストール失敗</summary>

肝心の**Docker-Compose**だが、インストール方法を間違えたように思う。
```terminal
$ pip3 install docker-compose
DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
Looking in indexes: https://pypi.python.org/simple/
Collecting docker-compose
  Downloading docker_compose-1.29.2-py2.py3-none-any.whl (114 kB)
     |████████████████████████████████| 114 kB 3.2 MB/s
Collecting distro<2,>=1.5.0
  Downloading distro-1.6.0-py2.py3-none-any.whl (19 kB)
Collecting jsonschema<4,>=2.5.1
  Using cached jsonschema-3.2.0-py2.py3-none-any.whl (56 kB)
Collecting python-dotenv<1,>=0.13.0
  Downloading python_dotenv-0.19.1-py2.py3-none-any.whl (17 kB)
Collecting requests<3,>=2.20.0
  Downloading requests-2.26.0-py2.py3-none-any.whl (62 kB)
     |████████████████████████████████| 62 kB 1.5 MB/s
Collecting docopt<1,>=0.6.1
  Downloading docopt-0.6.2.tar.gz (25 kB)
Collecting PyYAML<6,>=3.10
  Downloading PyYAML-5.4.1-cp39-cp39-macosx_10_9_x86_64.whl (259 kB)
     |████████████████████████████████| 259 kB 18.8 MB/s
Collecting websocket-client<1,>=0.32.0
  Downloading websocket_client-0.59.0-py2.py3-none-any.whl (67 kB)
     |████████████████████████████████| 67 kB 9.0 MB/s
Collecting docker[ssh]>=5
  Downloading docker-5.0.3-py2.py3-none-any.whl (146 kB)
     |████████████████████████████████| 146 kB 10.2 MB/s
Collecting dockerpty<1,>=0.4.1
  Downloading dockerpty-0.4.1.tar.gz (13 kB)
Collecting texttable<2,>=0.9.0
  Downloading texttable-1.6.4-py2.py3-none-any.whl (10 kB)
Collecting paramiko>=2.4.2
  Downloading paramiko-2.8.0-py2.py3-none-any.whl (206 kB)
     |████████████████████████████████| 206 kB 4.9 MB/s
Collecting six>=1.3.0
  Downloading six-1.16.0-py2.py3-none-any.whl (11 kB)
Collecting attrs>=17.4.0
  Downloading attrs-21.2.0-py2.py3-none-any.whl (53 kB)
     |████████████████████████████████| 53 kB 3.3 MB/s
Collecting pyrsistent>=0.14.0
  Downloading pyrsistent-0.18.0-cp39-cp39-macosx_10_9_x86_64.whl (68 kB)
     |████████████████████████████████| 68 kB 7.2 MB/s
Requirement already satisfied: setuptools in /usr/local/lib/python3.9/site-packages (from jsonschema<4,>=2.5.1->docker-compose) (57.4.0)
Collecting cryptography>=2.5
  Downloading cryptography-35.0.0-cp36-abi3-macosx_10_10_x86_64.whl (2.5 MB)
     |████████████████████████████████| 2.5 MB 12.7 MB/s
Collecting bcrypt>=3.1.3
  Downloading bcrypt-3.2.0-cp36-abi3-macosx_10_9_x86_64.whl (31 kB)
Collecting pynacl>=1.0.1
  Downloading PyNaCl-1.4.0-cp35-abi3-macosx_10_10_x86_64.whl (380 kB)
     |████████████████████████████████| 380 kB 10.1 MB/s
Collecting cffi>=1.1
  Downloading cffi-1.15.0-cp39-cp39-macosx_10_9_x86_64.whl (178 kB)
     |████████████████████████████████| 178 kB 12.0 MB/s
Collecting pycparser
  Downloading pycparser-2.20-py2.py3-none-any.whl (112 kB)
     |████████████████████████████████| 112 kB 12.5 MB/s
Collecting idna<4,>=2.5
  Downloading idna-3.3-py3-none-any.whl (61 kB)
     |████████████████████████████████| 61 kB 8.6 MB/s
Collecting charset-normalizer~=2.0.0
  Downloading charset_normalizer-2.0.7-py3-none-any.whl (38 kB)
Collecting certifi>=2017.4.17
  Downloading certifi-2021.10.8-py2.py3-none-any.whl (149 kB)
     |████████████████████████████████| 149 kB 13.3 MB/s
Collecting urllib3<1.27,>=1.21.1
  Downloading urllib3-1.26.7-py2.py3-none-any.whl (138 kB)
     |████████████████████████████████| 138 kB 17.7 MB/s
Building wheels for collected packages: dockerpty, docopt
  Building wheel for dockerpty (setup.py) ... done
  Created wheel for dockerpty: filename=dockerpty-0.4.1-py3-none-any.whl size=16614 sha256=49f377ea3d1e4b2aeece5012ec4e2545334bc1178ab78af130be3ed1e12a6b57
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/54/c7/ff/ead8e8870db7e414df11981d8fb6d0d09b51f467c34791bde4
  Building wheel for docopt (setup.py) ... done
  Created wheel for docopt: filename=docopt-0.6.2-py2.py3-none-any.whl size=13724 sha256=430859d8e5c41c6edc8e962cacd54cd281bebb7144e1b438e822dcb789338be8
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/70/4a/46/1309fc853b8d395e60bafaf1b6df7845bdd82c95fd59dd8d2b
Successfully built dockerpty docopt
Installing collected packages: pycparser, urllib3, six, idna, charset-normalizer, cffi, certifi, websocket-client, requests, pynacl, cryptography, bcrypt, pyrsistent, paramiko, docker, attrs, texttable, PyYAML, python-dotenv, jsonschema, docopt, dockerpty, distro, docker-compose
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
  DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
DEPRECATION: Configuring installation scheme with distutils config files is deprecated and will no longer work in the near future. If you are using a Homebrew or Linuxbrew Python, please see discussion at https://github.com/Homebrew/homebrew-core/issues/76621
Successfully installed PyYAML-5.4.1 attrs-21.2.0 bcrypt-3.2.0 certifi-2021.10.8 cffi-1.15.0 charset-normalizer-2.0.7 cryptography-35.0.0 distro-1.6.0 docker-5.0.3 docker-compose-1.29.2 dockerpty-0.4.1 docopt-0.6.2 idna-3.3 jsonschema-3.2.0 paramiko-2.8.0 pycparser-2.20 pynacl-1.4.0 pyrsistent-0.18.0 python-dotenv-0.19.1 requests-2.26.0 six-1.16.0 texttable-1.6.4 urllib3-1.26.7 websocket-client-0.59.0
WARNING: You are using pip version 21.2.4; however, version 21.3 is available.
You should consider upgrading via the '/usr/local/opt/python@3.9/bin/python3.9 -m pip install --upgrade pip' command.
$ echo $?
0
$
```

brewを仕えとのことなので、今回のインストールは削除する。
```terminal
$ pip3 uninstall docker-compose
Found existing installation: docker-compose 1.29.2
Uninstalling docker-compose-1.29.2:
  Would remove:
    /usr/local/bin/docker-compose
    /usr/local/lib/python3.9/site-packages/compose/*
    /usr/local/lib/python3.9/site-packages/docker_compose-1.29.2.dist-info/*
Proceed (Y/n)? y
  Successfully uninstalled docker-compose-1.29.2
$ docker-compose --version
-bash: docker-compose: command not found
$
```

</details>

以下、brewにて、Docker-Composeをインストール実施。
```terminal
$ brew install docker-compose
Updating Homebrew...
==> Auto-updated Homebrew!
Updated Homebrew from 4e6919b73 to ff2985c6a.
Updated 5 taps (osx-cross/avr, homebrew/core, homebrew/cask, homebrew/cask-fonts and homebrew/services).
==> New Formulae
aws-sso-util      cmake-docs        fheroes2          lilypond          mmtabbarview      qwt-qt5           tfk8s
ca-certificates   colima            g2o               liqoctl           postgresql@13     rbw               tfupdate
cassandra@3       cpufetch          k2tf              llvm@12           python-tk@3.10    terraform-rover   toml11
clickhouse-odbc   feroxbuster       libnghttp2        ly                python@3.10       texlive
==> Updated Formulae
Updated 1072 formulae.
==> Renamed Formulae
selenium-server-standalone -> selenium-server
==> Deleted Formulae
pandoc-citeproc
==> New Casks
ankama                    coarchi                   google-chat-electron      pdfify                    ricochet-refresh
bespoke                   djl-bench                 immersed                  pensela                   sdm
biglybt                   fig                       informant                 playcover                 semeru-jdk-open
cirrus                    google-assistant          lycheeslicer              plistedplus               uvtools
==> Updated Casks
Updated 719 casks.
==> Deleted Casks
font-neodunggeunmo              qqbrowser                       spek                            tidepool-uploader
font-neodunggeunmo-code         qtvlm                           squadanimatorgaa                transtype
google-backup-and-sync          quickkeyextension               squadanimatorrugby              uc-one
google-photos-backup-and-sync   rpvoip                          squadanimatorsoccer             vivi
hbuilder                        sigilium-email-signatures       stashcat                        wavtap
nosqlclient                     sigviewer                       strange-flesh                   wercker-cli
phocus                          skreenics                       tbe                             windocd
pluralsight                     smallpdf                        teamwire                        xlink-kai


==> Homebrew was updated to version 3.2.17
The changelog can be found at:
  https://github.com/Homebrew/brew/releases/tag/3.2.17
==> Downloading https://ghcr.io/v2/homebrew/core/docker-compose/manifests/2.0.1
######################################################################## 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/docker-compose/blobs/sha256:0c4315002e6aa8883201184b52828bb3627e7e2a9fba4e6e1871
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:0c4315002e6aa8883201184b52828bb3627e7e2a9fba
######################################################################## 100.0%
==> Pouring docker-compose--2.0.1.mojave.bottle.tar.gz
==> Caveats
Compose is now a Docker plugin. For Docker to find this plugin, symlink it:
  mkdir -p ~/.docker/cli-plugins
  ln -sfn /usr/local/opt/docker-compose/bin/docker-compose ~/.docker/cli-plugins/docker-compose
==> Summary
🍺  /usr/local/Cellar/docker-compose/2.0.1: 6 files, 25.9MB
==> `brew cleanup` has not been run in the last 30 days, running now...
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/automake--1.16.4... (967.1KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/clang-format--12.0.1... (877.9KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/git--2.33.0... (15.0MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/git-gui--2.33.0... (479.8KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/go--1.17.1... (165.0MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/hidapi--0.10.1... (54.3KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/pcre2--10.37_1... (2.0MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/pyenv--2.0.7... (639.2KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/rbenv--1.1.2... (19KB)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/avrdude... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/pyenv... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/wget... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/git-gui... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/xorgproto... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/libidn2... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/go... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/ncurses... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/qmk... (21 files, 228.6KB)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/pango... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/libyaml... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/libogg... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/perl... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/harfbuzz... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/glib... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/webp... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/ruby-build... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/gobject-introspection... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/dfu-util... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/lua... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/openjdk... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/make... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/m4... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/pcre2... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/openssl@1.1... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/sdl2... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/python@3.8... (3 files, 184.8KB)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/ruby... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/rbenv... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/automake... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/git... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/python@3.9... (2 files, 2.5KB)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/berkeley-db... (64B)
Pruned 0 symbolic links and 2 directories from /usr/local
$ docker-compose --version	←☆バージョン確認。
Docker Compose version 2.0.1
$
```


<a name="dockerCloudInfrastructure100007dockercompose"></a>
#### Docker Composeの操作
様式：
`docker-compose オプション コマンド 引数`  

* コマンド  
  * up  
    起動。  
  * down  
    停止・破棄。  
  * ps  
  * config  
  * port  
  * logs  
  * start  
  * stop  
  * kill  
  * exec  
  * run  
  * create  
  * restart  
  * pause  
  * unpause  
  * rm  
  * build  
  * pull  
  * scale  
  * events  
  * help  

<a name="dockerCloudInfrastructure100007dockercomposecommandupoption"></a>
コマンド：
**up オプション**  

* オプション  
  * `-d`  
  * `--no-color`  
  * `--no-deps`  
  * `--force-recreate`  
  * `--no-create`  
  * `--no-build`  
  * `--build`  
  * `--abort-on-container-exit`  
  * `-t`・`--timeout 秒`  
  * `--remove-orphans`  

以下、実際の作業。
```terminal
$ pwd
/Users/asakunotomohiro/study勉強用Githubリポジトリ/仮想環境/dockercomposeTest
$ ll
total 8
-rw-r--r--  1 asakunotomohiro  staff  918 10 19 22:41 docker-compose.yml
$ docker container ls -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
0ca790e35c7f   bridge    bridge    local
5d44e57d05ed   host      host      local
e42e539a73e9   none      null      local
$ docker volume ls
DRIVER    VOLUME NAME
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
$
$ docker-compose up -d	←☆バックグラウンドで実行。
[+] Running 4/4
 ⠿ Network dockercomposetest_wordpressnetwork       Created                                                                 0.1s
 ⠿ Volume "dockercomposetest_wordpressvolume"       Created                                                                 0.0s
 ⠿ Container dockercomposetest-wordpressdatabase-1  Started                                                                 0.9s
 ⠿ Container dockercomposetest-wordpress-app-1      Started                                                                 2.0s
$ docker container ls -a	←☆コンテナ2種類の作成確認。
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS         PORTS                  NAMES
370dd4e52529   wordpress   "docker-entrypoint.s…"   10 seconds ago   Up 8 seconds   0.0.0.0:8080->80/tcp   dockercomposetest-wordpress-app-1
2a8cc2f01f05   mysql:5.7   "docker-entrypoint.s…"   11 seconds ago   Up 9 seconds   3306/tcp, 33060/tcp    dockercomposetest-wordpressdatabase-1
$ docker network ls
NETWORK ID     NAME                                 DRIVER    SCOPE
0ca790e35c7f   bridge                               bridge    local
1479bb817f44   dockercomposetest_wordpressnetwork   bridge    local	←☆名前可笑しくないか!?
5d44e57d05ed   host                                 host      local
e42e539a73e9   none                                 null      local
$ docker volume ls
DRIVER    VOLUME NAME
local     2cbd58fde5f1d6be3169af340d6fa80c3ff26adb04c1f7432010ebb8109eecc6
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
local     dockercomposetest_wordpressvolume	←☆名前可笑しくないか!?
$ docker-compose ps
NAME                                    COMMAND                  SERVICE             STATUS              PORTS
dockercomposetest-wordpress-app-1       "docker-entrypoint.s…"   wordpress-app       running             0.0.0.0:8080->80/tcp
dockercomposetest-wordpressdatabase-1   "docker-entrypoint.s…"   wordpressdatabase   running             33060/tcp
$
```
過去作成に比べて名前が異なっているが、普通にブラウザで起動確認できた。  
<http://localhost:8080/wp-admin/install.php>


<a name="dockerCloudInfrastructure100007dockercomposecommanddownoption"></a>
コマンド：
**down オプション**  

* オプション  
  * `--rmi 種類`  
  * `-v`・`--volumes`  
  * `--remove-orphans`  

以下、実際の作業。
```terminal
$ docker-compose ps
NAME                                    COMMAND                  SERVICE             STATUS              PORTS
dockercomposetest-wordpress-app-1       "docker-entrypoint.s…"   wordpress-app       running             0.0.0.0:8080->80/tcp
dockercomposetest-wordpressdatabase-1   "docker-entrypoint.s…"   wordpressdatabase   running             33060/tcp
$ docker volume ls
DRIVER    VOLUME NAME
local     2cbd58fde5f1d6be3169af340d6fa80c3ff26adb04c1f7432010ebb8109eecc6
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
local     dockercomposetest_wordpressvolume
$ docker network ls
NETWORK ID     NAME                                 DRIVER    SCOPE
0ca790e35c7f   bridge                               bridge    local
1479bb817f44   dockercomposetest_wordpressnetwork   bridge    local
5d44e57d05ed   host                                 host      local
e42e539a73e9   none                                 null      local
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
370dd4e52529   wordpress   "docker-entrypoint.s…"   16 minutes ago   Up 16 minutes   0.0.0.0:8080->80/tcp   dockercomposetest-wordpress-app-1
2a8cc2f01f05   mysql:5.7   "docker-entrypoint.s…"   17 minutes ago   Up 16 minutes   3306/tcp, 33060/tcp    dockercomposetest-wordpressdatabase-1
$
$ docker-compose down	←☆ドッカーコンポーズの終了。
[+] Running 3/3
 ⠿ Container dockercomposetest-wordpress-app-1      Removed                                                                 1.3s
 ⠿ Container dockercomposetest-wordpressdatabase-1  Removed                                                                 1.9s
 ⠿ Network dockercomposetest_wordpressnetwork       Removed                                                                 0.1s
$
$ docker-compose ps	←☆消えている。
NAME                COMMAND             SERVICE             STATUS              PORTS
$ docker volume ls
DRIVER    VOLUME NAME
local     2cbd58fde5f1d6be3169af340d6fa80c3ff26adb04c1f7432010ebb8109eecc6
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
local     dockercomposetest_wordpressvolume	←☆永続化のために消えない。
$ docker network ls	←☆ネットワーク削除される。
NETWORK ID     NAME      DRIVER    SCOPE
0ca790e35c7f   bridge    bridge    local
5d44e57d05ed   host      host      local
e42e539a73e9   none      null      local
$ docker container ls -a	←☆コンテナ削除される。
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$
```
このボリュームは次回使い回されるため、永続化に成功したと言えるそうだ。  

注意事項として、**\*.yml**ファイルの実行時点でファイル内容を基準に処理が行われる。  
そのため、up後にファイルを変更し、downした場合、破棄されずに残る可能性があるとのこと。  
そのファイルの書き方は・・・[ドッカーファイル](https://docs.docker.jp/engine/reference/builder.html)のこととして記述する？  
専用の[記述説明ページ](https://docs.docker.jp/compose/compose-file.html)があることはあるようだ・・・。  

※おまけ  
ネットワーク作成は明示せず、ドッカーコンポーズ任せにした方がいいようだな(勝手に作って勝手に紐付けてくれるようだ)。  


<a name="dockerCloudInfrastructure100007dockercomposecontainer"></a>
関連コンテナがある場合に限らず、1つを指定して操作できる。  
その場合は、個別コマンドではなく、`docker-compose 〜`になる。  

```terminal
$ ll
total 16
-rw-r--r--  1 asakunotomohiro  staff  693 10 19 23:48 docker-compose2.yml	←☆これを使う。
-rw-r--r--  1 asakunotomohiro  staff  917 10 19 22:59 docker-compose.yml
$ docker-compose -f docker-compose2.yml up -d	←☆ファイル名指定のバックグラウンド起動。
[+] Running 3/3
 ⠿ Network dockercomposetest_default                Created                                                                 0.1s
 ⠿ Container dockercomposetest-wordpressdatabase-1  Started                                                                 0.9s
 ⠿ Container dockercomposetest-wordpress-app-1      Started                                                                 1.9s
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                  NAMES
7f3c1a188766   wordpress   "docker-entrypoint.s…"   15 seconds ago   Up 13 seconds   0.0.0.0:8080->80/tcp   dockercomposetest-wordpress-app-1
79e9e977851a   mysql:5.7   "docker-entrypoint.s…"   15 seconds ago   Up 14 seconds   3306/tcp, 33060/tcp    dockercomposetest-wordpressdatabase-1
$ docker network ls
NETWORK ID     NAME                        DRIVER    SCOPE
0ca790e35c7f   bridge                      bridge    local
ec0e407c39d1   dockercomposetest_default   bridge    local	←☆これ。
5d44e57d05ed   host                        host      local
e42e539a73e9   none                        null      local
$ docker volume ls
DRIVER    VOLUME NAME
local     2cbd58fde5f1d6be3169af340d6fa80c3ff26adb04c1f7432010ebb8109eecc6
local     6eaf897756f1403f0c52d741a9975f9473e43af83361c57c8b508fcaeee988c6
local     35a44c09662f32a350c8adb1ef8122637a2335e9fec49baa9fb5fbbd6c806e02
local     465d0cd1c2c04df9c311ed54b2cd50d2544418023618a30db098d5b4583043c6
local     a6d1c838dfdcb61a881cfeeffe6730c43f95dc25dd4dc1de89d37b549c57040a
local     dockercomposetest_wordpressvolume	←☆これ。
$
```
無事に起動した(ブラウザ確認も出来た)。  
しかし、ボリュームマウントまで成功したか確認していない。  

以下、上記起動のコンテナに個別操作実施。
```terminal
$ docker-compose exec wordpress-app /bin/bash	←☆コンテナを個別指定して入る。
root@7f3c1a188766:/var/www/html# ls /var/www/html
index.php    wp-activate.php     wp-comments-post.php  wp-config.php  wp-includes    wp-login.php     wp-signup.php
license.txt  wp-admin        wp-config-docker.php  wp-content     wp-links-opml.php  wp-mail.php      wp-trackback.php
readme.html  wp-blog-header.php  wp-config-sample.php  wp-cron.php    wp-load.php    wp-settings.php  xmlrpc.php
root@7f3c1a188766:/var/www/html# exit
exit
$ docker-compose stop wordpressdatabase	←☆コンテナを個別指定して停止する。
[+] Running 1/1
 ⠿ Container dockercomposetest-wordpressdatabase-1  Stopped                                                                 1.3s
$ docker-compose ps
NAME                                    COMMAND                  SERVICE             STATUS              PORTS
dockercomposetest-wordpress-app-1       "docker-entrypoint.s…"   wordpress-app       running             0.0.0.0:8080->80/tcp
dockercomposetest-wordpressdatabase-1   "docker-entrypoint.s…"   wordpressdatabase   exited (0)	←☆止まっている。
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS                      PORTS                  NAMES
7f3c1a188766   wordpress   "docker-entrypoint.s…"   5 minutes ago   Up 5 minutes                0.0.0.0:8080->80/tcp   dockercomposetest-wordpress-app-1
79e9e977851a   mysql:5.7   "docker-entrypoint.s…"   5 minutes ago   Exited (0) 18 seconds ago                          dockercomposetest-wordpressdatabase-1	←☆止まっている。
$
$ docker-compose start wordpressdatabase	←☆個別に再開。
[+] Running 1/1
 ⠿ Container dockercomposetest-wordpressdatabase-1  Started                                                                 0.6s
$ docker container ls -a	←☆2種類とも稼働している。
CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS         PORTS                  NAMES
7f3c1a188766   wordpress   "docker-entrypoint.s…"   6 minutes ago   Up 6 minutes   0.0.0.0:8080->80/tcp   dockercomposetest-wordpress-app-1
79e9e977851a   mysql:5.7   "docker-entrypoint.s…"   6 minutes ago   Up 4 seconds   3306/tcp, 33060/tcp    dockercomposetest-wordpressdatabase-1
$ docker-compose ps
NAME                                    COMMAND                  SERVICE             STATUS              PORTS
dockercomposetest-wordpress-app-1       "docker-entrypoint.s…"   wordpress-app       running             0.0.0.0:8080->80/tcp
dockercomposetest-wordpressdatabase-1   "docker-entrypoint.s…"   wordpressdatabase   running             33060/tcp
$
```
上記で1つを止めたときに、ブラウザ確認したとき、**Error establishing a database connection**のエラーが表示された。  
※個別で名指しする場合、**\*.yml**ファイルに記述したコンテナ名などを指定する必要がある。  


<a id="dockerCloudInfrastructure100006"></a>
### コンテナのネットワーク
Dockerホスト側で複数のコンテナを起動できるが、それらは独立しており、通信できない。  
それを可能にできるのがネットワーク構築になる。  

* 3種類のネットワーク環境  
  * Dockerホストとコンテナ間の通信。  
  * コンテナ同士の通信。  
  * ？  

* 3種類のネットワーク環境  
  * [bridge](#dockerCloudInfrastructure100006bridgenetwork)  
    規定のネットワーク。  
  * [host](#dockerCloudInfrastructure100006networkhostnone)  
    Dockerホスト側のIPアドレスと共有する。  
  * [none](#dockerCloudInfrastructure100006networkhostnone)  
    完全に隔離された環境になる。  


<a name="dockerCloudInfrastructure100006bridgenetwork"></a>
#### コンテナのBridgeネットワーク
2種類のコンテナを異なるポートを割り当てて作成する。  

以下、作業。
```terminal
$ docker container ls
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run -dit --name bridgeContainer001 -p 8080:80 httpd:2.4
86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737
$ docker run -dit --name bridgeContainer002 -p 8081:80 httpd:2.4
39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   5 seconds ago        Up 4 seconds        0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8080->80/tcp   bridgeContainer001
$
```

それぞれのコンテナに割り当てられたIPアドレスを確認する。  
* IPアドレスの確認方法  
  * `docker exec`によるコンテナに入り込んで直接確認する。  
    しかし、コンテナ側にその確認用コマンドが揃っている前提が必要。  
    ※今回のhttpdにはコマンドが用意されていない。  
  * `docker container inspect`によるDockerホスト側からコンテナの詳細を確認する。  
    **NetworkSettings**にIPアドレスが記載されている。  

<details><summary>IPアドレスの確認作業</summary>

```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS         PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   6 minutes ago   Up 6 minutes   0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   8 minutes ago   Up 8 minutes   0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker container inspect bridgeContainer001
[
    {
        "Id": "86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737",
        "Created": "2021-10-16T06:17:34.0361261Z",
        "Path": "httpd-foreground",
        "Args": [],
        "State": {
            "Status": "running",
            "Running": true,
            "Paused": false,
            "Restarting": false,
            "OOMKilled": false,
            "Dead": false,
            "Pid": 2817,
            "ExitCode": 0,
            "Error": "",
            "StartedAt": "2021-10-16T06:17:35.6931259Z",
            "FinishedAt": "0001-01-01T00:00:00Z"
        },
        "Image": "sha256:be1298ceb0ada15f3e792ca82f1c22564497f2a90747104d821edef0f4c5ec04",
        "ResolvConfPath": "/var/lib/docker/containers/86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737/resolv.conf",
        "HostnamePath": "/var/lib/docker/containers/86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737/hostname",
        "HostsPath": "/var/lib/docker/containers/86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737/hosts",
        "LogPath": "/var/lib/docker/containers/86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737/86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737-json.log",
        "Name": "/bridgeContainer001",
        "RestartCount": 0,
        "Driver": "overlay2",
        "Platform": "linux",
        "MountLabel": "",
        "ProcessLabel": "",
        "AppArmorProfile": "",
        "ExecIDs": null,
        "HostConfig": {
            "Binds": null,
            "ContainerIDFile": "",
            "LogConfig": {
                "Type": "json-file",
                "Config": {}
            },
            "NetworkMode": "default",
            "PortBindings": {
                "80/tcp": [
                    {
                        "HostIp": "",
                        "HostPort": "8080"
                    }
                ]
            },
            "RestartPolicy": {
                "Name": "no",
                "MaximumRetryCount": 0
            },
            "AutoRemove": false,
            "VolumeDriver": "",
            "VolumesFrom": null,
            "CapAdd": null,
            "CapDrop": null,
            "CgroupnsMode": "host",
            "Dns": [],
            "DnsOptions": [],
            "DnsSearch": [],
            "ExtraHosts": null,
            "GroupAdd": null,
            "IpcMode": "private",
            "Cgroup": "",
            "Links": null,
            "OomScoreAdj": 0,
            "PidMode": "",
            "Privileged": false,
            "PublishAllPorts": false,
            "ReadonlyRootfs": false,
            "SecurityOpt": null,
            "UTSMode": "",
            "UsernsMode": "",
            "ShmSize": 67108864,
            "Runtime": "runc",
            "ConsoleSize": [
                0,
                0
            ],
            "Isolation": "",
            "CpuShares": 0,
            "Memory": 0,
            "NanoCpus": 0,
            "CgroupParent": "",
            "BlkioWeight": 0,
            "BlkioWeightDevice": [],
            "BlkioDeviceReadBps": null,
            "BlkioDeviceWriteBps": null,
            "BlkioDeviceReadIOps": null,
            "BlkioDeviceWriteIOps": null,
            "CpuPeriod": 0,
            "CpuQuota": 0,
            "CpuRealtimePeriod": 0,
            "CpuRealtimeRuntime": 0,
            "CpusetCpus": "",
            "CpusetMems": "",
            "Devices": [],
            "DeviceCgroupRules": null,
            "DeviceRequests": null,
            "KernelMemory": 0,
            "KernelMemoryTCP": 0,
            "MemoryReservation": 0,
            "MemorySwap": 0,
            "MemorySwappiness": null,
            "OomKillDisable": false,
            "PidsLimit": null,
            "Ulimits": null,
            "CpuCount": 0,
            "CpuPercent": 0,
            "IOMaximumIOps": 0,
            "IOMaximumBandwidth": 0,
            "MaskedPaths": [
                "/proc/asound",
                "/proc/acpi",
                "/proc/kcore",
                "/proc/keys",
                "/proc/latency_stats",
                "/proc/timer_list",
                "/proc/timer_stats",
                "/proc/sched_debug",
                "/proc/scsi",
                "/sys/firmware"
            ],
            "ReadonlyPaths": [
                "/proc/bus",
                "/proc/fs",
                "/proc/irq",
                "/proc/sys",
                "/proc/sysrq-trigger"
            ]
        },
        "GraphDriver": {
            "Data": {
                "LowerDir": "/var/lib/docker/overlay2/5708d3dd20114090174edb999d62b692fdc963afe66a20323bad21aabc1a501f-init/diff:/var/lib/docker/overlay2/a0e058774883b9c4006fe65e1cc5ae5caa24019855e098b89034ec5947f026a4/diff:/var/lib/docker/overlay2/e04a916d32ebcc1ce0d144f95d56c2154a7ecd1ff01017b009702d9855e774ff/diff:/var/lib/docker/overlay2/53c33a0cc3e660ce0b94fe0855719fe99628d20e29d969d69c4ffdfa8d5fac82/diff:/var/lib/docker/overlay2/1f71a9c177917cb707a11bb5e1d4e5689c90b730cddadc614b023cab1fa12bd4/diff:/var/lib/docker/overlay2/8974b259b6c004b5ffd5f6e7aaea7f2cd4a1a608a5b54cebad1b558bb8d43f4e/diff",
                "MergedDir": "/var/lib/docker/overlay2/5708d3dd20114090174edb999d62b692fdc963afe66a20323bad21aabc1a501f/merged",
                "UpperDir": "/var/lib/docker/overlay2/5708d3dd20114090174edb999d62b692fdc963afe66a20323bad21aabc1a501f/diff",
                "WorkDir": "/var/lib/docker/overlay2/5708d3dd20114090174edb999d62b692fdc963afe66a20323bad21aabc1a501f/work"
            },
            "Name": "overlay2"
        },
        "Mounts": [],
        "Config": {
            "Hostname": "86241e4526c7",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Tty": true,
            "OpenStdin": true,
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
            "Image": "httpd:2.4",
            "Volumes": null,
            "WorkingDir": "/usr/local/apache2",
            "Entrypoint": null,
            "OnBuild": null,
            "Labels": {},
            "StopSignal": "SIGWINCH"
        },
        "NetworkSettings": {
            "Bridge": "",
            "SandboxID": "7e944273457da51e6d9e9c6cfb3a0857f58ddeb3dc7fd383f2e9addb4a52ff7f",
            "HairpinMode": false,
            "LinkLocalIPv6Address": "",
            "LinkLocalIPv6PrefixLen": 0,
            "Ports": {
                "80/tcp": [
                    {
                        "HostIp": "0.0.0.0",
                        "HostPort": "8080"
                    }
                ]
            },
            "SandboxKey": "/var/run/docker/netns/7e944273457d",
            "SecondaryIPAddresses": null,
            "SecondaryIPv6Addresses": null,
            "EndpointID": "e7f7756f2112a303672dc26bde770dd794089d77207770e60d271733fad906a2",
            "Gateway": "172.17.0.1",
            "GlobalIPv6Address": "",
            "GlobalIPv6PrefixLen": 0,
            "IPAddress": "172.17.0.2",	←☆これ。
            "IPPrefixLen": 16,
            "IPv6Gateway": "",
            "MacAddress": "02:42:ac:11:00:02",
            "Networks": {
                "bridge": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": null,
                    "NetworkID": "ab02a40dbd9a176e1285604523ee0c26b004ed3d279ab3f568096f622cb3e617",
                    "EndpointID": "e7f7756f2112a303672dc26bde770dd794089d77207770e60d271733fad906a2",
                    "Gateway": "172.17.0.1",
                    "IPAddress": "172.17.0.2",
                    "IPPrefixLen": 16,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "MacAddress": "02:42:ac:11:00:02",
                    "DriverOpts": null
                }
            }
        }
    }
]
$ docker container inspect bridgeContainer002
[
    {
        "Id": "39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0",
        "Created": "2021-10-16T06:19:19.0723808Z",
        "Path": "httpd-foreground",
        "Args": [],
        "State": {
            "Status": "running",
            "Running": true,
            "Paused": false,
            "Restarting": false,
            "OOMKilled": false,
            "Dead": false,
            "Pid": 2995,
            "ExitCode": 0,
            "Error": "",
            "StartedAt": "2021-10-16T06:19:19.6515236Z",
            "FinishedAt": "0001-01-01T00:00:00Z"
        },
        "Image": "sha256:be1298ceb0ada15f3e792ca82f1c22564497f2a90747104d821edef0f4c5ec04",
        "ResolvConfPath": "/var/lib/docker/containers/39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0/resolv.conf",
        "HostnamePath": "/var/lib/docker/containers/39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0/hostname",
        "HostsPath": "/var/lib/docker/containers/39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0/hosts",
        "LogPath": "/var/lib/docker/containers/39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0/39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0-json.log",
        "Name": "/bridgeContainer002",
        "RestartCount": 0,
        "Driver": "overlay2",
        "Platform": "linux",
        "MountLabel": "",
        "ProcessLabel": "",
        "AppArmorProfile": "",
        "ExecIDs": null,
        "HostConfig": {
            "Binds": null,
            "ContainerIDFile": "",
            "LogConfig": {
                "Type": "json-file",
                "Config": {}
            },
            "NetworkMode": "default",
            "PortBindings": {
                "80/tcp": [
                    {
                        "HostIp": "",
                        "HostPort": "8081"
                    }
                ]
            },
            "RestartPolicy": {
                "Name": "no",
                "MaximumRetryCount": 0
            },
            "AutoRemove": false,
            "VolumeDriver": "",
            "VolumesFrom": null,
            "CapAdd": null,
            "CapDrop": null,
            "CgroupnsMode": "host",
            "Dns": [],
            "DnsOptions": [],
            "DnsSearch": [],
            "ExtraHosts": null,
            "GroupAdd": null,
            "IpcMode": "private",
            "Cgroup": "",
            "Links": null,
            "OomScoreAdj": 0,
            "PidMode": "",
            "Privileged": false,
            "PublishAllPorts": false,
            "ReadonlyRootfs": false,
            "SecurityOpt": null,
            "UTSMode": "",
            "UsernsMode": "",
            "ShmSize": 67108864,
            "Runtime": "runc",
            "ConsoleSize": [
                0,
                0
            ],
            "Isolation": "",
            "CpuShares": 0,
            "Memory": 0,
            "NanoCpus": 0,
            "CgroupParent": "",
            "BlkioWeight": 0,
            "BlkioWeightDevice": [],
            "BlkioDeviceReadBps": null,
            "BlkioDeviceWriteBps": null,
            "BlkioDeviceReadIOps": null,
            "BlkioDeviceWriteIOps": null,
            "CpuPeriod": 0,
            "CpuQuota": 0,
            "CpuRealtimePeriod": 0,
            "CpuRealtimeRuntime": 0,
            "CpusetCpus": "",
            "CpusetMems": "",
            "Devices": [],
            "DeviceCgroupRules": null,
            "DeviceRequests": null,
            "KernelMemory": 0,
            "KernelMemoryTCP": 0,
            "MemoryReservation": 0,
            "MemorySwap": 0,
            "MemorySwappiness": null,
            "OomKillDisable": false,
            "PidsLimit": null,
            "Ulimits": null,
            "CpuCount": 0,
            "CpuPercent": 0,
            "IOMaximumIOps": 0,
            "IOMaximumBandwidth": 0,
            "MaskedPaths": [
                "/proc/asound",
                "/proc/acpi",
                "/proc/kcore",
                "/proc/keys",
                "/proc/latency_stats",
                "/proc/timer_list",
                "/proc/timer_stats",
                "/proc/sched_debug",
                "/proc/scsi",
                "/sys/firmware"
            ],
            "ReadonlyPaths": [
                "/proc/bus",
                "/proc/fs",
                "/proc/irq",
                "/proc/sys",
                "/proc/sysrq-trigger"
            ]
        },
        "GraphDriver": {
            "Data": {
                "LowerDir": "/var/lib/docker/overlay2/1a9c30a23f40d7181d901df70488553ada5c2155ce9784150be26fdf9808bf6a-init/diff:/var/lib/docker/overlay2/a0e058774883b9c4006fe65e1cc5ae5caa24019855e098b89034ec5947f026a4/diff:/var/lib/docker/overlay2/e04a916d32ebcc1ce0d144f95d56c2154a7ecd1ff01017b009702d9855e774ff/diff:/var/lib/docker/overlay2/53c33a0cc3e660ce0b94fe0855719fe99628d20e29d969d69c4ffdfa8d5fac82/diff:/var/lib/docker/overlay2/1f71a9c177917cb707a11bb5e1d4e5689c90b730cddadc614b023cab1fa12bd4/diff:/var/lib/docker/overlay2/8974b259b6c004b5ffd5f6e7aaea7f2cd4a1a608a5b54cebad1b558bb8d43f4e/diff",
                "MergedDir": "/var/lib/docker/overlay2/1a9c30a23f40d7181d901df70488553ada5c2155ce9784150be26fdf9808bf6a/merged",
                "UpperDir": "/var/lib/docker/overlay2/1a9c30a23f40d7181d901df70488553ada5c2155ce9784150be26fdf9808bf6a/diff",
                "WorkDir": "/var/lib/docker/overlay2/1a9c30a23f40d7181d901df70488553ada5c2155ce9784150be26fdf9808bf6a/work"
            },
            "Name": "overlay2"
        },
        "Mounts": [],
        "Config": {
            "Hostname": "39093a4e4280",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Tty": true,
            "OpenStdin": true,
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
            "Image": "httpd:2.4",
            "Volumes": null,
            "WorkingDir": "/usr/local/apache2",
            "Entrypoint": null,
            "OnBuild": null,
            "Labels": {},
            "StopSignal": "SIGWINCH"
        },
        "NetworkSettings": {
            "Bridge": "",
            "SandboxID": "91e2ae25aa5e5de3ea3beeb4ed39eab4f7ac346f39c9577cd242d0638e3042f4",
            "HairpinMode": false,
            "LinkLocalIPv6Address": "",
            "LinkLocalIPv6PrefixLen": 0,
            "Ports": {
                "80/tcp": [
                    {
                        "HostIp": "0.0.0.0",
                        "HostPort": "8081"
                    }
                ]
            },
            "SandboxKey": "/var/run/docker/netns/91e2ae25aa5e",
            "SecondaryIPAddresses": null,
            "SecondaryIPv6Addresses": null,
            "EndpointID": "37710b6f0785954b613cb14800975a9f8979c61197cee9b8005bf8895682c05a",
            "Gateway": "172.17.0.1",
            "GlobalIPv6Address": "",
            "GlobalIPv6PrefixLen": 0,
            "IPAddress": "172.17.0.3",	←☆これ。
            "IPPrefixLen": 16,
            "IPv6Gateway": "",
            "MacAddress": "02:42:ac:11:00:03",
            "Networks": {
                "bridge": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": null,
                    "NetworkID": "ab02a40dbd9a176e1285604523ee0c26b004ed3d279ab3f568096f622cb3e617",
                    "EndpointID": "37710b6f0785954b613cb14800975a9f8979c61197cee9b8005bf8895682c05a",
                    "Gateway": "172.17.0.1",
                    "IPAddress": "172.17.0.3",
                    "IPPrefixLen": 16,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "MacAddress": "02:42:ac:11:00:03",
                    "DriverOpts": null
                }
            }
        }
    }
]
$
```

</details>

以下は、上記の最小限の表示方法。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   9 minutes ago    Up 9 minutes    0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   11 minutes ago   Up 11 minutes   0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker container inspect --format="{{.NetworkSettings.IPAddress}}" bridgeContainer001
172.17.0.2
$ docker container inspect --format="{{.NetworkSettings.IPAddress}}" bridgeContainer002
172.17.0.3
$
$ docker container inspect --format="{{.networksettings.ipaddress}}" bridgeContainer001	←☆大小文字は区別するようだ。

Template parsing error: template: :1:18: executing "" at <.networksettings.ipaddress>: map has no entry for key "networksettings"
$
```

以下は、上記の応用として、Portsを表示した(フォーマットオプションはGo言語のtemplateパッケージ書式に則っているとのこと)。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   14 minutes ago   Up 14 minutes   0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   15 minutes ago   Up 15 minutes   0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker container inspect --format='{{range $p, $conf := .NetworkSettings.Ports}} {{$p}} -> {{(index $conf 0).HostPort}} {{end}}' bridgeContainer001
 80/tcp -> 8080
$ docker container inspect --format='{{range $p, $conf := .NetworkSettings.Ports}} {{$p}} -> {{(index $conf 0).HostPort}} {{end}}' bridgeContainer002
 80/tcp -> 8081
$
$ docker network inspect --format='{{range $p, $conf := .Containers}} {{$conf.Name}} -> {{$conf.IPv4Address}}{{"\n"}} {{end}}' bridge
 bridgeContainer002 -> 172.17.0.3/16
 bridgeContainer001 -> 172.17.0.2/16

$
```

Docker EngineをインストールしたLinuxホスト側のIPアドレスは、**docker0**と言うネットワークインタフェイスが用意されるようだが、Macにはなかった。  
では、MacでのDockerホスト用IPアドレスは何？  

<details><summary>MacでのDockerホスト側のIPアドレス不明</summary>

以下、Dockerホスト側のIPアドレス(bridge0でいい？)。
```terminal
$ ifconfig bridge0
bridge0: flags=8863<UP,BROADCAST,SMART,RUNNING,SIMPLEX,MULTICAST> mtu 1500
    options=63<RXCSUM,TXCSUM,TSO4,TSO6>
    ether f2:00:a4:f1:f2:01 
    Configuration:
        id 0:0:0:0:0:0 priority 0 hellotime 0 fwddelay 0
        maxage 0 holdcnt 0 proto stp maxaddr 100 timeout 1200
        root id 0:0:0:0:0:0 priority 0 ifcost 0 port 0
        ipfilter disabled flags 0x2
    member: en1 flags=3<LEARNING,DISCOVER>
            ifmaxaddr 0 port 12 priority 0 path cost 0
    member: en2 flags=3<LEARNING,DISCOVER>
            ifmaxaddr 0 port 13 priority 0 path cost 0
    Address cache:
    nd6 options=201<PERFORMNUD,DAD>
    media: <unknown type>
    status: inactive
$
$ ifconfig | grep docker
$
```
違うな。  
IPアドレスらしきものが見当たらない。  

普通に表示させれば良いのか。
```terminal
$ cat /etc/hosts
##
# Host Database
#
# localhost is used to configure the loopback interface
# when the system is booting.  Do not change this entry.
##
127.0.0.1   localhost
255.255.255.255 broadcasthost
::1             localhost
# Added by Docker Desktop	←☆ドッカーが勝手に追加した？
# To allow the same kube context to work on the host and the container:
127.0.0.1 kubernetes.docker.internal
# End of section
$ ifconfig | head -11
lo0: flags=8049<UP,LOOPBACK,RUNNING,MULTICAST> mtu 16384
    options=1203<RXCSUM,TXCSUM,TXSTATUS,SW_TIMESTAMP>
    inet 127.0.0.1 netmask 0xff000000	←☆これ？
    inet6 ::1 prefixlen 128
    inet6 fe80::1%lo0 prefixlen 64 scopeid 0x1
    nd6 options=201<PERFORMNUD,DAD>
gif0: flags=8010<POINTOPOINT,MULTICAST> mtu 1280
stf0: flags=0<> mtu 1280
XHC20: flags=0<> mtu 0
XHC0: flags=0<> mtu 0
VHC128: flags=0<> mtu 0
$
```
あり得ないようにも思うが、どこで設定されたのだろう。  

あぁMacに**iptables**がない。
```terminal
$ iptables --list -t nat -n
-bash: iptables: command not found
$
```

</details>

<a name="dockerCloudInfrastructure100006hostbridgenetwork"></a>
以降、Dockerホスト同士の通信  
※ubuntuをイメージとして取得し、コンテナ作成後にコンテナに接続する。

<details><summary>環境構築</summary>

必要なソフトウェアのインストール。  

* 3種類のコマンド実行  
  * `apt update`  
  * `apt -y upgrade`  
  * `apt install -y iproute2 iputils-ping curl`  

以下、このコマンドを使った作業記録。
```terminal
$ docker run --rm -it ubuntu /bin/bash
Unable to find image 'ubuntu:latest' locally
latest: Pulling from library/ubuntu
7b1a6ab2e44d: Pull complete
Digest: sha256:626ffe58f6e7566e00254b638eb7e0f3b11d4da9675088f4781a50ae288f3322
Status: Downloaded newer image for ubuntu:latest
root@63576e6a6a16:/# apt update
Get:1 http://security.ubuntu.com/ubuntu focal-security InRelease [114 kB]
Get:2 http://archive.ubuntu.com/ubuntu focal InRelease [265 kB]
Get:3 http://archive.ubuntu.com/ubuntu focal-updates InRelease [114 kB]
Get:4 http://security.ubuntu.com/ubuntu focal-security/restricted amd64 Packages [583 kB]
Get:5 http://archive.ubuntu.com/ubuntu focal-backports InRelease [101 kB]
Get:6 http://archive.ubuntu.com/ubuntu focal/restricted amd64 Packages [33.4 kB]
Get:7 http://archive.ubuntu.com/ubuntu focal/universe amd64 Packages [11.3 MB]
Get:8 http://security.ubuntu.com/ubuntu focal-security/universe amd64 Packages [796 kB]
Get:9 http://security.ubuntu.com/ubuntu focal-security/main amd64 Packages [1137 kB]
Get:10 http://security.ubuntu.com/ubuntu focal-security/multiverse amd64 Packages [30.1 kB]
Get:11 http://archive.ubuntu.com/ubuntu focal/main amd64 Packages [1275 kB]
Get:12 http://archive.ubuntu.com/ubuntu focal/multiverse amd64 Packages [177 kB]
Get:13 http://archive.ubuntu.com/ubuntu focal-updates/multiverse amd64 Packages [33.4 kB]
Get:14 http://archive.ubuntu.com/ubuntu focal-updates/universe amd64 Packages [1084 kB]
Get:15 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 Packages [1586 kB]
Get:16 http://archive.ubuntu.com/ubuntu focal-updates/restricted amd64 Packages [637 kB]
Get:17 http://archive.ubuntu.com/ubuntu focal-backports/main amd64 Packages [2668 B]
Get:18 http://archive.ubuntu.com/ubuntu focal-backports/universe amd64 Packages [6310 B]
Fetched 19.3 MB in 9s (2094 kB/s)
Reading package lists... Done
Building dependency tree
Reading state information... Done
All packages are up to date.
root@63576e6a6a16:/# apt -y upgrade
Reading package lists... Done
Building dependency tree
Reading state information... Done
Calculating upgrade... Done
0 upgraded, 0 newly installed, 0 to remove and 0 not upgraded.
root@63576e6a6a16:/# apt install -y iproute2 iputils-ping curl
Reading package lists... Done
Building dependency tree
Reading state information... Done
The following additional packages will be installed:
  ca-certificates krb5-locales libasn1-8-heimdal libatm1 libbrotli1 libbsd0 libcap2 libcap2-bin libcurl4 libelf1
  libgssapi-krb5-2 libgssapi3-heimdal libhcrypto4-heimdal libheimbase1-heimdal libheimntlm0-heimdal libhx509-5-heimdal
  libk5crypto3 libkeyutils1 libkrb5-26-heimdal libkrb5-3 libkrb5support0 libldap-2.4-2 libldap-common libmnl0 libnghttp2-14
  libpam-cap libpsl5 libroken18-heimdal librtmp1 libsasl2-2 libsasl2-modules libsasl2-modules-db libsqlite3-0 libssh-4
  libssl1.1 libwind0-heimdal libxtables12 openssl publicsuffix
Suggested packages:
  iproute2-doc krb5-doc krb5-user libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal libsasl2-modules-ldap
  libsasl2-modules-otp libsasl2-modules-sql
The following NEW packages will be installed:
  ca-certificates curl iproute2 iputils-ping krb5-locales libasn1-8-heimdal libatm1 libbrotli1 libbsd0 libcap2 libcap2-bin
  libcurl4 libelf1 libgssapi-krb5-2 libgssapi3-heimdal libhcrypto4-heimdal libheimbase1-heimdal libheimntlm0-heimdal
  libhx509-5-heimdal libk5crypto3 libkeyutils1 libkrb5-26-heimdal libkrb5-3 libkrb5support0 libldap-2.4-2 libldap-common
  libmnl0 libnghttp2-14 libpam-cap libpsl5 libroken18-heimdal librtmp1 libsasl2-2 libsasl2-modules libsasl2-modules-db
  libsqlite3-0 libssh-4 libssl1.1 libwind0-heimdal libxtables12 openssl publicsuffix
0 upgraded, 42 newly installed, 0 to remove and 0 not upgraded.
Need to get 6546 kB of archives.
After this operation, 20.5 MB of additional disk space will be used.
Get:1 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libssl1.1 amd64 1.1.1f-1ubuntu2.8 [1320 kB]
Get:2 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 openssl amd64 1.1.1f-1ubuntu2.8 [620 kB]
Get:3 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 ca-certificates all 20210119~20.04.2 [145 kB]
Get:4 http://archive.ubuntu.com/ubuntu focal/main amd64 libbsd0 amd64 0.10.0-1 [45.4 kB]
Get:5 http://archive.ubuntu.com/ubuntu focal/main amd64 libcap2 amd64 1:2.32-1 [15.9 kB]
Get:6 http://archive.ubuntu.com/ubuntu focal/main amd64 libelf1 amd64 0.176-1.1build1 [44.0 kB]
Get:7 http://archive.ubuntu.com/ubuntu focal/main amd64 libmnl0 amd64 1.0.4-2 [12.3 kB]
Get:8 http://archive.ubuntu.com/ubuntu focal/main amd64 libxtables12 amd64 1.8.4-3ubuntu2 [28.4 kB]
Get:9 http://archive.ubuntu.com/ubuntu focal/main amd64 libcap2-bin amd64 1:2.32-1 [26.2 kB]
Get:10 http://archive.ubuntu.com/ubuntu focal/main amd64 iproute2 amd64 5.5.0-1ubuntu1 [858 kB]
Get:11 http://archive.ubuntu.com/ubuntu focal/main amd64 iputils-ping amd64 3:20190709-3 [40.1 kB]
Get:12 http://archive.ubuntu.com/ubuntu focal/main amd64 libatm1 amd64 1:2.5.1-4 [21.8 kB]
Get:13 http://archive.ubuntu.com/ubuntu focal/main amd64 libpam-cap amd64 1:2.32-1 [8352 B]
Get:14 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libsqlite3-0 amd64 3.31.1-4ubuntu0.2 [549 kB]
Get:15 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 krb5-locales all 1.17-6ubuntu4.1 [11.4 kB]
Get:16 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libkrb5support0 amd64 1.17-6ubuntu4.1 [30.9 kB]
Get:17 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libk5crypto3 amd64 1.17-6ubuntu4.1 [79.9 kB]
Get:18 http://archive.ubuntu.com/ubuntu focal/main amd64 libkeyutils1 amd64 1.6-6ubuntu1 [10.2 kB]
Get:19 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libkrb5-3 amd64 1.17-6ubuntu4.1 [330 kB]
Get:20 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libgssapi-krb5-2 amd64 1.17-6ubuntu4.1 [121 kB]
Get:21 http://archive.ubuntu.com/ubuntu focal/main amd64 libpsl5 amd64 0.21.0-1ubuntu1 [51.5 kB]
Get:22 http://archive.ubuntu.com/ubuntu focal/main amd64 publicsuffix all 20200303.0012-1 [111 kB]
Get:23 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libbrotli1 amd64 1.0.7-6ubuntu0.1 [267 kB]
Get:24 http://archive.ubuntu.com/ubuntu focal/main amd64 libroken18-heimdal amd64 7.7.0+dfsg-1ubuntu1 [41.8 kB]
Get:25 http://archive.ubuntu.com/ubuntu focal/main amd64 libasn1-8-heimdal amd64 7.7.0+dfsg-1ubuntu1 [181 kB]
Get:26 http://archive.ubuntu.com/ubuntu focal/main amd64 libheimbase1-heimdal amd64 7.7.0+dfsg-1ubuntu1 [29.7 kB]
Get:27 http://archive.ubuntu.com/ubuntu focal/main amd64 libhcrypto4-heimdal amd64 7.7.0+dfsg-1ubuntu1 [87.9 kB]
Get:28 http://archive.ubuntu.com/ubuntu focal/main amd64 libwind0-heimdal amd64 7.7.0+dfsg-1ubuntu1 [48.0 kB]
Get:29 http://archive.ubuntu.com/ubuntu focal/main amd64 libhx509-5-heimdal amd64 7.7.0+dfsg-1ubuntu1 [107 kB]
Get:30 http://archive.ubuntu.com/ubuntu focal/main amd64 libkrb5-26-heimdal amd64 7.7.0+dfsg-1ubuntu1 [208 kB]
Get:31 http://archive.ubuntu.com/ubuntu focal/main amd64 libheimntlm0-heimdal amd64 7.7.0+dfsg-1ubuntu1 [15.1 kB]
Get:32 http://archive.ubuntu.com/ubuntu focal/main amd64 libgssapi3-heimdal amd64 7.7.0+dfsg-1ubuntu1 [96.1 kB]
Get:33 http://archive.ubuntu.com/ubuntu focal/main amd64 libsasl2-modules-db amd64 2.1.27+dfsg-2 [14.9 kB]
Get:34 http://archive.ubuntu.com/ubuntu focal/main amd64 libsasl2-2 amd64 2.1.27+dfsg-2 [49.3 kB]
Get:35 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libldap-common all 2.4.49+dfsg-2ubuntu1.8 [16.6 kB]
Get:36 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libldap-2.4-2 amd64 2.4.49+dfsg-2ubuntu1.8 [155 kB]
Get:37 http://archive.ubuntu.com/ubuntu focal/main amd64 libnghttp2-14 amd64 1.40.0-1build1 [78.7 kB]
Get:38 http://archive.ubuntu.com/ubuntu focal/main amd64 librtmp1 amd64 2.4+20151223.gitfa8646d.1-2build1 [54.9 kB]
Get:39 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libssh-4 amd64 0.9.3-2ubuntu2.2 [170 kB]
Get:40 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 libcurl4 amd64 7.68.0-1ubuntu2.7 [234 kB]
Get:41 http://archive.ubuntu.com/ubuntu focal-updates/main amd64 curl amd64 7.68.0-1ubuntu2.7 [161 kB]
Get:42 http://archive.ubuntu.com/ubuntu focal/main amd64 libsasl2-modules amd64 2.1.27+dfsg-2 [49.1 kB]
Fetched 6546 kB in 10s (648 kB/s)
debconf: delaying package configuration, since apt-utils is not installed
Selecting previously unselected package libssl1.1:amd64.
(Reading database ... 4127 files and directories currently installed.)
Preparing to unpack .../00-libssl1.1_1.1.1f-1ubuntu2.8_amd64.deb ...
Unpacking libssl1.1:amd64 (1.1.1f-1ubuntu2.8) ...
Selecting previously unselected package openssl.
Preparing to unpack .../01-openssl_1.1.1f-1ubuntu2.8_amd64.deb ...
Unpacking openssl (1.1.1f-1ubuntu2.8) ...
Selecting previously unselected package ca-certificates.
Preparing to unpack .../02-ca-certificates_20210119~20.04.2_all.deb ...
Unpacking ca-certificates (20210119~20.04.2) ...
Selecting previously unselected package libbsd0:amd64.
Preparing to unpack .../03-libbsd0_0.10.0-1_amd64.deb ...
Unpacking libbsd0:amd64 (0.10.0-1) ...
Selecting previously unselected package libcap2:amd64.
Preparing to unpack .../04-libcap2_1%3a2.32-1_amd64.deb ...
Unpacking libcap2:amd64 (1:2.32-1) ...
Selecting previously unselected package libelf1:amd64.
Preparing to unpack .../05-libelf1_0.176-1.1build1_amd64.deb ...
Unpacking libelf1:amd64 (0.176-1.1build1) ...
Selecting previously unselected package libmnl0:amd64.
Preparing to unpack .../06-libmnl0_1.0.4-2_amd64.deb ...
Unpacking libmnl0:amd64 (1.0.4-2) ...
Selecting previously unselected package libxtables12:amd64.
Preparing to unpack .../07-libxtables12_1.8.4-3ubuntu2_amd64.deb ...
Unpacking libxtables12:amd64 (1.8.4-3ubuntu2) ...
Selecting previously unselected package libcap2-bin.
Preparing to unpack .../08-libcap2-bin_1%3a2.32-1_amd64.deb ...
Unpacking libcap2-bin (1:2.32-1) ...
Selecting previously unselected package iproute2.
Preparing to unpack .../09-iproute2_5.5.0-1ubuntu1_amd64.deb ...
Unpacking iproute2 (5.5.0-1ubuntu1) ...
Selecting previously unselected package iputils-ping.
Preparing to unpack .../10-iputils-ping_3%3a20190709-3_amd64.deb ...
Unpacking iputils-ping (3:20190709-3) ...
Selecting previously unselected package libatm1:amd64.
Preparing to unpack .../11-libatm1_1%3a2.5.1-4_amd64.deb ...
Unpacking libatm1:amd64 (1:2.5.1-4) ...
Selecting previously unselected package libpam-cap:amd64.
Preparing to unpack .../12-libpam-cap_1%3a2.32-1_amd64.deb ...
Unpacking libpam-cap:amd64 (1:2.32-1) ...
Selecting previously unselected package libsqlite3-0:amd64.
Preparing to unpack .../13-libsqlite3-0_3.31.1-4ubuntu0.2_amd64.deb ...
Unpacking libsqlite3-0:amd64 (3.31.1-4ubuntu0.2) ...
Selecting previously unselected package krb5-locales.
Preparing to unpack .../14-krb5-locales_1.17-6ubuntu4.1_all.deb ...
Unpacking krb5-locales (1.17-6ubuntu4.1) ...
Selecting previously unselected package libkrb5support0:amd64.
Preparing to unpack .../15-libkrb5support0_1.17-6ubuntu4.1_amd64.deb ...
Unpacking libkrb5support0:amd64 (1.17-6ubuntu4.1) ...
Selecting previously unselected package libk5crypto3:amd64.
Preparing to unpack .../16-libk5crypto3_1.17-6ubuntu4.1_amd64.deb ...
Unpacking libk5crypto3:amd64 (1.17-6ubuntu4.1) ...
Selecting previously unselected package libkeyutils1:amd64.
Preparing to unpack .../17-libkeyutils1_1.6-6ubuntu1_amd64.deb ...
Unpacking libkeyutils1:amd64 (1.6-6ubuntu1) ...
Selecting previously unselected package libkrb5-3:amd64.
Preparing to unpack .../18-libkrb5-3_1.17-6ubuntu4.1_amd64.deb ...
Unpacking libkrb5-3:amd64 (1.17-6ubuntu4.1) ...
Selecting previously unselected package libgssapi-krb5-2:amd64.
Preparing to unpack .../19-libgssapi-krb5-2_1.17-6ubuntu4.1_amd64.deb ...
Unpacking libgssapi-krb5-2:amd64 (1.17-6ubuntu4.1) ...
Selecting previously unselected package libpsl5:amd64.
Preparing to unpack .../20-libpsl5_0.21.0-1ubuntu1_amd64.deb ...
Unpacking libpsl5:amd64 (0.21.0-1ubuntu1) ...
Selecting previously unselected package publicsuffix.
Preparing to unpack .../21-publicsuffix_20200303.0012-1_all.deb ...
Unpacking publicsuffix (20200303.0012-1) ...
Selecting previously unselected package libbrotli1:amd64.
Preparing to unpack .../22-libbrotli1_1.0.7-6ubuntu0.1_amd64.deb ...
Unpacking libbrotli1:amd64 (1.0.7-6ubuntu0.1) ...
Selecting previously unselected package libroken18-heimdal:amd64.
Preparing to unpack .../23-libroken18-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libroken18-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libasn1-8-heimdal:amd64.
Preparing to unpack .../24-libasn1-8-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libasn1-8-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libheimbase1-heimdal:amd64.
Preparing to unpack .../25-libheimbase1-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libheimbase1-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libhcrypto4-heimdal:amd64.
Preparing to unpack .../26-libhcrypto4-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libhcrypto4-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libwind0-heimdal:amd64.
Preparing to unpack .../27-libwind0-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libwind0-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libhx509-5-heimdal:amd64.
Preparing to unpack .../28-libhx509-5-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libhx509-5-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libkrb5-26-heimdal:amd64.
Preparing to unpack .../29-libkrb5-26-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libkrb5-26-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libheimntlm0-heimdal:amd64.
Preparing to unpack .../30-libheimntlm0-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libheimntlm0-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libgssapi3-heimdal:amd64.
Preparing to unpack .../31-libgssapi3-heimdal_7.7.0+dfsg-1ubuntu1_amd64.deb ...
Unpacking libgssapi3-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Selecting previously unselected package libsasl2-modules-db:amd64.
Preparing to unpack .../32-libsasl2-modules-db_2.1.27+dfsg-2_amd64.deb ...
Unpacking libsasl2-modules-db:amd64 (2.1.27+dfsg-2) ...
Selecting previously unselected package libsasl2-2:amd64.
Preparing to unpack .../33-libsasl2-2_2.1.27+dfsg-2_amd64.deb ...
Unpacking libsasl2-2:amd64 (2.1.27+dfsg-2) ...
Selecting previously unselected package libldap-common.
Preparing to unpack .../34-libldap-common_2.4.49+dfsg-2ubuntu1.8_all.deb ...
Unpacking libldap-common (2.4.49+dfsg-2ubuntu1.8) ...
Selecting previously unselected package libldap-2.4-2:amd64.
Preparing to unpack .../35-libldap-2.4-2_2.4.49+dfsg-2ubuntu1.8_amd64.deb ...
Unpacking libldap-2.4-2:amd64 (2.4.49+dfsg-2ubuntu1.8) ...
Selecting previously unselected package libnghttp2-14:amd64.
Preparing to unpack .../36-libnghttp2-14_1.40.0-1build1_amd64.deb ...
Unpacking libnghttp2-14:amd64 (1.40.0-1build1) ...
Selecting previously unselected package librtmp1:amd64.
Preparing to unpack .../37-librtmp1_2.4+20151223.gitfa8646d.1-2build1_amd64.deb ...
Unpacking librtmp1:amd64 (2.4+20151223.gitfa8646d.1-2build1) ...
Selecting previously unselected package libssh-4:amd64.
Preparing to unpack .../38-libssh-4_0.9.3-2ubuntu2.2_amd64.deb ...
Unpacking libssh-4:amd64 (0.9.3-2ubuntu2.2) ...
Selecting previously unselected package libcurl4:amd64.
Preparing to unpack .../39-libcurl4_7.68.0-1ubuntu2.7_amd64.deb ...
Unpacking libcurl4:amd64 (7.68.0-1ubuntu2.7) ...
Selecting previously unselected package curl.
Preparing to unpack .../40-curl_7.68.0-1ubuntu2.7_amd64.deb ...
Unpacking curl (7.68.0-1ubuntu2.7) ...
Selecting previously unselected package libsasl2-modules:amd64.
Preparing to unpack .../41-libsasl2-modules_2.1.27+dfsg-2_amd64.deb ...
Unpacking libsasl2-modules:amd64 (2.1.27+dfsg-2) ...
Setting up libkeyutils1:amd64 (1.6-6ubuntu1) ...
Setting up libpsl5:amd64 (0.21.0-1ubuntu1) ...
Setting up libssl1.1:amd64 (1.1.1f-1ubuntu2.8) ...
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 76.)
debconf: falling back to frontend: Readline
debconf: unable to initialize frontend: Readline
debconf: (Can't locate Term/ReadLine.pm in @INC (you may need to install the Term::ReadLine module) (@INC contains: /etc/perl /usr/local/lib/x86_64-linux-gnu/perl/5.30.0 /usr/local/share/perl/5.30.0 /usr/lib/x86_64-linux-gnu/perl5/5.30 /usr/share/perl5 /usr/lib/x86_64-linux-gnu/perl/5.30 /usr/share/perl/5.30 /usr/local/lib/site_perl /usr/lib/x86_64-linux-gnu/perl-base) at /usr/share/perl5/Debconf/FrontEnd/Readline.pm line 7.)
debconf: falling back to frontend: Teletype
Setting up libbrotli1:amd64 (1.0.7-6ubuntu0.1) ...
Setting up libsqlite3-0:amd64 (3.31.1-4ubuntu0.2) ...
Setting up libsasl2-modules:amd64 (2.1.27+dfsg-2) ...
Setting up libnghttp2-14:amd64 (1.40.0-1build1) ...
Setting up krb5-locales (1.17-6ubuntu4.1) ...
Setting up libatm1:amd64 (1:2.5.1-4) ...
Setting up libldap-common (2.4.49+dfsg-2ubuntu1.8) ...
Setting up libcap2:amd64 (1:2.32-1) ...
Setting up libkrb5support0:amd64 (1.17-6ubuntu4.1) ...
Setting up libsasl2-modules-db:amd64 (2.1.27+dfsg-2) ...
Setting up libcap2-bin (1:2.32-1) ...
Setting up librtmp1:amd64 (2.4+20151223.gitfa8646d.1-2build1) ...
Setting up libmnl0:amd64 (1.0.4-2) ...
Setting up libk5crypto3:amd64 (1.17-6ubuntu4.1) ...
Setting up libxtables12:amd64 (1.8.4-3ubuntu2) ...
Setting up libsasl2-2:amd64 (2.1.27+dfsg-2) ...
Setting up libroken18-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up libkrb5-3:amd64 (1.17-6ubuntu4.1) ...
Setting up openssl (1.1.1f-1ubuntu2.8) ...
Setting up libbsd0:amd64 (0.10.0-1) ...
Setting up libelf1:amd64 (0.176-1.1build1) ...
Setting up libpam-cap:amd64 (1:2.32-1) ...
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 76.)
debconf: falling back to frontend: Readline
debconf: unable to initialize frontend: Readline
debconf: (Can't locate Term/ReadLine.pm in @INC (you may need to install the Term::ReadLine module) (@INC contains: /etc/perl /usr/local/lib/x86_64-linux-gnu/perl/5.30.0 /usr/local/share/perl/5.30.0 /usr/lib/x86_64-linux-gnu/perl5/5.30 /usr/share/perl5 /usr/lib/x86_64-linux-gnu/perl/5.30 /usr/share/perl/5.30 /usr/local/lib/site_perl /usr/lib/x86_64-linux-gnu/perl-base) at /usr/share/perl5/Debconf/FrontEnd/Readline.pm line 7.)
debconf: falling back to frontend: Teletype
Setting up iputils-ping (3:20190709-3) ...
Setting up publicsuffix (20200303.0012-1) ...
Setting up libheimbase1-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up iproute2 (5.5.0-1ubuntu1) ...
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 76.)
debconf: falling back to frontend: Readline
debconf: unable to initialize frontend: Readline
debconf: (Can't locate Term/ReadLine.pm in @INC (you may need to install the Term::ReadLine module) (@INC contains: /etc/perl /usr/local/lib/x86_64-linux-gnu/perl/5.30.0 /usr/local/share/perl/5.30.0 /usr/lib/x86_64-linux-gnu/perl5/5.30 /usr/share/perl5 /usr/lib/x86_64-linux-gnu/perl/5.30 /usr/share/perl/5.30 /usr/local/lib/site_perl /usr/lib/x86_64-linux-gnu/perl-base) at /usr/share/perl5/Debconf/FrontEnd/Readline.pm line 7.)
debconf: falling back to frontend: Teletype
Setting up libasn1-8-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up libhcrypto4-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up ca-certificates (20210119~20.04.2) ...
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 76.)
debconf: falling back to frontend: Readline
debconf: unable to initialize frontend: Readline
debconf: (Can't locate Term/ReadLine.pm in @INC (you may need to install the Term::ReadLine module) (@INC contains: /etc/perl /usr/local/lib/x86_64-linux-gnu/perl/5.30.0 /usr/local/share/perl/5.30.0 /usr/lib/x86_64-linux-gnu/perl5/5.30 /usr/share/perl5 /usr/lib/x86_64-linux-gnu/perl/5.30 /usr/share/perl/5.30 /usr/local/lib/site_perl /usr/lib/x86_64-linux-gnu/perl-base) at /usr/share/perl5/Debconf/FrontEnd/Readline.pm line 7.)
debconf: falling back to frontend: Teletype
Updating certificates in /etc/ssl/certs...
128 added, 0 removed; done.
Setting up libwind0-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up libgssapi-krb5-2:amd64 (1.17-6ubuntu4.1) ...
Setting up libssh-4:amd64 (0.9.3-2ubuntu2.2) ...
Setting up libhx509-5-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up libkrb5-26-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up libheimntlm0-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up libgssapi3-heimdal:amd64 (7.7.0+dfsg-1ubuntu1) ...
Setting up libldap-2.4-2:amd64 (2.4.49+dfsg-2ubuntu1.8) ...
Setting up libcurl4:amd64 (7.68.0-1ubuntu2.7) ...
Setting up curl (7.68.0-1ubuntu2.7) ...
Processing triggers for libc-bin (2.31-0ubuntu9.2) ...
Processing triggers for ca-certificates (20210119~20.04.2) ...
Updating certificates in /etc/ssl/certs...
0 added, 0 removed; done.
Running hooks in /etc/ca-certificates/update.d...
done.
root@63576e6a6a16:/#
```

IPアドレスの確認。
```terminal
root@63576e6a6a16:/# ip address
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
2: tunl0@NONE: <NOARP> mtu 1480 qdisc noop state DOWN group default qlen 1000
    link/ipip 0.0.0.0 brd 0.0.0.0
3: ip6tnl0@NONE: <NOARP> mtu 1452 qdisc noop state DOWN group default qlen 1000
    link/tunnel6 :: brd ::
26: eth0@if27: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default
    link/ether 02:42:ac:11:00:04 brd ff:ff:ff:ff:ff:ff link-netnsid 0
    inet 172.17.0.4/16 brd 172.17.255.255 scope global eth0	←☆これ？
       valid_lft forever preferred_lft forever
root@63576e6a6a16:/#
```

</details>

以下、pingで疎通確認作業。
```terminal
root@63576e6a6a16:/# # 172.17.0.2/16 bridgeContainer001
root@63576e6a6a16:/# # 172.17.0.3/16 bridgeContainer002
root@63576e6a6a16:/#
root@63576e6a6a16:/# ping -c 4 172.17.0.2
PING 172.17.0.2 (172.17.0.2) 56(84) bytes of data.
64 bytes from 172.17.0.2: icmp_seq=1 ttl=64 time=0.772 ms
64 bytes from 172.17.0.2: icmp_seq=2 ttl=64 time=0.182 ms
64 bytes from 172.17.0.2: icmp_seq=3 ttl=64 time=0.439 ms
64 bytes from 172.17.0.2: icmp_seq=4 ttl=64 time=0.185 ms

--- 172.17.0.2 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3087ms
rtt min/avg/max/mdev = 0.182/0.394/0.772/0.241 ms
root@63576e6a6a16:/# ping -c 4 172.17.0.3
PING 172.17.0.3 (172.17.0.3) 56(84) bytes of data.
64 bytes from 172.17.0.3: icmp_seq=1 ttl=64 time=0.385 ms
64 bytes from 172.17.0.3: icmp_seq=2 ttl=64 time=0.197 ms
64 bytes from 172.17.0.3: icmp_seq=3 ttl=64 time=0.197 ms
64 bytes from 172.17.0.3: icmp_seq=4 ttl=64 time=0.133 ms

--- 172.17.0.3 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3098ms
rtt min/avg/max/mdev = 0.133/0.228/0.385/0.094 ms
root@63576e6a6a16:/#
```

以下、コンテンツの取得(`curl http://IPアドレス/`)。
```terminal
root@63576e6a6a16:/# curl http://172.17.0.2/	←☆bridgeContainer001
<html><body><h1>It works!</h1></body></html>
root@63576e6a6a16:/# curl http://172.17.0.3/	←☆bridgeContainer002
<html><body><h1>It works!</h1></body></html>
root@63576e6a6a16:/#
root@63576e6a6a16:/# ping -c 4 bridgeContainer001
ping: bridgeContainer001: Name or service not known
root@63576e6a6a16:/# ping -c 4 bridgeContainer002
ping: bridgeContainer002: Name or service not known
root@63576e6a6a16:/#
```
Apache起動により、今回の取得が可能になっている。  

以下、色々端折っているが、一応の終了作業記録。
```terminal
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED          STATUS          PORTS                  NAMES
63576e6a6a16   ubuntu      "/bin/bash"          17 minutes ago   Up 17 minutes                          vigorous_diffie
39093a4e4280   httpd:2.4   "httpd-foreground"   7 hours ago      Up 7 hours      0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   7 hours ago      Up 7 hours      0.0.0.0:8080->80/tcp   bridgeContainer001
$
　　　・
　　　・
　　　・
　　　Ubuntuでの作業。
　　　・
　　　・
　　　・
root@63576e6a6a16:/#
root@63576e6a6a16:/# exit
exit
$ docker container ls -a	←☆終了と同時にコンテナが破棄される。
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS       PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   7 hours ago   Up 7 hours   0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   7 hours ago   Up 7 hours   0.0.0.0:8080->80/tcp   bridgeContainer001
$
```

<a name="dockerCloudInfrastructure100006networkcreate"></a>
#### ネットワークの新規作成
IPアドレスを使った通信は使い勝手が悪いため、コンテナ名を使った通信を行いたい。  
それがネットワークの作成になる。  
様式：
`docker network create ネットワーク名`  
※Dockerホスト側に、**br-XXXXX**と言う名前のネットワークインタフェイスが作られるそうだ。  
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS       PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   7 hours ago   Up 7 hours   0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   7 hours ago   Up 7 hours   0.0.0.0:8080->80/tcp   bridgeContainer001
$ ifconfig | grep ^br
bridge0: flags=8863<UP,BROADCAST,SMART,RUNNING,SIMPLEX,MULTICAST> mtu 1500
$
```
まだ、ネットワークを作っていないため、存在していないのだろう。  

以下、ネットワークの作成作業記録。
```terminal
$ docker network create myHogenet
f1f731d0d631c8c582e19d2e5ef0e2642d50d4291e9e64731c640fd7778002a5
$ ifconfig | grep ^br
bridge0: flags=8863<UP,BROADCAST,SMART,RUNNING,SIMPLEX,MULTICAST> mtu 1500
$ docker network ls
NETWORK ID     NAME        DRIVER    SCOPE
ab02a40dbd9a   bridge      bridge    local
ab52e2cc92d6   host        host      local
f1f731d0d631   myHogenet   bridge    local
9216c43cc357   none        null      local
$ docker network inspect myHogenet
[
    {
        "Name": "myHogenet",
        "Id": "f1f731d0d631c8c582e19d2e5ef0e2642d50d4291e9e64731c640fd7778002a5",
        "Created": "2021-10-16T13:10:40.9483104Z",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": {},
            "Config": [
                {
                    "Subnet": "172.18.0.0/16",	←☆これがIPアドレスのようだ。
                    "Gateway": "172.18.0.1"
                }
            ]
        },
        "Internal": false,
        "Attachable": false,
        "Ingress": false,
        "ConfigFrom": {
            "Network": ""
        },
        "ConfigOnly": false,
        "Containers": {},
        "Options": {},
        "Labels": {}
    }
]
$
```
サブネットって何？  
ゲートウェイは門の意味だろうけど・・・で、何？  

以下、コンテナの新規作成後に、ネットワーク接続できた確認実施。
```terminal
$ docker run -dit --name networkContainer -p 8099:80 --net myHogenet httpd:2.4	←☆新規作成。
fc0a5d93ba6f6dec750221b8e8fba4fa1fc2f21caf4169ec5ffd1105880289c9
$ docker exec -it networkContainer /bin/bash
root@fc0a5d93ba6f:/usr/local/apache2# exit
exit
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
fc0a5d93ba6f   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8099->80/tcp   networkContainer	←☆これ。
39093a4e4280   httpd:2.4   "httpd-foreground"   7 hours ago          Up 7 hours          0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   7 hours ago          Up 7 hours          0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker network ls
NETWORK ID     NAME        DRIVER    SCOPE
ab02a40dbd9a   bridge      bridge    local
ab52e2cc92d6   host        host      local
f1f731d0d631   myHogenet   bridge    local	←☆これ。
9216c43cc357   none        null      local
$ docker network inspect myHogenet
[
    {
        "Name": "myHogenet",
        "Id": "f1f731d0d631c8c582e19d2e5ef0e2642d50d4291e9e64731c640fd7778002a5",
        "Created": "2021-10-16T13:10:40.9483104Z",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": {},
            "Config": [
                {
                    "Subnet": "172.18.0.0/16",
                    "Gateway": "172.18.0.1"
                }
            ]
        },
        "Internal": false,
        "Attachable": false,
        "Ingress": false,
        "ConfigFrom": {
            "Network": ""
        },
        "ConfigOnly": false,
        "Containers": {
            "fc0a5d93ba6f6dec750221b8e8fba4fa1fc2f21caf4169ec5ffd1105880289c9": {
                "Name": "networkContainer",	←☆今回新規作成したコンテナが追加された。
                "EndpointID": "461f8b127e69aea23a0d422ba063e9b5cb9b5ff202644f3e828dc12e6d4f6398",
                "MacAddress": "02:42:ac:12:00:02",
                "IPv4Address": "172.18.0.2/16",
                "IPv6Address": ""
            }
        },
        "Options": {},
        "Labels": {}
    }
]
$
```

既存のコンテナに今回作成したネットワークを追加する。  
様式：
`docker network connect ネットワーク名 コンテナ名`  
切断様式：
`docker network disconnect ネットワーク名 コンテナ名`  

以下、既存コンテナに作成ネットワークの接続作業。
```terminal
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS       PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   7 hours ago   Up 7 hours   0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   7 hours ago   Up 7 hours   0.0.0.0:8080->80/tcp   bridgeContainer001	←☆これと・・・
$ docker network ls
NETWORK ID     NAME        DRIVER    SCOPE
ab02a40dbd9a   bridge      bridge    local
ab52e2cc92d6   host        host      local
f1f731d0d631   myHogenet   bridge    local	←☆これを接続。
9216c43cc357   none        null      local
$ docker network connect myHogenet bridgeContainer001	←☆コンテナとネットワークの紐付け実施。
$ docker network inspect myHogenet
[
    {
        "Name": "myHogenet",
        "Id": "f1f731d0d631c8c582e19d2e5ef0e2642d50d4291e9e64731c640fd7778002a5",
        "Created": "2021-10-16T13:10:40.9483104Z",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": {},
            "Config": [
                {
                    "Subnet": "172.18.0.0/16",
                    "Gateway": "172.18.0.1"
                }
            ]
        },
        "Internal": false,
        "Attachable": false,
        "Ingress": false,
        "ConfigFrom": {
            "Network": ""
        },
        "ConfigOnly": false,
        "Containers": {
            "86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737": {
                "Name": "bridgeContainer001",	←☆紐付けできた。
                "EndpointID": "6938c59afff7f958a55e3eef931a142c904e1b2d75c434102220993aec49bdd7",
                "MacAddress": "02:42:ac:12:00:02",
                "IPv4Address": "172.18.0.2/16",
                "IPv6Address": ""
            }
        },
        "Options": {},
        "Labels": {}
    }
]
$
$ docker network connect myHogenet bridgeContainer002	←☆2つ目のコンテナにもネットワークを紐付ける。
$ docker network inspect myHogenet
[
    {
        "Name": "myHogenet",
        "Id": "f1f731d0d631c8c582e19d2e5ef0e2642d50d4291e9e64731c640fd7778002a5",
        "Created": "2021-10-16T13:10:40.9483104Z",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": {},
            "Config": [
                {
                    "Subnet": "172.18.0.0/16",
                    "Gateway": "172.18.0.1"
                }
            ]
        },
        "Internal": false,
        "Attachable": false,
        "Ingress": false,
        "ConfigFrom": {
            "Network": ""
        },
        "ConfigOnly": false,
        "Containers": {
            "39093a4e42807350095bd830b087d44c5d4eb02a6b8e50c2d29dd9c4b3b23ac0": {
                "Name": "bridgeContainer002",	←☆紐付いた。
                "EndpointID": "2561e750e76a0c28f6d5713037ea5f0dcd72ee587e87d5cdfcf8137f7f7d4bad",
                "MacAddress": "02:42:ac:12:00:03",
                "IPv4Address": "172.18.0.3/16",
                "IPv6Address": ""
            },
            "86241e4526c79ec4d9190317a0eff8998c408a4eb1b8fc1d7786ec6ee5c01737": {
                "Name": "bridgeContainer001",
                "EndpointID": "6938c59afff7f958a55e3eef931a142c904e1b2d75c434102220993aec49bdd7",
                "MacAddress": "02:42:ac:12:00:02",
                "IPv4Address": "172.18.0.2/16",
                "IPv6Address": ""
            }
        },
        "Options": {},
        "Labels": {}
    }
]
$
```
どうやらコンテナを削除した場合、勝手に切断されるようだな。  

以下、UbuntuOSからの接続試験を行う。
```terminal
$ docker run --rm -it --net myHogenet ubuntu /bin/bash
root@996ceccda85b:/# apt update
　　　・
　　　・ 省略
　　　・
root@996ceccda85b:/# apt -y upgrade
　　　・
　　　・ 省略
　　　・
root@996ceccda85b:/# apt install -y iproute2 iputils-ping curl
　　　・
　　　・ 省略
　　　・
root@996ceccda85b:/#
root@996ceccda85b:/# ping -c 4 bridgeContainer001	←☆コンテナ名で通信できた。
PING bridgeContainer001 (172.18.0.2) 56(84) bytes of data.
64 bytes from bridgeContainer001.myHogenet (172.18.0.2): icmp_seq=1 ttl=64 time=0.833 ms
64 bytes from bridgeContainer001.myHogenet (172.18.0.2): icmp_seq=2 ttl=64 time=0.210 ms
64 bytes from bridgeContainer001.myHogenet (172.18.0.2): icmp_seq=3 ttl=64 time=0.203 ms
64 bytes from bridgeContainer001.myHogenet (172.18.0.2): icmp_seq=4 ttl=64 time=0.216 ms

--- bridgeContainer001 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3035ms
rtt min/avg/max/mdev = 0.203/0.365/0.833/0.269 ms
root@996ceccda85b:/# ping -c 4 bridgeContainer002	←☆コンテナ名で通信できた。
PING bridgeContainer002 (172.18.0.3) 56(84) bytes of data.
64 bytes from bridgeContainer002.myHogenet (172.18.0.3): icmp_seq=1 ttl=64 time=0.259 ms
64 bytes from bridgeContainer002.myHogenet (172.18.0.3): icmp_seq=2 ttl=64 time=0.458 ms
64 bytes from bridgeContainer002.myHogenet (172.18.0.3): icmp_seq=3 ttl=64 time=0.138 ms
64 bytes from bridgeContainer002.myHogenet (172.18.0.3): icmp_seq=4 ttl=64 time=0.217 ms

--- bridgeContainer002 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3039ms
rtt min/avg/max/mdev = 0.138/0.268/0.458/0.117 ms
root@996ceccda85b:/#
root@996ceccda85b:/# curl http://bridgeContainer001	←☆コンテナ名で通信できた。
<html><body><h1>It works!</h1></body></html>
root@996ceccda85b:/# curl http://bridgeContainer002/	←☆コンテナ名で通信できた。
<html><body><h1>It works!</h1></body></html>
root@996ceccda85b:/#
root@996ceccda85b:/# cat /etc/resolv.conf
nameserver 127.0.0.11
options ndots:0
root@996ceccda85b:/# exit
exit
$
```

<a name="dockerCloudInfrastructure100006networkdel"></a>
#### 作成したネットワークの削除
様式：
`docker network rm ネットワーク名`  

以下、ネットワーク削除作業。
```terminal
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS       PORTS                  NAMES
39093a4e4280   httpd:2.4   "httpd-foreground"   8 hours ago   Up 8 hours   0.0.0.0:8081->80/tcp   bridgeContainer002
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago   Up 8 hours   0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker network ls
NETWORK ID     NAME        DRIVER    SCOPE
ab02a40dbd9a   bridge      bridge    local
ab52e2cc92d6   host        host      local
f1f731d0d631   myHogenet   bridge    local
9216c43cc357   none        null      local
$ docker network rm myHogenet	←☆ネットワークに繋がっているコンテナがある場合、削除できない。
Error response from daemon: error while removing network: network myHogenet id f1f731d0d631c8c582e19d2e5ef0e2642d50d4291e9e64731c640fd7778002a5 has active endpoints
$ docker network ls
NETWORK ID     NAME        DRIVER    SCOPE
ab02a40dbd9a   bridge      bridge    local
ab52e2cc92d6   host        host      local
f1f731d0d631   myHogenet   bridge    local	←☆消えていない。
9216c43cc357   none        null      local
$ docker network disconnect myHogenet bridgeContainer001	←☆コンテナから切断した。
$ docker container rm -f bridgeContainer002	←☆もう一つのコンテナは、それごと削除。
bridgeContainer002
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS       PORTS                  NAMES
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago   Up 8 hours   0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker network inspect myHogenet	←☆ネットワーク詳細情報からコンテナ名が消えている。
[
    {
        "Name": "myHogenet",
        "Id": "f1f731d0d631c8c582e19d2e5ef0e2642d50d4291e9e64731c640fd7778002a5",
        "Created": "2021-10-16T13:10:40.9483104Z",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": {},
            "Config": [
                {
                    "Subnet": "172.18.0.0/16",
                    "Gateway": "172.18.0.1"
                }
            ]
        },
        "Internal": false,
        "Attachable": false,
        "Ingress": false,
        "ConfigFrom": {
            "Network": ""
        },
        "ConfigOnly": false,
        "Containers": {},
        "Options": {},
        "Labels": {}
    }
]
$ docker network rm myHogenet	←☆ネットワーク削除。
myHogenet
$ docker network ls	←☆ネットワークが消えている。
NETWORK ID     NAME      DRIVER    SCOPE
ab02a40dbd9a   bridge    bridge    local
ab52e2cc92d6   host      host      local
9216c43cc357   none      null      local
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED       STATUS       PORTS                  NAMES
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago   Up 8 hours   0.0.0.0:8080->80/tcp   bridgeContainer001
$
```


<a name="dockerCloudInfrastructure100006networkhostnone"></a>
#### hostネットワークとnoneネットワーク

* hostネットワーク  
よく分からないが、活用例はほぼなく、利用する価値がほぼないようだ。  

```terminal
$ docker run -dit --name networkhost --net host httpd:2.4	←☆ホストネットワークに繋いでコンテナ作成実施。
f84fc450ea7ca6d7a19fbcb741896eb5e19f9bf26271d1187c40471cf9417443
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS         PORTS                  NAMES
f84fc450ea7c   httpd:2.4   "httpd-foreground"   6 seconds ago   Up 5 seconds                          networkhost
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago     Up 8 hours     0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
ab02a40dbd9a   bridge    bridge    local
ab52e2cc92d6   host      host      local	←☆既存のホストネットワーク(?)を使っている？
9216c43cc357   none      null      local
$ docker run -dit --name networkContainer2 -p 8999:80 httpd:2.4	←☆普通に80番ポートが使えるが？
120914d558ecc80b59e35883877e39b1596dc5354ca7090d22c985428920508f
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
120914d558ec   httpd:2.4   "httpd-foreground"   10 seconds ago       Up 9 seconds        0.0.0.0:8999->80/tcp   networkContainer2
f84fc450ea7c   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute                          networkhost
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago          Up 8 hours          0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker run -dit --name networkContainer3 -p 8080:80 httpd:2.4	←☆全て同一のポート番号である必要があるのか。
d90618626e876f863d12956df184a531e86ad6a3d671762e6630b99e541ba1db
docker: Error response from daemon: driver failed programming external connectivity on endpoint networkContainer3 (b87212870a730e74a2e95e748330d43199a61e52c5f16614896cd9cf5622c693): Bind for 0.0.0.0:8080 failed: port is already allocated.
$ docker container ls
CONTAINER ID   IMAGE       COMMAND              CREATED              STATUS              PORTS                  NAMES
120914d558ec   httpd:2.4   "httpd-foreground"   About a minute ago   Up About a minute   0.0.0.0:8999->80/tcp   networkContainer2
f84fc450ea7c   httpd:2.4   "httpd-foreground"   2 minutes ago        Up 2 minutes                               networkhost
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago          Up 8 hours          0.0.0.0:8080->80/tcp   bridgeContainer001
$
```

* noneネットワーク  
普通にコンテナを作成し、ネットワーク切断させた場合も同じようになるとのこと。  

以下、None状態でコンテナ作成作業実施。
```terminal
$ docker run -dit --name networkNone -p 8080:80 httpd:2.4	←☆ポート番号指定での作成ではエラーになり、起動しない。
4e69c58573fc372ee23f961901a2a740a2f715a48f190d797cd43ea5095a720a
docker: Error response from daemon: driver failed programming external connectivity on endpoint networkNone (96bd3dd84d1835e97d8f983c1f70804de3a1c34658be183dd4f5a39f8d3a3917): Bind for 0.0.0.0:8080 failed: port is already allocated.
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS       PORTS                  NAMES
4e69c58573fc   httpd:2.4   "httpd-foreground"   9 seconds ago   Created                             networkNone	←☆作成しただけになっている。
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago     Up 8 hours   0.0.0.0:8080->80/tcp   bridgeContainer001
$ docker container rm networkNone	←☆いったん削除。
networkNone
$ docker run -dit --name networkNone httpd:2.4	←☆ポート番号指定せずに作成起動。
21c01041186650d09ee9d685b41b6750c777c4d23ab6daa9bb6b6d97d899d5a6
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND              CREATED         STATUS         PORTS                  NAMES
21c010411866   httpd:2.4   "httpd-foreground"   5 seconds ago   Up 4 seconds   80/tcp                 networkNone	←☆動いている。
86241e4526c7   httpd:2.4   "httpd-foreground"   8 hours ago     Up 8 hours     0.0.0.0:8080->80/tcp   bridgeContainer001
$
```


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

[バックアップ方法](#dockerCloudInfrastructure100005backupoptionvolumesfrom)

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
[Dockerコンテナ起動](#dockerCloudInfrastructure100003containerrun)のオプションに **-v**を付けて起動したが、このオプションこそがコンテナからデータを切り離す手順だった。  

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


<a name="dockerCloudInfrastructure100005bindVolumemount"></a>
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

<a name="dockerCloudInfrastructure100005databaseread"></a>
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

<a name="dockerCloudInfrastructure100005backupprocedure"></a>
* バックアップ手順  
  1. Linuxシステムありのコンテナを用意する。  
  1. そのコンテナの`/tmp`などにバックアップ対象のコンテナをマウントする。  
  1. そして、**tar**でバックアップを作成する。  
     `tar czf backup.tar.gz /tmp`  
  1. そのバックアップファイルをDockerホストで取り出す。  
     `backup.tar.gz`  


以下、旧来のバックアップ方法。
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
　　　・
　　　・
　　　・
./ca-key.pem
./server-key.pem
./public_key.pem
$ ll backup.tar.gz
-rw-r--r--  1 asakunotomohiro  staff  7267832 10 14 23:03 backup.tar.gz
$ docker container ls --all
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$
```

<a name="dockerCloudInfrastructure100005backupfile"></a>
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
　　　・
　　　・
　　　・
-rw-------  0 999    999      1676 10 13 23:19 ./ca-key.pem
-rw-------  0 999    999      1680 10 13 23:19 ./server-key.pem
-rw-r--r--  0 999    999       452 10 13 23:19 ./public_key.pem
$
```
※これを確認するのはめんどくさいため、省略する。  

<a name="dockerCloudInfrastructure100005backupexplanation"></a>
* バックアップコマンドの詳細。  
  `docker run --rm -v mysqlvolumeTest:/src -v "$PWD":/dest busybox tar czvf /dest/backup.tar.gz -C /src .`  
  * `busybox`  
    軽量Linuxシステムの起動。  
    **tar**コマンドの利用のために必要。  
  * `-v mysqlvolumeTest:/src`  
    **mysqlvolumeTest** を **/src**にボリュームマウントしている。  
    Dockerコンテナと **/src**が接続されている(mysqlvolumeTestが接続されているということ)。  
  * `-v "$PWD":/dest`  
    カレントディレクトリ(Dockerホスト)を **/dest**にバインドマウントしている。  
  * `tar czvf /dest/backup.tar.gz -C /src .`  
    **/src**のディレクトリ全ファイルが **/dest/backup.tar.gz** としてバックアップされる。  
    バックアップ先は、Dockerホスト側( **$PWD**)になる。  


<a name="dockerCloudInfrastructure100005backupoptionvolumesfrom"></a>
##### データのバックアップ(新しいやり方)
**volumes-from**オプションを用いたバックアップ方法。
従来：
`docker run --name コンテナ名 -dit -v ボリュームマウント名:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=pass mysql:5.7`  

新方式：
`--volumes-from コンテナ名`  
このやり方により、ボリューム名を意識せずにバックアップを取ることができる。  

以下、実施。
```terminal
$ docker volume ls
DRIVER    VOLUME NAME
local     myVolumeMysql
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS          PORTS                 NAMES
955c5c04fad6   mysql:5.7   "docker-entrypoint.s…"   11 minutes ago   Up 11 minutes   3306/tcp, 33060/tcp   restoreMysql
$ docker container stop restoreMysql	←☆バックアップのため、コンテナを停止する。
restoreMysql
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED          STATUS                     PORTS     NAMES
955c5c04fad6   mysql:5.7   "docker-entrypoint.s…"   11 minutes ago   Exited (0) 2 seconds ago             restoreMysql
$ docker run --rm --volumes-from restoreMysql -v "$PWD":/dest busybox tar czf /dest/backup2.tar.gz -C /var/lib/mysql .	←☆バックアップ実施。
$ ll backup2.tar.gz
-rw-r--r--  1 asakunotomohiro  wheel  7255156 10 15 00:33 backup2.tar.gz
$
```


<a name="dockerCloudInfrastructure100005backuprestore"></a>
##### データのバックアップから復旧する。
上記でバックアップした[ファイル](#dockerCloudInfrastructure100005backupfile)から復旧するため、既にあるデータを削除するところから始める。  

以下、ボリュームの一括削除作業実施。
```terminal
$ docker volume ls
DRIVER    VOLUME NAME	←☆2種類のボリューム(1つ目の作成記憶無し)
local     24fcc42b3027d28c2478a00adf5dc9996eedf0729f9f1df570cd01e400c239dc
local     mysqlvolumeTest
$ docker volume prune	←☆一括削除実施。
WARNING! This will remove all local volumes not used by at least one container.
Are you sure you want to continue? [y/N] y
Deleted Volumes:
24fcc42b3027d28c2478a00adf5dc9996eedf0729f9f1df570cd01e400c239dc
mysqlvolumeTest

Total reclaimed space: 439.2MB
$ docker volume ls	←☆ボリュームが1つもない。
DRIVER    VOLUME NAME
$
```

以下、ボリュームの作成。
```terminal
$ docker volume ls
DRIVER    VOLUME NAME
$ docker volume create myVolumeMysql	←☆ボリュームの作成実施。
myVolumeMysql
$ docker volume ls
DRIVER    VOLUME NAME
local     myVolumeMysql
$
```

<a name="dockerCloudInfrastructure100005backuprestorationprocedure"></a>
* リストア(復旧)手順  
  1. ボリュームマウント作成。  
  1. 復旧先のボリュームと **/dest**をボリュームマウントとして紐付け。  
     ※このディレクトリにバックアップファイルを展開する。  
  1. Dockerホスト側のカレントディレクトリを **/src**にバインドマウント実施。  
     ※カレントディレクトリにあるバックアップファイルからボリュームマウント先に展開する。  
  1. ボリュームマウントに展開されているのを確認する。  
     ※上記[ボリューム作成](#dockerCloudInfrastructure100005databaseread)にて確認する。  

以下、復旧作業実施。
```terminal
$ docker volume ls
DRIVER    VOLUME NAME
local     myVolumeMysql
$ docker run --rm -v myVolumeMysql:/dest -v "$PWD":/src busybox tar xzf /src/backup.tar.gz -C /dest	←☆復旧コマンド実施。
$
```

<a name="dockerCloudInfrastructure100005backupcontainerrestoration"></a>
以下、コンテナ作成にて、復旧確認作業実施。
```terminal
$ docker volume ls
DRIVER    VOLUME NAME
local     myVolumeMysql
$ docker container ls -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run --name mySqlrestore -dit -v myVolumeMysql:/var/lib/mysql -e MYSQL_ROOT_PASSWORD=restore mysql:5.7	←☆コンテナ作成(復旧)
4778ecfc900b10926016e4bcb5572ad87eae8c11a57ef906cfabf19da7612609
$ docker container ls -a
CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS         PORTS                 NAMES
4778ecfc900b   mysql:5.7   "docker-entrypoint.s…"   4 seconds ago   Up 3 seconds   3306/tcp, 33060/tcp   mySqlrestore
$ docker exec -it mySqlrestore /bin/bash	←☆コンテナに入る。
root@4778ecfc900b:/# mysql -p
Enter password: restore
ERROR 1045 (28000): Access denied for user 'root'@'localhost' (using password: YES)
root@4778ecfc900b:/# mysql -p	←☆当時設定したパスワードを入力する。
Enter password: testPass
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
mysql> select * from hogeTable;	←☆当時作成したレコードを読み込む。
+----+------------+
| id | name       |
+----+------------+
|  1 | hogeUser01 |
|  2 | hogeUser02 |
+----+------------+
2 rows in set (0.00 sec)

mysql> \q
Bye
root@4778ecfc900b:/# exit
exit
$
```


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
