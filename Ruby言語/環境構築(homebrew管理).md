# Ruby言語
ここは、プログラミング言語の[Ruby言語](https://www.ruby-lang.org/ja/)を端末に構築する説明になる。  
[構築方法](https://www.ruby-lang.org/ja/documentation/installation/)は様々あるようだ。  

* macOS  
  * rbenv  
  * RVM  
  * chruby  
  * Homebrew  
  * ソースからのビルド  


<a id="currentstateRubyenvironment"></a>
## 現在の状況
インストール済みの確認。  
```terminal
$ ruby --version
ruby 2.6.8p205 (2021-07-07 revision 67951) [universal.arm64e-darwin21]
$
```


<a id="currentstateRubyhomebrew"></a>
## Homebrew作業
インストール済みの確認。
```terminal
$ brew list | grep ruby
ruby
$
```
インストールした覚えはないのだが・・・元からMacに入っているRubyを使っていると思っていた。  
これも他のインストールに引きずられてインストールされたのだろう。  


<a id="currentstateRubyvirtualenvironmentconfirmation"></a>
### 仮想環境確認
Rubyでの仮想環境は、**rbenv**とのこと。  
```terminal
$ rbenv versions
-bash: rbenv: command not found
$
```
私の[ドットファイルズ](https://github.com/asakunotomohiro/dotfiles)でのzshなどで普通にRubyの仮想環境を使う前提があるため、導入しておく必要がある。  


<a id="currentstateRubyvirtualrbenvinstall"></a>
### 仮想環境インストール
[**pyenv**](https://docs.python.org/ja/3/library/venv.html)と違い、Ruby用の仮想環境の[**rbenv**](https://github.com/rbenv/rbenv)は使って良いんだよね・・・きっとね・・・。

```terminal
$ brew install rbenv	←☆インストール実施。
Running `brew update --auto-update`...
==> Auto-updated Homebrew!
==> Updated Homebrew from 4.0.17 (b0dc84b11) to 4.0.18 (6f7f8eaf8).
Updated 2 taps (homebrew/core and homebrew/cask).
==> New Formulae
convco      debugbreak      dzr     libclc
==> New Casks
llamachat       uhk-agent

You have 2 outdated formulae installed.


The 4.0.18 changelog can be found at:
  https://github.com/Homebrew/brew/releases/tag/4.0.18
==> Fetching dependencies for rbenv: m4, autoconf, pkg-config and ruby-build
==> Fetching m4
==> Downloading https://ghcr.io/v2/homebrew/core/m4/manifests/1.4.19
##################################################################################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/m4/blobs/sha256:8e9fa0d7d946f7c38e1a6f596aab3169d2440fccd34ec321b9a032d903ec951c
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:8e9fa0d7d946f7c38e1a6f596aab3169d2440fccd34ec321b9a032d903ec951c?se=2023-05-16T22%3A40%3A00Z&sig=lxPTU5
##################################################################################################################################################################################### 100.0%
==> Fetching autoconf
==> Downloading https://ghcr.io/v2/homebrew/core/autoconf/manifests/2.71
##################################################################################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/autoconf/blobs/sha256:a3d366c98b0da7a0a4f352eef49af9d612ac7aea4ffe420d49ff12bd90007415
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:a3d366c98b0da7a0a4f352eef49af9d612ac7aea4ffe420d49ff12bd90007415?se=2023-05-16T22%3A40%3A00Z&sig=kfUrYM
##################################################################################################################################################################################### 100.0%
==> Fetching pkg-config
==> Downloading https://ghcr.io/v2/homebrew/core/pkg-config/manifests/0.29.2_3
##################################################################################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/pkg-config/blobs/sha256:2af9bceb60b70a259f236f1d46d2bb24c4d0a4af8cd63d974dde4d76313711e0
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:2af9bceb60b70a259f236f1d46d2bb24c4d0a4af8cd63d974dde4d76313711e0?se=2023-05-16T22%3A40%3A00Z&sig=qm5Jn1
##################################################################################################################################################################################### 100.0%
==> Fetching ruby-build
==> Downloading https://ghcr.io/v2/homebrew/core/ruby-build/manifests/20230512
##################################################################################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/ruby-build/blobs/sha256:12c03f322da585e27cd35667a53c57f4fc552564fecd6aa04603f1ab77d3df9b
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:12c03f322da585e27cd35667a53c57f4fc552564fecd6aa04603f1ab77d3df9b?se=2023-05-16T22%3A40%3A00Z&sig=pQoUDy
##################################################################################################################################################################################### 100.0%
==> Fetching rbenv
==> Downloading https://ghcr.io/v2/homebrew/core/rbenv/manifests/1.2.0
##################################################################################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/rbenv/blobs/sha256:dede9454bc8a665ac2b1858a0522fb77d95deebb5db7437918cfb056ff119b16
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:dede9454bc8a665ac2b1858a0522fb77d95deebb5db7437918cfb056ff119b16?se=2023-05-16T22%3A40%3A00Z&sig=3mUclx
##################################################################################################################################################################################### 100.0%
==> Installing dependencies for rbenv: m4, autoconf, pkg-config and ruby-build
==> Installing rbenv dependency: m4
==> Pouring m4--1.4.19.arm64_monterey.bottle.tar.gz
🍺  /opt/homebrew/Cellar/m4/1.4.19: 13 files, 742.5KB
==> Installing rbenv dependency: autoconf
==> Pouring autoconf--2.71.arm64_monterey.bottle.tar.gz
🍺  /opt/homebrew/Cellar/autoconf/2.71: 71 files, 3.2MB
==> Installing rbenv dependency: pkg-config
==> Pouring pkg-config--0.29.2_3.arm64_monterey.bottle.tar.gz
🍺  /opt/homebrew/Cellar/pkg-config/0.29.2_3: 11 files, 676.5KB
==> Installing rbenv dependency: ruby-build
==> Pouring ruby-build--20230512.all.bottle.tar.gz
🍺  /opt/homebrew/Cellar/ruby-build/20230512: 581 files, 303.2KB
==> Installing rbenv
==> Pouring rbenv--1.2.0.arm64_monterey.bottle.tar.gz
🍺  /opt/homebrew/Cellar/rbenv/1.2.0: 35 files, 125.2KB
==> Running `brew cleanup rbenv`...
Disable this behaviour by setting HOMEBREW_NO_INSTALL_CLEANUP.
Hide these hints with HOMEBREW_NO_ENV_HINTS (see `man brew`).
$ echo $?
0
$ rbenv versions
* system (set by /Users/asakunotomohiro/.rbenv/version)	←☆最新版は括弧表記がない？
$
```
最新版のバージョン確認は、`* system`とだけ表示された。  


<a id="currentstateRubyvirtualrbenvinit"></a>
### 仮想環境インストール後の作業
この作業は、rbenvが正常にインストールされているか確認するために必要。  


使用しているシェルに関係なく[bash](https://github.com/rbenv/rbenv-installer)に渡すようだな。
```terminal
$ rbenv init
# Load rbenv automatically by appending
# the following to ~/.zshrc:

eval "$(rbenv init - zsh)"	←☆実行するシェルで結果が変わる。

$ rbenv --version
rbenv 1.2.0
$ curl -fsSL https://github.com/rbenv/rbenv-installer/raw/HEAD/bin/rbenv-installer | bash	←☆動作確認実施。
rbenv already seems installed in `/opt/homebrew/bin/rbenv'.
Trying to update with Homebrew...
Updated 1 tap (homebrew/cask).
==> New Casks
llamachat                                uhk-agent
==> Outdated Formulae
lua                                      nettle

You have 2 outdated formulae installed.
You can upgrade them with brew upgrade
or list them with brew outdated.
Warning: rbenv 1.2.0 already installed

`rbenv install' command already available in `/opt/homebrew/bin/rbenv-install'.
Trying to update with Homebrew...
Warning: ruby-build 20230512 already installed

All done!
Note that this installer does NOT edit your shell configuration files:
1. Run `rbenv init' to view instructions on how to configure rbenv for your shell.
2. Launch a new terminal window after editing shell configuration files.

$ echo $?
0
$
```
昔構築したときはエラーになっていたが、今回は正常に終わった。  


<a id="currentstateRubyvirtualrbenvinitrubyinstall"></a>
### rbenvでのRubyインストール。
現段階の最新版をインストール。
```terminal
$ rbenv --version
rbenv 1.2.0
$ rbenv versions
* system
$ which ruby
/usr/bin/ruby
$ /usr/bin/ruby --version
ruby 2.6.8p205 (2021-07-07 revision 67951) [universal.arm64e-darwin21]
$ ruby --version
ruby 2.6.8p205 (2021-07-07 revision 67951) [universal.arm64e-darwin21]
$ rbenv install -l	←☆インストール可能一覧・・・4行目以降のは何？
3.0.6
3.1.4
3.2.2
jruby-9.4.2.0
mruby-3.2.0
picoruby-3.0.0
truffleruby-22.3.1
truffleruby+graalvm-22.3.1

Only latest stable releases for each Ruby implementation are shown.
Use 'rbenv install --list-all / -L' to show all local versions.
$ rbenv install 3.2.2	←☆最新版のインストール
To follow progress, use 'tail -f /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/ruby-build.20230517082837.94032.log' or pass --verbose
Downloading openssl-3.1.0.tar.gz...
-> https://dqw8nmjcqpjn7.cloudfront.net/aaa925ad9828745c4cad9d9efeb273deca820f2cdcf2c3ac7d7c1212b7c497b4
Installing openssl-3.1.0...
Installed openssl-3.1.0 to /Users/asakunotomohiro/.rbenv/versions/3.2.2

Downloading ruby-3.2.2.tar.gz...
-> https://cache.ruby-lang.org/pub/ruby/3.2/ruby-3.2.2.tar.gz
Installing ruby-3.2.2...
mkdir: /usr/local/opt: Permission denied

BUILD FAILED (macOS 12.6 using ruby-build 20230512)

Inspect or clean up the working tree at /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/ruby-build.20230517082837.94032.iFMvOn
Results logged to /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/ruby-build.20230517082837.94032.log

Last 10 log lines:
install apps/tsget.pl -> /Users/asakunotomohiro/.rbenv/versions/3.2.2/openssl/ssl/misc/tsget.pl
link /Users/asakunotomohiro/.rbenv/versions/3.2.2/openssl/ssl/misc/tsget -> /Users/asakunotomohiro/.rbenv/versions/3.2.2/openssl/ssl/misc/tsget.pl
install ./apps/openssl.cnf -> /Users/asakunotomohiro/.rbenv/versions/3.2.2/openssl/ssl/openssl.cnf.dist
install ./apps/openssl.cnf -> /Users/asakunotomohiro/.rbenv/versions/3.2.2/openssl/ssl/openssl.cnf
install ./apps/ct_log_list.cnf -> /Users/asakunotomohiro/.rbenv/versions/3.2.2/openssl/ssl/ct_log_list.cnf.dist
install ./apps/ct_log_list.cnf -> /Users/asakunotomohiro/.rbenv/versions/3.2.2/openssl/ssl/ct_log_list.cnf
/var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/ruby-build.20230517082837.94032.iFMvOn ~
~
/var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/ruby-build.20230517082837.94032.iFMvOn ~
/var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/ruby-build.20230517082837.94032.iFMvOn/ruby-3.2.2 /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/ruby-build.20230517082837.94032.iFMvOn ~
$ echo $?	←☆失敗したようだ。
1
$ brew list | grep ruby	←☆build行は何？
ruby
ruby-build
$ rbenv versions	←☆インストールされていない。
* system
$
$ ll /usr/local/opt
ls: /usr/local/opt: No such file or directory
$ mkdir /usr/local/opt
mkdir: /usr/local/opt: Permission denied
$
```

<details><summary>管理者権限ユーザによるインストール成功。</summary>

```terminal
$ sudo rbenv install 3.2.2	←☆スーパユーザでのインストール。
Password:
To follow progress, use 'tail -f /tmp/ruby-build.20230517090224.5501.log' or pass --verbose
Installing openssl-3.1.0...
Installed openssl-3.1.0 to /Users/asakunotomohiro/.rbenv/versions/3.2.2

Installing ruby-3.2.2...
ruby-build: using readline from homebrew
ruby-build: using libyaml from homebrew
ruby-build: using gmp from homebrew
Installed ruby-3.2.2 to /Users/asakunotomohiro/.rbenv/versions/3.2.2


NOTE: to activate this Ruby version as the new default, run: rbenv global 3.2.2
$ echo $?
0
$ brew list | grep ruby
ruby
ruby-build
$ rbenv versions
* system
  3.2.2	←☆インストールしたバージョンが表示されている(インストール成功ということ)。
$
```

</details>


<a id="currentstateRubyvirtualrbenvinitnewrubychange"></a>
### 最新版のRubyに切り替え。

```terminal
$ rbenv rehash	←☆インストール後の作業。
$ rbenv global 3.0.2	←☆最新版に切り替え。
$ rbenv versions	←☆切り替え確認その1
  system
* 3.0.2 (set by /Users/asakunotomohiro/.rbenv/version)
$ ruby --version	←☆切り替え確認その2
ruby 3.0.2p107 (2021-07-07 revision 0db68f0233) [x86_64-darwin18]
$
```
今後は、3系で作業すると言うことだ。  


以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
