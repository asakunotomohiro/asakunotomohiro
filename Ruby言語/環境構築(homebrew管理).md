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
$ brew install rbenv
Updating Homebrew...
==> Auto-updated Homebrew!
Updated 1 tap (homebrew/core).
==> Updated Formulae
Updated 1 formula.

==> Downloading https://ghcr.io/v2/homebrew/core/ruby-build/manifests/20210825-1
######################################################################## 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/ruby-build/blobs/sha256:848eb5c828ca3572926d7c938dbf1ce6911fd76dadd0748aefc95dcc
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:848eb5c828ca3572926d7c938dbf1ce6911fd76dadd0
######################################################################## 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/rbenv/manifests/1.1.2
######################################################################## 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/rbenv/blobs/sha256:d1019098dee8d037587069398e5ad04e6d736f834dc44ae73943bec46b10b
==> Downloading from https://pkg-containers.githubusercontent.com/ghcr1/blobs/sha256:d1019098dee8d037587069398e5ad04e6d736f834dc4
######################################################################## 100.0%
==> Installing dependencies for rbenv: ruby-build
==> Installing rbenv dependency: ruby-build
==> Pouring ruby-build--20210825.all.bottle.1.tar.gz
🍺  /usr/local/Cellar/ruby-build/20210825: 540 files, 270.6KB
==> Installing rbenv
==> Pouring rbenv--1.1.2.mojave.bottle.tar.gz
🍺  /usr/local/Cellar/rbenv/1.1.2: 36 files, 65.6KB
$ echo $?
0
$ rbenv versions
* system (set by /Users/asakunotomohiro/.rbenv/version)
$
```


<a id="currentstateRubyvirtualrbenvinit"></a>
### 仮想環境インストール後の作業

```terminal
$ rbenv init
# Load rbenv automatically by appending
# the following to ~/.bash_profile:

eval "$(rbenv init -)"

$ curl -fsSL https://github.com/rbenv/rbenv-installer/raw/master/bin/rbenv-doctor | bash
curl: (22) The requested URL returned error: 404
$ vi ~/.profile_common_EnvironmentVariable	←☆eval行を書き込んだが、なぜかエラーになった(ターミナルの再起動ではなく端末の再起動が必要？)。
$ curl -fsSL https://github.com/rbenv/rbenv-installer/raw/master/bin/rbenv-doctor | bash
curl: (22) The requested URL returned error: 404
$
``

以下、再度の確認。
```terminal
$ cat ~/.profile_common_EnvironmentVariable | grep eval
#if which pyenv > /dev/null; then eval "$(pyenv init -)"; fi
eval "$(rbenv init -)"
$ . ~/.profile_common_EnvironmentVariable
$ curl -fsSL https://github.com/rbenv/rbenv-installer/raw/master/bin/rbenv-doctor | bash
curl: (22) The requested URL returned error: 404
$
```
なぜだめなの!?  
まぁしゃ〜んめぇ。  


<a id="currentstateRubyvirtualrbenvinitrubyinstall"></a>
### rbenvでのRubyインストール。
現段階の最新版をインストール。
```terminal
$ rbenv install -l	←☆インストール可能一覧・・・4行目以降のは何？
2.6.8
2.7.4
3.0.2
jruby-9.2.19.0
mruby-3.0.0
rbx-5.0
truffleruby-21.2.0.1
truffleruby+graalvm-21.2.0

Only latest stable releases for each Ruby implementation are shown.
Use 'rbenv install --list-all / -L' to show all local versions.
$ rbenv install 3.0.2	←☆最新版のインストール
Downloading openssl-1.1.1l.tar.gz...
-> https://dqw8nmjcqpjn7.cloudfront.net/0b7a3e5e59c34827fe0c3a74b7ec8baef302b98fa80088d7f9153aa16fa76bd1
Installing openssl-1.1.1l...
Installed openssl-1.1.1l to /Users/asakunotomohiro/.rbenv/versions/3.0.2

Downloading ruby-3.0.2.tar.gz...
-> https://cache.ruby-lang.org/pub/ruby/3.0/ruby-3.0.2.tar.gz
Installing ruby-3.0.2...
ruby-build: using readline from homebrew
Installed ruby-3.0.2 to /Users/asakunotomohiro/.rbenv/versions/3.0.2

$ brew list | grep ruby	←☆build行は何？
ruby
ruby-build
$ rbenv versions	←☆インストールが確認できた(切り替えはまだ)。
* system (set by /Users/asakunotomohiro/.rbenv/version)
  3.0.2
$
```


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
