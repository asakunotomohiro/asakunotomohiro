# 仮想環境利用方法
数十年前から仮想環境が世に出ているため、ようやく私も手を出すことにした。  
その構築方法から運用方法までを記録していく。  

## 仮想環境構築
基本項目はここに記載するが、実際のインストール作業記録は、それぞれのファイルに記載する。  

* 仮想環境一覧  
  * [nix](#virtualityNixcontents)  
    Dockerと併用することが今の流行のようだ。  
  * [docker](#virtualityDockercontents)  
    仮想環境構築として有名になった環境の一つ。  
    現在は、Nix環境に含めてから使うようだ。  
  * [vmware Fusion](#virtualityVmwarecontents)  
    Mac上でWindowsを動かせることで有名な老舗仮想環境ツール。  
  * [VirtualBox](#virtualityVirtualboxcontents)  
    昔から無償利用可能な仮想環境ツール。  

* プログラミング環境  
  * [Python](#virtualityPythoncontents)の[venv](#virtualityPythonvenv)  
    注意：**pyenv**非推奨。  
  * [Perl](#virtualityPerlcontents)の[plenv](https://perldoc.jp/docs/articles/github.com/tokuhirom/plenv/blob/master/README.md)・[perlbrew](https://perldoc.jp/docs/modules/App-perlbrew-0.10/bin/perlbrew.pod)  
    どちらかのみ使える(片方はアンインストール)。  
  * [Ruby](#virtualityRubycontents)の[rbenv](https://www.ruby-lang.org/ja/downloads/)・[RVM](#virtualityRubyrvm)  


<a id="virtualityNixcontents"></a>
### [Nix](https://nix.dev/)とは。
詳細は、[別ファイル](./nix_作業メモなど何でも詰め込む.md)に記載している。  

MacOSの**Tahoe**バージョンを使う場合は、セキュリティが高くなっているため、システム設定の変更などが必要になる(はず)。  


<a id="virtualityDockercontents"></a>
### [docker](https://www.docker.com)とは。
詳細は、[別ファイル](./docker_作業メモなど何でも詰め込む.md)に記載している。  


<a id="virtualityVmwarecontents"></a>
### vmwareとは。
昔の[VMware Fusion](https://www.vmware.com/jp/products/fusion.html)は、有料だったが、気づけば無料になっている。  
しかし、まだ無料版に移行していない・・・。  


<a id="virtualityVirtualboxcontents"></a>
### [VirtualBox](https://www.oracle.com/jp/virtualization/virtualbox/)とは。
昔から無償利用可能だった。  
今もそうなのだろうが、最近はどの仮想環境ツールも使っていない。  
今更利用再開するつもりはない。  
ということで、dockerだけが頼りだ。  


<a id="virtualityPythoncontents"></a>
### [Python](https://www.python.jp)
**pyvenv**が非推奨になったが、[**pyenv**](https://www.python.org/dev/peps/pep-0527/)とは違うと言うことなのだろう。  
* 違いの予想。  
  * pyvenv  
    大本のバージョンを換えずに、仮想環境で異なるバージョンを管理するのだろう(それゆえにパッケージには影響しないのかな)。  
  * pyenv  
    大本のバージョンごと換えるため、その都度パッケージなどもそれに合わせた管理が必要になるのだろうか。  

pyenvは継続して使っていい？  
Python3.9.4の[Help](https://docs.python.org/ja/3.9/search.html?q=pyenv&check_keywords=yes&area=default)には、一切話題を出しておらず、何も分からないと言う・・・要は、Pythonの与り知らぬところで使われる技術と言うことになり、それは、使いたければ勝手に使えと言うことか!?  
> 検索した文字列はどの文書にも見つかりませんでした。すべての単語が正確に記述されているか、あるいは、十分なカテゴリーが選択されているか確認してください。  

[pyvenv](https://docs.python.org/ja/3.9/search.html?q=pyvenv)は、9ページ検索に掛かった。  


<a name="virtualityPythonvenv"></a>
#### Pythonの[venv](https://docs.python.org/ja/3/library/venv.html)
以下、使用例。  
> python3 -m venv /path/to/new/virtual/environment  
> このコマンドを実行すると、ターゲットディレクトリ(および必要なだけの親ディレクトリ)が作成され、その中に**pyvenv.cfg**ファイルが置かれます。  
> そのファイルの**home**キーはこのコマンドを呼び出したPythonのインストール場所を指します(よく使われるターゲットディレクトリの名前は **.venv**です)。  
> このコマンドはまた、Pythonバイナリのコピーまたはシンボリックリンク(のプラットフォームあるいは仮想環境作成時に使われた引数に対して適切な方)を含む**bin**(Windowsでは**Scripts**)サブディレクトリを作成します。  
> さらに、**lib/pythonX.Y/site-packages**(Windowsでは**Lib\site-packages**)サブディレクトリも(最初は空の状態で)作成します。  
> 指定したディレクトリが存在している場合は、それが再利用されます。  


<a id="virtualityPerlcontents"></a>
### [Perl](https://www.perl.org)
現時点で2種類ある。  

* 仮想環境管理ツール
  * [plenv](#virtualityPerlplenv)
  * [perlbrew](#virtualityPerlperlbrew)


<a name="virtualityPerlplenv"></a>
#### Perlのplenv
シェルで管理するため、[perlbrew](#virtualityPerlperlbrew)より処理速度は速いようだ。  


<a name="virtualityPerlperlbrew"></a>
#### Perlのperlbrew
上記[plenv](#virtualityPerlplenv)に比べて処理が遅い。  


<a id="virtualityRubycontents"></a>
### [Ruby](https://www.ruby-lang.org/ja/)
現時点で2種類ある。  

* 仮想環境管理ツール(Mac用)  
  * [rbenv](#virtualityRubyrbenv)  
  * [RVM](#virtualityRubyrvm)  


<a name="virtualityRubyrbenv"></a>
#### Rubyのrbenv
[rbenv](https://github.com/rbenv/rbenv)


<a name="virtualityRubyrvm"></a>
#### RubyのRVM
[Ruby Version Manager (RVM)](http://rvm.io)  


<a id="virtualityEnvironmentcontents"></a>
## 仮想環境運用
上記の構築後に運用方法を決める。  


<a id="virtualityCurrentstatuscontents"></a>
## 現状
開発環境構築に大きく貢献できる仕組みの一つだと思うため、本格的なプログラミングをする前に取り組みたい・・・が、後回しになりそう。  


以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
