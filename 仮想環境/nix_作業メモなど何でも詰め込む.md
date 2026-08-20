# Nix作成作業で得た知見全てをここに記録する。

[個人メモ(総合的な優先度の高いメモ)](#memo99999)  


---
<a name="nixReferenceURL"></a>
## 参考URL
公式ページ：
[nix](https://nix.dev/)  
非公式ページ：
[Determinate Systems](https://determinate.systems)  

* 目次  
  * [nixの概要](#nixsummary)  
  * [Nixのインストール(Mac)](#nixinstall)  
  * [nix-darwinのインストール(Mac)](#nixdarwininstall)  


---
<a name="nixsummary"></a>
## nixの概要
仮想環境だというのはわかっているが、具体に理解していない。



<a name="nixinstall"></a>
## Nixの[インストール](https://nix.dev/install-nix)(※Mac端末に対して)。
AppleSilicon端末か、インテル端末かは気にしなくていいようだ。  


<a name="nixinstall_cmdinstall"></a>
**ターミナル**からインストールする。  
コマンド：`curl -L https://nixos.org/nix/install | sh`  
**dmg**ファイルがないようだ。  
そして、[chantastic](https://www.youtube.com/@chantastic)による[Homebrewを諦めました（macOSにNixをインストール）](https://youtu.be/k8WaLC8GLCs?si=aAmb-fBTf9H4pfHK&t=190)では、インストーラーがある説明をしている。  
**非公式版コマンド**：`curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install`  
そして、ターミナル上でもアンインストール可能になるため、上記の**非公式版コマンド**を使うことにした。  

<https://github.com/DeterminateSystems/nix-installer>  
> The best way to get started with Determinate Nix on macOS is to use our macOS package, which uses Determinate Nix Installer behind the scenes but provides a highly intuitive graphical UI.

* チュートリアル<https://zero-to-nix.com>  
  * Collaborate with your team and share Nix flakes with [FlakeHub] <https://flakehub.com>.
  * Stay secure with the [Nix Flake Checker] <https://github.com/marketplace/actions/nix-flake-checker>.
  * Keep up to date with the [Update Flake Lock] <https://github.com/marketplace/actions/update-nix-flake-lock>.
  * Speed up CI with the [Magic Nix Cache] <https://github.com/marketplace/actions/magic-nix-cache>.

* nix環境構築(nix-darwinのインストール(Mac)まで)の手順。  
  ここさえ確認すれば、ここ以降の説明は確認不要になると思って記述している([インストール作業ver1](#all_nixinstallandnixdarwininstall)・[インストール作業ver2](#all_nixinstallandnixdarwininstallver2))。  
  1. [`curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install`を実行](#nixinstall_installdeterminatesystems)。  
     これは、Nix環境をMac端末にインストールする(Determinate社による非公式版のインストール)。  
  1. 新しいターミナル画面を用意する(第1弾)。  
  1. [Homebrewのインストール](#nixinstall_homebrewinstall)。  
  1. 新しいターミナル画面を用意する(第2弾)。  
  1. [Homebrewのバージョン確認](#nixinstall_homebrewversion)。  
  1. 新しいターミナル画面を用意する(第3弾)。  
  1. [とりあえずnix-darwinインストールを試す](#nixinstall_Letitistryinstallingnixdarwinfirst)。  
  1. ターミナルソフトウェアへのフルアクセスを許可する。  
     * システム設定-->プライバシーとセキュリティ-->フルアクセス-->ターミナル-->許可。  
  1. [nix-darwinインストール](#nixinstall_nixdarwininstall)。  
  1. Mac端末再起動(必要なのか不明だが、とりあえず実施)。  

<a name="all_nixinstallandnixdarwininstall"></a>
<details><summary>nix環境構築(nix-darwinのインストール(Mac)まで)の手順。</summary>

<a name="nixinstall_installdeterminatesystems"></a>
以下、`curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install`を実行。
```terminal
% curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.21.2
`nix-installer` needs to run as `root`, attempting to escalate now via `sudo`...
Password:
 INFO nix-installer v3.21.2
 INFO For a more robust Nix installation, use the Determinate package for macOS: https://dtr.mn/determinate-nix
Nix install plan (v3.21.2)
Planner: macos (with default settings)

Planned actions:
* Install Determinate Nixd
* Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
* Extract the bundled Nix (originally from /nix/store/7c1li1gmi2basqxrhs1rcb6r9k9hhpdg-nix-binary-tarball-3.21.1/nix-3.21.1-aarch64-darwin.tar.xz) to `/nix/temp-install-dir`
* Create a directory tree in `/nix`
* Synchronize /nix and /nix/var ownership
* Move the downloaded Nix into `/nix`
* Synchronize /nix/store ownership
* Create build users (UID 351-382) and group (GID 350)
* Configure Time Machine exclusions
* Setup the default Nix profile
* Place the Nix configuration in `/etc/nix/nix.conf`
* Configure the shell profiles
* Configuring zsh to support using Nix in non-interactive shells
* Create a `launchctl` plist to put Nix into your PATH
* Configure the Determinate Nix daemon
* Remove directory `/nix/temp-install-dir`


Proceed? ([Y]es/[n]o/[e]xplain): Y	←☆きっとこの選択は正しい。
 INFO Step: Install Determinate Nixd
 INFO Step: Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
 INFO Step: Provision Nix
 INFO Step: Create build users (UID 351-382) and group (GID 350)
 INFO Step: Configure Time Machine exclusions
 INFO Step: Configure Nix
 INFO Step: Configuring zsh to support using Nix in non-interactive shells
 INFO Step: Create a `launchctl` plist to put Nix into your PATH
 INFO Step: Configure the Determinate Nix daemon
 INFO Step: Remove directory `/nix/temp-install-dir`
 INFO Running self test for shell sh
 INFO Running self test for shell bash
 INFO Running self test for shell zsh
Nix was installed successfully!
To get started using Nix, open a new shell or run `. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh`

% echo $?
0
%
```
nixインストール完了。  

<a name="nixinstall_homebrewinstall"></a>
以下、Homebrewのインストール。
```terminal
% /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
==> Checking for `sudo` access (which may request your password)...
Password:
==> This script will install:
/opt/homebrew/bin/brew
/opt/homebrew/share/doc/homebrew
/opt/homebrew/share/man/man1/brew.1
/opt/homebrew/share/zsh/site-functions/_brew
/opt/homebrew/etc/bash_completion.d/brew
/opt/homebrew
/etc/paths.d/homebrew
==> The following new directories will be created:
/opt/homebrew/bin
/opt/homebrew/etc
/opt/homebrew/include
/opt/homebrew/lib
/opt/homebrew/sbin
/opt/homebrew/share
/opt/homebrew/var
/opt/homebrew/opt
/opt/homebrew/share/zsh
/opt/homebrew/share/zsh/site-functions
/opt/homebrew/var/homebrew
/opt/homebrew/var/homebrew/linked
/opt/homebrew/Cellar
/opt/homebrew/Caskroom
/opt/homebrew/Frameworks
==> The Xcode Command Line Tools will be installed.

Press RETURN/ENTER to continue or any other key to abort:
==> /usr/bin/sudo /usr/bin/install -d -o root -g wheel -m 0755 /opt/homebrew
==> /usr/bin/sudo /bin/mkdir -p /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /bin/chmod ug=rwx /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /bin/chmod go-w /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions
==> /usr/bin/sudo /usr/sbin/chown asakunotomohiro /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /usr/bin/chgrp admin /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /usr/sbin/chown -R asakunotomohiro:admin /opt/homebrew
==> Searching online for the Command Line Tools
==> /usr/bin/sudo /usr/bin/touch /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
==> Installing Command Line Tools for Xcode 26.6-26.6
==> /usr/bin/sudo /usr/sbin/softwareupdate -i Command\ Line\ Tools\ for\ Xcode\ 26.6-26.6
Software Update Tool

Finding available software

Downloading Command Line Tools for Xcode 26.6
Downloaded Command Line Tools for Xcode 26.6
Installing Command Line Tools for Xcode 26.6
Done with Command Line Tools for Xcode 26.6
Done.
==> /usr/bin/sudo /usr/bin/xcode-select --switch /Library/Developer/CommandLineTools
==> /usr/bin/sudo /bin/rm -f /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
==> Downloading and installing Homebrew...
remote: Enumerating objects: 345029, done.
remote: Counting objects: 100% (674/674), done.
remote: Compressing objects: 100% (240/240), done.
remote: Total 345029 (delta 514), reused 490 (delta 434), pack-reused 344355 (from 5)
remote: Enumerating objects: 55, done.
remote: Counting objects: 100% (33/33), done.
remote: Total 55 (delta 33), reused 33 (delta 33), pack-reused 22 (from 1)
==> /usr/bin/sudo /bin/mkdir -p /etc/paths.d
==> /usr/bin/sudo tee /etc/paths.d/homebrew
/opt/homebrew/bin
==> /usr/bin/sudo /usr/sbin/chown root:wheel /etc/paths.d/homebrew
==> /usr/bin/sudo /bin/chmod a+r /etc/paths.d/homebrew
==> Updating Homebrew...
==> Downloading https://ghcr.io/v2/homebrew/core/portable-ruby/blobs/sha256:4ba8d535df01e4bf97e6661c3815796fd77364ea2552606e891659133a76f0e1
################################################################################################################# 100.0%
==> Pouring portable-ruby-4.0.5_1.arm64_big_sur.bottle.tar.gz
==> Installation successful!

==> Homebrew has enabled anonymous aggregate formulae and cask analytics.
Read the analytics documentation (and how to opt-out) here:
  https://docs.brew.sh/Analytics
No analytics data has been sent yet (nor will any be during this install run).

==> Homebrew is run entirely by unpaid volunteers. Please consider donating:
  https://github.com/Homebrew/brew#donations

==> Next steps:
- Run these commands in your terminal to add Homebrew to your PATH:
    echo >> /Users/asakunotomohiro/.zprofile
    echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> /Users/asakunotomohiro/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
- Run brew help to get started
- Further documentation:
    https://docs.brew.sh

% echo $?
0
%
```
homebrewインストール完了。  

<a name="nixinstall_homebrewversion"></a>
以下、Homebrewのバージョン確認。
```terminal
% brew --version
Homebrew 6.0.9
%
```

<a name="nixinstall_Letitistryinstallingnixdarwinfirst"></a>
以下、とりあえずnix-darwinインストールを試す。
```terminal
% date; sudo -E nix run nix-darwin -- switch --flake ~/.config/nix#asakunotomohiroMacBook-Pro --show-trace; date
2026年 7月 8日 水曜日 23時56分52秒 JST
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
evaluation warning: 'vam' attribute is deprecated. Use 'packages' instead in your vim configuration
warning: Using 'builtins.derivation' to create a derivation named 'options.json' that references the store path '/nix/store/4k79ns9drp02wyvcix81c7nnz4hn8psi-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
fixing permissions on /etc/synthetic.conf...
setting up /run via /etc/synthetic.conf...
setting up /Applications/Nix Apps...
setting up pam...
applying patches...
setting up /etc...
system defaults...
user defaults...
2026-07-08 23:58:21.273 defaults[9101:50552] Could not write domain /Users/asakunotomohiro/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari; exiting
2026年 7月 8日 水曜日 23時58分21秒 JST
%
```
Safariブラウザへの設定反映にターミナル作業の実行権限として、フルアクセスが無いため、失敗した。  

<a name="nixinstall_nixdarwininstall"></a>
以下、nix-darwinインストール。
```terminal
> date; sudo -E nix run nix-darwin -- switch --flake ~/.config/nix#asakunotomohiroMacBook-Pro; echo $?; date
2026年 7月 9日 木曜日 00時00分09秒 JST
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
evaluation warning: 'vam' attribute is deprecated. Use 'packages' instead in your vim configuration
warning: Using 'builtins.derivation' to create a derivation named 'options.json' that references the store path '/nix/store/4k79ns9drp02wyvcix81c7nnz4hn8psi-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
setting up /Applications/Nix Apps...
setting up pam...
applying patches...
setting up /etc...
system defaults...
user defaults...
restarting Dock...
setting up launchd services...
creating service org.nixos.activate-system
configuring time...
configuring networking...
configuring application firewall...
configuring power...
configuring keyboard...
setting up /Library/Fonts/Nix Fonts...
setting nvram variables...
Homebrew bundle...
Warning: Calling the `--cleanup` switch is deprecated! There is no replacement.
Fetching mas, visual-studio-code, docker-desktop, firefox, google-chrome, macvim-app, goneovim
Installing mas
Installing visual-studio-code
Installing docker-desktop
Installing firefox
Installing google-chrome
Installing macvim-app
Installing goneovim
`brew bundle` complete! 7 Brewfile dependencies now installed.
Activating home-manager configuration for asakunotomohiro
Starting Home Manager activation
Activating checkAppManagementPermission
Activating checkFilesChanged
Activating checkLinkTargets
Activating writeBoundary
Activating installPackages
Activating copyApps
setting up ~/Applications/Home Manager Apps...
Activating createDirs
Activating defaultApps
Activating linkGeneration
Creating home file links in /Users/asakunotomohiro
Activating onFilesChange
Activating setupLaunchAgents
0	←☆無事に終了。
2026年 7月 9日 木曜日 00時03分08秒 JST
>
```

</details>

MacOSの**Tahoe**を使う場合は、以下の作業をすること。  
```terminal
$ sw_vers	←☆OS情報。
ProductName:		macOS
ProductVersion:		26.5.1
BuildVersion:		25F80
$
```

<details><summary>作業不要だろう。</summary>

<https://mgaebler.me/en/blog/nix-macos-tahoe-btm-blocks-launchdaemons/>  
システム設定-->一般-->ログイン項目と機能拡張-->アプリのバックグラウンドでのアクティビティ  
**sh** という名前で、かつ **開発元を識別できない項目です。** という説明の項目を有効化する。  
それ以外にも識別できない項目を有効化する必要がある(**shutdown-gpg-agent**ではないもの)。  
※それはどれ？  

</details>

<a name="all_nixinstallandnixdarwininstallver2"></a>
<details><summary>nix環境構築(nix-darwinのインストール(Mac)まで)の手順ver2	←☆最新版の手順。</summary>

* 手順目次。  
  1. [Homebrewインストール](#all_nixinstallandnixdarwininstallver2homebrewinstall)。  `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`  
  1. [非公式のNix(determinate.systems)インストール](#all_nixinstallandnixdarwininstallver2determinatesystemsinstall)。  `curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install`  
  1. [Nix-Darwinビルド実施](#all_nixinstallandnixdarwininstallver2nixdarwinrunswitch)。  `sudo -E nix run nix-darwin -- switch --flake ~/.config/nix-darwin#"asakunotomohiroMacBook-Pro";`  

<a name="all_nixinstallandnixdarwininstallver2homebrewinstall"></a>
以下、Homebrewインストール作業。
```terminal
% /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
==> Checking for `sudo` access (which may request your password)...
Password: 1234
==> This script will install:
/opt/homebrew/bin/brew
/opt/homebrew/share/doc/homebrew
/opt/homebrew/share/man/man1/brew.1
/opt/homebrew/share/zsh/site-functions/_brew
/opt/homebrew/etc/bash_completion.d/brew
/opt/homebrew
/etc/paths.d/homebrew
==> The following new directories will be created:
/opt/homebrew/bin
/opt/homebrew/etc
/opt/homebrew/include
/opt/homebrew/lib
/opt/homebrew/sbin
/opt/homebrew/share
/opt/homebrew/var
/opt/homebrew/opt
/opt/homebrew/share/zsh
/opt/homebrew/share/zsh/site-functions
/opt/homebrew/var/homebrew
/opt/homebrew/var/homebrew/linked
/opt/homebrew/Cellar
/opt/homebrew/Caskroom
/opt/homebrew/Frameworks
==> The Xcode Command Line Tools will be installed.

Press RETURN/ENTER to continue or any other key to abort:
==> /usr/bin/sudo /usr/bin/install -d -o root -g wheel -m 0755 /opt/homebrew
==> /usr/bin/sudo /bin/mkdir -p /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /bin/chmod ug=rwx /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /bin/chmod go-w /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions
==> /usr/bin/sudo /usr/sbin/chown asakunotomohiro /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /usr/bin/chgrp admin /opt/homebrew/bin /opt/homebrew/etc /opt/homebrew/include /opt/homebrew/lib /opt/homebrew/sbin /opt/homebrew/share /opt/homebrew/var /opt/homebrew/opt /opt/homebrew/share/zsh /opt/homebrew/share/zsh/site-functions /opt/homebrew/var/homebrew /opt/homebrew/var/homebrew/linked /opt/homebrew/Cellar /opt/homebrew/Caskroom /opt/homebrew/Frameworks
==> /usr/bin/sudo /usr/sbin/chown -R asakunotomohiro:admin /opt/homebrew
==> Searching online for the Command Line Tools
==> /usr/bin/sudo /usr/bin/touch /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
==> Installing Command Line Tools for Xcode 26.6-26.6
==> /usr/bin/sudo /usr/sbin/softwareupdate -i Command\ Line\ Tools\ for\ Xcode\ 26.6-26.6
Software Update Tool

Finding available software

Downloading Command Line Tools for Xcode 26.6
Downloaded Command Line Tools for Xcode 26.6
Installing Command Line Tools for Xcode 26.6
Done with Command Line Tools for Xcode 26.6
Done.
==> /usr/bin/sudo /usr/bin/xcode-select --switch /Library/Developer/CommandLineTools
==> /usr/bin/sudo /bin/rm -f /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
==> Downloading and installing Homebrew...
remote: Enumerating objects: 352578, done.
remote: Counting objects: 100% (598/598), done.
remote: Compressing objects: 100% (301/301), done.
remote: Total 352578 (delta 413), reused 354 (delta 297), pack-reused 351980 (from 3)
remote: Enumerating objects: 55, done.
remote: Counting objects: 100% (33/33), done.
remote: Total 55 (delta 33), reused 33 (delta 33), pack-reused 22 (from 1)
==> /usr/bin/sudo /bin/mkdir -p /etc/paths.d
==> /usr/bin/sudo tee /etc/paths.d/homebrew
/opt/homebrew/bin
==> /usr/bin/sudo /usr/sbin/chown root:wheel /etc/paths.d/homebrew
==> /usr/bin/sudo /bin/chmod a+r /etc/paths.d/homebrew
==> Updating Homebrew...
==> Downloading https://ghcr.io/v2/homebrew/core/portable-ruby/blobs/sha256:83a3ff85d83acf0e3dd8105de0fdb01da96b7c0eaf2dfaae2ba6500ec2ae4a64
###################################################################################################################################### 100.0%
==> Pouring portable-ruby-4.0.6.arm64_big_sur.bottle.tar.gz
==> Installation successful!

==> Homebrew has enabled anonymous aggregate formulae and cask analytics.
Read the analytics documentation (and how to opt-out) here:
  https://docs.brew.sh/Analytics
No analytics data has been sent yet (nor will any be during this install run).

==> Homebrew is run entirely by unpaid volunteers. Please consider donating:
  https://github.com/Homebrew/brew#donations

==> Next steps:
- Run these commands in your terminal to add Homebrew to your PATH:
    echo >> /Users/asakunotomohiro/.zprofile
    echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> /Users/asakunotomohiro/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
- Run brew help to get started
- Further documentation:
    https://docs.brew.sh

% echo $?
0
%
```

<a name="all_nixinstallandnixdarwininstallver2determinatesystemsinstall"></a>
以下、非公式のNix(determinate.systems)インストール作業。
```terminal
% curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.21.9
`nix-installer` needs to run as `root`, attempting to escalate now via `sudo`...
Password:
 INFO nix-installer v3.21.9
 INFO For a more robust Nix installation, use the Determinate package for macOS: https://dtr.mn/determinate-nix
Nix install plan (v3.21.9)
Planner: macos (with default settings)

Planned actions:
* Install Determinate Nixd
* Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
* Extract the bundled Nix (originally from /nix/store/v64zcfjpzna353a13dhz05kxpmis744i-nix-binary-tarball-3.21.9/nix-3.21.9-aarch64-darwin.tar.xz) to `/nix/temp-install-dir`
* Create a directory tree in `/nix`
* Synchronize /nix and /nix/var ownership
* Move the downloaded Nix into `/nix`
* Synchronize /nix/store ownership
* Create build users (UID 351-382) and group (GID 350)
* Configure Time Machine exclusions
* Setup the default Nix profile
* Place the Nix configuration in `/etc/nix/nix.conf`
* Configure the shell profiles
* Configuring zsh to support using Nix in non-interactive shells
* Create a `launchctl` plist to put Nix into your PATH
* Configure the Determinate Nix daemon
* Remove directory `/nix/temp-install-dir`


Proceed? ([Y]es/[n]o/[e]xplain): Y
 INFO Step: Install Determinate Nixd
 INFO Step: Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
 INFO Step: Provision Nix
 INFO Step: Create build users (UID 351-382) and group (GID 350)
 INFO Step: Configure Time Machine exclusions
 INFO Step: Configure Nix
 INFO Step: Configuring zsh to support using Nix in non-interactive shells
 INFO Step: Create a `launchctl` plist to put Nix into your PATH
 INFO Step: Configure the Determinate Nix daemon
 INFO Step: Remove directory `/nix/temp-install-dir`
 INFO Running self test for shell sh
 INFO Running self test for shell bash
 INFO Running self test for shell zsh
Nix was installed successfully!
To get started using Nix, open a new shell or run `. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh`

%
% echo $?
0
%
```
この後、端末再起動。  

<a name="all_nixinstallandnixdarwininstallver2nixdarwinrunswitch"></a>
以下、Nix-Darwinビルド実施。
```terminal
> . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
> 
> date; sudo -E nix run nix-darwin -- switch --flake .#asakunotomohiro20260705noMacBook-Pro; echo $?; date
2026年 8月 1日 土曜日 21時57分01秒 JST
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
evaluation warning: 'vam' attribute is deprecated. Use 'packages' instead in your vim configuration
warning: Using 'builtins.derivation' to create a derivation named 'options.json' that references the store path '/nix/store/4k79ns9drp02wyvcix81c7nnz4hn8psi-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
warning: Using 'builtins.derivation' to create a derivation named 'hm_nvim' that references the store path '/nix/store/l7wc6f39hmz3i42hb312kx7pzhha5fff-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
warning: Using 'builtins.derivation' to create a derivation named 'hm__gvimrc' that references the store path '/nix/store/l7wc6f39hmz3i42hb312kx7pzhha5fff-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
warning: Using 'builtins.derivation' to create a derivation named 'hm__vimrc' that references the store path '/nix/store/l7wc6f39hmz3i42hb312kx7pzhha5fff-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
warning: Using 'builtins.derivation' to create a derivation named 'hm__zprofile' that references the store path '/nix/store/l7wc6f39hmz3i42hb312kx7pzhha5fff-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
warning: Using 'builtins.derivation' to create a derivation named 'hm__zshrc' that references the store path '/nix/store/l7wc6f39hmz3i42hb312kx7pzhha5fff-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
setting up /Applications/Nix Apps...
setting up pam...
applying patches...
setting up /etc...
system defaults...
user defaults...
restarting Dock...
setting up launchd services...
creating service org.nixos.activate-system
configuring time...
configuring networking...
configuring application firewall...
configuring power...
configuring keyboard...
setting up /Library/Fonts/Nix Fonts...
setting nvram variables...
Homebrew bundle...
Warning: Calling the `--cleanup` switch is deprecated! There is no replacement.
Fetching mas, tor, proxychains-ng, docker-desktop, vivaldi, tor-browser, firefox, google-chrome, duckduckgo, chromium, brave-browser, mullvad-browser, macvim-app, neovide-app, standard-notes, bitwarden, box-drive, cryptomator, gpg-suite, izip, libreoffice, keybase, openvpn-connect, protonvpn, tuta-mail, slack, thunderbird
Fetching: mas, tor, proxychains-ng, docker-desktop, vivaldi, tor-browser, firefox, google-chrome, duckduckgo, chromium, brave-browser, mullvad-browser, macvim-app, neovide-app, standard-notes, bitwarden, box-drive, cryptomator, gpg-suite, izip, libreoffice, keybase, openvpn-connect, protonvpn, tuta-mail, slack, thunderbird
✔︎ Bottle Manifest mas (7.0.0)
✔︎ Bottle mas (7.0.0)
✔︎ Bottle Manifest tor (0.4.9.11)
✔︎ Bottle tor (0.4.9.11)
✔︎ Bottle Manifest proxychains-ng (4.17)
✔︎ Bottle proxychains-ng (4.17)
✔︎ Cask vivaldi (8.1.4087.61)
✔︎ Cask tor-browser (15.0.19)
✔︎ Cask firefox (153.0.1)
✔︎ Cask google-chrome (151.0.7922.72)
✔︎ Cask brave-browser (1.93.129.0)
✔︎ Cask macvim-app (183,9.2.321)
✔︎ Cask neovide-app (0.16.2)
✔︎ Cask standard-notes (3.201.21)
✔︎ Cask cryptomator (1.19.3)
✔︎ Cask gpg-suite (2023.3)
✔︎ Cask izip (26.07)
✔︎ Cask slack (4.51.180)
✔︎ Cask keybase (6.6.3,20260603142618,f60f2ff97e)
✔︎ Cask duckduckgo (1.200.1,772)
✘ Cask tuta-mail (355.260720.0)
Error: Download failed on Cask 'tuta-mail' with message: Download failed: https://app.tuta.com/desktop/tutanota-desktop-mac.dmg
curl: (92) HTTP/2 stream 1 was not closed cleanly: CANCEL (err 8)
✔︎ Cask libreoffice (26.2.5)
✔︎ Cask thunderbird (153.0.1)
✔︎ Cask chromium (latest)
✘ Cask mullvad-browser (15.0.19)
Error: Download failed on Cask 'mullvad-browser' with message: Download failed: https://cdn.mullvad.net/browser/15.0.19/mullvad-browser-macos-15.0.19.dmg
curl: (92) HTTP/2 stream 1 was not closed cleanly: PROTOCOL_ERROR (err 1)
✘ Cask protonvpn (6.5.1)
Error: Download failed on Cask 'protonvpn' with message: Download failed: https://vpn.protondownload.com/download/macos/6.5.1/ProtonVPN_mac_v6.5.1.dmg
curl: (18) Transferred a partial file
✘ Cask openvpn-connect (3.8.2,6009)
Error: Download failed on Cask 'openvpn-connect' with message: Download failed: https://swupdate.openvpn.net/downloads/connect/openvpn-connect-3.8.2.6009_signed.dmg
curl: (18) Transferred a partial file
✘ Cask box-drive (2.53.219)
Error: Download failed on Cask 'box-drive' with message: Download failed: https://e3.boxcdn.net/desktop/releases/mac/BoxDrive-2.53.219.pkg
curl: (18) Transferred a partial file
✔︎ Cask docker-desktop (4.84.0,234817)
✔︎ Cask bitwarden (2026.7.0)
`brew bundle` failed! Failed to fetch mas, tor, proxychains-ng, docker-desktop, vivaldi, tor-browser, firefox, google-chrome, duckduckgo, chromium, brave-browser, mullvad-browser, macvim-app, neovide-app, standard-notes, bitwarden, box-drive, cryptomator, gpg-suite, izip, libreoffice, keybase, openvpn-connect, protonvpn, tuta-mail, slack, thunderbird
1
2026年 8月 1日 土曜日 22時02分22秒 JST
> 
```
Homebrewでのダウンロードに時間が掛かってしまい、タイムアウトしたのだろう。  

</details>

<details><summary>インストール作業失敗(全般)。</summary>

<details><summary>インストール作業失敗(第1弾)。</summary>

以下、インストール失敗作業。
```terminal
$ nix --version
zsh: command not found: nix
$ curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.20.0
`nix-installer` needs to run as `root`, attempting to escalate now via `sudo`...
Password: 1234
 INFO nix-installer v3.20.0

   0: Unable to parse existing receipt `/nix/receipt.json`, it may be from an incompatible version of `nix-installer`. Try running `/nix/nix-installer uninstall`, then installing again.
   1: missing field `distribution` at line 100 column 11

Location:
   src/cli/subcommand/install/mod.rs:101

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.

Consider reporting this error using this URL: https://github.com/DeterminateSystems/nix-installer/issues/new?title=%3Cautogenerated-issue%3E&body=%23%23+Error%0A%60%60%60%0AError%3A+%0A+++0%3A+Unable+to+parse+existing+receipt+%60%2Fnix%2Freceipt.json%60%2C+it+may+be+from+an+incompatible+version+of+%60nix-installer%60.+Try+running+%60%2Fnix%2Fnix-installer+uninstall%60%2C+then+installing+again.%0A+++1%3A+missing+field+%60distribution%60+at+line+100+column+11%0A%60%60%60%0A%0A%23%23+Metadata%0A%7Ckey%7Cvalue%7C%0A%7C--%7C--%7C%0A%7C**version**%7C3.20.0%7C%0A%7C**os**%7Cmacos%7C%0A%7C**arch**%7Caarch64%7C%0A

 WARN The Determinate Nix Installer failed.

Try our macOS-native package instead, which can handle almost anything: https://dtr.mn/determinate-nix

$ echo $?
1
$ nix --version
zsh: command not found: nix
$
```
**`nix-installer`は`root`権限で実行する必要があります。`sudo`を使用して権限昇格を試みます...**

</details>

<details><summary>インストール作業失敗(第2弾)。</summary>

以下、インストール失敗作業。
```terminal
$ sudo curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.20.0
`nix-installer` needs to run as `root`, attempting to escalate now via `sudo`...
 INFO nix-installer v3.20.0

   0: Unable to parse existing receipt `/nix/receipt.json`, it may be from an incompatible version of `nix-installer`. Try running `/nix/nix-installer uninstall`, then installing again.
   1: missing field `distribution` at line 100 column 11

Location:
   src/cli/subcommand/install/mod.rs:101

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.

Consider reporting this error using this URL: https://github.com/DeterminateSystems/nix-installer/issues/new?title=%3Cautogenerated-issue%3E&body=%23%23+Error%0A%60%60%60%0AError%3A+%0A+++0%3A+Unable+to+parse+existing+receipt+%60%2Fnix%2Freceipt.json%60%2C+it+may+be+from+an+incompatible+version+of+%60nix-installer%60.+Try+running+%60%2Fnix%2Fnix-installer+uninstall%60%2C+then+installing+again.%0A+++1%3A+missing+field+%60distribution%60+at+line+100+column+11%0A%60%60%60%0A%0A%23%23+Metadata%0A%7Ckey%7Cvalue%7C%0A%7C--%7C--%7C%0A%7C**version**%7C3.20.0%7C%0A%7C**os**%7Cmacos%7C%0A%7C**arch**%7Caarch64%7C%0A

 WARN The Determinate Nix Installer failed.

Try our macOS-native package instead, which can handle almost anything: https://dtr.mn/determinate-nix

$ echo $?
1
$
```

</details>

<details><summary>インストール作業失敗(第3弾)。</summary>

以下、インストール失敗作業。
```terminal
$ curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sudo sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.20.0

   0: Unable to parse existing receipt `/nix/receipt.json`, it may be from an incompatible version of `nix-installer`. Try running `/nix/nix-installer uninstall`, then installing again.
   1: missing field `distribution` at line 100 column 11

Location:
   src/cli/subcommand/install/mod.rs:101

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.

Consider reporting this error using this URL: https://github.com/DeterminateSystems/nix-installer/issues/new?title=%3Cautogenerated-issue%3E&body=%23%23+Error%0A%60%60%60%0AError%3A+%0A+++0%3A+Unable+to+parse+existing+receipt+%60%2Fnix%2Freceipt.json%60%2C+it+may+be+from+an+incompatible+version+of+%60nix-installer%60.+Try+running+%60%2Fnix%2Fnix-installer+uninstall%60%2C+then+installing+again.%0A+++1%3A+missing+field+%60distribution%60+at+line+100+column+11%0A%60%60%60%0A%0A%23%23+Metadata%0A%7Ckey%7Cvalue%7C%0A%7C--%7C--%7C%0A%7C**version**%7C3.20.0%7C%0A%7C**os**%7Cmacos%7C%0A%7C**arch**%7Caarch64%7C%0A

 WARN The Determinate Nix Installer failed.

Try our macOS-native package instead, which can handle almost anything: https://dtr.mn/determinate-nix

$ echo $?
1
$
```

</details>

<details><summary>インストール作業失敗(第4弾)。</summary>

以下、インストール失敗作業。
```terminal
$ sudo curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sudo sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.20.0

   0: Unable to parse existing receipt `/nix/receipt.json`, it may be from an incompatible version of `nix-installer`. Try running `/nix/nix-installer uninstall`, then installing again.
   1: missing field `distribution` at line 100 column 11

Location:
   src/cli/subcommand/install/mod.rs:101

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.

Consider reporting this error using this URL: https://github.com/DeterminateSystems/nix-installer/issues/new?title=%3Cautogenerated-issue%3E&body=%23%23+Error%0A%60%60%60%0AError%3A+%0A+++0%3A+Unable+to+parse+existing+receipt+%60%2Fnix%2Freceipt.json%60%2C+it+may+be+from+an+incompatible+version+of+%60nix-installer%60.+Try+running+%60%2Fnix%2Fnix-installer+uninstall%60%2C+then+installing+again.%0A+++1%3A+missing+field+%60distribution%60+at+line+100+column+11%0A%60%60%60%0A%0A%23%23+Metadata%0A%7Ckey%7Cvalue%7C%0A%7C--%7C--%7C%0A%7C**version**%7C3.20.0%7C%0A%7C**os**%7Cmacos%7C%0A%7C**arch**%7Caarch64%7C%0A

 WARN The Determinate Nix Installer failed.

Try our macOS-native package instead, which can handle almost anything: https://dtr.mn/determinate-nix

$ echo $?
1
$
```
第3弾の失敗を見ていなかったが、失敗原因が第2弾までの失敗と異なっているな。  
今回の原因は、残骸があったことのようだ。  
覚えていないぐらい昔にインストールを試みたってことか？  

</details>

<details><summary>インストール作業失敗(第5弾)。</summary>

以下、インストール失敗作業。
```terminal
$ sudo /nix/nix-installer uninstall
 INFO nix-installer v2.34.1
 INFO nix-installer v2.34.1
Nix uninstall plan (v2.34.1)

Planner: macos

Configured settings:
* root_disk: null
* volume_encrypt: false

Planned actions:
* Remove upstream Nix daemon service
* Delete file `/Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist`
* Remove the Nix configuration from zsh's non-login shells
* Unconfigure the shell profiles
* Remove the Nix configuration in `/etc/nix/nix.conf`
* Unset the default Nix profile
* Remove time machine exclusions
* Remove Nix users and group
* Remove the directory tree in `/nix`
* Remove the APFS volume `Nix Store` on `disk3`


Proceed? ([Y]es/[n]o/[e]xplain): Y
 INFO Revert: Remove directory `/nix/temp-install-dir`
 INFO Revert: Configure upstream Nix daemon service
 INFO Revert: Create a `launchctl` plist to put Nix into your PATH
 INFO Revert: Configuring zsh to support using Nix in non-interactive shells
 INFO Revert: Configure Nix
 INFO Revert: Configure Time Machine exclusions
 INFO Revert: Create build users (UID 351-382) and group (GID 350)
 INFO Revert: Provision Nix
 INFO Revert: Create an APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
Nix was uninstalled successfully!

$ echo $?
0
$
$ nix --version
zsh: command not found: nix
$ curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sudo sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.20.0
 INFO For a more robust Nix installation, use the Determinate package for macOS: https://dtr.mn/determinate-nix
Nix install plan (v3.20.0)
Planner: macos (with default settings)

Planned actions:
* Install Determinate Nixd
* Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
* Extract the bundled Nix (originally from /nix/store/4gf15cbjsjrhkv08aq4i8ndj0rhfdnl8-nix-binary-tarball-3.20.0/nix-3.20.0-aarch64-darwin.tar.xz) to `/nix/temp-install-dir`
* Create a directory tree in `/nix`
* Synchronize /nix and /nix/var ownership
* Move the downloaded Nix into `/nix`
* Synchronize /nix/store ownership
* Create build users (UID 351-382) and group (GID 350)
* Configure Time Machine exclusions
* Setup the default Nix profile
* Place the Nix configuration in `/etc/nix/nix.conf`
* Configure the shell profiles
* Configuring zsh to support using Nix in non-interactive shells
* Unload, then recreate a `launchctl` plist to put Nix into your PATH
* Configure the Determinate Nix daemon
* Remove directory `/nix/temp-install-dir`


Proceed? ([Y]es/[n]o/[e]xplain): Y
 INFO Step: Install Determinate Nixd
 INFO Step: Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
 INFO Step: Provision Nix
 INFO Step: Create build users (UID 351-382) and group (GID 350)
 INFO Step: Configure Time Machine exclusions
 INFO Step: Configure Nix
 INFO Step: Configuring zsh to support using Nix in non-interactive shells
 INFO Step: Unload, then recreate a `launchctl` plist to put Nix into your PATH
 INFO Step: Configure the Determinate Nix daemon
 INFO Step: Remove directory `/nix/temp-install-dir`
 INFO Running self test for shell sh
 INFO Running self test for shell bash
 INFO Running self test for shell zsh
zsh compinit: insecure directories and files, run compaudit for list.
Ignore insecure directories and files and continue [y] or abort compinit [n]?  WARN SelfTest([TimedOut { shell: Zsh, command: "\"zsh\" \"-ic\" \"exec nix build --option substitute false --option post-build-hook '' --no-link --expr 'derivation { name = \\\"self-test-zsh-1779184523781\\\"; system = \\\"aarch64-darwin\\\"; builder = \\\"/bin/sh\\\"; args = [\\\"-c\\\" \\\"echo hello > \\\\$out\\\"]; }'\"" }])
Nix was installed successfully!
To get started using Nix, open a new shell or run `. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh`

%
$ echo $?
0
$ nix --version
zsh: command not found: nix
$
```
え？  
何で？  

ターミナルからのインストールは諦めよう。  

</details>

上記の作業はすべて失敗続きだった。  
そのため、GUIでのインストールを行う。  

手動でインストールした場合は、事前に削除しておくこと。  
アンインストールコマンド：`sudo /nix/nix-installer uninstall`  

以下のファイル削除も必要？  
削除コマンド：`sudo rm -f /nix/receipt.json`  

以下、GUI画面に表示されているインストール前の説明文(`Determinateのインストール`のインストーラ画面のこと)。
```text
You will be guided through the steps necessary to install Determinate Nix.

Nix will be configured with:

flakes — Nix users have overwhelmingly adopted flakes. With the Determinate Systems stability guarantee that any flakes that works today will work tomorrow. Users of the Determinate Nix Installer don't need to hesitate or worry about adopting flakes.
macOS upgrade resilience — Nix will continue to work across macOS upgrades.
an uninstaller — Don't like it? No worries. Our installer has a single-command, safe, and thorough uninstaller. Uninstall Determinate Nix with /nix/nix-installer uninstall.

Need Nix in CI?
Use our GitHub Action for a stable, reliable, and up to date Nix experience with stable flakes:

    uses: DeterminateSystems/nix-installer-action@main

Need Nix somewhere else?
Configure Nix consistently across your organization with the Determinate Nix Installer. It supports many Linuxes including SELinux, WSL, containers, and more: https://github.com/DeterminateSystems/nix-installer.
```

以下、GUI画面に表示されているインストール完了後の説明文(`Determinateのインストール`のインストーラ画面のこと)。
```text
The installation was successful.

Start your Nix learning journey with Zero to Nix.

What’s next?

Collaborate with your team and share Nix flakes with FlakeHub.
Stay secure with the Nix Flake Checker.
Keep up to date with the Update Flake Lock.
Speed up CI with the Magic Nix Cache.

Join us on Discord: https://determinate.systems/discord and let us know how we did!
```

インストールしたが、`nix`コマンドを認識してくれない。  
Mac端末再起動後も認識してくれない。  
どういうこと？  

<details><summary>アンインストール作業。</summary>

以下、アンインストール作業。
```terminal
$ ll /nix
total 113560
drwxrwxr-t@ 74 root  nixbld      2368  6月  6 23:55 store/
-rw-r--r--   1 root  wheel      40857  6月  6 23:55 receipt.json
drwxr-xr-x@  5 root  wheel        160  6月  6 23:54 var/
-rwxr-xr-x   1 root  wheel   58099104  5月 23 04:22 nix-installer*
$ sudo /nix/nix-installer uninstall
Password: 1234
 INFO nix-installer v3.21.0
 INFO nix-installer v3.21.0
Nix uninstall plan (v3.21.0)

Planner: macos

Configured settings:
* determinate_nix: true
* root_disk: null
* ssl_cert_file: "/etc/nix/macos-keychain.crt"
* volume_encrypt: true

Planned actions:
* Remove the Determinate Nix daemon
* Delete file `/Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist`
* Remove the Nix configuration from zsh's non-login shells
* Unconfigure the shell profiles
* Remove the Nix configuration in `/etc/nix/nix.conf`
* Unset the default Nix profile
* Remove time machine exclusions
* Remove Nix users and group
* Remove the directory tree in `/nix`
* Remove the APFS volume `Nix Store` on `disk3`
* Remove the Determinate Nix superpowers


Proceed? ([Y]es/[n]o/[e]xplain): 
 INFO Revert: Remove directory `/nix/temp-install-dir`
 INFO Revert: Configure the Determinate Nix daemon
 INFO Revert: Create a `launchctl` plist to put Nix into your PATH
 INFO Revert: Configuring zsh to support using Nix in non-interactive shells
 INFO Revert: Configure Nix
 INFO Revert: Configure Time Machine exclusions
 INFO Revert: Create build users (UID 351-382) and group (GID 350)
 INFO Revert: Provision Nix
 INFO Revert: Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
 INFO Revert: Install Determinate Nixd
Nix was uninstalled successfully!

$ ll /nix
total 0
$
```

</details>

<details><summary>インストール作業失敗(第7弾)。</summary>

以下、インストール失敗作業。
```terminal
$ curl -L https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
100  4267  100  4267    0     0   3542      0  0:00:01  0:00:01 --:--:--  3542
downloading Nix 2.34.7 binary tarball for aarch64-darwin from 'https://releases.nixos.org/nix/nix-2.34.7/nix-2.34.7-aarch64-darwin.tar.xz' to '/var/folders/ps/jg1r2kyn6451pw2vt3bx084c0000gn/T/nix-binary-tarball-unpack.XXXXXXXXXX.UkpnpgQVyV'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 17.2M  100 17.2M    0     0  13.7M      0  0:00:01  0:00:01 --:--:-- 13.7M
Switching to the Multi-user Installer
Welcome to the Multi-User Nix Installation

This installation tool will set up your computer with the Nix package
manager. This will happen in a few stages:

1. Make sure your computer doesn't already have Nix. If it does, I
   will show you instructions on how to clean up your old install.

2. Show you what I am going to install and where. Then I will ask
   if you are ready to continue.

3. Create the system users (uids [351..382]) and groups (gid 350)
   that the Nix daemon uses to run builds. To create system users
   in a different range, exit and run this tool again with
   NIX_FIRST_BUILD_UID set.

4. Perform the basic installation of the Nix files daemon.

5. Configure your shell to import special Nix Profile files, so you
   can use Nix.

6. Start the Nix daemon.

Would you like to see a more detailed list of what I will do?
No TTY, assuming you would say yes :)

I will:

 - make sure your computer doesn't already have Nix files
   (if it does, I will tell you how to clean them up.)
 - create local users (see the list above for the users I'll make)
 - create a local group (nixbld)
 - install Nix in /nix
 - create a configuration file in /etc/nix
 - set up the "default profile" by creating some Nix-related files in
   /var/root
 - back up /etc/bashrc to /etc/bashrc.backup-before-nix
 - update /etc/bashrc to include some Nix configuration
 - back up /etc/zshrc to /etc/zshrc.backup-before-nix
 - update /etc/zshrc to include some Nix configuration
 - create a Nix volume and a LaunchDaemon to mount it
 - create a LaunchDaemon (at /Library/LaunchDaemons/org.nixos.nix-daemon.plist) for nix-daemon

Ready to continue?
No TTY, assuming you would say yes :)

---- let's talk about sudo -----------------------------------------------------
This script is going to call sudo a lot. Normally, it would show you
exactly what commands it is running and why. However, the script is
run in a headless fashion, like this:

  $ curl -L https://nixos.org/nix/install | sh

or maybe in a CI pipeline. Because of that, I'm going to skip the
verbose output in the interest of brevity.

If you would like to
see the output, try like this:

  $ curl -L -o install-nix https://nixos.org/nix/install
  $ sh ./install-nix


~~> Fixing any leftover Nix volume state
Before I try to install, I'll check for any existing Nix volume config
and ask for your permission to remove it (so that the installer can
start fresh). I'll also ask for permission to fix any issues I spot.

~~> Checking for artifacts of previous installs
Before I try to install, I'll check for signs Nix already is or has
been installed on this system.

---- Nix config report ---------------------------------------------------------
        Temp Dir:	/var/folders/ps/jg1r2kyn6451pw2vt3bx084c0000gn/T/tmp.4dkbfmlv3A
        Nix Root:	/nix
     Build Users:	32
  Build Group ID:	350
Build Group Name:	nixbld

build users:
    Username:	UID
     _nixbld1:	351
     _nixbld2:	352
     _nixbld3:	353
     _nixbld4:	354
     _nixbld5:	355
     _nixbld6:	356
     _nixbld7:	357
     _nixbld8:	358
     _nixbld9:	359
     _nixbld10:	360
     _nixbld11:	361
     _nixbld12:	362
     _nixbld13:	363
     _nixbld14:	364
     _nixbld15:	365
     _nixbld16:	366
     _nixbld17:	367
     _nixbld18:	368
     _nixbld19:	369
     _nixbld20:	370
     _nixbld21:	371
     _nixbld22:	372
     _nixbld23:	373
     _nixbld24:	374
     _nixbld25:	375
     _nixbld26:	376
     _nixbld27:	377
     _nixbld28:	378
     _nixbld29:	379
     _nixbld30:	380
     _nixbld31:	381
     _nixbld32:	382

Ready to continue?
No TTY, assuming you would say yes :)

---- Preparing a Nix volume ----------------------------------------------------
    Nix traditionally stores its data in the root directory /nix, but
    macOS now (starting in 10.15 Catalina) has a read-only root directory.
    To support Nix, I will create a volume and configure macOS to mount it
    at /nix.

~~> Configuring /etc/synthetic.conf to make a mount-point at /nix
Password: 1234

---- oh no! --------------------------------------------------------------------
error: failed to configure synthetic.conf

We'd love to help if you need it.

You can open an issue at
https://github.com/NixOS/nix/issues/new?labels=installer&template=installer.md

Or get in touch with the community: https://nixos.org/community
$ echo $?
1
$
```

</details>

以下、インストール作業。
```terminal
$ ls -lsa /nix
ls: /nix: No such file or directory
$ curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install	←☆非公式版。
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.21.0
`nix-installer` needs to run as `root`, attempting to escalate now via `sudo`...
Password: 1234
 INFO nix-installer v3.21.0
 INFO For a more robust Nix installation, use the Determinate package for macOS: https://dtr.mn/determinate-nix
Nix install plan (v3.21.0)
Planner: macos (with default settings)

Planned actions:
* Install Determinate Nixd
* Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
* Extract the bundled Nix (originally from /nix/store/5j27s0n3hllldvxmpylvqd8xrvswmr6y-nix-binary-tarball-3.21.0/nix-3.21.0-aarch64-darwin.tar.xz) to `/nix/temp-install-dir`
* Create a directory tree in `/nix`
* Synchronize /nix and /nix/var ownership
* Move the downloaded Nix into `/nix`
* Synchronize /nix/store ownership
* Create build users (UID 351-382) and group (GID 350)
* Configure Time Machine exclusions
* Setup the default Nix profile
* Place the Nix configuration in `/etc/nix/nix.conf`
* Configure the shell profiles
* Configuring zsh to support using Nix in non-interactive shells
* Create a `launchctl` plist to put Nix into your PATH
* Configure the Determinate Nix daemon
* Remove directory `/nix/temp-install-dir`


Proceed? ([Y]es/[n]o/[e]xplain): y
 INFO Step: Install Determinate Nixd
 INFO Step: Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
 INFO Step: Provision Nix
 INFO Step: Create build users (UID 351-382) and group (GID 350)
 INFO Step: Configure Time Machine exclusions
 INFO Step: Configure Nix
 INFO Step: Configuring zsh to support using Nix in non-interactive shells
 INFO Step: Create a `launchctl` plist to put Nix into your PATH
 INFO Step: Configure the Determinate Nix daemon
 INFO Step: Remove directory `/nix/temp-install-dir`
 INFO Running self test for shell sh
 INFO Running self test for shell bash
 INFO Running self test for shell zsh
Nix was installed successfully!
To get started using Nix, open a new shell or run `. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh`

$ echo $?	←☆インストール成功。
0
$ ll /nix
total 113520
drwxrwxr-t@ 78 root             nixbld   2.4K  6月  7 10:55 store/
-rw-r--r--   1 root             wheel     40K  6月  7 10:54 receipt.json
drwxr-xr-x@  5 root             wheel    160B  6月  7 10:54 var/
-rwxr-xr-x   1 asakunotomohiro  staff     55M  6月  7 10:53 nix-installer*
$ nix --version	←☆コマンド実行失敗(インストール失敗に見える)。
zsh: command not found: nix
$
```
この状態のまま、mac端末のシステム設定を変更する。  

<https://mgaebler.me/en/blog/nix-macos-tahoe-btm-blocks-launchdaemons/>  

システム設定-->一般-->ログイン項目と機能拡張-->アプリのバックグラウンドでのアクティビティ  
**sh** という名前で、かつ **開発元を識別できない項目です。** というのがある。  
それ以外にも識別できない項目を有効化する必要がある(**shutdown-gpg-agent**ではないもの)。  
しかし、私の環境では有効化しているのだが・・・。  

**Macintosh HD-->bin**の配下にあるshって、2025年の11月に作られているものであって、今回作ったのではないが、いいのか？  

以下、動作確認用としてバージョン確認実施。
```terminal
$ nix --version
zsh: command not found: nix
$ ll /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
-r--r--r--  1 root  nixbld   3.2K  1月  1  1970 /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ nix --version
zsh: command not found: nix
$
$ sw_vers	←☆OS情報。
ProductName:		macOS
ProductVersion:		26.5.1
BuildVersion:		25F80
$
$ ll /Library/LaunchDaemons/*nix*
-rw-r--r--  1 root  wheel   1.4K  6月  7 10:54 /Library/LaunchDaemons/systems.determinate.nix-daemon.plist
-rw-r--r--  1 root  wheel   691B  6月  7 10:54 /Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist
-rw-r--r--  1 root  wheel   569B  6月  7 10:53 /Library/LaunchDaemons/systems.determinate.nix-store.plist
$ ll /Library/LaunchDaemons/systems.determinate.nix-store.plist
-rw-r--r--  1 root  wheel   569B  6月  7 10:53 /Library/LaunchDaemons/systems.determinate.nix-store.plist
$ launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-store.plist
Bootstrap failed: 5: Input/output error
Try re-running the command as root for richer errors.
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-store.plist
Password: 1234
Bootstrap failed: 5: Input/output error
$ ll /Library/LaunchDaemons/systems.determinate.nix-daemon.plist
-rw-r--r--  1 root  wheel   1.4K  6月  7 10:54 /Library/LaunchDaemons/systems.determinate.nix-daemon.plist
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-daemon.plist
Bootstrap failed: 5: Input/output error
$
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ nix --version
zsh: command not found: nix
$
```
できないが？  

以下、デーモン登録の再登録作業。
```terminal
$ sudo launchctl bootout system /Library/LaunchDaemons/systems.determinate.nix-store.plist	←☆登録解除(停止)。
Password: 1234
$ sudo launchctl bootout system /Library/LaunchDaemons/systems.determinate.nix-daemon.plist
$ sudo launchctl bootout system /Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist
$
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-store.plist	←☆登録実施。
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-daemon.plist
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist
$
$ sudo launchctl list | grep determinate
(standard input):171:-	0	systems.determinate.nix-store	←☆プロセスID部分がマイナス記号になっているため動いていない。
(standard input):272:-	0	systems.determinate.nix-installer.nix-hook	←☆プロセスID部分がマイナス記号になっているため動いていない。
(standard input):273:5732	0	systems.determinate.nix-daemon
$
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ nix --version
zsh: command not found: nix
$
```
できないが？  

以下、失敗作業のログ確認。
```terminal
$ sudo log show --predicate 'sender == "launchd" AND eventMessage CONTAINS "determinate"' --last 10m
Filtering the log data using "sender == "launchd" AND composedMessage CONTAINS "determinate""
Skipping info and debug messages, pass --info and/or --debug to include.
Timestamp                       Thread     Type        Activity             PID    TTL
2026-06-07 14:07:13.653180+0900 0x131f0    Default     0x0                  1      0    launchd: [system:] removing service: systems.determinate.nix-store
2026-06-07 14:07:25.623044+0900 0x131f0    Default     0x0                  1      0    launchd: [system:] removing service: systems.determinate.nix-daemon
2026-06-07 14:07:37.621481+0900 0x131f0    Default     0x0                  1      0    launchd: [system/systems.determinate.nix-store [5577]:] Successfully spawned determinate-nixd[5577] because speculative
2026-06-07 14:07:38.775484+0900 0x13cc9    Default     0x0                  1      0    launchd: [system:] service inactive: systems.determinate.nix-store
2026-06-07 14:07:43.421094+0900 0x13cc9    Default     0x0                  1      0    launchd: [system:] pending spawn, service not yet activated: systems.determinate.nix-daemon
2026-06-07 14:07:43.431025+0900 0x13d74    Default     0x0                  1      0    launchd: [system/systems.determinate.nix-daemon [5587]:] Successfully spawned determinate-nixd[5587] because speculative
2026-06-07 14:10:39.338480+0900 0x13cc9    Default     0x0                  1      0    launchd: [system:] removing service: systems.determinate.nix-store
2026-06-07 14:10:49.107454+0900 0x13cc9    Default     0x0                  1      0    launchd: [system:] service inactive: systems.determinate.nix-daemon
2026-06-07 14:10:49.107465+0900 0x13cc9    Default     0x0                  1      0    launchd: [system:] removing service: systems.determinate.nix-daemon
2026-06-07 14:10:58.637971+0900 0x14910    Default     0x0                  1      0    launchd: [system:] removing service: systems.determinate.nix-installer.nix-hook
2026-06-07 14:11:13.095304+0900 0x14910    Default     0x0                  1      0    launchd: [system/systems.determinate.nix-store [5725]:] Successfully spawned determinate-nixd[5725] because speculative
2026-06-07 14:11:13.561292+0900 0x14910    Default     0x0                  1      0    launchd: [system:] service inactive: systems.determinate.nix-store
2026-06-07 14:11:20.934975+0900 0x14910    Default     0x0                  1      0    launchd: [system:] pending spawn, service not yet activated: systems.determinate.nix-daemon
2026-06-07 14:11:20.946411+0900 0x14a6e    Default     0x0                  1      0    launchd: [system/systems.determinate.nix-daemon [5732]:] Successfully spawned determinate-nixd[5732] because speculative
2026-06-07 14:11:29.198441+0900 0x143fa    Default     0x0                  1      0    launchd: [system:] service inactive: systems.determinate.nix-installer.nix-hook
--------------------------------------------------------------------------------------------------------------------
Log      - Default:         15, Info:                0, Debug:             0, Error:          0, Fault:          0
Activity - Create:           0, Transition:          0, Actions:           0
$
$ sudo tail -n 50 /var/log/system.log | grep determinate
$
```

以下、アンインストール作業。
```terminal
$ /nix/nix-installer uninstall
 INFO nix-installer v3.21.0
`nix-installer` needs to run as `root`, attempting to escalate now via `sudo`...
Password:
 INFO nix-installer v3.21.0
 INFO nix-installer v3.21.0
Nix uninstall plan (v3.21.0)

Planner: macos (with default settings)

Planned actions:
* Remove the Determinate Nix daemon
* Delete file `/Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist`
* Remove the Nix configuration from zsh's non-login shells
* Unconfigure the shell profiles
* Remove the Nix configuration in `/etc/nix/nix.conf`
* Unset the default Nix profile
* Remove time machine exclusions
* Remove Nix users and group
* Remove the directory tree in `/nix`
* Remove the APFS volume `Nix Store` on `disk3`
* Remove the Determinate Nix superpowers


Proceed? ([Y]es/[n]o/[e]xplain): Y
 INFO Revert: Remove directory `/nix/temp-install-dir`
 INFO Revert: Configure the Determinate Nix daemon
 INFO Revert: Create a `launchctl` plist to put Nix into your PATH
 INFO Revert: Configuring zsh to support using Nix in non-interactive shells
 INFO Revert: Configure Nix
 INFO Revert: Configure Time Machine exclusions
 INFO Revert: Create build users (UID 351-382) and group (GID 350)
 INFO Revert: Provision Nix
 INFO Revert: Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
 INFO Revert: Install Determinate Nixd
Nix was uninstalled successfully!

$ echo $?
0
$
```

以下、公式版コマンドでのインストール作業。
```terminal
$ curl -L https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
100  4267  100  4267    0     0   3167      0  0:00:01  0:00:01 --:--:--  3167
downloading Nix 2.34.7 binary tarball for aarch64-darwin from 'https://releases.nixos.org/nix/nix-2.34.7/nix-2.34.7-aarch64-darwin.tar.xz' to '/var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/nix-binary-tarball-unpack.XXXXXXXXXX.BOpdyd9xaI'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 17.2M  100 17.2M    0     0  4488k      0  0:00:03  0:00:03 --:--:-- 4488k
Switching to the Multi-user Installer
Welcome to the Multi-User Nix Installation

This installation tool will set up your computer with the Nix package
manager. This will happen in a few stages:

1. Make sure your computer doesn't already have Nix. If it does, I
   will show you instructions on how to clean up your old install.

2. Show you what I am going to install and where. Then I will ask
   if you are ready to continue.

3. Create the system users (uids [351..382]) and groups (gid 350)
   that the Nix daemon uses to run builds. To create system users
   in a different range, exit and run this tool again with
   NIX_FIRST_BUILD_UID set.

4. Perform the basic installation of the Nix files daemon.

5. Configure your shell to import special Nix Profile files, so you
   can use Nix.

6. Start the Nix daemon.

Would you like to see a more detailed list of what I will do?
No TTY, assuming you would say yes :)

I will:

 - make sure your computer doesn't already have Nix files
   (if it does, I will tell you how to clean them up.)
 - create local users (see the list above for the users I'll make)
 - create a local group (nixbld)
 - install Nix in /nix
 - create a configuration file in /etc/nix
 - set up the "default profile" by creating some Nix-related files in
   /var/root
 - back up /etc/bashrc to /etc/bashrc.backup-before-nix
 - update /etc/bashrc to include some Nix configuration
 - back up /etc/zshrc to /etc/zshrc.backup-before-nix
 - update /etc/zshrc to include some Nix configuration
 - create a Nix volume and a LaunchDaemon to mount it
 - create a LaunchDaemon (at /Library/LaunchDaemons/org.nixos.nix-daemon.plist) for nix-daemon

Ready to continue?
No TTY, assuming you would say yes :)

---- let's talk about sudo -----------------------------------------------------
This script is going to call sudo a lot. Normally, it would show you
exactly what commands it is running and why. However, the script is
run in a headless fashion, like this:

  $ curl -L https://nixos.org/nix/install | sh

or maybe in a CI pipeline. Because of that, I'm going to skip the
verbose output in the interest of brevity.

If you would like to
see the output, try like this:

  $ curl -L -o install-nix https://nixos.org/nix/install
  $ sh ./install-nix


~~> Fixing any leftover Nix volume state
Before I try to install, I'll check for any existing Nix volume config
and ask for your permission to remove it (so that the installer can
start fresh). I'll also ask for permission to fix any issues I spot.

~~> Checking for artifacts of previous installs
Before I try to install, I'll check for signs Nix already is or has
been installed on this system.

---- Nix config report ---------------------------------------------------------
        Temp Dir:	/var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/tmp.VMjFWJrhKN
        Nix Root:	/nix
     Build Users:	32
  Build Group ID:	350
Build Group Name:	nixbld

build users:
    Username:	UID
     _nixbld1:	351
     _nixbld2:	352
     _nixbld3:	353
     _nixbld4:	354
     _nixbld5:	355
     _nixbld6:	356
     _nixbld7:	357
     _nixbld8:	358
     _nixbld9:	359
     _nixbld10:	360
     _nixbld11:	361
     _nixbld12:	362
     _nixbld13:	363
     _nixbld14:	364
     _nixbld15:	365
     _nixbld16:	366
     _nixbld17:	367
     _nixbld18:	368
     _nixbld19:	369
     _nixbld20:	370
     _nixbld21:	371
     _nixbld22:	372
     _nixbld23:	373
     _nixbld24:	374
     _nixbld25:	375
     _nixbld26:	376
     _nixbld27:	377
     _nixbld28:	378
     _nixbld29:	379
     _nixbld30:	380
     _nixbld31:	381
     _nixbld32:	382

Ready to continue?
No TTY, assuming you would say yes :)

---- Preparing a Nix volume ----------------------------------------------------
    Nix traditionally stores its data in the root directory /nix, but
    macOS now (starting in 10.15 Catalina) has a read-only root directory.
    To support Nix, I will create a volume and configure macOS to mount it
    at /nix.

~~> Configuring /etc/synthetic.conf to make a mount-point at /nix

~~> Creating a Nix volume
disk3s7 was already unmounted

~~> Configuring /etc/fstab to specify volume mount options

~~> Encrypt the Nix volume
Volume Nix Store on Nix Store mounted
Encrypting with the new "Disk" crypto user on disk3s7
The new "Disk" user will be the only one who has initial access to disk3s7
The new APFS crypto user UUID will be BEFB95E2-84F2-4FC1-9C33-674C145AAE2A
Encryption has likely completed due to AES hardware; see "diskutil apfs list"
Volume Nix Store on disk3s7 force-unmounted

~~> Configuring LaunchDaemon to mount 'Nix Store'

~~> Setting up the build group nixbld
            Created:	Yes

~~> Setting up the build user _nixbld1
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 1
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld2
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 2
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld3
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 3
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld4
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 4
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld5
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 5
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld6
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 6
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld7
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 7
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld8
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 8
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld9
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 9
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld10
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 10
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld11
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 11
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld12
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 12
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld13
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 13
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld14
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 14
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld15
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 15
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld16
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 16
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld17
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 17
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld18
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 18
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld19
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 19
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld20
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 20
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld21
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 21
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld22
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 22
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld23
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 23
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld24
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 24
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld25
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 25
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld26
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 26
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld27
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 27
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld28
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 28
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld29
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 29
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld30
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 30
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld31
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 31
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the build user _nixbld32
           Created:	Yes
            Hidden:	Yes
    Home Directory:	/var/empty
              Note:	Nix build user 32
   Logins Disabled:	Yes
  Member of nixbld:	Yes
    PrimaryGroupID:	350

~~> Setting up the basic directory structure
chown: /nix/.Trashes: Operation not permitted
chown: /nix/.Trashes: Operation not permitted
install: mkdir /nix/var
install: mkdir /nix/var/log
install: mkdir /nix/var/log/nix
install: mkdir /nix/var/log/nix/drvs
install: mkdir /nix/var/nix
install: mkdir /nix/var/nix/db
install: mkdir /nix/var/nix/gcroots
install: mkdir /nix/var/nix/profiles
install: mkdir /nix/var/nix/temproots
install: mkdir /nix/var/nix/userpool
install: mkdir /nix/var/nix/daemon-socket
install: mkdir /nix/var/nix/gcroots/per-user
install: mkdir /nix/var/nix/profiles/per-user
install: mkdir /nix/store

~~> Installing Nix
      Alright! We have our first nix at /nix/store/d8i6acpk5zs4a0jfyj1m9mh6nqj8sim3-nix-2.34.7
      Just finished getting the nix database ready.

~~> Setting up shell profiles: /etc/bashrc /etc/profile.d/nix.sh /etc/zshrc /etc/bash.bashrc /etc/zsh/zshrc

# Nix
if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
  . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
fi
# End Nix

# System-wide .bashrc file for interactive bash(1) shells.
if [ -z "$PS1" ]; then
   return
fi

PS1='\h:\W \u\$ '
# Make bash check its window size after a process completes
shopt -s checkwinsize

[ -r "/etc/bashrc_$TERM_PROGRAM" ] && . "/etc/bashrc_$TERM_PROGRAM"

# Nix
if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
  . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
fi
# End Nix

# System-wide profile for interactive zsh(1) shells.

# Setup user specific overrides for this in ~/.zshrc. See zshbuiltins(1)
# and zshoptions(1) for more details.

# Correctly display UTF-8 with combining characters.  We'll assume UTF-8 if the
# locale(1) binary is missing entirely.
if [[ ! -x /usr/bin/locale ]] || [[ "$(locale LC_CTYPE)" == "UTF-8" ]]; then
    setopt COMBINING_CHARS
fi

# Disable the log builtin, so we don't conflict with /usr/bin/log
disable log

# Save command history
HISTFILE=${ZDOTDIR:-$HOME}/.zsh_history
HISTSIZE=2000
SAVEHIST=1000

# Beep on error
setopt BEEP

# Use keycodes (generated via zkbd) if present, otherwise fallback on
# values from terminfo
if [[ -r ${ZDOTDIR:-$HOME}/.zkbd/${TERM}-${VENDOR} ]] ; then
    source ${ZDOTDIR:-$HOME}/.zkbd/${TERM}-${VENDOR}
else
    typeset -g -A key

    [[ -n "$terminfo[kf1]" ]] && key[F1]=$terminfo[kf1]
    [[ -n "$terminfo[kf2]" ]] && key[F2]=$terminfo[kf2]
    [[ -n "$terminfo[kf3]" ]] && key[F3]=$terminfo[kf3]
    [[ -n "$terminfo[kf4]" ]] && key[F4]=$terminfo[kf4]
    [[ -n "$terminfo[kf5]" ]] && key[F5]=$terminfo[kf5]
    [[ -n "$terminfo[kf6]" ]] && key[F6]=$terminfo[kf6]
    [[ -n "$terminfo[kf7]" ]] && key[F7]=$terminfo[kf7]
    [[ -n "$terminfo[kf8]" ]] && key[F8]=$terminfo[kf8]
    [[ -n "$terminfo[kf9]" ]] && key[F9]=$terminfo[kf9]
    [[ -n "$terminfo[kf10]" ]] && key[F10]=$terminfo[kf10]
    [[ -n "$terminfo[kf11]" ]] && key[F11]=$terminfo[kf11]
    [[ -n "$terminfo[kf12]" ]] && key[F12]=$terminfo[kf12]
    [[ -n "$terminfo[kf13]" ]] && key[F13]=$terminfo[kf13]
    [[ -n "$terminfo[kf14]" ]] && key[F14]=$terminfo[kf14]
    [[ -n "$terminfo[kf15]" ]] && key[F15]=$terminfo[kf15]
    [[ -n "$terminfo[kf16]" ]] && key[F16]=$terminfo[kf16]
    [[ -n "$terminfo[kf17]" ]] && key[F17]=$terminfo[kf17]
    [[ -n "$terminfo[kf18]" ]] && key[F18]=$terminfo[kf18]
    [[ -n "$terminfo[kf19]" ]] && key[F19]=$terminfo[kf19]
    [[ -n "$terminfo[kf20]" ]] && key[F20]=$terminfo[kf20]
    [[ -n "$terminfo[kbs]" ]] && key[Backspace]=$terminfo[kbs]
    [[ -n "$terminfo[kich1]" ]] && key[Insert]=$terminfo[kich1]
    [[ -n "$terminfo[kdch1]" ]] && key[Delete]=$terminfo[kdch1]
    [[ -n "$terminfo[khome]" ]] && key[Home]=$terminfo[khome]
    [[ -n "$terminfo[kend]" ]] && key[End]=$terminfo[kend]
    [[ -n "$terminfo[kpp]" ]] && key[PageUp]=$terminfo[kpp]
    [[ -n "$terminfo[knp]" ]] && key[PageDown]=$terminfo[knp]
    [[ -n "$terminfo[kcuu1]" ]] && key[Up]=$terminfo[kcuu1]
    [[ -n "$terminfo[kcub1]" ]] && key[Left]=$terminfo[kcub1]
    [[ -n "$terminfo[kcud1]" ]] && key[Down]=$terminfo[kcud1]
    [[ -n "$terminfo[kcuf1]" ]] && key[Right]=$terminfo[kcuf1]
fi

# Default key bindings
[[ -n ${key[Delete]} ]] && bindkey "${key[Delete]}" delete-char
[[ -n ${key[Home]} ]] && bindkey "${key[Home]}" beginning-of-line
[[ -n ${key[End]} ]] && bindkey "${key[End]}" end-of-line
[[ -n ${key[Up]} ]] && bindkey "${key[Up]}" up-line-or-search
[[ -n ${key[Down]} ]] && bindkey "${key[Down]}" down-line-or-search

# Default prompt
PS1="%n@%m %1~ %# "

# Useful support for interacting with Terminal.app or other terminal programs
[ -r "/etc/zshrc_$TERM_PROGRAM" ] && . "/etc/zshrc_$TERM_PROGRAM"

# Nix
if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
  . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
fi
# End Nix


~~> Setting up shell profiles for Fish with conf.d/nix.fish inside /etc/fish /usr/local/etc/fish /opt/homebrew/etc/fish /opt/local/etc/fish

~~> Setting up the default profile
installing 'nix-2.34.7'
building '/nix/store/21dxdyhydxbl8vp19d7kpnllx7q5wrgm-user-environment.drv'...
installing 'nix-manual-2.34.7-man'
building '/nix/store/jng6v6v5hh3pxzz3x3jpvvq0mh08ql18-user-environment.drv'...
installing 'nss-cacert-3.117'
building '/nix/store/b3qdznv132n9ca6crrpahsx4yjshif53-user-environment.drv'...
unpacking 1 channels...

~~> Setting up the nix-daemon LaunchDaemon
Alright! We're done!
Try it! Open a new terminal, and type:

  $ nix-shell -p nix-info --run "nix-info -m"

Thank you for using this installer. If you have any feedback or need
help, don't hesitate:

You can open an issue at
https://github.com/NixOS/nix/issues/new?labels=installer&template=installer.md

Or get in touch with the community: https://nixos.org/community

---- Reminders -----------------------------------------------------------------
[ 1 ]
Nix won't work in active shell sessions until you restart them.

$ echo $?
0
$
```

以下、インストール失敗確認作業。
```terminal
$ ll /etc/synthetic.conf
-rw-r--r--  1 root  wheel     4B  6月  7 15:06 /etc/synthetic.conf
$ cat /etc/synthetic.conf
nix
$ ll /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
-r--r--r--  1 asakunotomohiro  staff   3.2K  1月  1  1970 /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ echo $PS1
$vcs_info_msg_0_%1~%f] $
$ nix-shell -p nix-info --run "nix-info -m"
zsh: command not found: nix-shell
$ nix --version
zsh: command not found: nix
$
```

以下、デーモン再起動。
```terminal
$ ll /Library/LaunchDaemons/*nix*
-rw-r--r--  1 root  wheel   848B  6月  7 15:08 /Library/LaunchDaemons/org.nixos.nix-daemon.plist
-rw-r--r--  1 root  wheel   615B  6月  7 15:06 /Library/LaunchDaemons/org.nixos.darwin-store.plist
$ sudo launchctl bootout system /Library/LaunchDaemons/org.nixos.darwin-store.plist
Password: 1234
$ sudo launchctl bootout system /Library/LaunchDaemons/org.nixos.nix-daemon.plist
$ echo $?
0
$ sudo launchctl bootstrap system /Library/LaunchDaemons/org.nixos.darwin-store.plist
$ sudo launchctl bootstrap system /Library/LaunchDaemons/org.nixos.nix-daemon.plist
$ echo $?
0
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ nix --version
zsh: command not found: nix
$
```
できないが？  

以下、公式版コマンドで実施したインストール済みnix環境をアンインストールする。
```terminal
$ sudo launchctl unload /Library/LaunchDaemons/org.nixos.nix-daemon.plist
Password:
$ sudo launchctl unload /Library/LaunchDaemons/org.nixos.darwin-store.plist
$ sudo rm /Library/LaunchDaemons/org.nixos.nix-daemon.plist
$ sudo rm /Library/LaunchDaemons/org.nixos.darwin-store.plist
$ sudo rm /Library/LaunchDaemons/systems.determinate.*
rm: /Library/LaunchDaemons/systems.determinate.*: No such file or directory
$ ll /Library/LaunchDaemons/systems.*
ls: /Library/LaunchDaemons/systems.*: No such file or directory
$ ll /Library/LaunchDaemons/*nix*
ls: /Library/LaunchDaemons/*nix*: No such file or directory
$ ll /Library/LaunchDaemons/
total 96
-rw-r--r--  1 root  wheel   515B  6月  2 20:22 com.box.desktop.autoupdater.plist
-rw-r--r--@ 1 root  wheel   677B  5月 22 22:06 com.docker.socket.plist
-rw-r--r--@ 1 root  wheel   667B  5月 22 22:06 com.docker.vmnetd.plist
-rw-r--r--  1 root  wheel   728B  3月 10 15:23 io.macfuse.app.launchservice.broker.plist
-rw-r--r--  1 root  wheel   728B  3月 10 15:23 io.macfuse.app.launchservice.daemon.plist
-rw-r--r--  1 root  wheel   485B 10月 24  2025 org.openvpn.helper.plist
-rw-r--r--  1 root  wheel   586B 10月 24  2025 org.openvpn.client.plist
-rw-r--r--  1 root  wheel   387B  6月 28  2025 com.justsystems.launchd.jslmad.plist
-rw-r--r--  1 root  wheel   762B  6月 28  2025 com.justsystems.OnlineUpdate.plist
-rw-r--r--  1 root  wheel   600B 11月 24  2023 ch.protonvpn.ProtonVPNNetworkHelper.plist
-rw-r--r--  1 root  wheel   516B  4月 29  2023 keybase.Helper.plist
-rw-r--r--  1 root  wheel   633B  1月 27  2023 org.xquartz.privileged_startx.plist
$ sudo rm -rf /nix
rm: /nix/.Trashes: Operation not permitted
rm: /nix: Resource busy
$ echo $?
1
$ ll /nix
total 0
$ rm -rf ~/.nix-channels ~/.nix-defexpr ~/.nix-profile
$ ll /etc/profile.d/nix.sh
ls: /etc/profile.d/nix.sh: No such file or directory
$ ll /etc/synthetic.conf
-rw-r--r--  1 root  wheel     4B  6月  7 15:06 /etc/synthetic.conf
$ sudo vi /etc/synthetic.conf
$ cat /etc/synthetic.conf
$ sudo rm /etc/synthetic.conf
$ sudo vi /etc/fstab
$ sudo rm /etc/fstab
$ sudo dscl . -delete /Groups/nixbld
$ ll /Users/_nix*
ls: /Users/_nix*: No such file or directory
$ ll /Users/
total 0
drwxr-x---+ 85 asakunotomohiro  staff   2.7K  6月  7 15:53 asakunotomohiro/
drwxrwxrwt  11 root             wheel   352B  6月  7 12:17 Shared/
$ diskutil apfs list
APFS Containers (1 found)
|
+-- Container disk1 496E2E65-7B5A-478B-90CE-8D292591ECFE
    ====================================================
    APFS Container Reference:     disk1
    Size (Capacity Ceiling):      1500518756352 B (1.5 TB)
    Capacity In Use By Volumes:   742330638336 B (742.3 GB) (49.5% used)
    Capacity Not Allocated:       758188118016 B (758.2 GB) (50.5% free)
    |
    +-< Physical Store disk0s2 B097261B-387B-4EB4-931F-35A418046527
    |   -----------------------------------------------------------
    |   APFS Physical Store Disk:   disk0s2
    |   Size:                       1500518756352 B (1.5 TB)
    |
    +-> Volume disk1s1 45283D4E-5F31-4B13-B699-8B41B0A343C0
    |   ---------------------------------------------------
    |   APFS Volume Disk (Role):   disk1s1 (Data)
    |   Name:                      Macintosh HD - Data (Case-insensitive)
    |   Mount Point:               /System/Volumes/Data
    |   Capacity Consumed:         725162426368 B (725.2 GB)
    |   Sealed:                    No
    |   FileVault:                 Yes (Unlocked)
    |
    +-> Volume disk1s2 D469FB6B-BBAF-486C-A684-ED4882C5A183
    |   ---------------------------------------------------
    |   APFS Volume Disk (Role):   disk1s2 (Preboot)
    |   Name:                      Preboot (Case-insensitive)
    |   Mount Point:               /System/Volumes/Preboot
    |   Capacity Consumed:         3524313088 B (3.5 GB)
    |   Sealed:                    No
    |   FileVault:                 No
    |
    +-> Volume disk1s3 25910CC6-C67F-4334-96BB-A322DAE43DD4
    |   ---------------------------------------------------
    |   APFS Volume Disk (Role):   disk1s3 (Recovery)
    |   Name:                      Recovery (Case-insensitive)
    |   Mount Point:               Not Mounted
    |   Capacity Consumed:         1146765312 B (1.1 GB)
    |   Sealed:                    No
    |   FileVault:                 No
    |
    +-> Volume disk1s4 1EF9FBF2-78E8-4CDE-B687-05C021B699D3
    |   ---------------------------------------------------
    |   APFS Volume Disk (Role):   disk1s4 (System)
    |   Name:                      Macintosh HD (Case-insensitive)
    |   Mount Point:               /System/Volumes/Update/mnt1
    |   Capacity Consumed:         12179259392 B (12.2 GB)
    |   Sealed:                    Broken
    |   FileVault:                 Yes (Unlocked)
    |   Encrypted:                 No
    |   |
    |   Snapshot:                  254C1F71-8C73-4522-80F3-B3299243B5CC
    |   Snapshot Disk:             disk1s4s1
    |   Snapshot Mount Point:      /
    |   Snapshot Sealed:           Yes
    |
    +-> Volume disk1s6 89893317-BFB0-4898-9EA8-09980A89E920
        ---------------------------------------------------
        APFS Volume Disk (Role):   disk1s6 (VM)
        Name:                      VM (Case-insensitive)
        Mount Point:               /System/Volumes/VM
        Capacity Consumed:         20480 B (20.5 KB)
        Sealed:                    No
        FileVault:                 No
$ diskutil apfs list | grep nix
(standard input):69:        Name:                      Nix Store (Case-insensitive)
(standard input):70:        Mount Point:               /nix
$ diskutil apfs deleteVolume disk3s7
Started APFS operation
Deleting APFS Volume from its APFS Container
Unmounting disk3s7
Erasing any xART session referenced by BEFB95E2-84F2-4FC1-9C33-674C145AAE2A
Deleting Volume
Removing any Preboot and Recovery Directories
Finished APFS operation
$ diskutil apfs list | grep nix
$
```

</details>

<details><summary>GUInixインストール作業成功(第1弾)。</summary>

GUIでのインストールを行う。  
<https://determinate.systems/>  
<https://github.com/DeterminateSystems/nix-installer>  

私がダウンロードしたときの名前は**Determinate.pkg**だった。  

以下、インストール後のバージョン確認(失敗)。
```terminal
$ ls -ls /nix	←☆インストールは成功している。
total 113560
drwxrwxr-t@ 74 root  nixbld      2368  6月  7 17:38 store/
-rw-r--r--   1 root  wheel      40857  6月  7 17:38 receipt.json
drwxr-xr-x@  5 root  wheel        160  6月  7 17:37 var/
-rwxr-xr-x   1 root  wheel   58099104  5月 23 04:22 nix-installer*
$ nix --version	←☆しかし、実行できない。
zsh: command not found: nix
$
```

以下、インストール作業の確認。
```terminal
$ diskutil list | grep -i nix	←☆ボリュームの状態確認。
(standard input):18:   7:                APFS Volume Nix Store               215.7 MB   disk3s7
$ cat /etc/synthetic.conf
cat: /etc/synthetic.conf: Permission denied
$ sudo cat /etc/synthetic.conf	←☆nixの文言があるか確認。
Password: 1234


nix
$ cat /etc/fstab	←☆nixのマウント設定。
UUID=ebdc650e-3784-4be3-a305-0837039c1a05 /nix apfs rw,noatime,noauto,nobrowse,nosuid,owners # Added by the Determinate Nix Installer
$ ls /Library/LaunchDaemons | grep nix	←☆LaunchDaemonの登録確認。
(standard input):1:systems.determinate.nix-daemon.plist
(standard input):2:systems.determinate.nix-installer.nix-hook.plist
(standard input):3:systems.determinate.nix-store.plist
$ diskutil info /dev/$(diskutil list | grep "Nix Store" | awk '{print $NF}') | grep "Volume UUID"	←☆UUIDの確認。
(standard input):22:   Volume UUID:               EBDC650E-3784-4BE3-A305-0837039C1A05
$ sudo cat /etc/fstab	←☆UUIDが一致しているか確認。
UUID=ebdc650e-3784-4be3-a305-0837039c1a05 /nix apfs rw,noatime,noauto,nobrowse,nosuid,owners # Added by the Determinate Nix Installer
$ cat /Library/LaunchDaemons/systems.determinate.nix-store.plist	←☆plistファイルの確認。
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>RunAtLoad</key>
	<true/>
	<key>Label</key>
	<string>systems.determinate.nix-store</string>
	<key>ProgramArguments</key>
	<array>
		<string>/usr/local/bin/determinate-nixd</string>
		<string>init</string>
	</array>
	<key>StandardErrorPath</key>
	<string>/var/log/determinate-nix-init.log</string>
	<key>StandardOutPath</key>
	<string>/var/log/determinate-nix-init.log</string>
</dict>
</plist>%
$
```

以下、デーモン登録の再登録作業。
```terminal
$ sudo launchctl load /Library/LaunchDaemons/systems.determinate.nix-store.plist
Load failed: 5: Input/output error
Try running `launchctl bootstrap` as root for richer errors.
$ sudo ll /Library/LaunchDaemons/*nix*
sudo: ll: command not found
$ ll /Library/LaunchDaemons/*nix*
-rw-r--r--  1 root  wheel  1473  6月  7 17:38 /Library/LaunchDaemons/systems.determinate.nix-daemon.plist
-rw-r--r--  1 root  wheel   691  6月  7 17:38 /Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist
-rw-r--r--  1 root  wheel   569  6月  7 17:37 /Library/LaunchDaemons/systems.determinate.nix-store.plist
$
$ sudo launchctl bootout system /Library/LaunchDaemons/systems.determinate.nix-daemon.plist	←☆登録解除(停止)。
$ sudo launchctl bootout system /Library/LaunchDaemons/systems.determinate.nix-store.plist	←☆登録解除(停止)。
$ sudo launchctl bootout system /Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist	←☆登録解除(停止)。
$
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-daemon.plist	←☆登録実施。
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-store.plist	←☆登録実施。
$ sudo launchctl bootstrap system /Library/LaunchDaemons/systems.determinate.nix-installer.nix-hook.plist	←☆登録実施。
```

以下、動作確認用としてバージョン確認実施。
```terminal
$ ll /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
-r--r--r--  1 root  nixbld  3274  1月  1  1970 /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆儀式をせずに環境ファイル読み込み。
$
$ nix --version	←☆儀式省略。
zsh: command not found: nix
$
$ unset __ETC_PROFILE_NIX_SOURCED	←☆環境ファイルを読み込む前の大事な儀式。
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆環境ファイル読み込み。
$
$ nix --version	←☆バージョン確認(儀式をしなければコマンドが見つからないまま)。
nix (Determinate Nix 3.21.0) 2.34.6
$
```

以下、利用端末情報の取得確認。
```terminal
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (6.1 KiB download, 73.9 KiB unpacked):
  /nix/store/k8y0gf0ahwba80y3i1dioxwybda07fp7-DarwinTools-1
  /nix/store/f04hvey1ylrvhpdwqwertyhcvljf8s1j-nix-info
copying path '/nix/store/k8y0gf0ahwba80y3i1dioxwybda07fp7-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/f04hvey1ylrvhpdwqwertyhcvljf8s1j-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`	←☆このダーウィンってどういう意味？
 - host os: `Darwin 25.5.0, macOS 26.5.1`	←☆このダーウィンはOSのバージョンの事だよね。
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - nixpkgs: `/nix/store/kxyz3k5sdq5cs13sm9w109p5m9lyzh7x-source`

$ echo $?
0
$
```

</details>

以下、**CUI**作業(非公式版コマンド利用)。
```terminal
% curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install	←☆非公式版コマンド利用。
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.21.2
`nix-installer` needs to run as `root`, attempting to escalate now via `sudo`...
Password:
 INFO nix-installer v3.21.2
 INFO For a more robust Nix installation, use the Determinate package for macOS: https://dtr.mn/determinate-nix
Nix install plan (v3.21.2)
Planner: macos (with default settings)

Planned actions:
* Install Determinate Nixd
* Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
* Extract the bundled Nix (originally from /nix/store/7c1li1gmi2basqxrhs1rcb6r9k9hhpdg-nix-binary-tarball-3.21.1/nix-3.21.1-aarch64-darwin.tar.xz) to `/nix/temp-install-dir`
* Create a directory tree in `/nix`
* Synchronize /nix and /nix/var ownership
* Move the downloaded Nix into `/nix`
* Synchronize /nix/store ownership
* Create build users (UID 351-382) and group (GID 350)
* Configure Time Machine exclusions
* Setup the default Nix profile
* Place the Nix configuration in `/etc/nix/nix.conf`
* Configure the shell profiles
* Configuring zsh to support using Nix in non-interactive shells
* Create a `launchctl` plist to put Nix into your PATH
* Configure the Determinate Nix daemon
* Remove directory `/nix/temp-install-dir`


Proceed? ([Y]es/[n]o/[e]xplain): Y
 INFO Step: Install Determinate Nixd
 INFO Step: Create an encrypted APFS volume `Nix Store` for Nix on `disk3` and add it to `/etc/fstab` mounting on `/nix`
 INFO Step: Provision Nix
 INFO Step: Create build users (UID 351-382) and group (GID 350)
 INFO Step: Configure Time Machine exclusions
 INFO Step: Configure Nix
 INFO Step: Configuring zsh to support using Nix in non-interactive shells
 INFO Step: Create a `launchctl` plist to put Nix into your PATH
 INFO Step: Configure the Determinate Nix daemon
 INFO Step: Remove directory `/nix/temp-install-dir`
 INFO Running self test for shell sh
 INFO Running self test for shell bash
 INFO Running self test for shell zsh
Nix was installed successfully!
To get started using Nix, open a new shell or run `. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh`

%
% mkdir .config
% cd .config
% cp -pR ~/Downloads/_config／nix nix
% ls -la
total 0
drwxr-xr-x   3 asakunotomohiro  staff   96  7月  1 23:21 .
drwxr-x---+ 17 asakunotomohiro  staff  544  7月  1 23:20 ..
drwxr-xr-x@  6 asakunotomohiro  staff  192  7月  1 23:15 nix
% pwd
/Users/asakunotomohiro/.config
%
```

以下、**インストール結果確認**作業。
```terminal
% ls -lsa /nix	←☆ついにインストールが成功した。
total 113392
     0 drwxr-xr-x   7 root             wheel        224  7月  1 23:19 .
     0 drwxr-xr-x  22 root             wheel        704  6月 25 11:29 ..
     0 d-wx--x--t   3 root             wheel         96  7月  1 23:18 .Trashes
113312 -rwxr-xr-x   1 asakunotomohiro  staff   58014368  7月  1 23:17 nix-installer
    80 -rw-r--r--   1 root             wheel      40811  7月  1 23:19 receipt.json
     0 drwxrwxr-t@ 78 root             nixbld      2496  7月  1 23:19 store
     0 drwxr-xr-x@  5 root             wheel        160  7月  1 23:18 var
% diskutil list | grep -i nix
   7:                APFS Volume Nix Store               215.8 MB   disk3s7
% sudo cat /etc/synthetic.conf
Password: 1234
nix
% cat /etc/fstab
UUID=d4c3d20c-f198-7b0d-a623-10a4a90d9546 /nix apfs rw,noatime,noauto,nobrowse,nosuid,owners # Added by the Determinate Nix Installer
% ls /Library/LaunchDaemons | grep nix
systems.determinate.nix-daemon.plist
systems.determinate.nix-installer.nix-hook.plist
systems.determinate.nix-store.plist
% diskutil info /dev/$(diskutil list | grep "Nix Store" | awk '{print $NF}') | grep "Volume UUID"
   Volume UUID:               D4C2D20C-F887-4B0D-A623-10A4A90D9546
% cat /Library/LaunchDaemons/systems.determinate.nix-store.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>RunAtLoad</key>
	<true/>
	<key>Label</key>
	<string>systems.determinate.nix-store</string>
	<key>ProgramArguments</key>
	<array>
		<string>/usr/local/bin/determinate-nixd</string>
		<string>init</string>
	</array>
	<key>StandardErrorPath</key>
	<string>/var/log/determinate-nix-init.log</string>
	<key>StandardOutPath</key>
	<string>/var/log/determinate-nix-init.log</string>
</dict>
</plist>%
%
```

<a name="nixinstall_versionrun"></a>
以下、動作確認用として**バージョン確認**実施。
```terminal
% nix --version
nix (Determinate Nix 3.21.1) 2.34.7
%
```

以下、**nix-shell**動作確認作業。
```terminal
% nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
these 63 paths will be fetched (6.1 KiB download, 1.3 GiB unpacked):
  /nix/store/x8y0gf0ahwbb80y3i1dixxwybda07fa7-DarwinTools-1
  /nix/store/0p9q77zfnr32pmql2j2qb1had4wkq06m-apple-sdk-14.4
  /nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9
　　　・
　　　・
　　　・
copying path '/nix/store/apfz522rdhd9ik8chych1128l3b4qqm6-cctools-binutils-darwin-wrapper-1010.6' from 'https://install.determinate.systems'...
copying path '/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8' from 'https://install.determinate.systems'...
copying path '/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin' from 'https://install.determinate.systems'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.1) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

%
```

<details><summary>一般ユーザアカウントでのMac端末管理(第1弾)。</summary>

以下、作業。
```terminal
> nix run home-manager -- switch --flake .#mascot --show-trace
warning: Using 'builtins.derivation' to create a derivation named 'options.json' that references the store path '/nix/store/4k79ns9drp02wyvcix81c7nnz4hn8psi-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
Home Managerの有効化を開始しました
checkLinkTargets を有効化しています
writeBoundary を有効化しています
applySystemDefaults を有効化しています
Applying macOS user defaults...
Done applying user /usr/bin/defaults.
checkAppManagementPermission を有効化しています
checkFilesChanged を有効化しています
installPackages を有効化しています
installing 'home-manager-path'
building '/nix/store/c22kjqm8ks58sybhs4yw79r01dvl9b4c-user-environment.drv'...
copyApps を有効化しています
setting up ~/Applications/Home Manager Apps...
createDirs を有効化しています
createScreenshotDir を有効化しています
Creating screenshot directory...
Screenshots directory created: /Users/mascot/Documents/Screenshots
linkGeneration を有効化しています
ホームファイルのリンクを /Users/mascot に作っています
onFilesChange を有効化しています
setupLaunchAgents を有効化しています

未読のお知らせが213件あります。
"home-manager news"コマンドで確認できます。

> echo $?
0
>
```

</details>

<details><summary>一般ユーザアカウントでのMac端末管理失敗(第1弾)。</summary>

以下、作業。
```terminal
> nix run home-manager -- switch --flake .#mascot
warning: creating lock file "/Users/Shared/_config／nix：(私の環境構築例)git管理版20260715/home.mascot/flake.lock": 
• Added input 'home-manager':
    'github:nix-community/home-manager/3ee51fb' (2026-05-23)
• Added input 'home-manager/nixpkgs':
    follows 'nixpkgs'
• Added input 'nix-darwin':
    'github:nix-darwin/nix-darwin/ebec37a' (2026-02-26)
• Added input 'nix-darwin/nixpkgs':
    follows 'nixpkgs'
• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/b6018f8' (2026-06-30)
error:
       … while updating the lock file of flake 'path:/Users/Shared/_config%EF%BC%8Fnix%EF%BC%9A%28%E7%A7%81%E3%81%AE%E7%92%B0%E5%A2%83%E6%A7%8B%E7%AF%89%E4%BE%8B%29git%E7%AE%A1%E7%90%86%E7%89%8820260715/home.mascot'

       error: opening file "/Users/Shared/_config／nix：(私の環境構築例)git管理版20260715/home.mascot/flake.lock": Permission denied
>
```
原因は、利用可能なディレクトリ範囲を超えているため。  
mascotユーザであるため、"/Users/Shared"は参照不可能になる。  

</details>

<details><summary>一般ユーザアカウントでのMac端末管理(第2弾)。</summary>

以下、作業。
```terminal
Last login: Wed Jul 22 16:10:21 on console
> nix --version	←☆なぜ、認識しないのか？
zsh: command not found: nix
> . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆毎回読み込みが必要なのはなぜ？
>
> cd /Users/mascot/Documents/home.mascot
> date; nix run home-manager -- switch --flake .#mascot; echo $?; date
2026年 7月22日 水曜日 16時20分51秒 JST
warning: Using 'builtins.derivation' to create a derivation named 'options.json' that references the store path '/nix/store/4k79ns9drp02wyvcix81c7nnz4hn8psi-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
evaluation warning: `programs.zsh.initExtraFirst` is deprecated, use `programs.zsh.initContent` with `lib.mkBefore` instead.

                    Example: programs.zsh.initContent = lib.mkBefore "your content here";
Home Managerの有効化を開始しました
checkLinkTargets を有効化しています
writeBoundary を有効化しています
applySystemDefaults を有効化しています
Applying macOS user defaults...
Done applying user /usr/bin/defaults.
checkAppManagementPermission を有効化しています
checkFilesChanged を有効化しています
configureDock を有効化しています
adding /System/Applications/Utilities/Terminal.app
Notice: adding item at /System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app rather than /Applications/Safari.app
adding /System/Volumes/Preboot/Cryptexes/App/System/Applications/Safari.app
adding /Applications/Nix Apps/Vivaldi.app
adding /Applications/Mullvad Browser.app
adding /Applications/DuckDuckGo.app
adding /Applications/Firefox.app
adding /Applications/Brave Browser.app
adding /Applications/Slack.app
adding /Applications/Thunderbird.app
adding /Applications/MacVim.app
No matching processes belonging to you were found
installPackages を有効化しています
installing 'home-manager-path'
building '/nix/store/6bxxnn071f4g59g56krrxbzcrw8yqkn6-user-environment.drv'...
copyApps を有効化しています
setting up ~/Applications/Home Manager Apps...
createDirs を有効化しています
linkGeneration を有効化しています
ホームファイルのリンクを /Users/mascot に作っています
onFilesChange を有効化しています
setDarwinDefaults を有効化しています
setupLaunchAgents を有効化しています

未読のお知らせが213件あります。
"home-manager news"コマンドで確認できます。

0
2026年 7月22日 水曜日 16時24分54秒 JST
>
```

</details>

<details><summary>愚痴</summary>

DuckDuckGoブラウザをNix環境を使わず、**手動でインストール実施した**。  
その後、flake.nixを再ビルドしたのだが、DuckDuckGoブラウザは削除されなかった(管理外だから削除されると思ったのだが？)。  

Vivaldiブラウザは、Nix環境を使い、一般ユーザ権限でインストールした。  
しかし、ライセンス内容が独自であるため、Vivaldiブラウザのバージョン固定で管理することになり、最新版を取得できない。  
それを考えれば手動インストールが適切な管理かもしれない。  
※他の人は一般ユーザでNix環境をどのように管理しているのだろうか。  

</details>

以下、一般ユーザ権限で素直にインストールができない場合、管理者権限のユーザアカウントでインストールしてもらうのが吉。
```terminal
$ whereis nix
nix:
$ which nix
nix not found
$
$ unset __ETC_PROFILE_NIX_SOURCED	←☆nix環境のインストールに失敗した場合に、実行する。
$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆nix環境のインストールに失敗した場合に、実行する。
$ nix --version
nix (Determinate Nix 3.21.5) 2.34.8
$ whereis nix
nix: /nix/var/nix/profiles/default/bin/nix
$ which nix
/nix/var/nix/profiles/default/bin/nix
$ nix eval nixpkgs#vivaldi.meta.license	←☆ライセンス状況の確認("Unfree"の場合、一般ユーザ権限では通常インストールできない)。
{ deprecated = false; free = false; fullName = "Unfree"; licenseType = "simple"; redistributable = false; shortName = "unfree"; }
$
$
```
※"vivaldi.meta.license"の`meta`は、vivaldiブラウザのメタ情報のこと。  
そして、メタ情報からライセンス情報を取得しているという意味になる。  

<details><summary>ライセンス確認失敗。</summary>

```terminal
$ nix eval nixpkgs#iZip.meta.license	←☆ライセンス確認失敗。
error: flake 'flake:nixpkgs' does not provide attribute 'packages.aarch64-darwin.iZip.meta.license', 'defaultPackage.aarch64-darwin.iZip.meta.license', 'legacyPackages.aarch64-darwin.iZip.meta.license' or 'iZip.meta.license'
       Did you mean one of bip, clip, crip, drip or flip?
$ nix eval nixpkgs#izip.meta.license	←☆ライセンス確認失敗。
error: flake 'flake:nixpkgs' does not provide attribute 'packages.aarch64-darwin.izip.meta.license', 'defaultPackage.aarch64-darwin.izip.meta.license', 'legacyPackages.aarch64-darwin.izip.meta.license' or 'izip.meta.license'
       Did you mean one of gzip, lzip, pzip, rzip or szip?
$ nix search nixpkgs izip	←☆NixにiZipがあるか検索する(結局どれが該当品かわからない)。
* legacyPackages.aarch64-darwin.haskellPackages.semialign-indexed (1.2)
  SemialignWithIndex, i.e. izipWith and ialignWith

* legacyPackages.aarch64-darwin.minizip (1.3.2)
  Compression library implementing the deflate compression method found in gzip and PKZIP

* legacyPackages.aarch64-darwin.haskellPackages.semialign-optics (1.2)
  SemialignWithIndex, i.e. izipWith and ialignWith

* legacyPackages.aarch64-darwin.minizip-ng-compat (4.2.1)
  Fork of the popular zip manipulation library found in the zlib distribution

* legacyPackages.aarch64-darwin.minizip-ng (4.2.1)
  Fork of the popular zip manipulation library found in the zlib distribution
Found 5 matching packages out of 109802.
$ brew cat	←☆これで調べられる？
Usage: brew cat [--formula] [--cask] formula|cask [...]

Display the source of a formula or cask.

      --formula, --formulae        Treat all named arguments as formulae.
      --cask, --casks              Treat all named arguments as casks.
  -d, --debug                      Display any debugging information.
  -q, --quiet                      Make some output more quiet.
  -v, --verbose                    Make some output more verbose.
  -h, --help                       Show this message.

Error: Invalid usage: This command requires at least 1 formula or cask argument.
$ brew cat izip	←☆中身を出したところで、ライセンスがないため、意味がない。
{
  "full_token": "izip",
  "old_tokens": [

  ],
  "tap": "homebrew/cask",
  "name": [
    "iZip"
  ],
  "desc": "App to manage ZIP, ZIPX, RAR, TAR, 7ZIP and other compressed files",
  "homepage": "https://www.izip.com/",
  "url": "https://www.izip.com/izip.dmg",
  "url_specs": {
  },
  "version": "4.9.51",
  "installed": null,
  "installed_time": null,
  "bundle_version": null,
  "bundle_short_version": null,
  "outdated": false,
  "sha256": "no_check",
  "artifacts": [
    {
      "app": [
        "iZip.app"
      ]
    },
    {
      "zap": [
        {
          "trash": "~/Library/Preferences/com.codeius.izip.plist"
        }
      ]
    }
  ],
  "caveats": null,
  "depends_on": {
  },
  "conflicts_with": null,
  "container": null,
  "auto_updates": null,
  "deprecated": false,
  "deprecation_date": null,
  "deprecation_reason": null,
  "disabled": false,
  "disable_date": null,
  "disable_reason": null,
  "tap_git_head": "082bf22e64fe2f6cb41f730ea774181c39f1e94d",
  "languages": [

  ],
  "ruby_source_path": "Casks/i/izip.rb",
  "ruby_source_checksum": {
    "sha256": "60c6d2b31a18a9e695eb96e78b257d5a75d8d6117ad07ce842ef273cc3911b9a"
  },
  "variations": {
  }
}%
$
$ brew info izip	←☆Homebrewではあるんだが、Nixではどうすれば検索できる？
==> izip ✔ (iZip): 26.07 (auto_updates)
App to manage ZIP, ZIPX, RAR, TAR, 7ZIP and other compressed files
https://www.izip.com/
Installed (as dependency)
/opt/homebrew/Caskroom/izip/4.9.51 (11.9MB)
From: https://github.com/Homebrew/homebrew-cask/blob/HEAD/Casks/i/izip.rb
==> Requirements
Required: macOS >= 13 ✔
==> Artifacts
iZip.app (App)
==> Downloading https://formulae.brew.sh/api/cask/izip.json
==> Analytics
install: 16 (30 days), 73 (90 days), 402 (365 days)
$
```

</details>


<a name="nixTutorialAdhocshell"></a>
### Nixの[アドホックシェル環境](https://nix.dev/tutorials/first-steps/ad-hoc-shell-environments) - チュートリアル。
牛に挨拶させる作業。  

以下、環境整備及び実行。
```terminal
$ nix-shell -p cowsay lolcat	←☆インタラクティブシェルに入る？
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
these 74 paths will be fetched (21.0 MiB download, 1.4 GiB unpacked):
  /nix/store/0p9q77zfnr32pmql2j2qb1had4wkq06m-apple-sdk-14.4
  /nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9
  /nix/store/jmww9gmmd1h1wjhlw4adcfnb2xkbab1w-bash-interactive-5.3p9
  /nix/store/pc8waj68cr4rgqfy5ivpq0amgnfmlycs-bundler-2.7.2
  /nix/store/hkbvhgk3nn4r29lj87b8yw1iw5f619zb-bzip2-1.0.8
　　　・
　　　・
　　　・
copying path '/nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8' from 'https://install.determinate.systems'...
copying path '/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin' from 'https://install.determinate.systems'...

$ cowsay Hello, Nix! | lolcat
 _____________
< Hello, Nix! >
 -------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||

$ exit	←☆nix-shellから抜けた。
exit
$
$ cowsay no more	←☆nix-shellから抜けたため、コマンドが存在せず、実行失敗する。
zsh: command not found: cowsay
$ echo all gone | lolcat	←☆nix-shellから抜けたため、コマンドが存在せず、実行失敗する。
zsh: command not found: lolcat
$
```

以下、挨拶する牛コマンドの直接実行。
```terminal
$ nix-shell -p cowsay --run "cowsay Nix"

 _____
< Nix >
 -----
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
$
```


<a name="nixTutorialAdhocshellpackagessearch"></a>
#### Nixのアドホックシェル環境でインストールするパッケージ検索方法 - チュートリアル。
インストール可能なパッケージは、<https://search.nixos.org/packages>にて探し出すことが可能。  

以下、複数のパッケージインストール(オプションpはパッケージの頭文字)。
```terminal
$ nix-shell -p git neovim
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
these 71 paths will be fetched (19.9 MiB download, 243.5 MiB unpacked):
  /nix/store/db7jzr61wj1xnflacfcnfhzk3ci1gwrx-brotli-1.2.0-lib
  /nix/store/5ksfjgx970dszhbjn6kcbcf07yn52s1i-curl-8.20.0
  /nix/store/yxxnl1wqyr8vqragaqgmaakwsd50ldic-expat-2.8.0
　　　・
　　　・
　　　・
copying path '/nix/store/0wk4mrmpas5dhpqz06f4gx4jfys4aib6-libpsl-0.21.5' from 'https://install.determinate.systems'...
copying path '/nix/store/5ksfjgx970dszhbjn6kcbcf07yn52s1i-curl-8.20.0' from 'https://install.determinate.systems'...
copying path '/nix/store/a14yxcqvv9x2l9mllgpirzhvz93pgprg-git-2.54.0' from 'https://cache.nixos.org'...

$ which git	←☆nixシェル環境のインストール場所確認。
/nix/store/a14yxcqvv9x2l9mllgpirzhvz93pgprg-git-2.54.0/bin/git

$ git --version	←☆nixシェル環境のバージョン確認。
git version 2.54.0

$ which nvim	←☆nixシェル環境のインストール場所確認。
/nix/store/kcaffsrfi0nvj3pb3lqclhkl0i7vdl4q-neovim-0.12.2/bin/nvim

$ nvim --version | head -1	←☆nixシェル環境のバージョン確認。
NVIM v0.12.2

$ exit
exit
$ which git	←☆ローカル環境のインストール場所確認。
/opt/homebrew/bin/git
$ git --version	←☆ローカル環境のバージョン確認。
git version 2.54.0
$ which nvim	←☆ローカル環境のインストール場所確認(存在しない)。
nvim not found
$ nvim --version | head -1	←☆ローカル環境のバージョン確認。
zsh: command not found: nvim
$
```
上記は一時的な環境であり、nixシェルを抜けた場合、一時環境が破棄される。  
そして、一時環境を構築するたびにインストールパッケージのバージョンが異なる可能性が発生する。  

そのため、以下のコマンドにて、バージョンを固定することが可能になる。  
```terminal
$ nix-shell -p git --run "git --version" --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/2a601aafdc5605a5133a2ca506a34a3a73377247
unpacking 'https://github.com/NixOS/nixpkgs/tarball/2a601aafdc5605a5133a2ca506a34a3a73377247' into the Git cache...
these 148 paths will be fetched (120.3 MiB download, 744.8 MiB unpacked):
  /nix/store/2qj86vxlxyn65gcfj2dw5lqrj6j499z6-adv_cmds-119-locale
  /nix/store/kricv0wl09zxa0bxjb40hdfmxybvb8ml-apple-framework-Accelerate-11.0.0
　　　・
　　　・
　　　・
copying path '/nix/store/c2zmgzjaz0zf30in2fqr4qhzypc148kl-clang-wrapper-11.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g307yhp2l4i43l9zz0fc120m37c123yc-stdenv-darwin' from 'https://cache.nixos.org'...
git version 2.33.1
$ echo $?
0
$ which git
/opt/homebrew/bin/git
$ git --version
git version 2.54.0
$
```
これだけでは全然わからない。  

とりあえず、以下、インタラクティブシェルでバージョン確認。
```terminal
$ nix-shell -p git --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/2a601aafdc5605a5133a2ca506a34a3a73377247

$ which git	←☆なんで？
bash: which: command not found

$ git --version	←☆上記で指定したと思うバージョンのgitがインストールされている。
git version 2.33.1

$ exit
exit
$
```
そもそもこのgitバージョンはどのように探し出せばいいのだろうか。  


<a name="nixTutorialAdhocshellpackagessearchdelete"></a>
##### Nixの一時環境(nix-shell)を削除する - チュートリアル。
ガーベージコレクションコマンドにて、一時環境を削除できるようだ。  

以下、そのコマンド。
```text
$ nix-collect-garbage
finding garbage collector roots...
removing stale link from "/nix/var/nix/gcroots/auto/c1flrbjllx7jwxzb95rw8sq5pgsj4y01" to "/private/tmp/PKInstallSandbox.mCyloE/tmp/.tmpOmthc2/profile"
removing stale link from "/nix/var/nix/gcroots/auto/sp88ym71kdwbvjzrnixzi9vhpx7zw5vm" to "/private/tmp/PKInstallSandbox.mCyloE/tmp/.tmpOmthc2/profile-2-link"
removing stale link from "/nix/var/nix/gcroots/auto/q6fil93f93jnmrzdgy8g7hwbryys72r6" to "/private/tmp/nix-shell-5012-372017914/nix-build-5028-1029918301/result"
removing stale link from "/nix/var/nix/gcroots/auto/287dhalpx5wm312s649zzpxjahws6492" to "/private/tmp/PKInstallSandbox.mCyloE/tmp/.tmpOmthc2/profile-1-link"
removing stale link from "/nix/var/nix/gcroots/auto/ad0hmmbalsmgn8ahc7k3wc7gi86afh22" to "/private/tmp/nix-shell-5012-372017914/nix-build-5045-4135155411/result"
removing stale temporary roots file "/nix/var/nix/temproots/4523"
removing stale temporary roots file "/nix/var/nix/temproots/5068"
　　　・
　　　・
　　　・
removing stale temporary roots file "/nix/var/nix/temproots/5049"
removing stale temporary roots file "/nix/var/nix/temproots/5014"
deleting garbage...
deleting '/nix/store/sq4sbk2sxh8gffaww5x8cqjvq4008822-shell.drv'
deleting '/nix/store/iggg7s09v39hqwq7fhb71gm4xa0brj9f-diagnostics-multiuser'
deleting '/nix/store/ba6avwm28jkb7sr7n9f0d2i9pw43lkff-exec.drv'
　　　・
　　　・
　　　・
deleting '/nix/store/spl6s672ix9rfl4mvjaxf7wkpdniix8r-systemwide-man-db-conf.patch'
deleting '/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh'
deleting '/nix/store/y87vwjq5v1fi0d077xqrsnkqrax3p4iz-libsanitizer-no-cyclades-11.patch'
deleting unused links...
note: hard linking is currently saving 0.0 KiB
2760 store paths deleted, 2.6 GiB freed
$ echo $?
0
$ nix-shell -p git --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/2a601aafdc5605a5133a2ca506a34a3a73377247	←☆再度実行したらパッケージ内容がダウンロードされる(削除が成功した成果なのだろう)。
these 148 paths will be fetched (120.3 MiB download, 744.8 MiB unpacked):
  /nix/store/2qj86vxlxyn65gcfj2dw5lqrj6j499z6-adv_cmds-119-locale
  /nix/store/kricv0wl09zxa0bxjb40hdfmxybvb8ml-apple-framework-Accelerate-11.0.0
　　　・
　　　・
　　　・
copying path '/nix/store/c2zmgzjaz0zf30in2fqr4qhzypc148kl-clang-wrapper-11.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g307yhp2l4i43l9zz0fc120m37c123yc-stdenv-darwin' from 'https://cache.nixos.org'...

$ which git
bash: which: command not found

$ git --version
git version 2.33.1

$ exit
exit
$
```

<a name="nixTutorialPermanentshell"></a>
#### Nixの[永続環境](https://nix.dev/tutorials/first-steps/declarative-shell) - チュートリアル。
シェルファイルを作成して、シェルファイルに環境を書くことで永続するそうだ。  

以下、nixシェルファイルの内容。
```shell
let
	nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
	pkgs = import nixpkgs {
					config = {};
					overlays = [];
				};
in

pkgs.mkShellNoCC {
	packages = with pkgs; [
		cowsay
		lolcat
	];
}
```

以下、nixシェルファイルが存在するディレクトリで
```terminal
$ ls -la
total 32
drwxr-xr-x   4 asakunotomohiro  staff    128  6月 18 23:36 .
drwxr-xr-x@ 12 asakunotomohiro  staff    384  6月 18 23:36 ..
-rw-r--r--   1 asakunotomohiro  staff    226  6月 18 23:36 shell.nix
$ nix-shell
unpacking 'https://github.com/NixOS/nixpkgs/tarball/nixos-24.05' into the Git cache...
these 64 paths will be fetched (27.2 MiB download, 258.4 MiB unpacked):
  /nix/store/xw035mx7gvqhh85nn8d4zswpn8p79qi4-adv_cmds-119-locale
  /nix/store/08gkz81fvzhwyla4ya5rs6wj74kggc30-apple-framework-CoreFoundation-11.0.0
  /nix/store/c3fffmvqhr664gaxvqwi9raxlwjgq0q3-bash-5.2p32
　　　・
　　　・
　　　・
copying path '/nix/store/rql7qv429gng3fbny604qyqjciy843sg-ruby3.1-lolcat-100.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qgpqb86kr59l2wgd4m4a81jd1idl799f-lolcat-100.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nk62wkbbpcddixv39v9vaxcm0cfr77fl-lolcat-100.0.1' from 'https://cache.nixos.org'...

$ which lolcat
/nix/store/nk62wkbbpcddixv39v9vaxcm0cfr77fl-lolcat-100.0.1/bin/lolcat

$ cowsay hello | lolcat
 _______ 
< hello >
 ------- 
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||

$ exit
exit
$
```
インストールおよびインストールパッケージの動作確認無事完了。  


以下の通り。
```terminal
$ ls -la
total 32
drwxr-xr-x   4 asakunotomohiro  staff    128  6月 18 23:36 .
drwxr-xr-x@ 12 asakunotomohiro  staff    384  6月 18 23:39 ..
-rw-r--r--   1 asakunotomohiro  staff    226  6月 18 23:36 shell.nix
$ nix-shell
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...

$ cowsay hello | lolcat
 _______ 
< hello >
 ------- 
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||

$ exit
exit
$
$ cd ~/Desktop	←☆nixシェルファイルが存在しないディレクトリに移動した。
$ nix-shell	←☆コマンド失敗した。
error: no argument specified and no 'shell.nix' or 'default.nix' file found in the working directory
$
```

以下はシェルファイルに環境変数を設定した結果。
```terminal
$ cat -n shell.nix
     1	let
     2		nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
     3		pkgs = import nixpkgs {
     4						config = {};
     5						overlays = [];
     6					};
     7	in
     8	
     9	pkgs.mkShellNoCC {
    10		packages = with pkgs; [
    11			cowsay
    12			lolcat
    13		];
    14	
    15		GREETING = "こんにちは, asakunotomohiroによるNix!";	←☆これの確認。
    16	}
$ nix-shell

$ echo $GREETING
こんにちは, asakunotomohiroによるNix!

$ exit
exit
$
```
しかし、PS1などの特殊な環境変数は、これでは書き換えできない。  
そのため、シェルフックという技を使うことで書き換え可能にする。  

以下、シェルフックを使った結果。
```terminal
$ cat -n shell.nix
     1	let
     2		nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
     3		pkgs = import nixpkgs {
     4						config = {};
     5						overlays = [];
     6					};
     7	in
     8	
     9	pkgs.mkShellNoCC {
    10		packages = with pkgs; [
    11			cowsay
    12			lolcat
    13		];
    14	
    15		GREETING = "こんにちは, asakunotomohiroによるNix!";
    16		shellHook = ''
    17			PS1="shell-asakunotomohiro >"
    18		'';
    19	}
$ nix-shell
shell-asakunotomohiro >echo $GREETING	←☆インタラクティブシェルにログインした結果のPS1。
こんにちは, asakunotomohiroによるNix!
shell-asakunotomohiro >cowsay hello | lolcat
 _______ 
< hello >
 ------- 
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
shell-asakunotomohiro >exit
exit
$
```
綺麗に反映されている。  
通常の環境変数で試していないが、失敗するのがわかっているのに、試す必要はないよね。  


再現性に向けて：Nixpkgs# を固定するには、以下の通りだそうだ。  
```shell
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/06278c77b5d162e62df170fec307e83f1812d94b.tar.gz") {}
}:
```
どう言う意味？  


<a name="nixTutorialLanguageFoundations"></a>
### Nix言語の[基礎](https://nix.dev/tutorials/nix-language) - チュートリアル。
公式ページでの基礎学習は、ある程度の多言語プログラミング知識を持っている前提だと思う。  
熟練者であれば、最短30分間ほどの学習である程度使いこなせるようだが、そうでなければ2時間ほどが必要になるだろうとのこと。  

* 目次。  
  * [インタラクティブ評価](#nixTutorialLanguageFoundationsInteractive)。  
  * [Nixファイルの評価](#nixTutorialLanguageFoundationsEvaluationofNixfiles)。  
  * [型](#nixTutorialLanguageFoundationsTypevalue)。  
  * [属性セット](#nixTutorialLanguageFoundationsAssociativearray)。  
  * [属性利用](#nixTutorialLanguageFoundationsAttributeusage)。  
  * [変数](#nixTutorialLanguageFoundationsHandlingVariables)。  


<a name="nixTutorialLanguageFoundationsInteractive"></a>
<https://nix.dev/tutorials/nix-language#how-to-run-the-examples>  
以下、評価式実行結果。
```shell
$ nix repl
Nix (Determinate Nix 3.21.0) 2.34.6
Type :? for help.
warning: creating directory "/Users/asakunotomohiro/.local/share/nix": Permission denied
nix-repl> 1 + 5
6

nix-repl> :p 1+5
6

nix-repl> exit	←☆仕方ないため、Ctrl+Dの組み合わせで抜け出た(他のも:qで抜け出せる)。
error: undefined variable 'exit'
       at «string»:1:1:
            1| exit
             | ^


$
```


<a name="nixTutorialLanguageFoundationsEvaluationofNixfiles"></a>
<https://nix.dev/tutorials/nix-language#evaluating-nix-files>  
以下、Nixファイルの評価実行結果。
```shell
$ echo 20260619 + 1 > evaluation.nix	←☆Nixファイル作成。
$ cat evaluation.nix
20260619 + 1
$ nix-instantiate --eval --strict evaluation.nix	←☆Nixファイルに対して評価実行。
20260620
$
```


<a name="nixTutorialLanguageFoundationsTypevalue"></a>
<https://nix.dev/tutorials/nix-language#attribute-set>  
以下、Nix言語での型(?)について。
```terminal
{
  string = "hello";
  integer = 1;
  float = 3.141;
  bool = true;
  null = null;
  list = [ 1 "two" false ];	←☆スペース区切り。
  attribute-set = {
    a = "hello";	←☆属性名に引用符は不要。
    b = 2;
    c = 2.718;
    d = false;
  }; # comments are supported
}
```


<a name="nixTutorialLanguageFoundationsAssociativearray"></a>
<https://nix.dev/tutorials/nix-language#attribute-access>  
以下、属性セット(別名、連想配列・辞書・マップなど)の記述方法について。
```terminal
$ nix repl
Nix (Determinate Nix 3.21.0) 2.34.6
Type :? for help.
warning: creating directory "/Users/asakunotomohiro/.local/share/nix": Permission denied
nix-repl> rec {
        >   one = 3;	←☆3始まりの無名ハッシュ(上記にない用語を用いたが、とりあえず属性セットのこと)。
        >   two = one + 2;
        >   three = two * 2;
        > }
{	←☆順不同出力のようだ。
  one = 3;
  three = 10;
  two = 5;
}

nix-repl> :q
$
```
基本はPerl言語を基準にして表現したい(傲慢か？愚かか？)。  


<a name="nixTutorialLanguageFoundationsAttributeusage"></a>
<https://nix.dev/tutorials/nix-language#attribute-access>  
以下、属性セットの利用方法について。
```terminal
$ nix repl
Nix (Determinate Nix 3.21.0) 2.34.6
Type :? for help.
warning: creating directory "/Users/asakunotomohiro/.local/share/nix": Permission denied
nix-repl> let
        >   attrset = { a = { b = { c = 1; }; }; };
        > in
        > attrset.a.b.c
1

nix-repl> :q
$
```
ピリオド記号で属性セットの属性名を繋ぐことで求めたい値を取得できる。  


<a name="nixTutorialLanguageFoundationsHandlingVariables"></a>
<https://nix.dev/tutorials/nix-language#let-in>  
以下、Nix言語での変数について。
```terminal
$ nix repl
Nix (Determinate Nix 3.21.0) 2.34.6
Type :? for help.
warning: creating directory "/Users/asakunotomohiro/.local/share/nix": Permission denied
nix-repl> let
        >   a = 1;
        > in
        > a + a
2

nix-repl> a + a	←☆使いまわせないようだ。
error: undefined variable 'a'
       at «string»:1:1:
            1| a + a
             | ^

nix-repl> :q
$
```
> Only expressions within the let expression itself can access the newly declared names. The bindings have local scope.  

どう言う意味？  


<a name="nixdarwininstall"></a>
## nix-darwinのインストール(Mac)
<https://github.com/nix-darwin/nix-darwin#getting-started>  
Mac端末を操作するための作業。  

以下、インストール準備。
```terminal
$ pwd
/Users/asakunotomohiro
$ mkdir -p ~/.config/nix-darwin
$ cd ~/.config/nix-darwin
$ nix flake init -t nix-darwin	←☆初期化(ファイル生成)。最新版の使用？それとも不安定版？
wrote: "/Users/asakunotomohiro/.config/nix-darwin/flake.nix"
$ ll
total 8
-rw-r--r--  1 asakunotomohiro  staff  1308  6月 25 23:21 flake.nix
$
$ cat -n flake.nix
     1	{
     2	  description = "Example nix-darwin system flake";
     3	
     4	  inputs = {
     5	    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
     6	    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
     7	    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
     8	  };
     9	
    10	  outputs = inputs@{ self, nix-darwin, nixpkgs }:
    11	  let
    12	    configuration = { pkgs, ... }: {
    13	      # List packages installed in system profile. To search by name, run:
    14	      # $ nix-env -qaP | grep wget
    15	      environment.systemPackages =
    16	        [ pkgs.vim
    17	        ];
    18	
    19	      # Necessary for using flakes on this system.
    20	      nix.settings.experimental-features = "nix-command flakes";
    21	
    22	      # Enable alternative shell support in nix-darwin.
    23	      # programs.fish.enable = true;
    24	
    25	      # Set Git commit hash for darwin-version.
    26	      system.configurationRevision = self.rev or self.dirtyRev or null;
    27	
    28	      # Used for backwards compatibility, please read the changelog before changing.
    29	      # $ darwin-rebuild changelog
    30	      system.stateVersion = 6;
    31	
    32	      # The platform the configuration will be used on.
    33	      nixpkgs.hostPlatform = "aarch64-darwin";
    34	    };
    35	  in
    36	  {
    37	    # Build darwin flake using:
    38	    # $ darwin-rebuild build --flake .#simple
    39	    darwinConfigurations."simple" = nix-darwin.lib.darwinSystem {	←☆"simple"を以下のsedコマンドで書き換える。
    40	      modules = [ configuration ];
    41	    };
    42	  };
    43	}
$
$ scutil --get LocalHostName	←☆端末名の確認。
asakunotomohironoMacBook-Pro
$ sed -i '' "s/simple/$(scutil --get LocalHostName)/" flake.nix	←☆用意された名前から端末名に書き換える。
$ cat -n 仮想環境/_config／nix：\(私の環境構築例\)/flake.nix
		ファイル内容を大幅に書き換え済みであるため、中身省略。
$
```
※他のファイルは、直接参照すること。  

<details><summary>インストール作業失敗(第1弾)。</summary>

以下、インストール作業失敗。
```terminal
$ pwd
/Users/asakunotomohiro/.config/nix-darwin
$ sudo nix run nix-darwin -- switch --flake ~/.config/nix-darwin
Password:
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
warning: creating lock file "/Users/asakunotomohiro/.config/nix-darwin/flake.lock": 
• Added input 'nix-darwin':
    'github:nix-darwin/nix-darwin/a1fa429' (2026-06-18)
• Added input 'nix-darwin/nixpkgs':
    follows 'nixpkgs'
• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/89570f2' (2026-06-23)
[47 built, 69 copied (223.2 MiB), 87.8 MiB DL]error: Determinate detected, aborting activation
Determinate uses its own daemon to manage the Nix installation that
conflicts with nix-darwin’s native Nix management.

To turn off nix-darwin’s management of the Nix installation, set:

    nix.enable = false;

This will allow you to use nix-darwin with Determinate. Some nix-darwin
functionality that relies on managing the Nix installation, like the
`nix.*` options to adjust Nix settings or configure a Linux builder,
will be unavailable.
$ echo $?
2
$ ll
total 16
-rw-r--r--  1 root             staff  1131  6月 26 15:28 flake.lock
-rw-r--r--  1 asakunotomohiro  staff  1432  6月 25 23:36 flake.nix
$
```
管理者権限(`sudo`)でも同様の失敗が発生する。  

</details>

システム設定-->一般-->情報-->コンピュータ名  
ここを修正する必要があるのだろう。  

<details><summary>インストール作業失敗(第2弾)。</summary>

以下、インストール作業失敗。
```terminal
$ scutil --get LocalHostName
asakunotomohironoMacBook-Pro
$ cat -n flake.nix
     1	{
     2	  description = "Example nix-darwin system flake";
     3	
     4	  inputs = {
     5	    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
     6	    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
     7	    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
     8	  };
     9	
    10	  outputs = inputs@{ self, nix-darwin, nixpkgs }:
    11	  let
    12	    configuration = { pkgs, ... }: {
    13	      # List packages installed in system profile. To search by name, run:
    14	      # $ nix-env -qaP | grep wget
    15	      environment.systemPackages =
    16	        [ pkgs.vim
    17	        ];
    18	
    19	      # Necessary for using flakes on this system.
    20	      nix.settings.experimental-features = "nix-command flakes";
    21	
    22	      # Enable alternative shell support in nix-darwin.
    23	      # programs.fish.enable = true;
    24	
    25	      # Set Git commit hash for darwin-version.
    26	      system.configurationRevision = self.rev or self.dirtyRev or null;
    27	
    28	      # Used for backwards compatibility, please read the changelog before changing.
    29	      # $ darwin-rebuild changelog
    30	      system.stateVersion = 6;
    31	
    32	      # The platform the configuration will be used on.
    33	      nixpkgs.hostPlatform = "aarch64-darwin";
    34	    };
    35	  in
    36	  {
    37	    # Build darwin flake using:
    38	    # $ darwin-rebuild build --flake .#asakunotomohironoMacBook-Pro
    39	    darwinConfigurations."asakunotomohironoMacBook-Pro" = nix-darwin.lib.darwinSystem {
    40	      modules = [ configuration ];
    41	    };
    42	  };
    43	}
$ nix run nix-darwin -- switch --flake ~/.config/nix-darwin
/nix/store/8ngv02wsh1kq67sl31ni08k24v2w52z4-darwin-rebuild/bin/darwin-rebuild: system activation must now be run as root
$ sudo nix run nix-darwin -- switch --flake ~/.config/nix-darwin
Password:
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
error: Determinate detected, aborting activation
Determinate uses its own daemon to manage the Nix installation that
conflicts with nix-darwin’s native Nix management.

To turn off nix-darwin’s management of the Nix installation, set:

    nix.enable = false;

This will allow you to use nix-darwin with Determinate. Some nix-darwin
functionality that relies on managing the Nix installation, like the
`nix.*` options to adjust Nix settings or configure a Linux builder,
will be unavailable.
$
```

</details>

<details><summary>インストール作業失敗(第3弾)。</summary>

以下、インストール作業失敗。
```terminal
$ scutil --get LocalHostName
asakunotomohiro
$ nix run nix-darwin -- switch --flake ~/.config/nix-darwin
/nix/store/8ngv02wsh1kq67sl31ni08k24v2w52z4-darwin-rebuild/bin/darwin-rebuild: system activation must now be run as root
$ sudo nix run nix-darwin -- switch --flake ~/.config/nix-darwin
Password: 1234
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
error: Determinate detected, aborting activation
Determinate uses its own daemon to manage the Nix installation that
conflicts with nix-darwin’s native Nix management.

To turn off nix-darwin’s management of the Nix installation, set:

    nix.enable = false;

This will allow you to use nix-darwin with Determinate. Some nix-darwin
functionality that relies on managing the Nix installation, like the
`nix.*` options to adjust Nix settings or configure a Linux builder,
will be unavailable.
$
```
エラーになる原因が書いてあったわ。  

</details>

<details><summary>nix-darwin(By.GUIインストール)作業成功(第1弾)。</summary>

以下、インストール作業。
```terminal
$ scutil --get LocalHostName
asakunotomohironoMacBook-Pro
$ cat -n flake.nix
     1	{
     2	  description = "Example nix-darwin system flake";
     3	
     4	  inputs = {
     5	    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
     6	    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
     7	    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
     8	  };
     9	
    10	  outputs = inputs@{ self, nix-darwin, nixpkgs }:
    11	  let
    12	    configuration = { pkgs, ... }: {
    13	      nix.enable = false;	←☆今回これを追加した。
    14	
    15	      # List packages installed in system profile. To search by name, run:
    16	      # $ nix-env -qaP | grep wget
    17	      environment.systemPackages =
    18	        [ pkgs.vim
    19	        ];
    20	
    21	      # Necessary for using flakes on this system.
    22	      nix.settings.experimental-features = "nix-command flakes";
    23	
    24	      # Enable alternative shell support in nix-darwin.
    25	      # programs.fish.enable = true;
    26	
    27	      # Set Git commit hash for darwin-version.
    28	      system.configurationRevision = self.rev or self.dirtyRev or null;
    29	
    30	      # Used for backwards compatibility, please read the changelog before changing.
    31	      # $ darwin-rebuild changelog
    32	      system.stateVersion = 6;
    33	
    34	      # The platform the configuration will be used on.
    35	      nixpkgs.hostPlatform = "aarch64-darwin";
    36	    };
    37	  in
    38	  {
    39	    # Build darwin flake using:
    40	    # $ darwin-rebuild build --flake .#asakunotomohironoMacBook-Pro
    41	    darwinConfigurations."asakunotomohironoMacBook-Pro" = nix-darwin.lib.darwinSystem {
    42	      modules = [ configuration ];
    43	    };
    44	  };
    45	}
$ nix run nix-darwin -- switch --flake ~/.config/nix-darwin
/nix/store/8ngv02wsh1kq67sl31ni08k24v2w52z4-darwin-rebuild/bin/darwin-rebuild: system activation must now be run as root
$ sudo nix run nix-darwin -- switch --flake ~/.config/nix	←☆初回実行のみ(今後のファイル内容変更時には不要コマンド)。
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
[10 built, 0.0 KiB DL]fixing permissions on /etc/synthetic.conf...
setting up /run via /etc/synthetic.conf...
setting up /Applications/Nix Apps...
setting up pam...
applying patches...
Generating public/private rsa key pair.
Your identification has been saved in /etc/ssh/ssh_host_rsa_key
Your public key has been saved in /etc/ssh/ssh_host_rsa_key.pub
The key fingerprint is:
SHA256:3q7UlRa+9tACfbJZ/xwiNP8LjlbeUm9DJJdPcbqwqYY
The key's randomart image is:
+---[RSA 3072]----+
|           . +..+|
|         .  o. +.|
|        . oo=.o  |
|         ..OoB.o.|
|        S =.Oo=o=|
|       . + B.*oB+|
|        E * = +.+|
|       . o o   . |
|        ...      |
+----[SHA256]-----+
Generating public/private ecdsa key pair.
Your identification has been saved in /etc/ssh/ssh_host_ecdsa_key
Your public key has been saved in /etc/ssh/ssh_host_ecdsa_key.pub
The key fingerprint is:
SHA256:9DqpJMN8LQqaBaQVaWn3QQhgLkaMFOyinlAf3eieQng
The key's randomart image is:
+---[ECDSA 256]---+
|**++ o.          |
|=o=.o .          |
|+*.. + o.        |
|*+. . o...       |
|=. o o  S .      |
|o...E... o       |
|o +o=.+.=        |
| * ..*oo .       |
|o   ...          |
+----[SHA256]-----+
Generating public/private ed25519 key pair.
Your identification has been saved in /etc/ssh/ssh_host_ed25519_key
Your public key has been saved in /etc/ssh/ssh_host_ed25519_key.pub
The key fingerprint is:
SHA256:PZiynCZeV0rUa1VR6T017MCA26U9VwxOJKO3xCY2MTU
The key's randomart image is:
+--[ED25519 256]--+
|          . .=OEo|
|         . . *o**|
|        . + O.*++|
|       o = o ===.|
|      = S o   =o.|
|     = o + .   . |
|    . B +        |
|   . o .         |
|    .            |
+----[SHA256]-----+
setting up /etc...
setting up launchd services...
creating service org.nixos.activate-system
configuring networking...
configuring application firewall...
configuring power...
setting up /Library/Fonts/Nix Fonts...
setting nvram variables...
$ echo $?
0
$
```

上記のコマンドは初回のみだが、2回目以降は、以下の作業をするだけでファイル内容変更が反映される。
```terminal
$ sudo darwin-rebuild switch --flake ~/.config/nix-darwin
sudo: darwin-rebuild: command not found
$
```
反映されないどころか、そもそもコマンドを認識していないぞ。  
これは、`sudo`コマンドゆえの失敗のようだ。  

上記のコマンドは初回のみだが、2回目以降は、以下の作業をするだけでファイル内容変更が反映される(フルPath指定)。
```terminal
$ sudo /run/current-system/sw/bin/darwin-rebuild switch --flake ~/.config/nix-darwin
building the system configuration...
setting up /Applications/Nix Apps...
setting up pam...
applying patches...
setting up /etc...
setting up launchd services...
configuring networking...
configuring application firewall...
configuring power...
setting up /Library/Fonts/Nix Fonts...
setting nvram variables...
$
```

以下、ファイル内容を変更してリビルド実行。
```terminal
$ sudo nix run nix-darwin#darwin-rebuild -- switch --flake ~/.config/nix-darwin	←☆リビルドコマンド。
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
[4 built, 18 copied (256.3 MiB), 47.8 MiB DL]setting up /Applications/Nix Apps...
setting up pam...
applying patches...
setting up /etc...
setting up launchd services...
configuring networking...
configuring application firewall...
configuring power...
setting up /Library/Fonts/Nix Fonts...
setting nvram variables...
$ echo $?
0
$ cat -n flake.nix	←☆ここに貼り付ける時に、余計なコメント行削除。
     1	{
     2	  description = "Example nix-darwin system flake";
     3	
     4	  inputs = {
     5	    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";	←☆不安定版がいいようだ。
     6	    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
     7	    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";	←☆依存関係の同期。
     8	  };
     9	
    10	  outputs = inputs@{ self, nix-darwin, nixpkgs }:
    11	  let
    12	    configuration = { pkgs, ... }: {
    13	      nix.enable = false;
    14	
    17	      environment.systemPackages =
    18	        [
    19				pkgs.vim
    20				pkgs.neovim	←☆今回追加。
    21				pkgs.go	←☆今回追加。
    22	        ];
    23	
    25	      nix.settings.experimental-features = "nix-command flakes";
    26	
    31	      system.configurationRevision = self.rev or self.dirtyRev or null;
    32	
    35	      system.stateVersion = 6;
    36	
    38	      nixpkgs.hostPlatform = "aarch64-darwin";	←☆Appleシリコン。
    39	    };
    40	  in
    41	  {
    44	    darwinConfigurations."asakunotomohiro" = nix-darwin.lib.darwinSystem {
    45	      modules = [ configuration ];
    46	    };
    47	  };
    48	}
$ go --version
zsh: command not found: go
$ nvim --version
zsh: command not found: nvim
$
```
で、インストールに成功したようだが、なぜかコマンドが存在しない。  
どういうこと？  

とりあえず、フルPath指定でコマンド確認。
```terminal
$ which nvim
nvim not found
$ which neovim
neovim not found
$ /run/current-system/sw/bin/nvim --version
NVIM v0.12.3
Build type: Release
LuaJIT 2.1.1774638290
Run "nvim -V1 -v" for more info
$
$ ll /run/current-system/sw/bin
total 0
lrwxr-xr-x  1 root  wheel  75  1月  1  1970 bash@ -> /nix/store/jmww9gmmd1h1wjhlw4adcfnb2xkbab1w-bash-interactive-5.3p9/bin/bash
lrwxr-xr-x  1 root  wheel  78  1月  1  1970 bashbug@ -> /nix/store/jmww9gmmd1h1wjhlw4adcfnb2xkbab1w-bash-interactive-5.3p9/bin/bashbug
lrwxr-xr-x  1 root  wheel  71  1月  1  1970 darwin-help@ -> /nix/store/2wnbgnzzz4frd7c0blgzhqs83jb80p0c-darwin-help/bin/darwin-help
lrwxr-xr-x  1 root  wheel  75  1月  1  1970 darwin-option@ -> /nix/store/bblxh4qk96rb8632xwarzi6rdpsch4wb-darwin-option/bin/darwin-option
lrwxr-xr-x  1 root  wheel  77  1月  1  1970 darwin-rebuild@ -> /nix/store/2shx8z57scjs1nkfrvcla6r7rg0900qv-darwin-rebuild/bin/darwin-rebuild
lrwxr-xr-x  1 root  wheel  85  1月  1  1970 darwin-uninstaller@ -> /nix/store/rpfr6b66xz4fay2f17q0y4yy20hhwmab-darwin-uninstaller/bin/darwin-uninstaller
lrwxr-xr-x  1 root  wheel  77  1月  1  1970 darwin-version@ -> /nix/store/qbh13xrbhr151qf4lkhq4g00gwf51cyv-darwin-version/bin/darwin-version
lrwxr-xr-x  1 root  wheel  63  1月  1  1970 ex@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/ex
lrwxr-xr-x  1 root  wheel  60  1月  1  1970 go@ -> /nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/bin/go
lrwxr-xr-x  1 root  wheel  63  1月  1  1970 gofmt@ -> /nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/bin/gofmt
lrwxr-xr-x  1 root  wheel  76  1月  1  1970 info@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/info
lrwxr-xr-x  1 root  wheel  84  1月  1  1970 install-info@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/install-info
lrwxr-xr-x  1 root  wheel  80  1月  1  1970 makeinfo@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/makeinfo
lrwxr-xr-x  1 root  wheel  66  1月  1  1970 nvim@ -> /nix/store/wgnzpbvw1kphpab63xj7bzgg4l3k41d2-neovim-0.12.3/bin/nvim
lrwxr-xr-x  1 root  wheel  83  1月  1  1970 pdftexi2dvi@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/pdftexi2dvi
lrwxr-xr-x  1 root  wheel  80  1月  1  1970 pod2texi@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/pod2texi
lrwxr-xr-x  1 root  wheel  66  1月  1  1970 rview@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/rview
lrwxr-xr-x  1 root  wheel  65  1月  1  1970 rvim@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/rvim
lrwxr-xr-x  1 root  wheel  73  1月  1  1970 sh@ -> /nix/store/jmww9gmmd1h1wjhlw4adcfnb2xkbab1w-bash-interactive-5.3p9/bin/sh
lrwxr-xr-x  1 root  wheel  80  1月  1  1970 texi2any@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/texi2any
lrwxr-xr-x  1 root  wheel  80  1月  1  1970 texi2dvi@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/texi2dvi
lrwxr-xr-x  1 root  wheel  80  1月  1  1970 texi2pdf@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/texi2pdf
lrwxr-xr-x  1 root  wheel  80  1月  1  1970 texindex@ -> /nix/store/11z79l6269mwnhzjycv4wwsm2lpcnz92-texinfo-interactive-7.2/bin/texindex
lrwxr-xr-x  1 root  wheel  63  1月  1  1970 vi@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/vi
lrwxr-xr-x  1 root  wheel  65  1月  1  1970 view@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/view
lrwxr-xr-x  1 root  wheel  64  1月  1  1970 vim@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/vim
lrwxr-xr-x  1 root  wheel  68  1月  1  1970 vimdiff@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/vimdiff
lrwxr-xr-x  1 root  wheel  69  1月  1  1970 vimtutor@ -> /nix/store/6vbkykg92w603c0sw3mkk7p7mfaawbns-vim-9.2.0389/bin/vimtutor
lrwxr-xr-x  1 root  wheel  68  1月  1  1970 xxd@ -> /nix/store/9iv8rc5y9i1xb59630q4vd9091imvrm3-vim-9.2.0389-xxd/bin/xxd
lrwxr-xr-x  1 root  wheel  61  1月  1  1970 zsh@ -> /nix/store/5qjgn064c7krl34ncilmyh45x2wvcn2m-zsh-5.9.1/bin/zsh
$
```

とりあえず、緊急Path指定により、コマンド単体で動作可能にする。
```terminal
$ export PATH=/run/current-system/sw/bin:$PATH
$ which darwin-rebuild
/run/current-system/sw/bin/darwin-rebuild
$
```

</details>

<details><summary>インストール作業失敗(第4弾)。</summary>

以下、インストール作業失敗。
```terminal
% sudo nix run nix-darwin -- switch --flake ~/.config/nix
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
evaluation warning: The default value of `programs.neovim.withRuby` has changed from `true` to `false`.
                    You are currently using the legacy default (`true`) because `home.stateVersion` is less than "26.05".
                    To silence this warning and keep legacy behavior, set:
                      programs.neovim.withRuby = true;
                    To adopt the new default behavior, set:
                      programs.neovim.withRuby = false;
evaluation warning: The default value of `programs.neovim.withPython3` has changed from `true` to `false`.
                    You are currently using the legacy default (`true`) because `home.stateVersion` is less than "26.05".
                    To silence this warning and keep legacy behavior, set:
                      programs.neovim.withPython3 = true;
                    To adopt the new default behavior, set:
                      programs.neovim.withPython3 = false;
trace: warning: asakunotomohiro profile: The option `programs.git.aliases' defined in `/nix/store/pf3b69y1igc83m51gk9v12zsxiwap17n-source/home/git.nix' has been renamed to `programs.git.settings.alias'.
trace: warning: asakunotomohiro profile: The option `programs.git.userEmail' defined in `/nix/store/pf3b69y1igc83m51gk9v12zsxiwap17n-source/home/git.nix' has been renamed to `programs.git.settings.user.email'.
trace: warning: asakunotomohiro profile: The option `programs.git.userName' defined in `/nix/store/pf3b69y1igc83m51gk9v12zsxiwap17n-source/home/git.nix' has been renamed to `programs.git.settings.user.name'.
warning: Using 'builtins.derivation' to create a derivation named 'options.json' that references the store path '/nix/store/azw28p83b4vpz0r19sisv7baywjawsr1-source' without a proper context. The resulting derivation will not have a correct store reference, so this is unreliable and may stop working in the future.
error: Using the homebrew module requires homebrew installed, aborting activation
Homebrew doesn't seem to be installed. Please install homebrew separately.
You can install homebrew using the following command:

    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

% echo $?
2
%
```
[homebrew](https://brew.sh)をインストールしていないのが原因だった。  

</details>

以下、**[homebrew](https://brew.sh)インストール作業**。
```terminal
% /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
==> Checking for `sudo` access (which may request your password)...
Password:
==> This script will install:
/opt/homebrew/bin/brew
/opt/homebrew/share/doc/homebrew
/opt/homebrew/share/man/man1/brew.1
/opt/homebrew/share/zsh/site-functions/_brew
/opt/homebrew/etc/bash_completion.d/brew
/opt/homebrew
/etc/paths.d/homebrew
==> The following new directories will be created:
/opt/homebrew/bin
　　　・
　　　・
　　　・
==> Homebrew is run entirely by unpaid volunteers. Please consider donating:
  https://github.com/Homebrew/brew#donations

==> Next steps:
- Run these commands in your terminal to add Homebrew to your PATH:
    echo >> /Users/asakunotomohiro/.zprofile
    echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> /Users/asakunotomohiro/.zprofile
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
- Run brew help to get started
- Further documentation:
    https://docs.brew.sh

% echo $?
0
%
```
インストール成功した。  
homebrewのインストールをターミナル画面で反映するために、別ターミナルで作業する必要がある。  

以下、**nix-darwinインストール**として、**flake.nixのビルド作業**。
```terminal
% sudo nix run nix-darwin -- switch --flake ~/.config/nix
warning: $HOME ('/Users/asakunotomohiro') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
building the system configuration...
evaluation warning: The default value of `programs.neovim.withRuby` has changed from `true` to `false`.
　　　・
　　　・
　　　・
Creating home file links in /Users/asakunotomohiro
Activating copyApps
setting up ~/Applications/Home Manager Apps...
Activating onFilesChange
Activating setupLaunchAgents
% echo $?
0
%
```
インストール成功した。  
　　記述内容からxcodeまで必要だったのか？  
　　時間が掛かった。  
そして、大事を取って端末再起動した。  

再起動後に設定が反映されているか確認したのだが、スクリーンセーバや画面施錠の時間指定が反映されていなかった。  
※原因は、MacOSのセキュリティが上がり、手動のみで変更するしかないようだ(シェルやAutomatorでのやり方もありそうだが・・・)。  

それとは別に、以下のコマンドを実行することで、**home-manager**コマンドを使えるようになる。  
	`. "/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh"`  
毎回実行する必要があるため、**.zprofile**に書き込んでおくのが吉。  


<a name="nixFlakes"></a>
## Nixの[Flakes](https://nix.dev/concepts/flakes#what-are-flakes)。
依存関係管理システムを表す。  

> 未解決の課題がある実験的な拡張フォーマットです。

今後内容が変わるか、廃止されるかするってことか？  



<a id="memo1999"></a>
### 個人メモ




---
## 書籍：1冊目

<a id=""></a>
### 目次

<a id="memo2999"></a>
### 個人メモ


---
ーーー 最終行 ーーー
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
