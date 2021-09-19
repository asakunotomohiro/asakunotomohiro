# 仮想環境利用方法
数十年前から仮想環境が世に出ているため、ようやく私も手を出すことにした。  
その構築方法から運用方法までをメモしていくことにした。  

## 仮想環境構築
見やすいような成形が施されるメモ取りは以下がある。  

* [docker](#virtualityDockercontents)  
仮想環境構築として有名になった環境の一つ。  
* [vmware Fusion](#virtualityVmwarecontents)  
Mac上でWindowsを動かせることで有名な老舗仮想環境ツール。  
* [VirtualBox](#virtualityVirtualboxcontents)  
昔から無償利用可能な仮想環境ツール。  

* プログラミング環境  
  * [Python](#virtualityPythoncontents)の[venv](https://docs.python.org/ja/3/library/venv.html)  
    注意：**pyenv**非推奨。  
  * [Perl](#virtualityPerlcontents)の[plenv](https://perldoc.jp/docs/articles/github.com/tokuhirom/plenv/blob/master/README.md)・[perlbrew](https://perldoc.jp/docs/modules/App-perlbrew-0.10/bin/perlbrew.pod)  
    どちらかのみ使える(片方はアンインストール)。  
  * [Ruby](#virtualityRubycontents)の[rbenv](https://www.ruby-lang.org/ja/downloads/)・[RVM](#virtualityRubyrvm)  


<a id="virtualityDockercontents"></a>
### [docker](https://www.docker.com)とは。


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


<a name="virtualityPythonvenv"></a>
#### Pythonのvenv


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
