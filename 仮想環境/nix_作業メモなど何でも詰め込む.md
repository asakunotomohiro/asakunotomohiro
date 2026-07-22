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
  ここさえ確認すれば、ここ以降の説明は確認不要になると思って記述している([インストールログ](#all_nixinstallandnixdarwininstall))。  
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

<details><summary>標準情報。</summary>

以下、標準情報。
```terminal
% # システム情報を全部取得する
% sw_vers
ProductName:		macOS
ProductVersion:		26.5.2
BuildVersion:		25F84
% system_profiler SPSoftwareDataType
Software:

    System Software Overview:

      System Version: macOS 26.5.2 (25F84)
      Kernel Version: Darwin 25.5.0
      Boot Volume: Macintosh HD
      Boot Mode: Normal
      Computer Name: asakunotomohiroのMacBook Pro
      User Name: asakunotomohiro (asakunotomohiro)
      Secure Virtual Memory: Enabled
      System Integrity Protection: Enabled
      Time since boot: 2分 36秒

% # ハードウェア
% system_profiler SPHardwareDataType
2026-07-14 16:27:31.947 system_profiler[1623:24711] hw.cpufamily: 0xf76c5b1a
Hardware:

    Hardware Overview:

      Model Name: MacBook Pro
      Model Identifier: Mac17,9
      Model Number: Z1MM0GEY3J/A
      Chip: Apple M1 Max
      Total Number of Cores: 10 (8 Performance and 2 Efficiency)
      Memory: 64 GB
      System Firmware Version: 18000.121.3
      OS Loader Version: 18000.121.3
      Serial Number (system): A0L4Q44K76
      Hardware UUID: 4B181CF6-8510-4DA2-A7FB-A8D833B6CCD4
      Provisioning UDID: 00008020-001A2B3C4D5E6F7A
      Activation Lock Status: Disabled

% # ストレージ
% diskutil list
/dev/disk0 (internal, physical):
   #:                       TYPE NAME                    SIZE       IDENTIFIER
   0:      GUID_partition_scheme                        *1.5 TB     disk0
   1:                        EFI EFI                     314.6 MB   disk0s1
   2:                 Apple_APFS Container disk1         1.5 TB     disk0s2

/dev/disk1 (synthesized):
   #:                       TYPE NAME                    SIZE       IDENTIFIER
   0:      APFS Container Scheme -                      +1.5 TB     disk1
                                 Physical Store disk0s2
   1:                APFS Volume Macintosh HD - Data     725.2 GB   disk1s1
   2:                APFS Volume Preboot                 3.5 GB     disk1s2
   3:                APFS Volume Recovery                1.1 GB     disk1s3
   4:                APFS Volume Macintosh HD            12.2 GB    disk1s4
   5:              APFS Snapshot com.apple.os.update-... 12.2 GB    disk1s4s1
   6:                APFS Volume VM                      20.5 KB    disk1s6

% # APFS
% diskutil apfs list
APFS Container (1 found)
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
% # 起動ディスク
% csrutil status
System Integrity Protection status: enabled.
% # インストール済みAppleアプリを保存
% ls /Applications > applications.txt
% cat applications.txt
Safari.app
Utilities
% echo "" >> applications.txt
% find /System/Applications -maxdepth 1 >> applications.txt
% echo "" >> applications.txt
% # launchdサービス一覧
% launchctl print system
system = {
	type = system
	handle = 0
	active count = 1061
	service count = 417
	active service count = 200
	maximum allowed shutdown time = 71 s
	service stats = {
		com.apple.launchd.service-stats-default (4096 records)
	}
	trial factors = {
		reload count = 1
		memory = 0/9
		active config locked = 0
	}
		creator = launchd[1]
	creator euid = 0
	auxiliary bootstrapper = com.apple.xpc.smd (complete)
	security context = {
		uid unset
		asid = 0
	}

	bringup time = 82 ms
	death port = 0xd03
	subdomains = {
		pid/1610
		pid/1607
		pid/1606
		pid/1602
		pid/1597
		pid/1591
		pid/1589
		pid/1581
		pid/1573
		pid/1571
		pid/1570
		pid/1569
		pid/1559
		pid/1556
		pid/1557
		pid/1555
		pid/1553
		pid/1550
		pid/1549
		pid/1548
		pid/1545
		pid/1542
		pid/1541
		pid/1539
		pid/1540
		pid/1535
		pid/1533
		pid/1526
		pid/1522
		pid/1523
		pid/1516
		pid/1514
		pid/1510
		pid/1504
		pid/1502
		pid/1503
		pid/1497
		pid/1500
		pid/1499
		pid/1496
		pid/1487
		pid/1486
		pid/1482
		pid/1474
		pid/1472
		pid/1471
		pid/1468
		pid/1465
		pid/1466
		pid/1461
		pid/1460
		pid/1459
		pid/1458
		pid/1457
		pid/1456
		pid/1455
		pid/1454
		pid/1451
		pid/1433
		pid/1431
		pid/1430
		pid/1429
		pid/1428
		pid/1427
		pid/1419
		pid/1417
		pid/1415
		pid/1414
		pid/1413
		pid/1411
		pid/1410
		pid/1407
		pid/1405
		pid/1403
		pid/1398
		pid/1397
		pid/1396
		pid/1395
		pid/1394
		pid/1393
		pid/1386
		pid/1385
		pid/1382
		pid/1381
		pid/1380
		pid/1379
		pid/1375
		pid/1370
		user/306
		pid/1360
		pid/1357
		pid/1356
		pid/1355
		pid/1354
		pid/1352
		pid/1350
		pid/1348
		pid/1349
		pid/1347
		pid/1346
		pid/1344
		pid/1345
		pid/1343
		pid/1342
		pid/1341
		pid/1340
		pid/1339
		pid/1338
		pid/1337
		pid/1336
		pid/1335
		pid/1334
		pid/1332
		pid/1331
		pid/1329
		pid/1328
		pid/1327
		pid/1326
		pid/1324
		pid/1323
		pid/1322
		pid/1321
		pid/1320
		pid/1319
		pid/1314
		pid/1311
		pid/1309
		pid/1308
		pid/1306
		pid/1305
		pid/1304
		pid/1303
		pid/1302
		pid/1301
		pid/1299
		pid/1298
		pid/1297
		pid/1296
		pid/1295
		pid/1292
		pid/1291
		user/274
		pid/1288
		pid/1284
		pid/1225
		pid/1276
		pid/1274
		pid/1268
		pid/1266
		pid/1265
		pid/1259
		pid/1257
		pid/1252
		pid/1255
		pid/1253
		pid/1251
		pid/1249
		pid/1248
		pid/1247
		pid/1246
		pid/1245
		pid/1244
		pid/1239
		pid/1237
		pid/1236
		pid/1234
		user/277
		pid/1218
		pid/1217
		pid/1215
		pid/1213
		pid/1205
		pid/1202
		pid/1203
		pid/1201
		pid/1200
		pid/1199
		pid/1198
		pid/1197
		pid/1196
		pid/1194
		pid/1190
		pid/1189
		pid/1188
		pid/1187
		pid/1186
		pid/1185
		pid/1184
		pid/1183
		pid/1182
		pid/1180
		pid/1178
		pid/1179
		pid/1173
		pid/1127
		pid/1167
		pid/1159
		pid/1072
		pid/1147
		pid/1141
		pid/1140
		pid/1135
		pid/1130
		pid/1124
		pid/1118
		pid/1114
		pid/1115
		pid/1106
		pid/1107
		pid/1109
		pid/1112
		pid/1098
		pid/1097
		pid/1103
		pid/1094
		pid/1085
		pid/1090
		pid/1089
		pid/1086
		pid/1087
		pid/1078
		pid/1081
		pid/1077
		pid/1070
		pid/1071
		pid/1069
		pid/1068
		pid/1057
		pid/1054
		pid/1052
		pid/1045
		pid/1041
		pid/1034
		pid/1032
		pid/1017
		pid/1007
		pid/1006
		pid/1005
		user/501
		pid/992
		pid/770
		pid/769
		pid/741
		pid/701
		pid/700
		user/235
		pid/679
		user/260
		pid/658
		pid/657
		pid/635
		pid/619
		user/247
		pid/559
		user/55
		pid/485
		pid/444
		pid/442
		pid/443
		pid/440
		pid/439
		pid/423
		pid/420
		user/273
		pid/419
		pid/418
		pid/400
		pid/399
		user/89
		pid/396
		pid/349
		pid/291
		pid/318
		pid/309
		user/242
		pid/292
		pid/276
		pid/271
		user/278
		pid/257
		pid/259
		pid/254
		pid/35
		pid/46
		pid/233
		user/200
		pid/227
		user/205
		pid/211
		pid/208
		user/294
		pid/205
		pid/202
		pid/196
		pid/192
		pid/186
		pid/184
		pid/180
		pid/179
		pid/178
		pid/121
		pid/165
		pid/164
		pid/155
		pid/146
		pid/144
		pid/141
		pid/140
		pid/136
		pid/138
		user/262
		pid/134
		user/0
		user/88
		user/202
		pid/72
		pid/114
		pid/110
		pid/105
		pid/89
		pid/97
		pid/67
		pid/53
		pid/76
		pid/66
		pid/36
		pid/38
		pid/77
		pid/56
	}

	services = {
		       0      - 	com.apple.lskdd
		    1492      - 	com.apple.kernelmanager_helper
		     107      - 	com.apple.runningboardd
		       0      - 	com.apple.installcoordination_proxy
		       0      0 	com.apple.wifiFirmwareLoader
		       0      - 	com.apple.uninstalld
		       0      - 	com.apple.diagnosticextensions.osx.spotlight.helper
		     194      - 	com.apple.tzlinkd
		       0      - 	com.apple.tmp_cleaner
		       0      - 	com.apple.ReportSystemMemory
		     563      - 	com.apple.assetsubscriptiond
		       0      - 	com.apple.diagnosticextensions.osx.timemachine.helper
		       0      - 	com.apple.kcproxy
		      29      - 	com.apple.fseventsd
		       0      - 	com.apple.mobile.obliteration
		     203      - 	com.apple.security.cryptexd
		       0      - 	com.apple.devicemanagementclient.managedeventsd
		     480      - 	com.apple.CoreAuthentication.daemon
		       0      0 	com.apple.Kerberos.digest-service
		     224      - 	com.apple.driver.AppleCentauriAlpha-0x1000011fe
		       0      - 	com.apple.systempreferences.cacheAssistant
		     157      - 	com.apple.XprotectFramework.PluginService
		       0      - 	com.apple.XProtect.daemon.scan
		     105      - 	com.apple.filesystems.fskitd
		      96      - 	com.apple.logd_helper
		       0      - 	com.apple.usbpowerd
		    1473      - 	com.apple.automountd
		       0      - 	com.apple.TrustEvaluationAgent.system
		     102      - 	com.apple.coreservicesd
		       0      0 	com.apple.newsyslog
		      30      - 	com.apple.mediaremoted
		     280      - 	com.apple.wifianalyticsd
		     564      - 	com.apple.adid
		     175      - 	com.apple.IOUserDockChannelSerial-0x10000113f
		       0      0 	com.apple.AmbientDisplayAgent
		     230      - 	com.apple.modelcatalogd
		    1307      - 	com.apple.managedappdistributiond
		       0      - 	com.vix.cron
		       0      - 	com.apple.touchbarserver
		       0      0 	com.apple.mbusertrampoline
		       0      - 	com.apple.thermald
		     610      - 	com.apple.FileCoordination
		     667      - 	com.apple.deleted_helper
		       0      - 	com.apple.taskgated
		     478      - 	com.apple.GSSCred
		     418      - 	com.apple.audio.systemsoundserverd
		       0      - 	com.apple.devicerecoveryd
		     201      - 	com.apple.centaurid
		       0      - 	com.apple.RemoteDesktop.PrivilegeProxy
		     180      - 	com.apple.colorsync.displayservices
		       0      - 	com.apple.avbdeviced
		     487      - 	com.apple.uarpd
		       0      0 	com.apple.XProtect.daemon.scan.startup
		     292      - 	com.apple.coreservices.appleevents
		     956      - 	com.apple.cvmsServ
		      32      - 	com.apple.systemstats.analysis
		       0      0 	com.apple.iomfb_fdr_loader
		       0      - 	com.apple.eapolcfg_auth
		       0      - 	com.apple.alwaysonexclavesd
		       0      - 	com.apple.diskimagesiod
		    1183      0 	com.apple.accessoryupdaterd
		      26      - 	com.apple.xpc.smd
		       0      - 	com.apple.prngseedd
		       0      - 	com.apple.swiftuitracingsupport.xpc
		       0      - 	com.apple.diagnosticd
		     702      - 	com.apple.AssetCacheTetheratorService
		       0      - 	com.apple.gkreport
		       0      - 	com.apple.wifivelocityd
		      35      - 	com.apple.uarpassetmanagerd
		     174      - 	com.apple.modelmanagerd
		      36      - 	com.apple.configd
		       0      - 	com.apple.mobilegestalt.xpc
		     657      - 	com.apple.installandsetup.systemmigrationd
		       0      - 	com.apple.applessdstatistics
		       0      - 	com.apple.BTServer.le
		      37      - 	com.apple.endpointsecurity.endpointsecurityd
		     862      - 	com.apple.captiveagent
		       0      - 	com.apple.sysdiagnose
		       0      - 	com.apple.corercd
		     189      - 	com.apple.colorsyncd
		       0      - 	com.apple.hdiejectd
		     161      - 	com.apple.backupd
		       0      - 	com.apple.metadata.mds.spindump
		       0      - 	com.apple.Kerberos.kpasswdd
		     675      - 	com.apple.installd
		      38      - 	com.apple.powerd
		       0      - 	com.apple.corestorage.corestoraged
		     687      - 	com.apple.system_installd
		     211      - 	com.apple.storagekitd
		     182      - 	com.apple.WirelessRadioManager
		     121      - 	com.apple.mobileassetd
		     143      - 	com.apple.audio.AudioComponentRegistrar
		    1609      - 	com.apple.nand.aspcarry
		       0      - 	com.apple.srp-mdns-proxy
		       0      - 	com.apple.DASDelegateService
		    1291      - 	com.apple.AppStoreDaemon.StorePrivilegedODRService
		     134      - 	com.apple.authd
		       0      - 	com.apple.pcapd
		      39      - 	com.apple.iomfb_bics_daemon
		     116      - 	com.apple.biomed
		     538      - 	com.apple.ospredictiond
		       0      - 	com.apple.InstallerDiagnostics.installerdiagwatcher
		       0      - 	com.apple.dvdplayback.setregion
		       0      - 	com.apple.eoshostd
		     112      - 	com.apple.PowerUIAgent
		    1030      - 	com.apple.corekdld
		     178      - 	com.apple.audioanalyticsd
		     901      - 	com.apple.AssetCacheLocatorService
		    1641      - 	com.apple.betaenrollmentd
		       0      - 	com.apple.dt.automationmode-writer
		       0      0 	com.apple.UpdateSettings
		       0      - 	com.apple.filesystems.doubleagentd
		       0      - 	com.apple.fontmover
		       0      - 	com.apple.oahd-root-helper
		      41      - 	com.apple.MobileFileIntegrity
		       0      0 	com.apple.DumpPanic
		       0      - 	com.apple.msrpc.wkssvc
		       0      - 	com.apple.netauth.sys.auth
		     152      - 	com.apple.nehelper
		      43      - 	com.apple.remoted
		       0      0 	com.apple.ManagedClient.mechanism
		       0      - 	com.apple.oahd
		       0      - 	com.apple.UserNotificationCenter
		       0      - 	com.apple.boswatcher
		     115      - 	com.apple.trustdFileHelper
		       0      - 	com.apple.InstallerDiagnostics.installerdiagd
		       0      0 	com.apple.nfsconf
		       0      - 	com.apple.storereceiptinstaller
		       0      - 	com.apple.inboxupdaterd
		     188      - 	com.apple.mobileactivationd
		      25      - 	com.apple.logd
		      45      - 	com.apple.mobile.keybagd
		     227      - 	com.apple.softwareupdated
		     233      - 	com.apple.systemadministration.writeconfig
		       0      0 	com.apple.vsdbutil
		       0      - 	com.apple.mobile.NRDUpdated
		       0      - 	com.apple.erasecontentsettingshelperd
		      98      - 	com.apple.tccd.system
		       0      0 	com.apple.diskmanagementstartup
		     486      - 	com.apple.seld
		       0      - 	com.apple.nfsd
		     202      - 	com.apple.accessoryd
		       0      - 	com.apple.appleseed.fbahelperd
		       0      - 	com.apple.mobile.storage_mounter_proxy
		     141      - 	com.apple.airportd
		     277      - 	com.apple.memory-maintenance
		     422      - 	com.apple.aneuserd
		       0      - 	com.apple.BlueTool
		     156      - 	com.apple.icloud.findmydeviced
		     110      - 	com.apple.audio.coreaudiod
		    1017      - 	com.apple.akd
		     197      - 	com.apple.liquiddetectiond
		      46      - 	com.apple.mobile.softwareupdated
		     140      - 	com.apple.PerfPowerTelemetryClientRegistrationService
		     425      - 	com.apple.spindump
		       0      - 	com.apple.lockd
		     658      - 	com.apple.nfcd
		      47      - 	com.apple.corespeechd_system
		     190      - 	com.apple.cmio.videodriverkithostextension
		       0      - 	com.apple.signpost.signpost_reporter
		       0      - 	com.apple.postfix.master
		       0      0 	com.apple.IFCStart
		     518      - 	com.apple.gamepolicyd
		      49      - 	com.apple.watchdogd
		       0      - 	com.apple.ecosystemd
		       0      0 	com.apple.warmd
		       0      - 	com.apple.usbaudiod
		       0      - 	com.apple.pfd
		      53      - 	com.apple.metadata.mds
		     426      - 	com.apple.SubmitDiagInfo
		       0      - 	com.apple.musicd
		     482      - 	com.apple.applekeystored
		       0      0 	com.apple.security.agent.login.00000000-0000-0000-0000-0000000186FE
		       0      0 	com.apple.security.agent.login.00000000-0000-0000-0000-0000000186A2
		     393      - 	com.apple.metadata.mds.index.EB2141A9-E4F2-40AC-B4D8-A8792868A442
		     226      - 	com.apple.driver.AppleCentauriBeta-0x1000011ff
		     420      - 	com.apple.MobileInstallationHelperService
		       0      - 	com.apple.powerd.swd
		       0      0 	com.apple.ManagedClient
		       0      - 	com.apple.cmio.VDCAssistant
		      54      - 	com.apple.iconservices.iconservicesd
		       0      - 	com.apple.AppleQEMUGuestAgent
		       0      - 	com.apple.ContainerMigrationService
		     318      - 	com.apple.iconservices.iconservicesagent
		       0      - 	com.apple.asr
		       0      - 	com.apple.testmanagerd.remote
		       0      - 	com.apple.xpc.uscwoap
		      55      - 	com.apple.kernelmanagerd
		     559      - 	com.apple.AppSSODaemon
		      56      - 	com.apple.diskarbitrationd
		       0      - 	com.apple.security.authtrampoline
		       0      - 	com.apple.DumpPanic.Accessory
		       0      - 	com.apple.rpcbind
		       0      - 	com.apple.printtool.daemon
		     207      - 	com.apple.securityd.system
		     142      - 	com.apple.audiomxd
		     193      - 	com.apple.cmio.uvcassistantextension
		     108      - 	com.apple.containermanagerd.system
		       0      0 	com.apple.InstallerProgress
		       0      - 	com.apple.AXMediaUtilitiesService
		       0      - 	com.apple.RosettaUpdateService
		       0      - 	com.apple.nlcd
		       0      0 	com.apple.pfctl
		       0      - 	com.apple.security.authhost
		       0      0 	com.apple.mdmclient.daemon
		       0      - 	com.apple.dprivacyd
		       0      - 	com.apple.logkextloadsd
		       0      0 	com.apple.systemkeychain
		      59      - 	com.apple.coreduetd
		     111      - 	com.apple.backupd-helper
		    1288      - 	com.apple.installcoordinationd
		    1594      - 	com.apple.fairplayd
		     596      - 	com.apple.ctkd
		     429      - 	com.apple.bootinstalld
		       0      - 	com.apple.filesystems.userfsd
		       0      - 	com.apple.misagent
		     229      - 	com.apple.icloud.searchpartyd
		       0      - 	com.apple.security.agent.login
		       0      - 	com.apple.retimerd
		      60      - 	com.apple.syslogd
		       0      0 	com.apple.mbsystemadministration
		       0      - 	com.apple.DesktopServicesHelper
		     252      - 	com.apple.symptomsd-diag
		       0      - 	com.apple.ecosystemanalyticsd
		       0      - 	com.apple.Virtualization.AppleVirtualPlatformHIDBridge
		      97      - 	com.apple.WindowServer
		       0      - 	com.apple.netauth.sys.gui
		       0      - 	com.apple.sysdiagnose_helper
		       0      - 	com.apple.diskimagesiod.ram
		     192      - 	com.apple.cameracaptured
		       0      - 	com.apple.postfix.newaliases
		       0      - 	com.apple.xpc.roleaccountd
		     125      - 	com.apple.eligibilityd
		       0      0 	com.apple.ionodecache
		     165      - 	com.apple.nsurlsessiond_privileged
		      62      - 	com.apple.thermalmonitord
		    1293      - 	com.apple.fairplaydeviceidentityd
		     195      - 	com.apple.appleh16camerad
		       0      - 	com.apple.gssd
		      63      - 	com.apple.contextstored
		       0      - 	com.apple.systemstats.daily
		       0      0 	com.apple.ManagedClient.enroll
		       0      0 	com.apple.security.authhost.00000000-0000-0000-0000-0000000186FE
		       0      0 	com.apple.security.authhost.00000000-0000-0000-0000-0000000186A2
		       0      - 	com.apple.recoveryos-lockout-service
		    1300      0 	com.apple.netbiosd
		       0      - 	com.apple.msrpc.mdssvc
		    1213      - 	com.apple.remotemanagementd
		       0      - 	com.apple.NetworkSharing
		       0      - 	com.apple.afpfs_checkafp
		       0      - 	com.apple.startupdiskhelper
		    1373      - 	com.apple.CryptoTokenKit.ahp
		       0      - 	com.apple.systemstats.microstackshot_periodic
		      64      - 	com.apple.security.xprotectd
		       0      0 	com.apple.SCHelper
		     183      - 	com.apple.findmy.findmybeaconingd
		     158      - 	com.apple.mDNSResponderHelper.reloaded
		       0      - 	com.apple.timezoneupdates.tzd
		       0      - 	com.apple.ifdreader
		      65      - 	com.apple.opendirectoryd
		     671      - 	com.apple.AssetCache.builtin
		       0      - 	com.apple.corestorage.corestoragehelperd
		       0      - 	com.apple.AppSSOAgent.login
		       0      - 	com.apple.LocalAuthentication.userauthd
		     210      - 	com.apple.countryd
		       0      - 	com.apple.appstored
		       0      - 	com.apple.powerdatad
		       0      - 	com.apple.preferences.timezone.admintool
		       0      - 	com.apple.DataDetectorsSourceAccess
		       0      - 	com.apple.devicemanagementclient.teslad
		       0      - 	com.apple.statd.notify
		       0      - 	com.apple.diagnosticservicesd
		      66      - 	com.apple.apsd
		       0      - 	com.apple.audio.isolated.micactivityd
		       0      0 	org.cups.cupsd
		       0      - 	com.apple.findmymacmessenger
		       0      - 	com.apple.internal.aupbregistrarservice
		     419      - 	com.apple.appinstalld
		       0      - 	com.apple.ReportCrash.Root
		       0      - 	com.apple.noticeboard.state
		     124      - 	com.apple.lsd
		       0      - 	com.apple.threadradiod
		       0      - 	com.apple.afpfs_afpLoad
		       0      - 	com.apple.metadata.mds.index
		      67      - 	com.apple.coreservices.launchservicesd
		     113      - 	com.apple.trustd
		      68      - 	com.apple.timed
		       0      - 	com.apple.multiversed
		       0      - 	com.apple.siri.acousticsignature
		      69      - 	com.apple.usbmuxd
		       0      - 	com.apple.dt.RemotePairingDataVaultHelper
		      70      - 	com.apple.securityd
		       0      0 	com.apple.appleh13camerad
		       0      0 	com.apple.dynamic_pager
		       0      - 	com.apple.attentionawarenessd
		      72      - 	com.apple.locationd
		      73      - 	com.apple.nesessionmanager
		     424      - 	com.apple.online-auth-agent.xpc
		       0      - 	com.apple.usbsmartcardreaderd
		    1007      - 	com.apple.loginwindow.85C664D9-D736-49C9-AD46-46E3D6108B08
		     144      - 	com.apple.security.syspolicy
		     485      - 	com.apple.GameController.gamecontrollerd
		     705      - 	com.apple.CrashReporterSupportHelper
		       0      - 	com.apple.ioupsd
		     341      - 	com.apple.rtcreportingd
		     631      - 	com.apple.nearbyd
		     619      - 	com.apple.wallpaper.export
		      74      - 	com.apple.CSCSupportd
		       0      - 	com.apple.cfnetwork.cfnetworkagent
		       0      - 	com.apple.ocspd
		     154      - 	com.apple.symptomsd
		    1306      - 	com.apple.AppStoreDaemon.StorePrivilegedTaskService
		     257      - 	com.apple.MobileSoftwareUpdate.CleanupPreparePathService
		    1490      - 	com.apple.deviceinterfaced
		     205      - 	com.apple.biometrickitd
		      75      - 	com.apple.autofsd
		     155      - 	com.apple.cloudd
		       0      - 	com.apple.DumpGPURestart
		       0      - 	com.apple.usbctelemetryd
		     133      - 	com.apple.secinitd
		     441      - 	com.apple.fskit.fskit_helper
		       0      - 	com.apple.powerlogHelperd
		       0      - 	com.apple.storagede.helper
		     106      - 	com.apple.powerexperienced
		     198      - 	com.apple.apfsd
		       0      - 	com.apple.csrutil.report
		    1504      - 	com.apple.MobileAsset.ManifestStorageService
		       0      - 	com.apple.iokit.ioserviceauthorized
		     119      - 	com.apple.backgroundtaskmanagementd
		      27      - 	com.apple.UserEventAgent-System
		      76      - 	com.apple.dasd
		       0      - 	com.apple.kuncd
		       0      - 	com.apple.Kerberos.kcm
		       0      0 	com.apple.corecaptured
		       0      - 	com.apple.sessionlogoutd
		       0      - 	com.apple.Kerberos.kdc
		     114      - 	com.apple.triald.system
		      77      - 	com.apple.corerepaird
		     423      - 	com.apple.aned
		       0      - 	com.apple.coreservices.sharedfilelistd
		     262      - 	com.apple.wifip2pd
		       0      0 	com.apple.scsid
		       0      - 	com.apple.AssetCacheManagerService
		       0      - 	com.apple.logd_reporter
		       0      - 	com.apple.Kerberos.kadmind
		       0      0 	com.apple.loginwindow.49EE6838-5DE9-4085-888C-E292AD90FCF8
		     148      - 	com.apple.timesync.audioclocksyncd
		       0      - 	com.apple.IOAccelMemoryInfoCollector
		       0      - 	com.apple.griddatad
		      79      - 	com.apple.distnoted.xpc.daemon
		      80      - 	com.apple.AppleCredentialManagerDaemon
		     122      - 	com.apple.systemstatusd
		       0      - 	com.apple.dt.fetchsymbolsd
		     132      - 	com.apple.mDNSResponder.reloaded
		      81      - 	com.apple.PerfPowerServices
		     200      - 	com.apple.alf
		       0      - 	com.apple.perfpowermetricd
		       0      - 	com.apple.handwritingd
		       0      - 	com.apple.bridgeOSUpdateProxy
		       0      - 	com.apple.BluetoothUIService
		     643      - 	com.apple.coresymbolicationd
		      82      - 	com.apple.bsd.dirhelper
		     427      - 	com.apple.IOUserBluetoothSerialDriver-0x1000013e9
		     177      - 	com.apple.driverkit.AppleUserHIDDrivers-0x100001142
		       0      - 	com.apple.msrpc.srvsvc
		       0      - 	com.apple.msrpc.lsarpc
		       0      - 	com.apple.diskimagesiod.spb
		       0      - 	com.apple.dspluginhelperd
		       0      0 	com.apple.efilogin-helper
		       0      - 	com.apple.loginwindow
		       0      - 	com.apple.nand_task_scheduler
		      83      - 	com.apple.logind
		       0      - 	com.apple.filesystems.userfs_helper
		       0      0 	com.apple.ReportMemoryException
		       0      - 	com.apple.PerfPowerServicesExtended
		       0      - 	com.apple.tracd
		      84      - 	com.apple.revisiond
		     196      - 	com.apple.suhelperd
		      85      - 	com.apple.KernelEventAgent
		      86      - 	com.apple.peakpowermanagerd
		     164      - 	com.apple.sysextd
		       0      - 	com.apple.cmio.iOSScreenCaptureAssistant
		       0      - 	com.apple.RFBEventHelper
		      95      - 	com.apple.aslmanager
		      87      - 	com.apple.mobile.usermanagerd
		       0      0 	com.apple.smb.preferences
		       0      - 	com.apple.rapportd
		     103      - 	com.apple.analyticsd
		     255      - 	com.apple.osanalytics.osanalyticshelper
		    1002      - 	com.apple.findmymacd
		      89      - 	com.apple.bluetoothd
		       0      - 	com.apple.racoon
		       0      - 	com.apple.mobile.storage_mounter
		     412      - 	com.apple.msrpc.netlogon
		     150      - 	com.apple.audio.isolated.historicalaudiod
		       0      - 	com.apple.taskgated-helper
		      99      - 	com.apple.cfprefsd.xpc.daemon
		       0      - 	com.apple.bosreporter
		      90      - 	com.apple.notifyd
		     225      - 	com.apple.driver.AppleCentauriControl-0x1000011fd
		       0      - 	com.apple.MobileSoftwareUpdate.CryptegraftService
		     184      - 	com.apple.CodeSigningHelper
		       0      - 	com.apple.xartstorageremoted
		     127      - 	com.apple.hidd
		      91      - 	com.apple.sandboxd
		     253      - 	com.apple.sysmond
		      92      - 	com.apple.corebrightnessd
		       0      - 	com.apple.unmountassistant.sysagent
		       0      0 	com.apple.metadata.mds.scan
		       0      - 	com.apple.RemotePairTool
		     537      - 	com.apple.tailspind
		      93      - 	com.apple.AirPlayXPCHelper
		       0      - 	com.apple.mobile.notification_proxy
		      94      - 	com.apple.cmio.registerassistantservice
		       0      - 	com.apple.familycontrols
		       0      - 	com.apple.uarphidd
		       0      - 	com.apple.relatived
	}

	unmanaged processes = {
	}

	endpoints = {
		       0    M   D   com.apple.dt.RemotePairingDataVaultHelper
		 0x1e33f    M   A   com.apple.backgroundtaskmanagement.sfl
		 0x10d03    M   A   com.apple.CARenderServer
		 0x14e63    M   A   com.apple.VirtualDisplay
		 0x20e87    M   A   com.apple.nehelper
		 0x1cb03    M   D   com.apple.lsd.openurl
		 0x24b03    M   A   com.apple.colorsyncd
		 0x2cd6f    M   A   com.apple.gamepolicyd.tool
		  0x3e03    M   A   com.apple.FileCoordination.kernel.ipc
		 0x24c57    M   D   com.apple.appleh13camerad
		 0x5ebe7    M   A   com.apple.PlatformSSO.daemon-xpc
		 0x1bf67    M   A   com.apple.private.corewifi.internal-xpc
		  0xc303    M   A   com.apple.coremedia.endpointstreamaudioengine.xpc
		 0x5119f    M   A   com.apple.fpsd.sim
		 0x22193    M   A   com.apple.nsurlsessiond-launchondemand
		 0x3b803    M   A   com.apple.icloud.searchpartyd.beaconmanager.agentdaemoninternal
		 0x5421b    M   A   com.apple.online-auth-agent.xpc
		       0    M   D   com.apple.pfd
		       0    M   D   com.apple.diagnosticservicesd
		       0    M   D   com.apple.mobile.obliteration
		       0    M   D   com.apple.timezoneupdates.tzd.server
		 0x17d03    M   A   com.apple.mobileasset.autoasset
		 0x42f03    M   A   com.apple.CoreAuthentication.daemon.libxpc
		 0x23303    M   D   com.apple.BTServer.le
		  0x3703    M   A   com.apple.security.AppleSystemPolicy.mig
		 0x12f03    M   A   com.apple.filesystems.fskitd
		 0x11793    M   A   com.apple.filesystems.fskitd.livefs
		 0x1e21b    M   A   com.apple.backgroundtaskmanagement.registrar
		0x12c7f3    M   A   com.apple.managedappdistributiond.xpc
		       0    M   D   com.apple.dvdplayback.setregion_service
		 0x1d707    M   A   com.apple.systemstatus.activityattribution
		       0    M   D   com.apple.xpc.roleaccountd
		  0x2a03    M   A   com.apple.KernelManagementPingServer
		  0xa903    M   D   com.apple.proactive.SuggestionRequest.ps_unstructured_reminder_interaction_suggestions
		       0    M   D   com.apple.filesystems.localLiveFiles
		       0    M   D   com.apple.coreservices.sharedfilelistd.xpc
		 0x13403    M   A   com.apple.cfprefsd.daemon
		  0x1303    M   A   com.apple.logd.events
		       0    M   D   com.apple.devicemanagementclient.managedeventsd
		       0    M   D   com.apple.bosreporter
		 0x377a3    M   D   com.apple.wifianalyticsd.devicestore
		  0x9c03    M   A   com.apple.system.opendirectoryd.api
		 0x40deb    M   A   com.apple.LocalAuthentication.appassword
		       0    M   D   com.apple.avb.audio.configuration
		       0    M   D   com.apple.recoveryos-lockout-service
		 0x19f0b    M   A   com.apple.PerfPowerTelemetryClientRegistrationService
		 0x5408f    M   A   com.apple.spindump
		 0xcd04b    M   A   com.apple.captiveagent
		  0x5b03    M   A   com.apple.amfi.nsxpc
		 0x16d03    M   A   com.apple.biome.access.system
		  0x3203    M   A   com.apple.systemstats.analysis
		 0x17a23    M   A   com.apple.lsd.mapdb
		       0    M   D   com.apple.wpantund.xpc
		 0x7be53    M   D   com.apple.usernotifications.delegate.com.apple.osintelligence.notifications
		 0x19c6f    M   A   com.apple.secinitd.fileoperations
		       0    M   D   com.apple.netauth.sys.gui
		 0x36e13    M   A   com.apple.seld.aps
		  0x7303    M   D   com.apple.watchdogd.optin.registration
		 0x3ea03    M   D   com.apple.accessories.hid
		0x12afe7    M   D   com.apple.InstallProgress.xpc
		 0x80613    M   A   com.apple.ctkd.token-client
		       0    M   D   com.apple.diagnosticd
		  0xbc03    M   D   com.apple.bluetooth.BTPacketLogger.ios
		  0xef03    M   A   com.apple.wirelessproxd
		 0x37403    M   D   com.apple.SystemConfiguration.helper
		 0x1ef03    M   A   com.apple.triald.system.internal
		 0x11d03    M   A   com.apple.powerexperienced.powertargetcontrollerservice
		 0x26003    M   A   com.apple.suhelperd
		       0    M   D   com.apple.mobile.storage_mounter.xpc
		 0x1ad03    M   A   com.apple.coremedia.volumecontroller.xpc
		  0x9f03    M   D   com.apple.system.DirectoryService.membership_v1
		 0x11903    M   D   org.h5l.ntlm-service
		       0    M   D   com.apple.DASDelegateService
		 0x27303    M   A   com.apple.CodeSigningHelper
		       0    M   D   com.apple.oahd-root-helper
		  0x5c03    M   D   com.apple.amfi.xpc
		  0x2e03    M   D   com.apple.sysdiagnose.kernel.ipc
		 0x1cc03    M   A   com.apple.lsd.dissemination
		 0x3ab03    M   A   com.apple.OSIntelligence.lastlock
		  0x5a03    M   D   com.apple.powerd.lowpowermode
		  0x4003    M   A   com.apple.accessoryupdater.uarp.standaloneCommandListener
		  0xe503    M   D   com.apple.coremedia.endpointpicker.xpc
		  0x2703    M   A   com.apple.arcade.fpsd
		 0x1316b    M   D   com.apple.powerexperienced.powermitigationsmanager.service
		  0x6903    M   A   com.apple.metadata.mds.cachedelete
		       0    M   D   com.apple.dt.automationmode.reader
		       0    M   D   com.apple.dt.automationmode.writer
		 0x21003    M   A   com.apple.audio.isolated.historicalaudiod
		       0    M   D   com.apple.usernotifications.delegate.com.apple.TimeZoneUpdates.tzd
		 0x51c03    M   A   com.apple.applekeystored
		       0    M   D   com.apple.audio.isolated.micactivityd
		   0x60b    M   A   com.apple.resource_notify.host
		       0    M   D   com.apple.RosettaUpdateService
		 0x18603    M   A   com.apple.XprotectFramework.PluginService
		 0x181db    M   A   com.apple.GameController.gamecontrollerd.app
		  0x3a0f    M   A   com.apple.sandboxd
		  0x7503    M   A   com.apple.corespeech_launchagent.xpc
		       0    M   D   com.apple.gpumemd.source
		  0x3c03    M   A   com.apple.xpc.activity.control
		       0    M   D   com.apple.diagnosticextensions.osx.spotlight.helper
		 0x1c46f    M   A   com.apple.backupd.status.xpc
		       0    M   D   com.apple.metadata.mds.scan
		 0x2b953    M   A   com.apple.accessories.transport-server
		 0x1b003    M   A   com.apple.airportd
		 0x15843    M   A   com.apple.TMCacheDelete
		  0xc103    M   A   com.apple.coremedia.samplebufferconsumer.xpc
		  0xb603    M   D   com.apple.ExposureNotification
		       0    M   D   com.apple.DeviceRecoveryService
		  0x6703    M   A   com.apple.metadata.mds
		 0x45ba3    M   A   com.apple.installandsetup.systemmigrationd.Management
		       0    M   D   com.apple.relatived.tempest
		 0x42703    M   A   com.apple.LocalAuthentication.AuthenticationHintsProvider
		 0x39a03    M   A   com.apple.diagnosticpipeline.service
		 0xb60d3    M   A   com.apple.cvmsServ
		       0    M   D   com.apple.corercd
		       0    M   D   com.apple.system.hdiejectd.xpc
		0x14c563    M   A   com.apple.CryptoTokenKit.AuthenticationHintsProvider.daemon.libxpc
		 0x19a0f    M   A   com.apple.mDNSResponder.control
		       0    M   D   com.apple.ecosystem.daemon.unsupported-apps
		  0x8103    M   A   com.apple.coreduetd.people
		  0xb503    M   A   com.apple.BTAudioHALPlugin.xpc
		       0    M   D   com.apple.PerfPowerMetricMonitor.xpc
		 0x3b503    M   A   com.apple.searchparty.managedperipheral
		 0x3b903    M   A   com.apple.icloud.searchpartyd.finderstatemanager
		 0x15503    M   A   com.apple.BTAudioHALPluginAccessories
		 0x27f03    M   A   com.apple.WirelessCoexManager
		  0xe057    M   A   com.apple.modelmanager.simulator
		  0x8003    M   D   com.apple.InstallerProgress
		       0    M   D   com.apple.relatived.public
		 0x42e03    M   A   com.apple.CoreAuthentication.daemon.EndpointProvider
		       0    M   D   com.apple.uarppersonalization.btleserver
		 0x38603    M   A   com.apple.MobileSoftwareUpdate.CleanupPreparePathService
		       0    M   D   com.apple.pcapd-local
		 0x39703    M   A   com.apple.diagnosticpipeline.tasking.service
		       0    M   D   com.apple.cmio.VDCAssistant
		 0x10e03    M   A   com.apple.windowserver
		 0x29707    M   A   com.apple.cloudasset.cloudd.system
		  0x7603    M   A   com.apple.remoted
		 0x18a03    M   A   com.apple.lsd.trustedsignatures
		 0x1d60f    M   A   com.apple.OSIntelligence
		       0    M   D   com.apple.powerdatad
		       0    M   D   com.apple.unmountassistant.sysagent
		 0x28e03    M   A   com.apple.backupd-status
		 0x8c3cb    M   A   com.apple.cache_delete_orphan_dir_handler
		 0x87713    M   D   com.apple.ReportMemoryException
		 0x1fc1f    M   A   com.apple.powerui.smartChargeManager
		  0x7203    M   D   com.apple.warmd.server
		 0x9b803    M   A   com.apple.system_installd.CacheDelete
		  0x9803    M   A   com.apple.coreservices.launchservicesd
		       0    M   D   com.apple.security.agent.login
		 0x1ac0f    M   A   com.apple.audio.AudioSession
		  0x4c03    M   A   com.apple.SystemConfiguration.IPMonitorControl
		 0x9f603    M   A   com.apple.installandsetup.systemmigrationd.Progress
		       0    M   D   com.apple.avb.daemonconfig
		       0    M   D   com.apple.corestorage.corestoragehelperd
		  0x5703    M   A   com.apple.endpointsecurity.endpointsecurityd.xpc
		       0    M   D   com.apple.lskdd
		 0x13b03    M   A   com.apple.backboard.hid-services.xpc
		 0x13d03    M   A   com.apple.CoreDisplay.Notification
		  0xab03    M   A   com.apple.duetactivityscheduler
		 0x18903    M   A   com.apple.lsd.modifydb
		       0    M   D   com.apple.UNCUserNotification
		       0    M   D   com.apple.NetworkSharing
		 0x30f13    M   A   com.apple.seld.tsmmanager
		  0x9403    M   A   com.apple.locationd.simulation
		  0x8903    M   A   com.apple.locationd.desktop.registration
		       0    M   D   com.apple.ecosystem.processreporter
		 0x1ffdb    M   A   com.apple.backupd-helper.status
		 0x8f29b    M   A   com.apple.system_installd
		  0xc603    M   A   com.apple.cmio.registerassistantservice
		  0x8703    M   A   com.apple.timed.xpc
		       0    M   D   com.apple.AssetCacheManagerService
		       0    M   D   com.apple.cfnetwork.cfnetworkagent
		 0x2a703    M   A   com.apple.mediaexperience.endpoint.xpc
		 0x20103    M   A   com.apple.coremedia.routediscoverer.xpc
		 0x8a003    M   A   com.apple.installandsetup.systemmigrationd.MigrateFrom
		       0    M   D   com.apple.relatived.internal
		 0x2839f    M   A   com.apple.uarp.asset.personalization.complete
		 0x14a03    M   A   com.apple.aslmanager
		       0    M   D   com.apple.sysdiagnose.service.xpc
		 0x13903    M   A   com.apple.windowserver.active
		       0    M   D   com.apple.uninstalld
		  0xfc03    M   A   com.apple.distributed_notifications@0v3
		       0    M   D   com.apple.ContainerMigrationService
		  0x9503    M   A   com.apple.locationd.desktop.agent
		  0x6d03    M   A   com.apple.KernelExtensionServer
		  0x6f03    M   A   com.apple.DiskArbitration.diskarbitrationd
		 0x1c37b    M   A   com.apple.private.corewifi.user-agent-xpc
		       0    M   D   com.apple.metadata.mds.index
		  0xc003    M   D   com.apple.coremedia.bufferedairplayglobalroutingregistry.xpc
		  0xbf03    M   A   com.apple.coremedia.endpointremotecontrolsession.xpc
		       0    M   D   com.apple.kcproxy
		  0xae03    M   D   com.apple.corerepair.diagnostics-controller
		  0xc503    M   A   com.apple.cmio.system-extensions
		  0x3103    M   A   com.apple.FSEvents
		 0x21e03    M   A   com.apple.mDNSResponder_Helper
		 0x8840b    M   A   com.apple.coresymbolicationd
		  0x4703    M   A   com.apple.network.EAPOLController
		  0x4e03    M   A   com.apple.network.IPConfiguration
		  0x4f03    M   A   com.apple.SystemConfiguration.PPPController-priv
		 0x1dc03    M   A   com.apple.mobileassetd.v2
		 0x17b23    M   A   com.apple.mobileassetd.push-notifications
		 0x89e87    M   A   com.apple.installandsetup.systemmigrationd.Pairing
		 0x9f40f    M   A   com.apple.installandsetup.systemmigrationd.Debug
		  0x8303    M   A   com.apple.system.logger
		 0x51f03    M   A   com.apple.LocalAuthentication.aptouchid
		 0xbb103    U   A   com.apple.ak.aps
		       0    M   D   com.apple.MobileSoftwareUpdate.CryptegraftService
		       0    M   D   com.apple.iokit.ioserviceauthorized
		 0x8b36f    M   A   com.apple.deviceinterfaced.tadfu-transport-server
		 0x26b3b    M   A   com.apple.GameController.system-button-service
		  0x3903    M   D   com.apple.ReportCrash.DirectoryService
		 0x1bc03    M   A   com.apple.iohideventsystem
		 0x13e13    M   A   com.apple.SpatialConnect.host
		 0x18d0b    M   D   com.apple.OSIntelligence.charging
		  0x3d03    M   D   com.apple.system.Kernel[UNC]Notifications
		 0x11303    M   A   com.apple.tccd.system
		 0x26d03    M   A   com.apple.tzlink
		  0x2b0b    M   D   com.apple.taskgated
		  0x9303    M   D   com.apple.locationd.desktop.spi
		       0    M   D   com.apple.preferences.timezone.admintool
		  0xa503    M   A   com.apple.corespotlight.receiver.coreduet
		       0    M   D   com.apple.DeviceRecoveryEnvironmentService
		       0    M   D   com.apple.printtool.daemon
		 0x12a03    M   A   com.apple.powerexperienced.powermodes
		       0    M   D   com.apple.bridgeOSUpdateProxy
		 0x26803    M   A   com.apple.mobileactivationd
		  0x1603    M   D   com.apple.doubleagentd
		 0x605ab    M   A   com.apple.adid
		 0x2a003    M   A   com.apple.timesync.expositor
		  0xb303    M   A   com.apple.mobile.usermanagerd.xpc
		 0x3b13f    M   A   com.apple.modelcatalog.catalog
		 0x26787    M   D   com.apple.cmio.videodriverkithostextension
		 0x1358f    M   A   com.apple.analyticsd
		 0x21f03    M   A   com.apple.backupd.xpc
		 0x48ea3    M   A   com.apple.gamepolicyd.mobile-asset
		       0    M   D   com.apple.sessionlogoutd
		  0x4203    M   A   com.apple.MobileAccessoryUpdater
		  0xa803    M   D   com.apple.proactive.SuggestionRequest.cd_calendar_interaction_suggestions
		  0xc403    M   A   com.apple.coremedia.endpointstream.xpc
		 0x804cf    M   A   com.apple.ctkd.slot-client
		  0xb803    M   A   com.apple.server.bluetooth.le.pipe.xpc
		 0x1f103    M   A   com.apple.trial.system.status
		       0    M   D   com.apple.BlueTool
		 0x40c03    M   A   com.apple.OSASubmission.client
		  0x23db    M   A   com.apple.AssetCache.builtin
		       0    M   D   com.apple.AXMediaUtilitiesService
		0x154173    M   A   com.apple.AppStoreDaemon.StorePrivilegedTaskService
		       0    M   D   com.apple.mobile.NRDUpdated
		       0    M   D   com.apple.asr
		 0x4a53f    M   A   com.apple.gamepolicyd.app
		       0    M   D   com.apple.metadata.mds.spindump
		       0    M   D   com.apple.dt.xctestd.remote.target
		0x14c3ab    M   A   com.apple.CryptoTokenKit.IntermediateKey
		       0    M   D   com.apple.eapolcfg_auth
		  0x9203    M   A   com.apple.nesessionmanager
		       0    M   D   com.apple.swiftuitracingsupport.xpc
		 0x80713    M   A   com.apple.ctkd.slot-registry
		 0x22603    M   A   com.apple.nsurlsessiond
		       0    M   D   com.apple.misagent
		       0    M   D   com.apple.musicd
		  0xf703    M   A   com.apple.bsd.dirhelper
		  0x9b03    M   A   com.apple.system.opendirectoryd.libinfo
		       0    M   D   com.apple.cmio.iOSScreenCaptureAssistant
		       0    M   D   com.apple.internal.aupbregistrarservice
		 0x2a4b3    M   D   com.apple.timesync.ptp.manager
		  0x5d03    M   D   com.apple.amfi.lockdown
		  0xaf03    M   A   com.apple.distributed_notifications@1v3
		 0x28d03    M   A   com.apple.backupd.sandbox.xpc
		  0x2c03    M   A   com.apple.automountd
		 0x18003    M   A   com.apple.systemstatus
		  0x5903    M   A   com.apple.iokit.powerdxpc
		 0x5fe93    M   A   com.apple.siri.uaf.subscription.service
		  0xa703    M   D   com.apple.proactive.SuggestionRequest.ps_facetime_interaction_model
		  0x2603    M   A   com.apple.xpc.smd
		       0    M   D   com.apple.metadata.mds.index.xpc
		 0x53fe3    M   A   com.apple.bootinstalld
		 0xaf9ff    M   A   com.apple.AssetCacheLocatorService
		  0xe203    M   A   com.apple.continuitycaptureaudio.receiverhelper.xpc
		 0x3b703    M   D   com.apple.icloud.searchpartyd.accessorydiscoverymanager
		 0x3bc33    M   A   com.apple.icloud.searchpartyd.advertisementcache
		       0    M   D   com.apple.RemoteDesktop.PrivilegeProxy
		  0x7103    M   A   com.apple.metadata.mds.xpcs
		 0x25b03    M   A   com.apple.appleh16camerad
		 0x1bb27    M   A   com.apple.audio.voicetrigger.xpc
		 0x2bbeb    M   A   com.apple.security.cryptexd
		 0x53c5f    M   A   com.apple.applekeystored.notification
		 0x52103    M   A   com.apple.CoreAuthentication.daemon
		 0x3507b    M   A   com.apple.AssetCacheC.builtin
		 0x2124b    M   A   com.apple.symptoms.symptomsd.managed_events
		       0    M   D   com.apple.PlatformSSO.login.service-xpc
		 0x1e02f    M   A   com.apple.appinstalld
		 0x26c0f    M   D   com.apple.ManagedClient.agent
		 0x39403    M   A   com.apple.sysmond
		  0x7903    M   A   com.apple.remoted.virtualization
		       0    M   D   com.apple.touchbarserver.plugin
		       0    M   D   com.apple.security.authhost
		       0    M   D   com.apple.dt.xctestd.remote.runner
		       0    M   D   org.h5l.kdc
		  0x6c03    M   A   com.apple.kernelmanagerd.system-extensions
		 0x3efd3    M   D   com.apple.accessories.now-playing
		 0x1a807    M   A   com.apple.wifi-xpc
		 0x53a03    M   D   com.apple.DumpPanic.Accessory.PanicReceived
		  0x8e03    M   A   com.apple.nesessionmanager.content-filter
		 0x54f03    M   A   com.apple.audio.SystemSoundServer-OSX
		 0x1f003    M   A   com.apple.triald.system.cache-delete
		 0x33013    M   D   com.apple.wifivelocityd
		 0x2ec03    M   A   com.apple.icloud.searchpartyd.beaconmanager
		 0x3bae3    M   A   com.apple.searchparty.BeaconScanningSession
		       0    M   D   com.apple.familycontrols
		  0x2003    M   D   com.apple.gssd
		  0x1503    M   A   com.apple.logd
		 0x9f513    M   A   com.apple.installandsetup.systemmigrationd.Customize
		 0x2e343    M   A   com.apple.softwareupdated
		       0    M   D   com.apple.avb.audio.driver
		 0x12603    M   A   com.apple.runningboard
		       0    M   D   com.apple.erasecontentsettingshelperd
		 0x168a3    M   A   com.apple.biome.compute.publisher.service
		       0    M   D   com.apple.diskimagesiod.spb.xpc
		 0x59833    M   D   com.apple.OSIntelligence.battery
		       0    M   D   com.apple.oahd
		       0    M   D   com.apple.sysdiagnose_helper
		 0x24ecf    M   D   com.apple.cameracaptured
		 0x11603    M   A   com.apple.CoreServices.coreservicesd
		 0x3eb03    M   A   com.apple.accessories.externalaccessory-server
		 0x22c03    M   A   com.apple.audioanalyticsd
		 0x23e4b    M   D   com.apple.WirelessRadioManager
		 0x17e03    M   A   com.apple.mobileassetd.cache-delete
		 0x1df63    M   A   com.apple.aps.mobileassetd
		       0    M   D   com.apple.ocspd
		 0x52003    M   A   com.apple.LocalAuthentication.apctk
		  0x190f    M   D   com.apple.mbsystemadministration.override
		  0x6303    M   A   com.apple.mobile.softwareupdated
		 0x1e503    M   A   com.apple.symptom_analytics
		       0    M   D   com.apple.systempreferences.cacheAssistant
		 0x1b823    M   A   com.apple.authd
		 0x34733    M   D   com.apple.GameController.gamecontrollerd
		  0x7f03    M   A   com.apple.endpointsecurity.endpointsecurityd.mig
		       0    M   D   com.apple.gpumemd.client
		0x11d55b    M   A   com.apple.managedappdistributiond.xpc.agent
		       0    M   D   com.apple.touchbarserver.mig
		 0x1ca03    M   D   com.apple.lsd.diagnostics
		 0x1d173    M   D   com.apple.lsd.personaobserver
		       0    M   D   com.apple.mobile.storage_mounter_proxy
		 0x1eac3    M   A   com.apple.private.corewifi-xpc
		 0x1b103    M   A   com.apple.corewlan-xpc
		       0    M   D   com.apple.diagnosticextensions.osx.timemachine.helper
		  0xe103    M   A   com.apple.cmio.registerassistantservice.usernotification
		  0xe303    M   A   com.apple.cmio.registerassistantservice.system-extensions
		 0xa259f    M   A   com.apple.seeding.enrollment-helper
		 0x8498b    M   A   com.apple.wallpaper.export
		 0x27c03    M   A   com.apple.colorsync.displayservices
		  0x8603    M   A   com.apple.apsd
		 0x2b41b    M   D   com.apple.ldcm.ldcm-server
		 0x54b03    M   A   com.apple.MobileInstallationHelperService
		 0x2c533    M   D   com.apple.GameController.gamecontrollerd.agent
		       0    M   D   com.apple.DesktopServicesHelper
		 0x9f343    M   D   com.apple.nfcd
		       0    M   D   com.apple.griddatad.registration
		  0x7a03    M   A   com.apple.remoted.coredevice
		 0x52303    M   D   com.apple.AutoUnlock.System.AuthenticationHintsProvider
		       0    M   D   com.apple.loginwindow
		  0x9603    M   A   com.apple.locationd.desktop.synchronous
		       0    M   D   com.apple.startupdiskhelper
		       0    M   D   com.apple.ecosystem.rosetta
		  0xee03    M   D   com.apple.ULLAConcierge.xpc.diagnostics
		 0x3f4cf    M   D   com.apple.alf
		 0x1f673    M   A   com.apple.triald.system.from-agent
		 0x5450b    M   A   com.apple.appleneuralengine
		  0xf403    M   A   com.apple.revisiond.cache-delete
		 0x12c03    M   A   com.apple.powerexperienced.resourceusage
		  0x3503    M   A   com.apple.mediacontrol.xpc
		 0x1dd03    M   D   com.apple.mobileassetd
		  0x9a03    M   A   com.apple.opendirectoryd.osWatchdog
		  0xe903    M   A   com.apple.system.notification_center
		       0    M   D   com.apple.avb.acquiremode
		       0    M   D   com.apple.srp-mdns-proxy.proxy
		0x110f9b    M   A   com.apple.KernelManagementHelperServer
		 0x3cf2f    M   A   com.apple.countryd.update
		       0    M   D   com.apple.noticeboard.state
		       0    M   D   com.apple.touchbarserver.render
		 0x18b03    M   D   com.apple.lsd.plugin
		 0x37b8b    M   A   com.apple.iconservices
		 0x8c403    M   A   com.apple.deleted_helper
		 0x52203    M   A   com.apple.CryptoTokenKit.AuthenticationHintsProvider
		  0x5103    M   D   com.apple.accessoryupdater.observer
		  0x8203    M   A   com.apple.coreduetd.knowledge
		  0xf803    M   A   com.apple.powerlog.plxpclogger.xpc
		       0    M   D   com.apple.powerlogHelperd.XPCService.xpc
		  0xc703    M   A   com.apple.continuitycaptureaudio.providerhelper.xpc
		       0    M   D   com.apple.SecureNetworking.IPSec
		 0x1c0b7    M   A   com.apple.modelmanager
		       0    M   D   com.apple.familycontrols.authorizer
		  0x5503    M   A   com.apple.SystemConfiguration.configd.watchdog
		 0x36803    M   A   com.apple.wifianalyticsd
		  0x9d03    M   A   com.apple.private.opendirectoryd.rpc
		 0x3be73    M   A   com.apple.sumaccontroller
		 0x55197    M   A   com.apple.AssetCache.builtin.CacheDelete
		 0x41103    M   D   com.apple.mbsystemadministration
		       0    M   D   com.apple.siri.acousticsignature
		       0    M   D   com.apple.NetworkLinkConditioner
		 0x8a323    M   A   com.apple.nfcd.hwmanager
		       0    M   D   com.apple.ecosystem_analytics.rosetta_analysis
		       0    M   D   com.apple.sysdiagnose.CacheDelete
		 0x10803    M   A   com.apple.logd_helper
		       0    M   D   com.apple.appstored.xpc
		0x11f553    M   A   com.apple.remotemanagementd
		       0    M   D   com.apple.diskimagesiod.ram.xpc
		       0    M   D   com.apple.RemotePairTool
		 0x19903    M   A   com.apple.dnssd.service
		       0    M   D   com.apple.ecosystem.database
		 0x4a987    M   A   com.apple.fairplayd
		  0xba03    M   A   com.apple.server.bluetooth.classic.xpc
		  0xed03    M   A   com.apple.bluetooth.BTPacketLogger
		 0x3f023    M   A   com.apple.centaurid.xpc
		 0x29103    M   A   com.apple.icloud.findmydeviced
		 0x20f2b    M   A   com.apple.audio.isolated.historicalaudio.client.service
		 0x20003    M   A   com.apple.coremedia.routingcontext.xpc
		 0x2655b    M   D   com.apple.cmio.uvcassistantextension
		       0    M   D   com.apple.BTLELoggingManager.xpc
		 0x2f403    M   A   com.apple.systemadministration.writeconfig
		 0x5bcf3    M   A   com.apple.deviceinterfaced.device-interface-client
		 0x20803    M   A   com.apple.security.syspolicy.kext
		 0x3e0a3    M   A   com.apple.biometrickitd
		 0x18f4b    M   A   com.apple.hidpreferenceshelper
		  0x3803    M   D   com.apple.lockd
		  0xf303    M   D   com.apple.system.libinfo.muser
		  0x2d03    M   A   com.apple.xpc.activity.unmanaged
		 0x29813    M   A   com.apple.cloudd.system.cache-delete
		 0xa7c03    M   A   com.apple.FileCoordination
		 0x23b03    M   D   com.apple.mdmclient.daemon
		 0x1ec03    M   A   com.apple.trustdFileHelper
		  0xe603    M   A   com.apple.coremedia.endpointplaybacksession.xpc
		       0    M   D   com.apple.filesystems.userfsd
		       0    M   D   com.apple.DeviceRecoveryOverrideService
		       0    M   D   com.apple.storagede.helper
		       0    M   D   com.apple.handwritingd.pksettings
		  0xb203    M   A   com.apple.revisiond
		 0x11c13    M   A   com.apple.powerexperienced.powermodesservice
		  0x3603    M   A   com.apple.mediaremoted.xpc
		       0    M   D   com.apple.taskgated.helper
		  0x4903    M   A   com.apple.SystemConfiguration.PPPController
		 0x25c63    M   A   com.apple.GameController.gamecontrollerd.fastpathproxy
		 0x2f803    M   A   com.apple.symptom_diagnostics
		  0x7703    M   D   com.apple.remoted.watchdog
		 0x6b71b    M   D   com.apple.uninstall.service
		       0    M   D   com.apple.system.hdiejectd
		 0x1d873    M   A   com.apple.systemstatus.publisher
		       0    M   D   com.apple.appleseed.fbahelperd
		 0x15f03    M   A   com.apple.powerui.bdcdata
		 0x15c1f    M   D   com.apple.usernotifications.delegate.com.apple.powerui.lowpowermode
		  0xf903    M   A   com.apple.powerlog_mover
		 0x6f73b    M   A   com.apple.fairplayd.xpc
		 0x91b57    M   A   com.apple.AssetCacheTetheratorService
		 0x54423    M   A   com.apple.appleneuralengine.private
		 0x245cf    M   A   com.apple.findmy.findmybeaconingd.push
		  0x4303    M   A   com.apple.uarpassetmanager.uarp
		 0x29003    M   A   com.apple.icloud.findmydeviced.ua-services
		 0x2994b    M   A   com.apple.usymptomsd
		 0x2778b    M   A   com.apple.GameController.gamecontrollerd.haptics
		  0xf203    M   A   com.apple.mobile.keybagd.UserManager.xpc
		 0x42d07    M   D   com.apple.ManagedClient.mechanism
		 0x1cd03    M   A   com.apple.lsd.advertisingidentifiers
		       0    M   D   com.apple.system.DirectoryService.legacy
		       0    M   D   com.apple.afpfs_afpLoad
		 0x1b923    M   A   com.apple.secinitd
		 0x21cff    M   A   com.apple.backupd
		 0x4a657    M   A   com.apple.gamepolicyd.app.privileged
		 0x38f03    M   A   com.apple.osanalytics.osanalyticshelper
		       0    M   D   org.h5l.kcm
		 0x9b503    M   A   com.apple.installd
		       0    M   D   com.apple.ReportSystemMemory
		  0x7403    M   D   com.apple.unblock
		  0xc203    M   A   com.apple.coremedia.endpointmanager.xpc
		  0x8d03    M   A   com.apple.nesessionmanager.flow-divert-token
		  0x8c03    M   A   com.apple.nesessionmanager.system-extensions
		  0xeb03    M   D   com.apple.server.bluetooth.bbprovider.xpc
		  0xf003    M   D   com.apple.usernotifications.delegate.com.apple.ExposureNotification.UserNotification
		 0x3f203    M   A   com.apple.ALF.ApplicationFirewall.message
		       0    M   D   com.apple.usbaudiod
		 0xa8d4b    M   D   com.apple.managedconfiguration.teslad
		 0x2ee03    M   A   com.apple.icloud.searchpartyd.pairingmanager
		 0x2eb03    M   A   com.apple.searchparty.BeaconKeyService
		 0x2ea03    M   A   com.apple.icloud.searchpartyd.scheduler
		 0x2a903    M   A   com.apple.coremedia.endpointuiagent.xpc
		  0x4803    M   A   com.apple.networking.captivenetworksupport
		  0x4603    M   A   com.apple.SystemConfiguration.configd
		  0x1203    M   A   com.apple.logd.watchdog
		 0xbaa23    M   A   com.apple.ak.auth.xpc
		  0x8503    M   A   com.apple.system.DirectoryService.libinfo_v1
		  0x2f03    M   A   com.apple.MobileFileIntegrity
		 0x1280b    M   A   com.apple.runningboard.resource_notify
		       0    M   D   com.apple.VDCAssistant.control
		0x10c903    M   A   com.apple.remotemanagementd.store
		 0x4b03f    M   A   com.apple.gamepolicyd.tool.privileged
		 0x34e83    M   A   com.apple.rtcreportingd
		  0x2403    M   A   com.apple.tailspind.ktrace_background
		 0xc4a13    M   A   com.apple.findmymacd
		 0x2c4a3    M   A   com.apple.storagekitd
		  0x4403    M   A   com.apple.uarpassetmanager.settings
		 0x30103    M   A   com.apple.wifip2pd
		 0x1215f    M   D   com.apple.audio.coreaudiod
		 0x12203    M   A   com.apple.audio.driver-registrar
		       0    M   D   com.apple.mobilegestalt.xpc
		 0xc2c03    M   A   com.apple.ak.anisette.xpc
		 0x8a103    M   A   com.apple.installandsetup.systemmigrationd.ODUtils
		       0    M   D   com.apple.RFBEventHelper
		 0x12e03    M   A   com.apple.security.syspolicy.exec
		 0x2f63b    M   A   com.apple.GameController.gamecontrollerd.driver
		       0    M   D   com.apple.LocalAuthentication.userauthd
		  0x5e03    M   A   com.apple.remoted.control
		       0    M   D   com.apple.diskimagesiod.rootcopy.xpc
		       0    M   D   com.apple.touchbarserver
		 0xfc107    M   D   com.apple.mbusertrampoline
		 0x2782b    M   D   com.apple.aps.mdmclient.daemon.push.development
		 0x1c82b    M   A   com.apple.eligibilityd
		 0x42003    M   A   com.apple.fskit.fskit_helper
		 0x1bd47    M   A   com.apple.mDNSResponder.log_utility
		       0    M   D   com.apple.InstallerDiagnostics.installerdiagd
		  0x5403    M   A   com.apple.MobileAccessoryUpdater.defaultClient
		 0x15e03    M   D   com.apple.usernotifications.delegate.com.apple.powerui.smartcharging
		       0    M   D   com.apple.powerlogd.XPCService.xpc
		  0xb903    M   A   com.apple.bluetooth.cloudkit.xpc
		  0xb703    M   A   com.apple.bluetooth.xpc
		  0xad03    M   A   com.apple.corerepair
		  0xff03    M   A   com.apple.corerepair.intentControl
		 0x27403    M   A   com.apple.findmy.LocalBeaconing
		 0x2969b    M   A   com.apple.icloud.findmydeviced.aps-production
		  0xfd03    M   D   com.apple.iokit.scsid
		       0    M   D   com.apple.BluetoothUIService
		 0x12947    M   A   com.apple.containermanagerd.system
		 0x12403    M   A   com.apple.containermanagerd
		 0x40fb3    M   A   com.apple.LocalAuthentication.apd
		       0    M   D   com.apple.BTLEAudioController.xpc
		 0x1b453    M   A   com.apple.security.syspolicy
		 0x1c903    M   A   com.apple.lsd.open
		  0xe803    M   A   com.apple.backlightd
		0x10c63b    M   D   com.apple.aps.remotemanagementd.http.apns-dev
		 0x23d03    M   D   com.apple.mdmclient.daemon.unrestricted
		  0x5803    M   A   com.apple.PowerManagement.control
		  0x5203    M   A   com.apple.accessoryupdater.uarp
		       0    M   D   com.apple.security.authtrampoline
		  0xa603    M   D   com.apple.proactive.SuggestionRequest.ps_facetime_fallback_interaction_model
		 0x1b273    M   A   com.apple.private.corewifi.unrestricted-xpc
		 0x480d3    M   A   com.apple.fpsd
		  0xbb03    M   A   com.apple.server.bluetooth.le.att.xpc
		 0x1f7d7    M   A   com.apple.aps.system.triald
		       0    M   D   com.apple.handwritingd.remoterecognition
		       0    M   D   com.apple.handwritingd.pkanalytics
		 0xa3f1b    M   A   com.apple.nearbyd.xpc.nearbyinteraction
		 0x29203    M   A   com.apple.icloud.findmydeviced.aps-demo
		 0x120b7    M   A   com.apple.audio.audiohald
		 0x53dcf    M   A   com.apple.OSASyncProxy.client
		 0x1af13    M   D   com.apple.mediaexperience.xctest.xpc
		       0    M   D   com.apple.doubleagentd.ctl
		  0x5603    M   A   com.apple.endpointsecurity.system-extensions
		  0x8803    M   A   com.apple.SecurityServer
		 0x39903    M   A   com.apple.symptomsd-diag.CacheDelete
		 0x1ce03    M   A   com.apple.lsd.encryption
		 0x23693    M   D   com.apple.aps.mdmclient.daemon.dep.push.production
		       0    M   D   com.apple.ecosystem.daemon.supportedrosettausage
		       0    M   D   com.apple.ecosystem.deprecationwarning
		 0x42a03    M   A   com.apple.GSSCred
		  0xa403    M   D   com.apple.proactive.SuggestionRequest.ps_unstructured_calendar_interaction_suggestions
		 0x1aa03    M   A   com.apple.wifi.useragent
		       0    M   D   com.apple.TrustedAccessory.XPC
		 0x3d223    M   A   com.apple.storagekitd.dm
		 0x2ed03    M   D   com.apple.icloud.searchpartyd.aps
		 0x86af3    M   A   com.apple.nearbyd.xpc.nearbyinteraction.observer
		       0    M   D   com.apple.storereceiptinstaller
		       0    M   D   com.apple.private.alloy.timezonesync-idswake
		  0x4d03    M   A   com.apple.SystemConfiguration.NetworkCategoryManager
		 0x2a59b    M   A   com.apple.audio.AudioComponentRegistrar
		  0x8403    M   A   com.apple.coreduetd.context
		       0    M   D   com.apple.relatived.status
		 0x1f94b    M   A   com.apple.uarp.endpoint.control
		0x12ab2f    M   A   com.apple.AppStoreDaemon.StorePrivilegedODRService
		 0x1784b    M   A   com.apple.backgroundtaskmanagement.responses
		  0x6a03    M   A   com.apple.iconservices.store
		       0    M   D   com.apple.netauth.sys.auth
		 0x21403    M   A   com.apple.cloudd.system
		  0x7803    M   A   com.apple.remoted.compute-platform
		  0xf503    M   A   com.apple.logind
		       0    M   D   com.apple.AttentionAwareness
		       0    M   D   com.apple.alwaysonexclaves
		       0    M   D   com.apple.diskimagesiod.xpc
		       0    M   D   com.apple.DataDetectorsSourceAccess
		  0xe403    M   A   com.apple.AirPlayXPCHelper
		 0x26403    M   A   com.apple.aneuserd
		 0x12b03    M   D   com.apple.powerexperienced.powertargetcontroller
		 0x25d13    M   D   com.apple.inboxupdaterd
		 0x2cc13    M   A   com.apple.securityd.systemkeychain
		 0x193e7    M   A   com.apple.audio.orchestrator.registrar.service
		 0x2bce3    M   A   com.apple.security.cryptex.xpc
		  0x1403    M   A   com.apple.logd.cachedelete
		  0x6103    M   D   com.apple.mobile.keybagd.mach
		 0x29b0b    M   A   com.apple.networkd_privileged
		       0    M   D   com.apple.ecosystem.notifications
		 0x16603    M   A   com.apple.triald.system.namespace-management
		  0x1803    M   A   com.apple.logd.realtime
		 0xa077b    M   A   com.apple.installandsetup.systemmigrationd.SelectSource
		  0x6003    M   A   com.apple.mobile.keybagd.xpc
		       0    M   D   com.apple.fontmover
		 0x35a03    M   A   com.apple.uarp.endpoint.transport
		 0x35803    M   A   com.apple.coreservices.appleevents
		 0x13003    M   A   com.apple.backgroundtaskmanagement
		 0x13a03    M   D   com.apple.CoreDisplay.master
		 0x13c03    M   A   com.apple.windowserver.watchdog
		 0x1d033    M   A   com.apple.security.translocation
		       0    M   D   com.apple.thermald
		 0xa7e3f    M   A   com.apple.ProgressReporting
		 0x2fc47    M   A   com.apple.osanalytics.diagnosticmonitor
		 0x23c03    M   D   com.apple.aps.mdmclient.daemon.push.production
		 0x3e403    M   D   com.apple.corecaptured
		       0    M   D   com.apple.TrustEvaluationAgent
		       0    M   D   com.apple.afpfs_checkafp
		  0x8a03    M   A   com.apple.locationd.routine
		 0x59457    M   A   com.apple.tailspind
		  0x5303    M   A   com.apple.accessoryupdater.launchauhelper
		 0x1a903    M   A   com.apple.private.corewifi.readonly-xpc
		  0x2203    M   A   com.apple.unfreed
		 0x30c4b    M   A   com.apple.mmaintenanced
		 0x2a803    M   A   com.apple.coremedia.systemcontroller.xpc
		  0x4b03    M   A   com.apple.SystemConfiguration.DNSConfiguration
		 0x28b03    M   A   com.apple.sysextd
		  0x9e03    M   A   com.apple.system.opendirectoryd.membership
		       0    M   D   com.apple.avb.audio.driver2
		       0    M   D   com.apple.findmymacmessenger
		0x1100b7    M   D   com.apple.aps.ManagedClient.enroll
		       0    M   D   com.apple.pcapd-traceroute
		 0x40757    M   A   com.apple.libquitd
		 0x1ee53    M   A   com.apple.biome.compute.source
		0x10c7c7    M   D   com.apple.aps.remotemanagementd.http.apns-prod
		       0    M   D   com.apple.filesystems.userfs_helper
		 0x2ba03    M   A   com.apple.accessories.connection-info-server
		  0xe703    M   A   com.apple.coremedia.endpoint.xpc
		0x115923    M   A   com.apple.fairplaydeviceidentityd
		  0xcd13    M   A   com.apple.trustd
		 0x1ae13    M   A   com.apple.airplay.agent.services
		  0x4a03    M   A   com.apple.SystemConfiguration.NetworkInformation
		       0    M   D   com.apple.audio.isolated.micacticty.client.service
		 0x2e087    M   A   com.apple.softwareupdated.OSUpdate
		 0x1950b    M   D   com.apple.AmbientDisplayAgent
		 0x78e0b    M   A   com.apple.MobileAsset.ManifestStorageService
		 0x2a18f    M   D   com.apple.timesync.manager
		 0x53e03    M   A   com.apple.spinreporterd
		 0x91dab    M   A   com.apple.CrashReporterSupportHelper
		 0x39803    M   A   com.apple.aps.diagnosticpipeline.tasking
		 0x3b03f    M   D   com.apple.modelcatalog.subscriptions
		 0x1cf03    M   D   com.apple.lsd.extensions
		 0x11013    M   A   com.apple.analyticsd.messagetracer
		 0x22003    M   A   com.apple.backupd.session.xpc
		 0x33987    M   D   com.apple.efilogin-helper
		 0x8d803    M   A   com.apple.installd.CacheDelete
		       0    M   D   com.apple.diskimagesiod.cachedelete
		  0x4103    M   A   com.apple.uarppersonalization
		 0x1a793    M   A   com.apple.wifi.sharekit
		0x115fe3    M   A   com.apple.installcoordinationd
		  0xec03    M   D   com.apple.server.bluetooth
		  0xf103    M   A   com.apple.server.bluetooth.general.xpc
		  0x280f    M   A   com.apple.mmaintenanced.server
		  0xfe03    M   A   com.apple.corerepair.preflightControl
		       0    M   D   com.apple.usernotifications.delegate.com.apple.wifivelocityd.usernotification
		 0x3b603    M   A   com.apple.searchparty.ObservationStoreService
		  0x6803    M   A   com.apple.metadata.mds.legacy
		 0x217bf    M   A   com.apple.icloud.findmydeviced.aps-development
		  0x1703    M   A   com.apple.logd.admin
	}

	task-special ports = {
			  0x1e03 4       bootstrap  com.apple.xpc.launchd.domain.system
			  0x2b0b 9          access  com.apple.taskgated
	}
	attractive services = {
		com.apple.MessagesBlastDoorService
		com.apple.IDSBlastDoorService
	}

	disabled services = {
		"com.apple.ftpd" => disabled
		"com.apple.mdmclient.daemon.runatboot" => disabled
	}

	properties = uncorked | audit check done | bootcache hack
}
% launchctl list
PID	Status	Label
-	0	com.apple.SafariHistoryServiceAgent
-	0	com.apple.progressd
-	0	com.apple.enhancedloggingd
1524	0	com.apple.cloudphotod
1228	0	com.apple.MENotificationService
1468	0	com.apple.Finder
1159	0	com.apple.homed
1211	0	com.apple.dataaccess.dataaccessd
-	0	com.apple.quicklook
-	0	com.apple.parentalcontrols.check
1192	0	com.apple.mediaremoteagent
1143	0	com.apple.FontWorker
1358	0	com.apple.bird
-	0	com.apple.amp.mediasharingd
1529	0	com.apple.knowledgeconstructiond
1388	0	com.apple.inputanalyticsd
-	0	com.apple.familycontrols.useragent
-	0	com.apple.AssetCache.agent
1223	0	com.apple.GameController.gamecontrolleragentd
-	0	com.apple.universalaccessAuthWarn
-	0	com.apple.UserPictureSyncAgent
1049	0	com.apple.nsurlsessiond
-	0	com.apple.devicecheckd
-	0	com.apple.syncservices.uihandler
1071	0	com.apple.iconservices.iconservicesagent
1108	0	com.apple.diagnosticextensionsd
1512	0	com.apple.intelligenceplatformd
1100	0	com.apple.SafariBookmarksSyncAgent
1175	0	com.apple.managedcorespotlightd.AB5AF177-5A15-45EF-3A31-56A002BD6FFA
-	0	com.apple.cmio.LaunchCMIOUserExtensionsAgent
-	0	com.apple.LinkedNotesUIService
1383	0	com.apple.ndoagent
1319	0	com.apple.wallpaper.agent
-	0	com.apple.bookassetd
-	0	com.apple.ManagedClientAgent.agent
1514	0	application.com.apple.Terminal.1152921500311914148.1152921500311914153
1231	0	com.apple.localizationswitcherd
-	0	com.apple.screensharing.agent
1453	0	com.apple.commerce
-	0	com.apple.AddressBook.SourceSync
-	0	com.apple.installerauthagent
-	0	com.apple.appleaccounttransparencyd
-	0	com.apple.languageassetd
-	0	com.apple.familynotificationd
1114	0	com.apple.ManagedSettingsAgent
1462	0	com.apple.photolibraryd
-	0	com.apple.xpc.otherbsd
-	0	com.apple.sysdiagnose_agent
1195	0	com.apple.ThreadCommissionerService
1528	0	com.apple.tipsd
1162	0	com.apple.stickersd
-	0	com.apple.bluetoothuserd
-	0	com.apple.timezoneupdates.tznotify
1487	0	com.apple.TextInputMenuAgent
-	0	com.apple.bluetoothUIServer
-	0	com.apple.accessibility.LiveTranscriptionAgent
-	0	com.apple.assistant_service
1046	0	com.apple.CommCenter
1000	0	com.apple.trustd.agent
-	0	com.apple.MailServiceAgent
-	0	com.apple.mdworker.mail
-	0	com.apple.appkit.xpc.ColorSampler
996	0	com.apple.cfprefsd.xpc.agent
-	0	com.apple.coreimportd
-	0	com.apple.CoreDevice.remotepairingd
-	0	com.apple.TrustedPeersHelper
-	0	com.apple.cvmsCompAgent3600_arm64_1
-	0	com.apple.DataDetectorsLocalSources
-	0	com.apple.unmountassistant.useragent
-	0	com.apple.facetimemessagestored
-	0	com.apple.AutoFillPanel
1209	0	com.apple.peopled
-	0	com.apple.remotecompositorclientd
-	0	com.apple.PosterBoard
1082	0	com.apple.replicatord
1436	0	com.apple.keyboardservicesd
1218	0	com.apple.accessibility.axassetsd
1257	0	com.apple.quicklook.ThumbnailsAgent
1544	0	com.apple.Safari.PasswordBreachAgent
-	0	com.apple.csuseragent
-	0	com.apple.asktod
1069	0	com.apple.WindowManager.agent
1035	0	com.apple.ContextStoreAgent
-	0	com.apple.AOSPushRelay
-	0	com.apple.accessibility.AXVisualSupportAgent
-	0	com.apple.ManagedClientAgent.enrollagent
-	0	com.apple.xpc.loginitemregisterd
1537	0	com.apple.webprivacyd
1435	0	com.apple.applespell
-	0	com.apple.coreservices.UASharedPasteboardProgressUI
-	0	com.apple.uarppersonalizationd
-	0	com.apple.screensharing.menuextra
-	0	com.apple.warmd_agent
1222	0	com.apple.voicebankingd
-	0	com.apple.gamesaved
-	0	com.apple.universalaccesscontrol
1554	0	com.apple.Safari.SafeBrowsing.Service
-	0	com.apple.notes.exchangenotesd
-	0	com.apple.findmymacmessenger
-	0	com.apple.FilesystemUI
-	0	com.apple.maps.destinationd
1120	0	com.apple.ScreenTimeAgent
-	0	com.apple.pluginkit.pkreporter
-	0	com.apple.arkitd
-	0	com.apple.systemprofiler
-	0	com.apple.homeenergyd
1103	0	com.apple.cloudd
-	0	com.apple.noticeboard.agent
-	0	com.apple.UserNotificationCenterAgent
1116	0	com.apple.cmfsyncagent
-	0	com.apple.dt.CommandLineTools.installondemand
-	0	com.apple.ATS.FontValidator
1254	0	com.apple.diagnostics_agent
-	0	com.apple.appleseed.seedusaged
-	0	com.apple.LocalAuthentication.UIAgent
1527	0	com.apple.ap.adprivacyd
-	0	com.apple.callhistoryd
1290	0	com.apple.ap.promotedcontentd
1047	0	com.apple.apfsuseragent
1638	0	com.apple.intelligencetasksd
1110	0	com.apple.networkserviceproxy
1034	0	com.apple.controlcenter
1576	0	com.apple.contacts.postersyncd
-	0	com.apple.AMPLibraryAgent
-	0	com.openssh.ssh-agent
-	0	com.apple.amsondevicestoraged
-	0	com.apple.tonelibraryd
-	0	com.apple.CloudPhotosConfiguration
-	0	com.apple.security.KeychainStasher
1187	0	com.apple.ctcategories.service
1124	0	com.apple.ctkd
-	0	com.apple.package-script-service
1058	0	com.apple.secinitd
-	0	com.apple.speech.speechsynthesisd.x86_64
-	0	com.apple.mediacontinuityd
1166	0	com.apple.contacts.donation-agent
-	0	com.apple.ServicesUIAgent
1546	0	com.apple.synapse.contentlinkingd
1494	0	com.apple.XprotectFramework.PluginService
-	0	com.apple.ctkbind
-	0	com.apple.mediastream.mstreamd
-	0	com.apple.alf.useragent
1533	0	application.com.apple.Safari.90660.91544
-	0	com.apple.SiriTTSTrainingAgent
1097	0	com.apple.triald
1060	0	com.apple.tccd
-	0	com.apple.nexusd
1111	0	com.apple.StatusKitAgent
1214	0	com.apple.diagnosticspushd
1078	0	com.apple.replayd
1315	0	com.apple.coreservices.uiagent
1105	0	com.apple.icloud.searchpartyuseragent
1055	0	com.apple.AccessibilityVisualsAgent
-	0	com.apple.installd.user
-	0	com.apple.privatecloudcomputed
1130	0	com.apple.textunderstandingd
1080	0	com.apple.liveactivitiesd
1364	0	com.apple.akd
1498	0	com.apple.CallHistoryPluginHelper
1144	0	com.apple.jetpackassetd
1391	0	com.apple.homeeventsd
-	0	com.apple.GamePolicyAgent
-	0	com.apple.mbproximityhelper
1168	0	com.apple.appplaceholdersyncd
-	0	com.apple.storeaccountd
-	0	com.apple.AddressBook.AssistantService
-	0	com.apple.PIPAgent
1037	0	com.apple.cmio.ContinuityCaptureAgent
-	0	com.apple.mbfloagent
-	0	com.apple.searchtoold
-	0	com.apple.printtool.agent
-	0	com.apple.callintelligenced
1154	0	com.apple.askpermissiond
-	0	com.apple.ssinvitationagent
-	0	com.apple.webinspectord
1412	0	com.apple.avatarsd
-	0	com.apple.speech.synthesisserver
1101	0	com.apple.FeatureAccessAgent
-	0	com.apple.storeuid
-	0	com.apple.rcd
-	0	com.apple.printuitool.agent
-	0	com.apple.NVMeAgent
-	0	com.apple.speech.speechdatainstallerd
-	0	com.apple.AOSHeartbeat
1377	0	com.apple.CryptoTokenKit.ahp.agent
1536	0	com.apple.SafariNotificationAgent
-	0	com.apple.coredatad
1590	0	com.apple.remindd
-	0	com.apple.appsleep
1041	0	com.apple.duetexpertd
1191	0	com.apple.coreservices.useractivityd
-	0	com.apple.screencaptureui.agent
-	0	com.apple.cvmsCompAgent3600_x86_64_1
-	0	com.apple.netauth.user.auth
1141	0	com.apple.ViewBridgeAuxiliary
-	0	com.apple.mbbackgrounduseragent
-	0	com.apple.cvmsCompAgent_x86_64
998	0	com.apple.lsd
1173	0	com.apple.siri.context.service
-	0	com.apple.fskit.fskit_agent
997	0	com.apple.pluginkit.pkd
-	0	com.apple.CharacterPicker.RemoteGenerationViewService
-	0	com.apple.security.XPCTimeStampingService
-	0	com.apple.webkit.webpushd
1526	0	com.apple.weatherd
1115	0	com.apple.cache_delete
-	0	com.apple.symptomsd-diag.agent
1474	0	com.apple.AMPDeviceDiscoveryAgent
-	0	com.apple.accessibility.dfrhud
1193	0	com.apple.CallHistorySyncHelper
-	0	com.apple.colorsync.useragent
1401	0	com.apple.analyticsagent
1134	0	com.apple.appleaccountd
1127	0	com.apple.parsecd
-	0	com.apple.mlruntimed
1465	0	com.apple.Dock.agent
1610	0	com.apple.parsec-fbf
1402	0	com.apple.dmd
1113	0	com.apple.transparencyd
-	0	com.apple.usbnotificationagent
1186	0	com.apple.AppSSOAgent
-	0	com.apple.mbuseragent
-	0	com.apple.security.cloudkeychainproxy3
1032	0	com.apple.UserEventAgent-Aqua
1133	0	com.apple.followupd
1086	0	com.apple.identityservicesd
1070	0	com.apple.telephonyutilities.callservicesd
-	0	com.apple.DwellControl
1148	0	com.apple.generativeexperiencesd
1530	0	com.apple.ScreenTimeSettingsAgent
-	0	com.apple.XProtect.agent.scan
-	0	com.apple.storekitagent
1507	0	com.apple.security.DiskUnmountWatcher
1059	0	com.apple.CoreLocationAgent
-	0	com.apple.StorageManagement.Service
-	0	com.apple.securemessagingagent
-	0	com.apple.SecureBackupDaemon
-	0	com.apple.security.agent
1229	0	com.apple.backgroundtaskmanagement.agent
-	0	com.apple.intelligenceflowd
-	0	com.apple.icloudwebd
-	0	com.apple.businessservicesd
-	0	com.apple.cfnetwork.AuthBrokerAgent
-	0	com.apple.feedbackd
-	0	com.apple.storedownloadd
-	0	com.apple.SpacesTouchBarAgent.app
1074	0	com.apple.BTServer.cloudpairing
-	0	com.apple.managedcorespotlightd
1119	0	com.apple.coreservices.sharedfilelistd
1042	0	com.apple.pboard
-	0	com.apple.nowplayingtouchui
1491	0	com.apple.MobileAccessoryUpdater.fudHelperAgent
-	0	com.apple.reversetemplated
-	0	com.apple.BTServer.le.agent
-	0	com.apple.AskPermissionUI
-	0	com.apple.thermaltrap
1051	0	com.apple.rapportd
1317	0	com.apple.SoftwareUpdateNotificationManager
-	0	com.apple.DistributionKit.DistributionHelper
-	0	com.apple.accounts.dom
1386	0	com.apple.TextInputUI.xpc.CursorUIViewService
-	0	com.apple.metadata.mdflagwriter
1451	0	com.apple.DictionaryServiceHelper
-	0	com.apple.mdworker.shared
-	0	com.apple.mdworker.single.x86_64
-	0	com.apple.usermanagerhelper
-	0	com.apple.installandsetup.migrationhelper.user
1044	0	com.apple.containermanagerd
1118	0	com.apple.imdpersistence.IMDPersistenceAgent
-	0	com.apple.TrustEvaluationAgent
-	0	com.apple.Notes.datastore
1608	0	com.apple.mlhostd
-	0	com.apple.preference.displays.MirrorDisplays
-	0	com.apple.IOUIAgent
1139	0	com.apple.neagent.878568F8-CCE5-4157-8315-22F20DC8FB0A
-	0	com.apple.previewshellapp
-	0	com.apple.managedappdistributionagent
1076	0	com.apple.accountsd
1138	0	com.apple.cdpd
1054	0	com.apple.routined
1057	0	com.apple.siriactionsd
-	0	com.apple.KeyboardAccessAgent
-	0	com.apple.ecosystemagent
1045	0	com.apple.BiomeAgent
-	0	com.apple.storelegacy
-	0	com.apple.OSDUIHelper
1077	0	com.apple.audio.AudioComponentRegistrar
1416	0	com.apple.AssetCacheLocatorService
-	0	com.apple.DiagnosticsReporter
-	0	com.apple.lockoutagent
-	0	com.apple.videosubscriptionsd
1219	0	com.apple.pbs
-	0	com.apple.calendar.CalendarAgentBookmarkMigrationService
1182	0	com.apple.notificationcenterui.agent
-	0	com.apple.protectedcloudstorage.protectedcloudkeysyncing
1482	0	com.apple.imklaunchagent
1094	0	com.apple.FileProvider
1122	0	com.apple.imcore.imtransferagent
1075	0	com.apple.mobiletimerd
-	0	com.apple.btsa
1484	0	com.apple.icdd
-	0	com.apple.ckdiscretionaryd
-	0	com.apple.EscrowSecurityAlert
1226	0	com.apple.MTLAssetUpgraderD
-	0	com.apple.ptpcamerad
-	0	com.apple.metadata.mdwrite
-	0	com.apple.loginwindow.LWWeeklyMessageTracer
-	0	com.apple.dt.previewsviewservice
-	0	com.apple.spotlightknowledged
-	0	com.apple.securityuploadd
1318	0	com.apple.lockdownmoded
-	0	com.apple.companiond
-	0	com.apple.RapportUIAgent
1098	0	com.apple.siriknowledged
-	0	com.apple.powerchime
1320	0	com.apple.sharingd
-	0	com.apple.seserviced
1048	0	com.apple.mobilerepaird
-	0	com.apple.iCloudUserNotificationsd
-	0	com.apple.metrickitd
-	0	com.apple.storeassetd
1126	0	com.apple.familycircled
-	0	com.apple.filevaultd
-	0	com.apple.FontRegistryUIAgent
-	0	com.apple.RemoteManagementAgent
-	0	com.apple.sportsd
1387	0	com.apple.TextInputSwitcher
1073	0	com.apple.intelligentroutingd
1595	0	com.apple.AMPArtworkAgent
1085	0	com.apple.imagent
-	0	com.apple.sidecar-relay
-	0	com.apple.cloudsettingssyncagent
1125	0	com.apple.assistant_cdmd
1204	0	com.apple.photoanalysisd
-	0	com.apple.syncservices.SyncServer
-	0	com.apple.imautomatichistorydeletionagent
1466	0	com.apple.SystemUIServer.agent
-	0	com.apple.PackageUIKit.InstallStatus
1068	0	com.apple.talagent
1510	0	com.apple.suggestd
-	0	com.apple.navd
-	0	com.apple.appleidsetupd
-	0	com.apple.RemoteDesktop.agent
1400	0	com.apple.iCloudNotificationAgent
1155	0	com.apple.amsaccountsd
-	0	com.apple.VoiceOver
1606	0	com.apple.Maps.mapssyncd
1407	0	com.apple.swtransparencyd
-	0	com.apple.gputoolsserviced
1067	0	com.apple.usernotificationsd
-	0	com.apple.FamilyControlsAgent
1637	0	com.apple.spotlightknowledged.importer
-	0	com.apple.AssistiveControl
-	0	com.apple.mdworker.single.arm64
-	0	com.apple.ContainerMigrationService
1006	0	com.apple.secd
1087	0	com.apple.hiservices-xpcservice
1636	0	com.apple.mdworker.shared.0B000000-0100-0000-0000-000000000000
-	0	com.apple.cvmsCompAgent_x86_64_1
1109	0	com.apple.assistantd
1107	0	com.apple.siriinferenced
-	0	com.apple.studentd
-	0	com.apple.FollowUpUI
1194	0	com.apple.videoconference.camera
-	0	com.apple.corespotlightservice
1131	0	com.apple.uikitsystemapp
-	0	com.apple.controlstrip
1178	0	com.apple.financed
1096	0	com.apple.findmy.findmylocateagent
1203	0	com.apple.mediaanalysisd
-	0	com.apple.DiskArbitrationAgent
1056	0	com.apple.assessmentagent
-	0	com.apple.exchange.exchangesyncd
-	0	com.apple.testmanagerd
-	0	com.apple.dt.AutomationModeUI
1180	0	com.apple.scopedbookmarksagent.xpc
-	0	com.apple.ensemble
1176	0	com.apple.ReportCrash
-	0	com.apple.biomesyncd
-	0	com.apple.ciphermld
1099	0	com.apple.UsageTrackingAgent
1208	0	com.apple.email.maild
1091	0	com.apple.donotdisturbd
-	0	com.apple.accessorysensormgrd
-	0	com.apple.locationaccessstored
-	0	com.apple.menuextra.battery.helper
-	0	com.apple.appleseed.seedusaged.postinstall
-	0	com.apple.Maps.mapspushd
-	0	com.apple.coreidvd
-	0	com.apple.voicememod
-	0	com.apple.gamed
-	0	com.apple.STMUIHelper
1216	0	com.apple.intelligencecontextd
1036	0	com.apple.knowledge-agent
-	0	com.apple.midiserver
-	0	com.apple.mobiledeviceupdater
1215	0	com.apple.AccessibilityUIServer
1095	0	com.apple.communicationtrustd
-	0	com.apple.helpd
-	0	com.apple.icloudmailagent
-	0	com.apple.quicklook.ui.helper
-	0	com.apple.GameOverlayUI
1072	0	com.apple.wifi.WiFiAgent
-	0	com.apple.screensharing.MessagesAgent
-	0	com.apple.toolkitd
-	0	com.apple.diskspaced
1308	0	com.apple.passd
-	0	com.apple.DictationIM
1333	0	com.apple.sociallayerd
-	0	com.apple.mdmclient.agent
-	0	com.apple.iCloudHelper
-	0	com.apple.CharacterPicker.FileService
-	0	com.apple.keychainsharingmessagingd
-	0	com.apple.MessageUIMacHelperService
-	0	com.apple.cvmsCompAgent3425AMD_x86_64
1657	0	com.apple.mdworker.shared.05000000-0200-0000-0000-000000000000
-	0	com.apple.gamecontroller.ConfigService
-	0	com.apple.security.XPCKeychainSandboxCheck
1128	0	com.apple.CoreAuthentication.agent
1088	0	com.apple.syncdefaultsd
-	0	com.apple.sidecar-display-agent
1314	0	com.apple.chronod
1478	0	com.apple.accessibility.heard
1179	0	com.apple.corespeechd
-	0	com.apple.geoanalyticsd
-	0	com.apple.AMPSystemPlayerAgent
1150	0	com.apple.itunescloudd
-	0	com.apple.scrod
-	0	com.apple.spindump_agent
1121	0	com.apple.frauddefensed
-	0	com.apple.AquaAppearanceHelper
1591	0	com.apple.AuthenticationServicesCore.AuthenticationServicesAgent
-	0	com.apple.cvmsCompAgent_arm64
1160	0	com.apple.milod
-	0	com.apple.bookdatastored
-	0	com.apple.security.keychain-circle-notification
-	0	com.apple.appstorecomponentsd
-	0	com.apple.icloud.findmydeviced.findmydevice-user-agent
-	0	com.apple.XProtect.agent.scan.startup
1158	0	com.apple.amsengagementd
1639	0	com.apple.betaenrollmentagent
-	0	com.apple.AirPortBaseStationAgent
-	0	com.apple.proactiveeventtrackerd
1210	0	com.apple.proactived
1294	0	com.apple.ModelCatalogAgent
1039	0	com.apple.universalaccessd
1052	0	com.apple.linkd
-	0	com.apple.accessibility.MotionTrackingAgent
-	0	com.apple.neagent
1547	0	com.apple.SafariLaunchAgent
-	0	com.apple.idsfoundation.IDSRemoteURLConnectionAgent
-	0	com.apple.textcomposerd
-	0	com.apple.recentsd
1136	0	com.apple.spotlightknowledged.updater
-	0	com.apple.transparencyStaticKey
1189	0	com.apple.sirittsd
-	0	com.apple.dprivacyd
1053	0	com.apple.usernoted
1253	0	com.apple.geodMachServiceBridge
1534	0	com.apple.Safari.History
1543	0	com.apple.translationd
-	0	com.apple.AddressBook.abd
-	0	com.apple.bluetoothaudiod
1418	0	com.apple.calaccessd
-	0	com.apple.ScreenReaderUIServer
-	0	com.apple.newsd
-	0	com.apple.systemsettingsagent
1227	0	com.apple.swcd
-	0	com.apple.symptomsd.distributed-agent
1486	0	com.apple.AirPlayUIAgent
-	0	com.apple.backgroundassets.user
-	0	com.apple.cvmsCompAgent_arm64_1
-	0	com.apple.dt.previewsd
-	0	com.apple.shazamd
1106	0	com.apple.corespotlightd
1596	0	com.apple.naturallanguaged
-	0	com.apple.netauth.user.gui
-	0	com.apple.watchlistd
1132	0	com.apple.xtyped
-	0	com.apple.TMHelperAgent
1471	0	com.apple.Spotlight
1252	0	com.apple.appstoreagent
-	0	com.apple.AMPDevicesAgent
1539	0	com.apple.accessibility.mediaaccessibilityd
-	0	com.apple.cvmsCompAgent3425AMD_x86_64_1
-	0	com.apple.mdworker.sizing
-	0	com.apple.SpeechRecognitionCore.brokerd
995	0	com.apple.metadata.mdbulkimport
-	0	com.apple.iokit.IOServiceAuthorizeAgent
-	0	com.apple.cvmsCompAgent3600_arm64
1380	0	com.apple.WorkflowKit.ShortcutsViewService
1140	0	com.apple.carboncore.csnameddata
-	0	com.apple.mdworker.application
-	0	com.apple.contactsd
-	0	com.apple.cvmsCompAgent3600_x86_64
-	0	com.apple.speech.speechsynthesisd.arm64
-	0	com.apple.CoreRoutine.helperservice
994	0	com.apple.distnoted.xpc.agent
1135	0	com.apple.geod
% # インストール済みPackage
% pkgutil --pkgs
com.apple.files.data-template
% pkgutil --pkgs > pkgs.txt
% # 設定(defaults)
% defaults read > defaults.txt
% defaults domains
.GlobalPreferences_m, ContextStoreAgent, TokenBucketRateLimiter, com.apple.AMPLibraryAgent, com.apple.APFSUserAgent, com.apple.Accessibility, com.apple.Accessibility.Assets, com.apple.AccessibilityUIServer, com.apple.AdLib, com.apple.AdPlatforms, com.apple.AddressBook, com.apple.AddressBook.abd, com.apple.AppleMediaServices, com.apple.AppleMultitouchMouse, com.apple.AppleMultitouchTrackpad, com.apple.AuthKit, com.apple.AuthKit.AgeRangeSettingsCache, com.apple.AvatarUI.Staryu, com.apple.BatteryCenter.BatteryWidget, com.apple.BezelServices, com.apple.CallHistorySyncHelper, com.apple.CloudKit, com.apple.CloudSubscriptionFeatures.cache, com.apple.CloudSubscriptionFeatures.config, com.apple.CloudSubscriptionFeatures.diagnostic, com.apple.CloudSubscriptionFeatures.optIn, com.apple.CommCenter.counts, com.apple.CoreGraphics, com.apple.DataDeliveryServices, com.apple.DiagnosticExtensions.extensionTracker, com.apple.DictionaryServices, com.apple.DuetExpertCenter.AppPredictionExpert, com.apple.FolderActionsDispatcher, com.apple.FontRegistry.user, com.apple.GEO, com.apple.HIToolbox, com.apple.IFTelemetrySELFIngestor, com.apple.IMCoreSpotlight, com.apple.Maps.mapssyncd, com.apple.MobileSMS, com.apple.NewDeviceOutreach, com.apple.Passwords, com.apple.PersonalAudio, com.apple.Photos.PhotosReliveWidget, com.apple.Safari.PasswordBreachAgent, com.apple.Safari.SafariWidgetExtension, com.apple.Safari.SafeBrowsing, com.apple.SafariBookmarksSyncAgent, com.apple.ScreenTimeAgent, com.apple.ScreenTimeSettingsAgent, com.apple.ServicesMenu.Services, com.apple.SetupAssistant, com.apple.Siri, com.apple.SpeakSelection, com.apple.Spotlight, com.apple.SpotlightResources.Defaults, com.apple.StatusKitAgent, com.apple.StocksKitService, com.apple.TTY, com.apple.TelephonyUtilities, com.apple.TelephonyUtilities.sharePlayAppPolicies, com.apple.Terminal, com.apple.TextInputMenu, com.apple.TextInputMenuAgent, com.apple.UsageTrackingAgent, com.apple.UserAccountUpdater, com.apple.WindowManager, com.apple.accessibility.heard, com.apple.accountsd, com.apple.amp.mediasharingd, com.apple.amsengagementd, com.apple.animoji, com.apple.appleaccount, com.apple.appplaceholdersyncd, com.apple.appstored, com.apple.assistant, com.apple.assistant.backedup, com.apple.assistant.support, com.apple.assistantd, com.apple.biomesyncd, com.apple.calaccessd, com.apple.chronod, com.apple.classroom, com.apple.cloudd, com.apple.cloudpaird, com.apple.cloudphotod, com.apple.commcenter, com.apple.commcenter.data, com.apple.contacts.postersyncd, com.apple.contactsd, com.apple.contextsync.subscriptions, com.apple.controlcenter, com.apple.coreservices.useractivityd.dynamicuseractivites, com.apple.corespotlightui, com.apple.dataaccess.dataaccessd, com.apple.diagnosticextensionsd, com.apple.dock, com.apple.donotdisturbd, com.apple.driver.AppleBluetoothMultitouch.mouse, com.apple.driver.AppleBluetoothMultitouch.trackpad, com.apple.driver.AppleHIDMouse, com.apple.facetime.bag, com.apple.fileproviderd, com.apple.financed, com.apple.finder, com.apple.findmy.findmylocateagent, com.apple.frauddefensed, com.apple.generativepartnerservicesettings, com.apple.gms.availability, com.apple.homed, com.apple.homed.notbackedup, com.apple.homeeventsd, com.apple.iCal, com.apple.iChat, com.apple.iCloudNotificationAgent, com.apple.iTunes, com.apple.icloud.searchpartyuseragent, com.apple.identityservicesd, com.apple.ids.service.com.apple.private.alloy.safetymonitor, com.apple.ids.subservices, com.apple.imagecapture, com.apple.imagent, com.apple.imdpersistence.IMDPersistenceAgent, com.apple.imdsmsrecordstore, com.apple.imessage, com.apple.imessage.bag, com.apple.imservice.ids.FaceTime, com.apple.imservice.ids.iMessage, com.apple.inputAnalytics.serverStats, com.apple.inputmethod.Kotoeri, com.apple.ipTelephony, com.apple.itunescloud, com.apple.itunescloud.daemon, com.apple.itunescloudd, com.apple.itunesstored, com.apple.jetpackassetd, com.apple.keyboardservicesd, com.apple.knowledge-agent, com.apple.lighthouse.dill.BiomeSELFIngestor, com.apple.lighthouse.siri.IFTranscriptIngestor, com.apple.liveactivitiesd, com.apple.loginwindow, com.apple.madrid, com.apple.mediaanalysisd, com.apple.menuextra.clock, com.apple.messages, com.apple.messages.critical-messaging.storage, com.apple.messages.nicknames, com.apple.mmcs, com.apple.mobileipod, com.apple.mobiletimer, com.apple.mobiletimerd, com.apple.networkserviceproxy, com.apple.notificationcenterui, com.apple.parsecd, com.apple.passd, com.apple.passd.class-d, com.apple.personalizationportrait.TextUnderstandingObserver, com.apple.photoanalysisd, com.apple.photolibraryd, com.apple.photos.shareddefaults, com.apple.quicklook.ThumbnailsAgent, com.apple.rapport, com.apple.remindd, com.apple.remindd.babysitter, com.apple.routined, com.apple.scheduler, com.apple.screencapture, com.apple.screensaver, com.apple.scriptmenu, com.apple.security.ctkd-db, com.apple.seeding, com.apple.sharingd, com.apple.siri.context.service, com.apple.siri.morphun, com.apple.siri.shortcuts, com.apple.siri.sirisuggestions, com.apple.siriactionsd, com.apple.siriknowledged, com.apple.sms, com.apple.sociallayerd, com.apple.sociallayerd.CloudKit.ckwriter, com.apple.spaces, com.apple.spotlightknowledged.pipeline, com.apple.stickersd, com.apple.stockholm, com.apple.stocks.account, com.apple.stocks.stockskit, com.apple.stocks.widget, com.apple.stocks2, com.apple.suggestd, com.apple.suggestions, com.apple.suggestions.TextUnderstandingObserver, com.apple.symbolichotkeys, com.apple.syncdefaultsd, com.apple.systempreferences, com.apple.systempreferences.SpotlightIndexExtension, com.apple.systemuiserver, com.apple.talagent, com.apple.textInput.keyboardServices.textReplacement, com.apple.tipsd, com.apple.transparencyd, com.apple.triald, com.apple.universalaccess, com.apple.voicebankingd, com.apple.voiceservices, com.apple.voicetrigger, com.apple.voicetrigger.notbackedup, com.apple.wallpaper, com.apple.wallpaper.aerial, com.apple.wallpaper.agent, com.apple.wallpaper.extension.aerials, com.apple.wallpaper.extension.image, com.apple.weather.sensitive, com.apple.wifi.WiFiAgent, com.apple.wifi.removed-networks, com.apple.xpc.activity2, diagnostics_agent, group.com.apple.photolibraryd.private, loginwindow, mbuseragent, pbs, sharedfilelistd, systemgroup.com.apple.icloud.searchpartyd.sharedsettings
%
% # シェル環境
% env
TMPDIR=/var/folders/ps/3sb382wn1hq6d63_xbk_5m6w0000gn/T/
__CFBundleIdentifier=com.apple.Terminal
XPC_FLAGS=0x0
TERM=xterm-256color
SSH_AUTH_SOCK=/var/run/com.apple.launchd.EsPMMQ8lHq/Listeners
XPC_SERVICE_NAME=0
TERM_PROGRAM=Apple_Terminal
COLORTERM=truecolor
OSLogRateLimit=64
TERM_PROGRAM_VERSION=470.2
TERM_SESSION_ID=9C402934-A9B5-406A-B2A8-70F08B6A0756
SHELL=/bin/zsh
HOME=/Users/asakunotomohiro
LOGNAME=asakunotomohiro
USER=asakunotomohiro
PATH=/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/pkg/env/global/bin
SHLVL=1
PWD=/Users/asakunotomohiro
OLDPWD=/Users/asakunotomohiro
LANG=ja_JP.UTF-8
_=/usr/bin/env
% printenv
TMPDIR=/var/folders/ps/3sb382wn1hq6d63_xbk_5m6w0000gn/T/
__CFBundleIdentifier=com.apple.Terminal
XPC_FLAGS=0x0
TERM=xterm-256color
SSH_AUTH_SOCK=/var/run/com.apple.launchd.EsPMMQ8lHq/Listeners
XPC_SERVICE_NAME=0
TERM_PROGRAM=Apple_Terminal
COLORTERM=truecolor
OSLogRateLimit=64
TERM_PROGRAM_VERSION=470.2
TERM_SESSION_ID=9C402934-A9B5-406A-B2A8-70F08B6A0756
SHELL=/bin/zsh
HOME=/Users/asakunotomohiro
LOGNAME=asakunotomohiro
USER=asakunotomohiro
PATH=/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/pkg/env/global/bin
SHLVL=1
PWD=/Users/asakunotomohiro
OLDPWD=/Users/asakunotomohiro
LANG=ja_JP.UTF-8
_=/usr/bin/printenv
% echo $PATH
/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/pkg/env/global/bin
% # launch agents
% ls /Library/LaunchDaemons
% ls /Library/LaunchAgents
% ls ~/Library/LaunchAgents
ls: /Users/asakunotomohiro/Library/LaunchAgents: No such file or directory
% # Homebrewが無いことを確認
% which brew
brew not found
% # Nixが無いことを確認
% which nix
nix not found
% ls /nix
ls: /nix: No such file or directory
% ls /
Applications	cores		etc		Library		private		System		Users		var
bin		dev		home		opt		sbin		tmp		usr		Volumes
%
```

</details>

**以下の手順不要だろう。**

<https://mgaebler.me/en/blog/nix-macos-tahoe-btm-blocks-launchdaemons/>  
システム設定-->一般-->ログイン項目と機能拡張-->アプリのバックグラウンドでのアクティビティ  
**sh** という名前で、かつ **開発元を識別できない項目です。** という説明の項目を有効化する。  
それ以外にも識別できない項目を有効化する必要がある(**shutdown-gpg-agent**ではないもの)。  
※それはどれ？  

**ここまでの手順不要だろう。**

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
>
> cd /Users/mascot/Documents/home.mascot
> . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆毎回読み込みが必要なのはなぜ？
> date; nix run home-manager -- switch --flake .#mascot; echo $?; date
2026年 7月22日 水曜日 16時13分11秒 JST
warning: creating lock file "/Users/mascot/Documents/home.mascot/flake.lock":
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
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/b6018f8»/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/b6018f8»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating definitions from `/nix/store/kfj56nks1nr2s9q04l40kicw39kz4zqw-source/modules/files.nix':

       … while evaluating the option `home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       … while evaluating definitions from `/nix/store/kfj56nks1nr2s9q04l40kicw39kz4zqw-source/modules/targets/darwin/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘electron-39.8.10’ in /nix/store/l42ry3vyvwv05j7glmfzaxdv700n10wi-source/pkgs/development/tools/electron/binary/generic.nix:43 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 39.8.10 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘electron-39.8.10’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron-39.8.10"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron-39.8.10’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron-39.8.10"
              ];
            }
1
2026年 7月22日 水曜日 16時13分54秒 JST
>
> date; nix run home-manager -- switch --flake .#mascot; echo $?; date
2026年 7月22日 水曜日 16時18分12秒 JST
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/b6018f8»/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/b6018f8»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating definitions from `/nix/store/54bwyigsxhikk4ldfx2s5bs510s6702g-source/modules/files.nix':

       … while evaluating the option `home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       … while evaluating definitions from `/nix/store/54bwyigsxhikk4ldfx2s5bs510s6702g-source/modules/targets/darwin/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘cryptomator-1.19.2’ in /nix/store/3ld7fm4p1zk6148a43b381x7pr3jrgdf-source/pkgs/by-name/cr/cryptomator/package.nix:128 is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
1
2026年 7月22日 水曜日 16時18分15秒 JST
> date; nix run home-manager -- switch --flake .#mascot; echo $?; date
2026年 7月22日 水曜日 16時18分54秒 JST
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/b6018f8»/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/b6018f8»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating definitions from `/nix/store/s2wp16201lv33rcm5rcks12g4dz3i6xz-source/modules/files.nix':

       … while evaluating the option `home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       … while evaluating definitions from `/nix/store/s2wp16201lv33rcm5rcks12g4dz3i6xz-source/modules/targets/darwin/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘libreoffice-25.2.6.2-wrapped’ in /nix/store/192cc8xsi454lhil7jv841vm9nd60k13-source/pkgs/applications/office/libreoffice/default.nix:757 is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
1
2026年 7月22日 水曜日 16時18分57秒 JST
> date; nix run home-manager -- switch --flake .#mascot; echo $?; date
2026年 7月22日 水曜日 16時19分47秒 JST
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/b6018f8»/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/b6018f8»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating definitions from `/nix/store/qyyk1a76di5xz8ysxscabk75r558splx-source/modules/files.nix':

       … while evaluating the option `home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       … while evaluating definitions from `/nix/store/qyyk1a76di5xz8ysxscabk75r558splx-source/modules/targets/darwin/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘obsidian-1.10.3’ in /nix/store/fb4fwml1wv9a0gcvz6rhb497rr961703-source/pkgs/by-name/ob/obsidian/package.nix:18 has an unfree license (‘obsidian’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "obsidian"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
1
2026年 7月22日 水曜日 16時19分50秒 JST
> date; nix run home-manager -- switch --flake .#mascot; echo $?; date
2026年 7月22日 水曜日 16時20分11秒 JST
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/b6018f8»/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/b6018f8»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating definitions from `/nix/store/wn5qqjdl4d005dr3lxqkyvnqbpvsc18i-source/modules/files.nix':

       … while evaluating the option `home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       … while evaluating definitions from `/nix/store/wn5qqjdl4d005dr3lxqkyvnqbpvsc18i-source/modules/targets/darwin/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘expressvpn-3.52.0.2’ in /nix/store/0a6lknsf3lib5ykljfl62f10c89b9kkc-source/pkgs/by-name/ex/expressvpn/package.nix:109 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "expressvpn"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
1
2026年 7月22日 水曜日 16時20分13秒 JST
> date; nix run home-manager -- switch --flake .#mascot; echo $?; date
2026年 7月22日 水曜日 16時20分30秒 JST
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/b6018f8»/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/b6018f8»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating definitions from `/nix/store/h0a78ab1v9i2xl8ya55vvy47r2dw7wh7-source/modules/files.nix':

       … while evaluating the option `home.file."Library/Fonts/.home-manager-fonts-version".onChange':

       … while evaluating definitions from `/nix/store/h0a78ab1v9i2xl8ya55vvy47r2dw7wh7-source/modules/targets/darwin/fonts.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘slack-4.48.100’ in /nix/store/yp3gqpisyzipvl68lzahl118ghv999a4-source/pkgs/by-name/sl/slack/package.nix:19 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "slack"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
1
2026年 7月22日 水曜日 16時20分33秒 JST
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

DuckDuckGoブラウザをNix環境を使わず、**手動でインストール実施した**。  
その後、flake.nixを再ビルドしたのだが、DuckDuckGoブラウザは削除されなかった(管理外だから削除されると思ったのだが？)。  

Vivaldiブラウザは、Nix環境を使い、一般ユーザ権限でインストールした。  
しかし、ライセンス内容が独自であるため、Vivaldiブラウザのバージョン固定で管理することになり、最新版を取得できない。  
それを考えれば手動インストールが適切な管理かもしれない。  
※他の人は一般ユーザでNix環境をどのように管理しているのだろうか。  

以下、一般ユーザ権限で素直なインストールができないため、管理者権限のユーザアカウントで全ユーザ向けにインストールしてもらうのが吉。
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
    39	    darwinConfigurations."simple" = nix-darwin.lib.darwinSystem {
    40	      modules = [ configuration ];
    41	    };
    42	  };
    43	}
$
$ scutil --get LocalHostName	←☆端末名の確認。
asakunotomohironoMacBook-Pro
$ sed -i '' "s/simple/$(scutil --get LocalHostName)/" flake.nix	←☆用意された名前から端末名に書き換える。
$ cat -n 仮想環境/_config／nix：\(私の環境構築例\)/flake.nix	←☆ファイル内容を大幅に書き換え済み。
     1	{
     2		description = "My macOS";
     3	
     4		inputs = {
     5			nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
     6			#nix-darwin.url = "github:nix-darwin/nix-darwin/master";
     7			#nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
     8	
     9			nix-darwin = {
    10				url = "github:nix-darwin/nix-darwin";
    11				inputs.nixpkgs.follows = "nixpkgs";
    12			};
    13	
    14			home-manager = {
    15				url = "github:nix-community/home-manager";
    16				inputs.nixpkgs.follows = "nixpkgs";
    17			};
    18		};
    19	
    20		outputs = inputs@{
    21					self,
    22					nix-darwin,
    23					nixpkgs,
    24					home-manager,
    25				}:
    26		{
    27		# 私専用のMac用構成定義
    28	#	darwinConfigurations."asakunotomohiroのMacBook Pro" = nix-darwin.lib.darwinSystem {
    29		darwinConfigurations."asakunotomohironoMacBook-Pro" = nix-darwin.lib.darwinSystem {
    30			# 各モジュール(外部ファイル)内で、このflakeのinputsを自由に使えるようにする記述。
    31			specialArgs = {
    32					inherit inputs;
    33				};
    34	
    35			modules = [
    36				# 1. 端末のメイン設計図(ここから"modules/"の各種設定が呼び出される)。
    37				./hosts/macbook.nix
    38	
    39				# 2. home-managerをnix-darwinのシステムの一部として組み込むためのプラグイン。
    40				home-manager.darwinModules.home-manager
    41				{
    42					# システム全体のパッケージと、ユーザー個人のパッケージを綺麗に調和させる設定。
    43					home-manager.useGlobalPkgs = true;
    44					home-manager.useUserPackages = true;
    45	
    46					# 一般ユーザー名に対して、個人の設定ファイルを紐付ける。
    47					home-manager.users.asakunotomohiro = import ./home/home.nix;
    48				}
    49			];
    50		};
    51	};}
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
