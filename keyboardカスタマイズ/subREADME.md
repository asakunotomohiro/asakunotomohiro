# キーボード
キーボードについての話題と言うより、私専用にキーマップの配置を記録する。  
配置の書き換え方法を記録表現が適切だろうか。  

<a id="keyboard"></a>
## キーボードのキーマップ変更
現在所持しているキーボードでキーマップを変更する方法は数種類ある。  
その中でもQMKを用いたキーボードを長らく利用しているため、主にQMK利用について記録する。
それ以外も存在することを記録しておく。  

* キーマップの設定種類。  
  * [QMK Firmware](#keyboard_qmk)  
    Planckキーボードで利用している。  
  * [ZMK Firmware](#keyboard_zmk)  
    Preonicキーボードで利用したい。  


<a id="keyboard_qmk"></a>
## QMKによるキーマップ変更方法について。
私は、QMKを使い、組み立てたキーボードにキーマップを書き込んでいる。  
大本：<https://github.com/qmk/qmk_firmware>  
正確には、自分専用に作成したキーマップをキーボードに書き込んでいる(結局一緒の表現か？)。  

* ~~作業手順~~  
  1. [qmk環境構築](#keyboard_qmk_forks)  


<a id="keyboard_qmk_forks"></a>
### qmk環境構築。
大本：<https://github.com/qmk/qmk_firmware>  
※Githubにログイン前提。  

* フォーク手順  
  ※フォークする場合、プルリクエストを送る意思があると判断されるため、行わない場合はリポジトリをzipファイル形式でローカルにダウンロードするのがいいかもしれない。  
  1. ブランチ名の右側に「**Fork**」項目があり、その右側の下向き星印をクリックする。  
     プルダウンが表示されること。  
  1. 新しいフォークを選ぶ。  
     「**Create a new fork**」をクリックすること。  
  1. フォーク画面にそれぞれ記入する。  
     * リポジトリ名を付ける(混乱しないためにも同名が望ましいだろう)。  
     * 一言説明を付ける(**Description**はオプションだが変更せずにそのままで問題ない)。  
     * マスターブランチのみコピーを選ぶ(私は**Copy the `master` branch only**にチェックしたが、好みで)。  
  1. **Create fork**ボタン押下する。  
     フォークが行われる。  

* クローン手順  
  1. ローカルにクローンする(思ったより時間かかる)。  
     `git clone git@github.com:asakunotomohiro/qmk_firmware.git`  

```terminal
$ git clone git@github.com:asakunotomohiro/qmk_firmware.git -b master qmkFirmware
Cloning into 'qmkFirmware'...
remote: Enumerating objects: 448751, done.
remote: Counting objects: 100% (36/36), done.
remote: Compressing objects: 100% (30/30), done.
remote: Total 448751 (delta 9), reused 12 (delta 4), pack-reused 448715
Receiving objects: 100% (448751/448751), 247.93 MiB | 1.52 MiB/s, done.
Resolving deltas: 100% (227884/227884), done.
Updating files: 100% (35573/35573), done.
$
```

* コンパイル環境構築手順  
  1. クローン環境でコンパイル実施。  

以下、QMKインストール作業。
```terminal
$ ll
total 288
drwxr-xr-x   31 asakunotomohiro  staff    992  6 23 00:33 util/
drwxr-xr-x  120 asakunotomohiro  staff   3840  6 23 00:33 users/
drwxr-xr-x    5 asakunotomohiro  staff    160  6 23 00:33 tmk_core/
drwxr-xr-x   15 asakunotomohiro  staff    480  6 23 00:33 tests/
-rw-r--r--    1 asakunotomohiro  staff   3331  6 23 00:33 shell.nix
-rw-r--r--    1 asakunotomohiro  staff  10474  6 23 00:33 setup.cfg
-rw-r--r--    1 asakunotomohiro  staff    129  6 23 00:33 requirements.txt
-rw-r--r--    1 asakunotomohiro  staff    131  6 23 00:33 requirements-dev.txt
-rw-r--r--    1 asakunotomohiro  staff   2424  6 23 00:33 readme.md
drwxr-xr-x  113 asakunotomohiro  staff   3616  6 23 00:33 quantum/
drwxr-xr-x   23 asakunotomohiro  staff    736  6 23 00:33 platforms/
-rw-r--r--    1 asakunotomohiro  staff    694  6 23 00:33 paths.mk
-rw-r--r--    1 asakunotomohiro  staff     44  6 23 00:33 nose2.cfg
-rw-r--r--    1 asakunotomohiro  staff   1684  6 23 00:33 license_Modified_BSD.md
-rw-r--r--    1 asakunotomohiro  staff  35058  6 23 00:33 license_GPLv3.md
-rw-r--r--    1 asakunotomohiro  staff  15174  6 23 00:33 license_GPLv2.md
drwxr-xr-x   15 asakunotomohiro  staff    480  6 23 00:33 lib/
drwxr-xr-x    4 asakunotomohiro  staff    128  6 23 00:33 layouts/
drwxr-xr-x  933 asakunotomohiro  staff  29856  6 23 00:33 keyboards/	←☆この配下にplanckディレクトリがある。
drwxr-xr-x   19 asakunotomohiro  staff    608  6 23 00:33 drivers/
-rw-r--r--    1 asakunotomohiro  staff    278  6 23 00:33 doxygen-todo
drwxr-xr-x  181 asakunotomohiro  staff   5792  6 23 00:33 docs/
drwxr-xr-x    6 asakunotomohiro  staff    192  6 23 00:33 data/
drwxr-xr-x   15 asakunotomohiro  staff    480  6 23 00:33 builddefs/
-rw-r--r--    1 asakunotomohiro  staff  15380  6 23 00:33 Makefile
-rw-r--r--    1 asakunotomohiro  staff  18092  6 23 00:33 LICENSE
-rw-r--r--    1 asakunotomohiro  staff   8688  6 23 00:33 Doxyfile
$ make planck/rev7:default	←☆説明通りにやるが失敗する。
make: qmk: Command not found	←☆qmkコマンドが別途必要。
$ brew tap homebrew/cask-drivers	←☆インストール失敗。
Error: homebrew/cask-drivers was deprecated. This tap is now empty and all its contents were either deleted or migrated.
$
$ brew install qmk/qmk/qmk	←☆インストール実施。
Running `brew update --auto-update`...
==> Auto-updated Homebrew!
==> Updated Homebrew from 52967ee53 to 66c6e5b5f.
Updated 1 tap (homebrew/core).
==> New Formulae
gotestsum       zrok
（略）
==> Running `brew cleanup qmk`...
Disable this behaviour by setting HOMEBREW_NO_INSTALL_CLEANUP.
Hide these hints with HOMEBREW_NO_ENV_HINTS (see `man brew`).
==> Caveats
==> qmk
QMK Firmware has been installed but your environment may not have been setup yet. Please set it up now:

    qmk setup	←☆インストール完了後に、実行するコマンド。

If you have a fork already you can specify it like this:

    qmk setup <username>/qmk_firmware

This will create qmk_firmware in your home directory. If you'd like to change this location, use the -H flag as well:

    qmk setup -H /your/preferred/path
$ qmk --version
1.1.2
$
```

以下、よく分からないCコンパイラのインストール作業。
```terminal
$ brew install avr-gcc	←☆インストールコマンド。
==> Fetching osx-cross/avr/avr-gcc@9
（略）
$
```

以下、よく分からないCコンパイラのインストール作業。
```terminal
$ brew install arm-none-eabi-gcc	←☆この指定ではインストールできない。
Warning: No available formula with the name "arm-none-eabi-gcc". Did you mean arm-none-eabi-gcc@9 or arm-none-eabi-gcc@8?
==> Searching for similarly named formulae and casks...
==> Formulae
osx-cross/arm/arm-none-eabi-gcc@8           osx-cross/arm/arm-none-eabi-gcc@9

To install osx-cross/arm/arm-none-eabi-gcc@8, run:
  brew install osx-cross/arm/arm-none-eabi-gcc@8	←☆1つ落とす理由は何だろう。
$
$ brew install osx-cross/arm/arm-none-eabi-gcc@9	←☆最新と思われるのをインストール実施。
==> Downloading https://formulae.brew.sh/api/formula.jws.json
（略）
==> Caveats
==> arm-none-eabi-gcc@9
arm-none-eabi-gcc@9 is keg-only, which means it was not symlinked into /opt/homebrew,
because it might interfere with other version of arm-gcc.
This is useful if you want to have multiple version of arm-none-eabi-gcc
installed on the same machine.

If you need to have arm-none-eabi-gcc@9 first in your PATH, run:
  echo 'export PATH="/opt/homebrew/opt/arm-none-eabi-gcc@9/bin:$PATH"' >> ~/.zshrc	←☆インストール後に、環境変数を設定する。

For compilers to find arm-none-eabi-gcc@9 you may need to set:
  export LDFLAGS="-L/opt/homebrew/opt/arm-none-eabi-gcc@9/lib"
$
$ brew install osx-cross/arm/arm-none-eabi-binutils	←☆なぜインストールされている？
Running `brew update --auto-update`...
==> Auto-updated Homebrew!
==> Updated Homebrew from 9b485e590 to 5bf89a3d2.
No changes to formulae or casks.

Warning: osx-cross/arm/arm-none-eabi-binutils 2.38 is already installed and up-to-date.
To reinstall 2.38, run:
  brew reinstall arm-none-eabi-binutils
$
```

以下、qmkセットアップ作業。
```terminal
$ qmk setup	←☆インストール作業。
☒ Could not find qmk_firmware!
Would you like to clone qmk/qmk_firmware to /Users/asakunotomohiro/qmk_firmware? [y/n] y	←☆ここでセットアップするのは軽率だったかも。
Cloning into '/Users/asakunotomohiro/qmk_firmware'...
Updating files:  31% (11137/35623)
Updating files:  32% (11400/35623)
（略）
==> Running `brew cleanup freetype`...
Disable this behaviour by setting HOMEBREW_NO_INSTALL_CLEANUP.
Hide these hints with HOMEBREW_NO_ENV_HINTS (see `man brew`).
Removing: /opt/homebrew/Cellar/freetype/2.13.0_1... (67 files, 2.4MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/freetype--2.13.0_1... (911.3KB)
Installing dependencies
Warning: qmk/qmk/qmk 1.1.2_1 is already installed and up-to-date.
To reinstall 1.1.2_1, run:
  brew reinstall qmk
Linking /opt/homebrew/Cellar/avr-gcc@8/8.5.0_1...
Error: Could not symlink bin/avr-c++
Target /opt/homebrew/bin/avr-c++
is a symlink belonging to avr-gcc@9. You can unlink it:
  brew unlink avr-gcc@9

To force the link and overwrite all conflicting files:
  brew link --overwrite avr-gcc@8

To list all files that would be deleted:
  brew link --overwrite --dry-run avr-gcc@8
Linking /opt/homebrew/Cellar/arm-gcc-bin@8/8-2019-q3-update_3... 36 symlinks created.

If you need to have this software first in your PATH instead consider running:
  echo 'export PATH="/opt/homebrew/opt/arm-gcc-bin@8/bin:$PATH"' >> ~/.zshrc
（略）
Ψ Submodule status:
Ψ - lib/chibios: 2023-04-15 13:48:04 +0000 --  (11edb1610)
Ψ - lib/chibios-contrib: 2023-01-11 16:42:27 +0100 --  (a224be15)
Ψ - lib/googletest: 2021-06-11 06:37:43 -0700 --  (e2239ee6)
Ψ - lib/lufa: 2022-08-26 12:09:55 +1000 --  (549b97320)
Ψ - lib/vusb: 2022-06-13 09:18:17 +1000 --  (819dbc1)
Ψ - lib/printf: 2022-06-29 23:59:58 +0300 --  (c2e3b4e)
Ψ - lib/pico-sdk: 2023-02-12 20:19:37 +0100 --  (a3398d8)
Ψ - lib/lvgl: 2022-04-11 04:44:53 -0600 --  (e19410f8)
Ψ QMK is ready to go, but minor problems were found
$ echo $?
0
$
```

以下、makeコマンドによるコンパイル。
```terminal
$ make planck/rev7:default	←☆コンパイル作業。
Making planck/rev7 with keymap default

arm-none-eabi-gcc (GNU Tools for Arm Embedded Processors 8-2019-q3-update) 8.3.1 20190703 (release) [gcc-8-branch revision 273027]
Copyright (C) 2018 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Compiling: keyboards/planck/rev7/matrix.c                                                           [OK]
（略）
Linking: .build/planck_rev7_default.elf                                                             [OK]
Creating binary load file for flashing: .build/planck_rev7_default.bin                              [OK]
Creating load file for flashing: .build/planck_rev7_default.hex                                     [OK]

Size after:
   text    data     bss     dec     hex filename
      0   54220       0   54220    d3cc planck_rev7_default.bin

Copying planck_rev7_default.bin to qmk_firmware folder                                              [OK]
(Firmware size check does not yet support STM32F303; skipping)
$
```

以下、qmkコマンドによるコンパイル。
```terminal
$ qmk compile -kb planck/rev7 -km default	←☆コンパイル作業。
Ψ Compiling keymap with gmake --jobs=1 planck/rev7:default


Making planck/rev7 with keymap default

arm-none-eabi-gcc (GNU Tools for Arm Embedded Processors 8-2019-q3-update) 8.3.1 20190703 (release) [gcc-8-branch revision 273027]
Copyright (C) 2018 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Size before:
   text    data     bss     dec     hex filename
      0   54220       0   54220    d3cc planck_rev7_default.bin

Compiling: quantum/command.c                                                                        [OK]
Linking: .build/planck_rev7_default.elf                                                             [OK]
Creating binary load file for flashing: .build/planck_rev7_default.bin                              [OK]
Creating load file for flashing: .build/planck_rev7_default.hex                                     [OK]

Size after:
   text    data     bss     dec     hex filename
      0   54220       0   54220    d3cc planck_rev7_default.bin

Copying planck_rev7_default.bin to qmk_firmware folder                                              [OK]
(Firmware size check does not yet support STM32F303; skipping)
$
```

<details><summary>コンパイル失敗1回目。</summary>

```terminal
$ make planck/rev7:default
Submodule 'lib/chibios' (https://github.com/qmk/ChibiOS) registered for path 'lib/chibios'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/chibios'...
Submodule path 'lib/chibios': checked out '11edb1610980f213b9f83161e1715a46fb7e4c51'
Submodule 'lib/chibios-contrib' (https://github.com/qmk/ChibiOS-Contrib) registered for path 'lib/chibios-contrib'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/chibios-contrib'...
Submodule path 'lib/chibios-contrib': checked out 'a224be155ae18d38deccf33a6c1d259b9a5ad8d3'
Submodule 'lib/googletest' (https://github.com/qmk/googletest) registered for path 'lib/googletest'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/googletest'...
Submodule path 'lib/googletest': checked out 'e2239ee6043f73722e7aa812a459f54a28552929'
Submodule 'lib/lufa' (https://github.com/qmk/lufa) registered for path 'lib/lufa'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/lufa'...
Submodule path 'lib/lufa': checked out '549b97320d515bfca2f95c145a67bd13be968faa'
Submodule 'lib/vusb' (https://github.com/qmk/v-usb) registered for path 'lib/vusb'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/vusb'...
Submodule path 'lib/vusb': checked out '819dbc1e5d5926b17e27e00ca6d3d2988adae04e'
Submodule 'lib/printf' (https://github.com/qmk/printf) registered for path 'lib/printf'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/printf'...
Submodule path 'lib/printf': checked out 'c2e3b4e10d281e7f0f694d3ecbd9f320977288cc'
Submodule 'lib/pico-sdk' (https://github.com/qmk/pico-sdk.git) registered for path 'lib/pico-sdk'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/pico-sdk'...
Submodule path 'lib/pico-sdk': checked out 'a3398d8d3a772f37fef44a74743a1de69770e9c2'
Submodule 'lib/lvgl' (https://github.com/qmk/lvgl.git) registered for path 'lib/lvgl'
Cloning into '/Users/asakunotomohiro/qmk_firmware/lib/lvgl'...
Submodule path 'lib/lvgl': checked out 'e19410f8f8a256609da72cff549598e0df6fa4cf'
Making planck/rev7 with keymap default

/bin/sh: arm-none-eabi-gcc: command not found	←☆これは何？
Generating: .build/obj_planck_rev7_default/src/info_deps.d                                          [OK]
/bin/sh: arm-none-eabi-gcc: command not found
sh: arm-none-eabi-gcc: command not found
sh: arm-none-eabi-gcc: command not found
make[1]: *** [gccversion] Error 127
Make finished with errors
make: *** [planck/rev7:default] Error 1
$
```

</details>

<details><summary>コンパイル失敗2回目。</summary>

avr-gccをインストールしたが、失敗した。  
arm-none-eabi-gccがなければだめなのだろう。  
おかしい。  
arm-none-eabi-gccをインストールしたが、エラーになる。

```terminal
$ make planck/rev7:default
Making planck/rev7 with keymap default

/bin/sh: arm-none-eabi-gcc: command not found
sh: arm-none-eabi-gcc: command not found
sh: arm-none-eabi-gcc: command not found
make[1]: *** [gccversion] Error 127
Make finished with errors
make: *** [planck/rev7:default] Error 1
$
```

以下、インストール済みの確認作業。
```terminal
$ brew list -1
==> Formulae
arm-gcc-bin@8
arm-none-eabi-binutils
arm-none-eabi-gcc@9	←☆これ。
autoconf
automake
avr-binutils
avr-gcc@8
avr-gcc@9
avrdude
berkeley-db
（略）
texinfo
unbound
webp
xorgproto
xz
zstd

==> Casks
qmk-toolbox
$
```

</details>

<details><summary>コンパイル失敗3回目。</summary>

```terminal
$ export PATH="/opt/homebrew/opt/arm-none-eabi-gcc@9/bin:$PATH"
$ arm-none-eabi-gcc --version
arm-none-eabi-gcc (Homebrew ARM GCC 9.5.0) 9.5.0
Copyright (C) 2019 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

$
$ make planck/rev7:default
Making planck/rev7 with keymap default

arm-none-eabi-gcc (Homebrew ARM GCC 9.5.0) 9.5.0
Copyright (C) 2019 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Generating: .build/obj_planck_rev7/src/info_config.h                           [OK]
Generating: .build/obj_planck_rev7/src/default_keyboard.c                      [OK]
Generating: .build/obj_planck_rev7/src/default_keyboard.h                      [OK]
Compiling: keyboards/planck/rev7/matrix.c                                      [OK]
Compiling: keyboards/planck/planck.c                                           [OK]
Compiling: keyboards/planck/rev7/rev7.c                                        [OK]
Compiling: .build/obj_planck_rev7/src/default_keyboard.c                       [OK]
（略）
Compiling: platforms/chibios/syscall-fallbacks.c                               [OK]
Compiling: platforms/chibios/wait.c                                            [OK]
Compiling: platforms/chibios/synchronization_util.c                            [OK]
Linking: .build/planck_rev7_default.elf                                        [OK]
Creating binary load file for flashing: .build/planck_rev7_default.bin        sh: arm-none-eabi-objcopy: command not found
 [OK]
dfu-suffix: Could not open file .build/planck_rev7_default.bin for reading: No such file or directory
make[1]: *** [.build/planck_rev7_default.bin] Error 66
Make finished with errors
make: *** [planck/rev7:default] Error 1
$
```

</details>

<details><summary>コンパイル失敗4回目。</summary>

```terminal
$ qmk compile -kb planck/rev7 -km default
Ψ Compiling keymap with gmake --jobs=1 planck/rev7:default


Making planck/rev7 with keymap default

arm-none-eabi-gcc (Homebrew ARM GCC 9.5.0) 9.5.0
Copyright (C) 2019 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Compiling: quantum/command.c                                                   [OK]
Linking: .build/planck_rev7_default.elf                                        [OK]
Creating binary load file for flashing: .build/planck_rev7_default.bin        sh: arm-none-eabi-objcopy: command not found
 [OK]
dfu-suffix: Could not open file .build/planck_rev7_default.bin for reading: No such file or directory
gmake[1]: *** [builddefs/common_rules.mk:253: .build/planck_rev7_default.bin] Error 66
gmake: *** [Makefile:392: planck/rev7:default] Error 1
Make finished with errors
$
```

</details>

以下、QMKツールボックスインストール作業。
```terminal
$ brew install --cask qmk-toolbox	←☆QMKツールボックスをインストール。
Running `brew update --auto-update`...
==> Auto-updated Homebrew!
==> Updated Homebrew from 4.0.21 (e37650d12) to 4.0.24 (52967ee53).
Updated 2 taps (homebrew/core and homebrew/cask).
==> New Formulae
cargo-generate  conda-lock      getmail6    git-tools   hivex   jsmn    lowdown     mariadb@10.11   ord     slsa-verifier
charls          core-lightning  gffread     grype       jsign   judy    ls-lint     minigraph       shush   typical
==> New Casks
apple-hewlett-packard-printer-drivers   command-x   eset-cyber-security     graalvm-jdk     mumu-x
audiocupcake                            devpod      frappe-books            grs-bluewallet  rode-connect

You have 11 outdated formulae installed.


The 4.0.24 changelog can be found at:
  https://github.com/Homebrew/brew/releases/tag/4.0.24
==> Downloading https://github.com/qmk/qmk_toolbox/releases/download/0.2.2/QMK.Toolbox.app.zip
==> Downloading from https://objects.githubusercontent.com/github-production-release-asset-2e65be/Amz-Credential=AKIAIW
####################################################################################################################### 100.0%
==> Installing Cask qmk-toolbox
==> Moving App 'QMK Toolbox.app' to '/Applications/QMK Toolbox.app'
🍺  qmk-toolbox was successfully installed!	←☆インストールできたようだ。
$ ll -d /Applications/QMK\ Toolbox.app	←☆インストール確認した。
drwxr-xr-x@ 3 asakunotomohiro  admin  96  5 18  2022 /Applications/QMK Toolbox.app/
$
```
Macのセキュリティが働き、制限がかかっていると思ったが、どうやらそういうことでもないようだ。  
GUIからの操作限定。  
※**planck_rev7_asakunotomohiro.hex**を読み込む。  

MEMO: システム設定---\>プライバシーとセキュリティ---\>セキュリティ---\>App Storeと確認済みの開発元からのアプリケーションを許可  

* 独自のキーマップ作成作業。  
  1. [planckディレクトリ配下に移動](#keyboard_qmk_planck_make_cd)。  
  1. [keymapsディレクトリ配下に独自ディレクトリ作成](#keyboard_qmk_planck_make_mkdir)。  
  1. [qmkファームウェアディレクトリ直下でqmkコンパイル](#keyboard_qmk_planck_make_qmkcompile)。  
     もしくは、[make方法でのコンパイル](#keyboard_qmk_planck_make_makecompile)。  
  1. [qmkファームウェアディレクトリ直下でqmk書き込み](#keyboard_qmk_planck_make_qmkflash)。  
     もしくは、[make方法での書き込み](#keyboard_qmk_planck_make_makeflash)。  
  1. 書き込み(動作)確認。  
     実際に書き込んだキーボードを動かして、正常に動くことを確認する。  

<a id="keyboard_qmk_planck_make_cd"></a>
以下、planckディレクトリ配下に移動。
```terminal
$ pwd
/Users/asakunotomohiro/qmkFirmware/keyboards/planck
$ ll
total 32
drwxr-xr-x  173 asakunotomohiro  staff  5536  6 28 23:37 keymaps/	←☆この配下に独自キーマップディレクトリを配置する。
drwxr-xr-x   13 asakunotomohiro  staff   416  6 25 00:09 rev7/	←☆このバージョンを基準にコンパイルする。
drwxr-xr-x    8 asakunotomohiro  staff   256  6 23 00:33 thk/
drwxr-xr-x   11 asakunotomohiro  staff   352  6 23 00:33 rev6_drop/
drwxr-xr-x    9 asakunotomohiro  staff   288  6 23 00:33 rev6/
drwxr-xr-x    6 asakunotomohiro  staff   192  6 23 00:33 rev5/
drwxr-xr-x    6 asakunotomohiro  staff   192  6 23 00:33 rev4/
drwxr-xr-x    6 asakunotomohiro  staff   192  6 23 00:33 rev3/
drwxr-xr-x    6 asakunotomohiro  staff   192  6 23 00:33 rev2/
drwxr-xr-x    6 asakunotomohiro  staff   192  6 23 00:33 rev1/
-rw-r--r--    1 asakunotomohiro  staff  1092  6 23 00:33 readme.md
-rw-r--r--    1 asakunotomohiro  staff   710  6 23 00:33 planck.c
drwxr-xr-x    7 asakunotomohiro  staff   224  6 23 00:33 light/
-rw-r--r--    1 asakunotomohiro  staff    70  6 23 00:33 info.json
drwxr-xr-x   12 asakunotomohiro  staff   384  6 23 00:33 ez/
-rw-r--r--    1 asakunotomohiro  staff  1195  6 23 00:33 config.h
$
```

<a id="keyboard_qmk_planck_make_mkdir"></a>
以下、planck/keymapsディレクトリ配下に独自ディレクトリの用意。
```terminal
$ cd keymaps
$ mkdir asakunotomohiro	←☆ディレクトリ作成より、デフォルトディレクトリをコピーするのが吉。
$ cd asakunotomohiro
$ ll	←☆デフォルトディレクトリ配下のファイルをここにコピーしている。
total 56
-rw-r--r--  1 asakunotomohiro  staff     61  6 23 00:33 rules.mk
-rw-r--r--  1 asakunotomohiro  staff     29  6 23 00:33 readme.md
-rw-r--r--  1 asakunotomohiro  staff  14588  6 23 00:33 keymap.c
-rw-r--r--  1 asakunotomohiro  staff   1475  6 23 00:33 config.h
$
```

<a id="keyboard_qmk_planck_make_qmkcompile"></a>
以下、qmkファームウェアディレクトリ直下でqmkコンパイル実施。
```terminal
$ pwd
/Users/asakunotomohiro/qmkFirmware/
$ qmk compile -kb planck/rev7 -km asakunotomohiro
Ψ Compiling keymap with gmake --jobs=1 planck/rev7:asakunotomohiro


Making planck/rev7 with keymap asakunotomohiro

Generating: .build/obj_planck_rev7_asakunotomohiro/src/info_deps.d                                  [OK]
arm-none-eabi-gcc (GNU Tools for Arm Embedded Processors 8-2019-q3-update) 8.3.1 20190703 (release) [gcc-8-branch revision 273027]
Copyright (C) 2018 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
（略）
Compiling: platforms/chibios/synchronization_util.c                                                 [OK]
Linking: .build/planck_rev7_asakunotomohiro.elf                                                     [OK]
Creating binary load file for flashing: .build/planck_rev7_asakunotomohiro.bin                      [OK]
Creating load file for flashing: .build/planck_rev7_asakunotomohiro.hex                             [OK]

Size after:
   text   data      bss     dec     hex filename
      0   54264       0   54264    d3f8 planck_rev7_asakunotomohiro.bin

Copying planck_rev7_asakunotomohiro.bin to qmk_firmware folder                                      [OK]
(Firmware size check does not yet support STM32F303; skipping)
$
```

<a id="keyboard_qmk_planck_make_makecompile"></a>
以下、上記のqmkコンパイルではなく、makeコンパイルでの作業。
```terminal
$ pwd
/Users/asakunotomohiro/qmkFirmware/
$ make planck/rev7:asakunotomohiro
Making planck/rev7 with keymap asakunotomohiro

arm-none-eabi-gcc (GNU Tools for Arm Embedded Processors 8-2019-q3-update) 8.3.1 20190703 (release) [gcc-8-branch revision 273027]
Copyright (C) 2018 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
（略）
Copying planck_rev7_asakunotomohiro.bin to qmk_firmware folder                                      [OK]
(Firmware size check does not yet support STM32F303; skipping)
$
```

<a id="keyboard_qmk_planck_make_qmkflash"></a>
以下、qmkファームウェアディレクトリ直下でqmkファイル書き込み実施。
```terminal
$ qmk flash -kb planck/rev7 -km asakunotomohiro	←☆書き込む。
Ψ Compiling keymap with gmake --jobs=1 planck/rev7:asakunotomohiro:flash


Making planck/rev7 with keymap asakunotomohiro and target flash
（略）
Copying planck_rev7_asakunotomohiro.bin to qmk_firmware folder                                      [OK]
Flashing for bootloader: stm32-dfu
Bootloader not found. Make sure the board is in bootloader mode. See https://docs.qmk.fm/#/newbs_flashing
 Trying again every 0.5s (Ctrl+C to cancel).............	←☆キーボード裏のリセットボタンを押しておく必要がある。
dfu-util 0.11
（略）
DFU mode device DFU version 011a
Device returned transfer size 2048
DfuSe interface name: "Internal Flash  "
Downloading element to address = 0x08000000, size = 54264
Erase       [=========================] 100%        54264 bytes
Erase    done.
Download    [=========================] 100%        54264 bytes
Download done.
File downloaded successfully
Submitting leave request...
Transitioning to dfuMANIFEST state
$
```
物理ボタンではなく、ソフトウェア上のリセットボタンでも問題ない。  

<a id="keyboard_qmk_planck_make_makeflash"></a>
以下、qmkファームウェアディレクトリ直下でmakeファイル書き込み実施。
```terminal
$ make planck/rev7:asakunotomohiro:dfu-util	←☆書き込み(Planckバージョンによって末尾の文字列が変わる)。
Making planck/rev7 with keymap asakunotomohiro and target dfu-util

arm-none-eabi-gcc (GNU Tools for Arm Embedded Processors 8-2019-q3-update) 8.3.1 20190703 (release) [gcc-8-branch revision 273027]
Copyright (C) 2018 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
（略）
Download done.
File downloaded successfully
Submitting leave request...
Transitioning to dfuMANIFEST state
$
```
今後は新しいPlanckを手に入れることを考えれば、**dfu-util**を使うことになるだろう。  
もし、古いPlanckを使う場合は、**dfu**を使うようだ。  
makeの場合は、コンパイルと書き込みが同時にできるが、qmkコマンドではそれができないのだろうか。
不便だ。  

<details><summary>書き込み失敗1回目。</summary>

```terminal
$ make planck/rev7:asakunotomohiro:avrdude	←☆書き込めるはずだが、エラーになる。
Making planck/rev7 with keymap asakunotomohiro and target avrdude

make[1]: *** No rule to make target `avrdude'.  Stop.
Make finished with errors
make: *** [planck/rev7:asakunotomohiro:avrdude] Error 1
$
```
avrdudeとやらがインストールされていないのが原因？

</details>


<a id="keyboard_zmk"></a>
## ZMKによるキーマップ変更方法について。
私は、ZMKを使い、組み立てたキーボードにキーマップを書き込みたいと思っている。  
大本：<https://zmk.dev/>  
正確には、自分専用に作成したキーマップをキーボードに書き込むつもりだ(重複表現)。  

* 作業手順(keyboardioによる**Kaleidoscope**リポジトリ利用が前提)  
  * 利用URL：<https://github.com/keyboardio/Kaleidoscope>  
  1. [zmk環境構築(フォーク)](#keyboard_zmk_forks)  
  1. [Kaleidoscopeのzmk環境構築(クローン)](#keyboard_zmk_clone)  
  1. [zmkに必須のソフトウェアインストール(ZEPHYRプロジェクトの環境構築)](#keyboard_zmk_dependenceInstall)  
  1. [zmk環境構築用に環境変数設定](#keyboard_zmk_environmentVar)  
  1. [zmk環境構築用としてPythonの仮想環境にwestインストール](#keyboard_zmk_installwestPythonVirtualEnv)  
  1. [zmk環境構築用としてZephyr SDKのインストール。](#keyboard_zmk_installZephyrsdk)  
  1. [Kaleidoscope環境構築(セットアップ)](#keyboard_kaleidoscope_makesetup)  
  1. [Kaleidoscope環境構築(コンパイル)](#keyboard_kaleidoscope_makecompile)  
  1. [Kaleidoscope環境構築(焼き付け)](#keyboard_kaleidoscope_makeflash)  


<a id="keyboard_zmk_forks"></a>
### zmk環境構築(フォーク)。
大本：<https://github.com/zmkfirmware/zmk/>  
※Githubにログイン前提。  

* フォーク手順  
  ※フォークする場合、プルリクエストを送る意思があると判断されるため、行わない場合はリポジトリをzipファイル形式でローカルにダウンロードするのがいいかもしれない。  
  1. ブランチ名の右側に「**Fork**」項目があり、その右側の下向き星印をクリックする。  
     プルダウンが表示されること。  
  1. 新しいフォークを選ぶ。  
     「**Create a new fork**」をクリックすること。  
  1. フォーク画面にそれぞれ記入する。  
     * リポジトリ名を付ける(混乱しないためにも同名が望ましいだろう)。  
     * 一言説明を付ける(**Description**はオプションだが変更せずにそのままで問題ない)。  
     * マスターブランチのみコピーを選ぶ(私は**Copy the `master` branch only**にチェックしたが、好みで)。  
  1. **Create fork**ボタン押下する。  
     フォークが行われる。  


<a id="keyboard_zmk_clone"></a>
### zmk環境構築(クローン)。

* zmkリポジトリのクローン手順  
  * `git clone https://github.com/keyboardio/keyboardio-preonic-zmk-config.git`  

```terminal
$ git clone https://github.com/keyboardio/keyboardio-preonic-zmk-config
Cloning into 'keyboardio-preonic-zmk-config'...
remote: Enumerating objects: 83, done.
remote: Counting objects: 100% (16/16), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 83 (delta 8), reused 11 (delta 6), pack-reused 67 (from 1)
Receiving objects: 100% (83/83), 15.00 KiB | 1.50 MiB/s, done.
Resolving deltas: 100% (21/21), done.
$ cd keyboardio-preonic-zmk-config
```

* keyboardioによるKaleidoscopeリポジトリのクローン手順(私のアカウントにフォーク済み)。  
  * `git clone git@github:asakunotomohiro/Kaleidoscope.git`  

```terminal
$ git clone git@github:asakunotomohiro/Kaleidoscope.git kaleidoscope	←☆ユビキーのPIV利用。
Cloning into 'kaleidoscope'...
Enter PIN for 'asakunotomohiro': 1234	←☆ユビキーのPIV。
remote: Enumerating objects: 45734, done.
remote: Counting objects: 100% (295/295), done.
remote: Compressing objects: 100% (148/148), done.
remote: Total 45734 (delta 179), reused 147 (delta 147), pack-reused 45439 (from 3)
Receiving objects: 100% (45734/45734), 22.15 MiB | 6.00 MiB/s, done.
Resolving deltas: 100% (27679/27679), done.
$ cd kaleidoscope
```


<a id="keyboard_zmk_dependenceInstall"></a>
### zmk環境構築(必須ソフトウェアのインストール)
環境構築が入れ子になっており、大変見づらいのだが、ここの作業は、純粋な[zmk](https://zmk.dev/)に必要なソフトウェアをインストールする。  
純粋なzmkというが、正確には **[ZEPHYRプロジェクト](https://www.zephyrproject.org/)の[zmk](https://github.com/zmkfirmware/zmk/)というキーボードファームウェアであるため、まずは大本のZEPHYRプロジェクトの環境構築をする**という表現が適切になる。  
[インストール手順書](https://docs.zephyrproject.org/latest/develop/getting_started/index.html)に従う。  

* 必須ソフトウェア一覧。  
  * cmake  
  * ninja  
  * gperf  
  * python3  
  * python-tk  
  * ccache  
  * qemu  
  * dtc  
  * libmagic  
  * wget  
  * openocd  
  * 一括インストール。  
    `brew install cmake ninja gperf python3 python-tk ccache qemu dtc libmagic wget openocd`  

```terminal
brew install cmake ninja gperf python3 python-tk ccache qemu dtc libmagic wget openocd

$ ll -d ~/zephyrproject/
ls: /Users/asakunotomohiro/zephyrproject/: No such file or directory
$
$ brew list | grep 'cmake|ninja|gperf|python3|python-tk|ccache|qemu|dtc|libmagic|wget|openocd'	←☆インストール済みのソフトウェアを確認している(1つもないぞ!?)。
(standard input):128:wget2
$
$ cmake --version
zsh: command not found: cmake
$ ninja --version
zsh: command not found: ninja
$ gperf --version
GNU gperf 3.0.3
Copyright (C) 1989-1998, 2000-2004, 2006-2007 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
Written by Douglas C. Schmidt and Bruno Haible.
$ python3 --version
Python 3.13.5
$ python-tk --version
zsh: command not found: python-tk
$ ccache --version
zsh: command not found: ccache
$ qemu --version
zsh: command not found: qemu
$ dtc --version
zsh: command not found: dtc
$ libmagic --version
zsh: command not found: libmagic
$ wget --version
zsh: command not found: wget
$ openocd --version
zsh: command not found: openocd
$ brew install cmake ninja python-tk ccache qemu dtc libmagic wget openocd
==> Fetching downloads for: cmake, ninja, python-tk@3.13, ccache, qemu, dtc, libmagic, wget and open-ocd
==> Downloading https://ghcr.io/v2/homebrew/core/cmake/manifests/4.1.0
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/ninja/manifests/1.13.1
　　　・
　　　・
　　　・
If this is an upgrade and you have previously added the symlinks to
your PATH, you may need to modify it to the path specified above so
it points to the current version.

NOTE: ccache can prevent some software from compiling.
ALSO NOTE: The brew command, by design, will never use ccache.
$ echo $?
0
$ ll -d ~/zephyrproject/
ls: /Users/asakunotomohiro/zephyrproject/: No such file or directory
$
$ cmake --version
cmake version 4.1.0

CMake suite maintained and supported by Kitware (kitware.com/cmake).
$ ninja --version
1.13.1
$ python-tk --version
zsh: command not found: python-tk
$ ccache --version
ccache version 4.11.3 | head -4
Features: file-storage http-storage redis+unix-storage redis-storage

Copyright (C) 2002-2007 Andrew Tridgell
Copyright (C) 2009-2025 Joel Rosdahl and other contributors
$ qemu --version	←☆インストール問題なくできているが？
zsh: command not found: qemu
$ dtc --version
Version: DTC 1.7.2
$ libmagic --version	←☆インストール問題なくできているが？
zsh: command not found: libmagic
$ wget --version | head -3
GNU Wget 1.25.0 built on darwin24.1.0.

-cares +digest -gpgme +https +ipv6 +iri +large-file -metalink +nls 
$ openocd --version
Open On-Chip Debugger 0.12.0
Licensed under GNU GPL v2
For bug reports, read
	http://openocd.org/doc/doxygen/bugs.html
$
```


<a id="keyboard_zmk_environmentVar"></a>
### zmk環境構築用に環境変数設定。
pipコマンド用に、環境変数設定した。  
※私の場合は、**_zshrcファイル**に書き込んだ。

```terminal
$ pip list
zsh: command not found: pip
$ ll ~/.zprofile
ls: /Users/asakunotomohiro/.zprofile: No such file or directory
$ (echo; echo 'export PATH="'$(brew --prefix)'/opt/python/libexec/bin:$PATH"') >> ~/.zprofile
source ~/.zprofile
$ ll ~/.zprofile
-rw-r--r--  1 asakunotomohiro  staff  58  8 11 19:11 /Users/asakunotomohiro/.zprofile
$ cat ~/.zprofile

export PATH="/opt/homebrew/opt/python/libexec/bin:$PATH"
$ ll /opt/homebrew/opt/python/libexec/bin
total 0
lrwxr-xr-x  1 asakunotomohiro  admin  60  6 12 00:36 idle@ -> ../../Frameworks/Python.framework/Versions/3.13/bin/idle3.13
lrwxr-xr-x  1 asakunotomohiro  admin  17  6 12 00:36 pip@ -> ../../bin/pip3.13
lrwxr-xr-x  1 asakunotomohiro  admin  61  6 12 00:36 pydoc@ -> ../../Frameworks/Python.framework/Versions/3.13/bin/pydoc3.13
lrwxr-xr-x  1 asakunotomohiro  admin  62  6 12 00:36 python@ -> ../../Frameworks/Python.framework/Versions/3.13/bin/python3.13
lrwxr-xr-x  1 asakunotomohiro  admin  69  6 12 00:36 python-config@ -> ../../Frameworks/Python.framework/Versions/3.13/bin/python3.13-config
lrwxr-xr-x  1 asakunotomohiro  admin  19  6 12 00:36 wheel@ -> ../../bin/wheel3.13
$ pip --version
pip 25.1.1 from /opt/homebrew/lib/python3.13/site-packages/pip (python 3.13)
$
```


<a id="keyboard_zmk_installwestPythonVirtualEnv"></a>
### zmk環境構築用としてPythonの仮想環境にwestインストール。
やっていることは合っているのか？  

```terminal
$ ll ~/zephyrproject/.venv	←☆ファイルの確認。
ls: /Users/asakunotomohiro/zephyrproject/.venv: No such file or directory
$ python3 -m venv ~/zephyrproject/.venv	←☆何をしている？
$ ll ~/zephyrproject/.venv/bin/activate	←☆ファイルの確認。
-rw-r--r--  1 asakunotomohiro  staff  2184  8 11 21:45 /Users/asakunotomohiro/zephyrproject/.venv/bin/activate
$ source ~/zephyrproject/.venv/bin/activate	←☆仮想環境の読み込み？
(.venv) $ pip install west	←☆本命(?)のインストール。
Collecting west
  Downloading west-1.4.0-py3-none-any.whl.metadata (18 kB)
Collecting colorama (from west)
　　　・
　　　・
　　　・
Successfully built docopt
Installing collected packages: docopt, six, ruamel.yaml.clib, PyYAML, packaging, colorama, ruamel.yaml, python-dateutil, pykwalify, west
Successfully installed PyYAML-6.0.2 colorama-0.4.6 docopt-0.6.2 packaging-25.0 pykwalify-1.8.0 python-dateutil-2.9.0.post0 ruamel.yaml-0.18.14 ruamel.yaml.clib-0.2.12 six-1.17.0 west-1.4.0

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $ cd	←☆移動。
(.venv) $ ll ~/zephyrproject	←☆ディレクトリ内容の確認。
total 0
(.venv) $ west init ~/zephyrproject	←☆初期化作業。
=== Initializing in /Users/asakunotomohiro/zephyrproject
--- Cloning manifest repository from https://github.com/zephyrproject-rtos/zephyr
Cloning into '/Users/asakunotomohiro/zephyrproject/.west/manifest-tmp'...
remote: Enumerating objects: 1310241, done.
remote: Counting objects: 100% (229/229), done.
remote: Compressing objects: 100% (99/99), done.
remote: Total 1310241 (delta 143), reused 130 (delta 130), pack-reused 1310012 (from 1)
Receiving objects: 100% (1310241/1310241), 745.44 MiB | 22.95 MiB/s, done.
Resolving deltas: 100% (967741/967741), done.
Updating files: 100% (49317/49317), done.
--- setting manifest.path to zephyr
=== Initialized. Now run "west update" inside /Users/asakunotomohiro/zephyrproject.
(.venv) $ ll ~/zephyrproject	←☆ディレクトリ内容の確認。
total 0
drwxr-xr-x  51 asakunotomohiro  staff  1632  8 11 21:47 zephyr/
(.venv) $ cd ~/zephyrproject	←☆移動。
(.venv) $ west update	←☆何かのアップデート。
=== updating acpica (modules/lib/acpica):
--- acpica: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/acpica/.git/
--- acpica: fetching, need revision 8d24867bc9c9d81c81eeac59391cda59333affd4
remote: Enumerating objects: 144870, done.
remote: Counting objects: 100% (1260/1260), done.
　　　・
　　　・
　　　・
 * [new tag]         0.9.0             -> 0.9.0
 * [new tag]         0.9.1             -> 0.9.1
 * [new tag]         deprecated-master -> deprecated-master
 * [new tag]         inital-pr         -> inital-pr
 * [new tag]         old-structure     -> old-structure
HEAD is now at 9b07780 Update version to 0.9.1
HEAD is now at 9b07780 Update version to 0.9.1
(.venv) $ west zephyr-export	←☆何をしている？
Zephyr (/Users/asakunotomohiro/zephyrproject/zephyr/share/zephyr-package/cmake)
has been added to the user package registry in:
~/.cmake/packages/Zephyr

ZephyrUnittest (/Users/asakunotomohiro/zephyrproject/zephyr/share/zephyrunittest-package/cmake)
has been added to the user package registry in:
~/.cmake/packages/ZephyrUnittest

(.venv) $ west packages pip --install	←☆何かのインストール。
Ignoring windows-curses: markers 'sys_platform == "win32"' don't match your environment
Ignoring python-magic-bin: markers 'sys_platform == "win32"' don't match your environment
Collecting pyelftools>=0.29 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 7))
  Downloading pyelftools-0.32-py3-none-any.whl.metadata (372 bytes)
　　　・
　　　・
　　　・
  Created wheel for sh: filename=sh-1.14.3-py2.py3-none-any.whl size=39725 sha256=21a303aec10e4e5d496f7ac173e18e717c6300852afbef76bec8ff1240635317
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/f2/32/10/87b15c1764fc6841056de83c9b36443c568503d4b4762b32d6
  Building wheel for esptool (pyproject.toml) ... done
  Created wheel for esptool: filename=esptool-5.0.2-py3-none-any.whl size=464825 sha256=ef0daf20b9f5d82814277fb05875d7de8a472538f9e00a9ab4926a108f9383aa
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/c9/c0/10/5b2bbe9db921af1833ae7b1f955d07b39b4ff1c7aff484af1f
Successfully built crcmod hexdump spsdk-mcu-link spsdk-pyocd capstone intervaltree reuse cbor sh esptool
Installing collected packages: wcwidth, unidiff, t61codec, sortedcontainers, sly, sh, reedsolo, pyserial, pyelftools, polib, ply, intelhex, hexdump, fastjsonschema, crcmod, clang-format, cbor, boolean.py, bitarray, asn1crypto, appdirs, zipp, xmltodict, x690, wrapt, vermin, urllib3, uritools, typing-extensions, tqdm, tomlkit, tabulate, smmap, setuptools, semver, semantic-version, ruff, regex, pyusb, python-magic, pyparsing, pyjwt, pygments, pycparser, pyasn1, psutil, protobuf, prettytable, pluggy, platformdirs, Pillow, patool, pathspec, packaging, oscrypto, natsort, mypy_extensions, mdurl, mccabe, MarkupSafe, lxml, lpc_checksum, license-expression, libusbsio, lark, junitparser, isort, intervaltree, iniconfig, importlib-resources, idna, humanfriendly, grpcio, graphviz, filelock, dill, deepmerge, coverage, colorlog, click, charset_normalizer, chardet, certifi, cbor2, capstone, bitstring, beartype, attrs, astroid, argparse_addons, anytree, yamllint, wasmtime, sphinx-lint, setuptools-scm, requests, rdflib, python-debian, python-can, pytest, pylint, pylink-square, mypy, markdown-it-py, libusb_package, Jinja2, importlib-metadata, hidapi, grpcio-tools, gitdb, click-option-group, click-command-tree, cffi, bincopy, binaryornot, arrow, spsdk-mcu-link, spdx-tools, rich, reuse, pynacl, libuuu, junit2html, gitpython, gitlint-core, gcovr, cryptography, cmsis-pack-manager, canopen, rich_click, pyocd, imgtool, spsdk-pyocd, PyGithub, gitlint, esptool, spsdk
  Attempting uninstall: packaging
    Found existing installation: packaging 25.0
    Uninstalling packaging-25.0:
      Successfully uninstalled packaging-25.0
Successfully installed Jinja2-3.1.6 MarkupSafe-3.0.2 Pillow-11.3.0 PyGithub-2.7.0 anytree-2.13.0 appdirs-1.4.4 argparse_addons-0.12.0 arrow-1.2.3 asn1crypto-1.5.1 astroid-3.3.11 attrs-25.3.0 beartype-0.21.0 binaryornot-0.4.4 bincopy-20.1.0 bitarray-3.6.0 bitstring-4.3.1 boolean.py-5.0 canopen-2.4.1 capstone-4.0.2 cbor-1.0.0 cbor2-5.6.5 certifi-2025.8.3 cffi-1.17.1 chardet-5.2.0 charset_normalizer-3.4.3 clang-format-20.1.8 click-8.1.3 click-command-tree-1.2.0 click-option-group-0.5.7 cmsis-pack-manager-0.6.0 colorlog-6.9.0 coverage-7.10.3 crcmod-1.7 cryptography-44.0.3 deepmerge-2.0 dill-0.4.0 esptool-5.0.2 fastjsonschema-2.21.1 filelock-3.17.0 gcovr-8.3 gitdb-4.0.12 gitlint-0.19.1 gitlint-core-0.19.1 gitpython-3.1.45 graphviz-0.21 grpcio-1.74.0 grpcio-tools-1.68.0 hexdump-3.3 hidapi-0.14.0.post4 humanfriendly-10.0 idna-3.10 imgtool-2.2.0 importlib-metadata-6.11.0 importlib-resources-6.5.2 iniconfig-2.1.0 intelhex-2.3.0 intervaltree-3.1.0 isort-6.0.1 junit2html-31.0.2 junitparser-4.0.2 lark-1.2.2 libusb_package-1.0.26.3 libusbsio-2.1.13 libuuu-1.5.220 license-expression-30.4.4 lpc_checksum-3.0.0 lxml-6.0.0 markdown-it-py-4.0.0 mccabe-0.7.0 mdurl-0.1.2 mypy-1.17.1 mypy_extensions-1.1.0 natsort-8.4.0 oscrypto-1.3.0 packaging-24.2 pathspec-0.12.1 patool-4.0.1 platformdirs-4.3.8 pluggy-1.6.0 ply-3.11 polib-1.2.0 prettytable-3.14.0 protobuf-5.29.5 psutil-7.0.0 pyasn1-0.6.1 pycparser-2.22 pyelftools-0.32 pygments-2.19.2 pyjwt-2.10.1 pylink-square-1.6.0 pylint-3.3.8 pynacl-1.5.0 pyocd-0.36.0 pyparsing-3.2.3 pyserial-3.5 pytest-8.4.1 python-can-4.6.0 python-debian-1.0.1 python-magic-0.4.27 pyusb-1.2.1 rdflib-7.1.4 reedsolo-1.7.0 regex-2025.7.34 requests-2.32.4 reuse-5.0.2 rich-14.1.0 rich_click-1.8.9 ruff-0.11.11 semantic-version-2.10.0 semver-3.0.4 setuptools-80.9.0 setuptools-scm-8.1.0 sh-1.14.3 sly-0.5 smmap-5.0.2 sortedcontainers-2.4.0 spdx-tools-0.8.3 sphinx-lint-1.0.0 spsdk-2.6.0 spsdk-mcu-link-0.6.5 spsdk-pyocd-0.3.2 t61codec-1.0.1 tabulate-0.9.0 tomlkit-0.13.3 tqdm-4.67.1 typing-extensions-4.12.2 unidiff-0.7.5 uritools-5.0.0 urllib3-2.5.0 vermin-1.6.0 wasmtime-24.0.0 wcwidth-0.2.13 wrapt-1.17.2 x690-1.0.0.post1 xmltodict-0.14.2 yamllint-1.37.1 zipp-3.23.0

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $	←☆この仮想環境からどうやって抜け出るの？
```


<a id="keyboard_zmk_installZephyrsdk"></a>
### zmk環境構築用としてZephyr SDKのインストール。
今回もやっていることは合っているのか？  
[ツールチェーンZephyr SDK](https://docs.zephyrproject.org/latest/develop/toolchains/zephyr_sdk.html)の導入方法に従うのだろう。  

```terminal
$ cd ~/zephyrproject/zephyr
$ west sdk install
zsh: command not found: west
$ source ~/zephyrproject/.venv/bin/activate
(.venv) $ west sdk install
Found '/Users/asakunotomohiro/zephyrproject/zephyr/SDK_VERSION', installing version 0.17.2.
Fetching Zephyr SDK list...
Zephyr SDK version 0.17.2 is already installed at /Users/asakunotomohiro/zephyr-sdk-0.17.2. Using it.
Zephyr SDK 0.17.2 Setup
　　　・
　　　・
　　　・
toolchain_macos-aarch64_xtensa- 100%[====================================================>]  33.73M  1.52MB/s 時間 11s

Installing host tools ...
SKIPPED: macOS host tools are not available yet.

All done.
(.venv) $ echo $?
0
(.venv) $
(.venv) $ deactivate	←☆仮想環境から抜け出る。
$
```


<a id="keyboard_zmk_zephyr_kaleidoscope_python_build"></a>
### zmk環境構築用にkeyboardioのzmk環境をクローンした環境でコンパイル実施。

```terminal
$ cd /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config
$ ll -a
total 24
drwxr-xr-x   9 asakunotomohiro  staff   288  8 11 22:58 ./
drwxr-xr-x  12 asakunotomohiro  staff   384  8 11 22:58 .git/
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 12:42 zephyr/
drwxr-xr-x   4 asakunotomohiro  staff   128  8 11 12:42 config/
-rw-r--r--   1 asakunotomohiro  staff   741  8 11 12:42 build.yaml
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 12:42 boards/
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 12:42 .github/
drwxr-xr-x  29 asakunotomohiro  staff   928  8 11 12:42 ../
$ python3 -m venv .venv	←☆仮想環境作成。
$ ll -a
total 24
drwxr-xr-x   7 asakunotomohiro  staff   224  8 11 22:58 .venv/	←☆これができあがる。
drwxr-xr-x  10 asakunotomohiro  staff   320  8 11 22:58 ./
drwxr-xr-x  12 asakunotomohiro  staff   384  8 11 22:58 .git/
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 12:42 zephyr/
drwxr-xr-x   4 asakunotomohiro  staff   128  8 11 12:42 config/
-rw-r--r--   1 asakunotomohiro  staff   741  8 11 12:42 build.yaml
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 12:42 boards/
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 12:42 .github/
drwxr-xr-x  29 asakunotomohiro  staff   928  8 11 12:42 ../
$ git status	←☆仮想環境は、コミット対象外。
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
$
$ source .venv/bin/activate
(.venv) $ pip install west	←☆またインストールするのか(上記でやったのに、仮想環境だったばかりに今回も同じことを実施)。
Collecting west
  Using cached west-1.4.0-py3-none-any.whl.metadata (18 kB)
Collecting colorama (from west)
  Using cached colorama-0.4.6-py2.py3-none-any.whl.metadata (17 kB)
Collecting PyYAML>=5.1 (from west)
  Using cached PyYAML-6.0.2-cp313-cp313-macosx_11_0_arm64.whl.metadata (2.1 kB)
Collecting pykwalify (from west)
  Using cached pykwalify-1.8.0-py2.py3-none-any.whl.metadata (5.3 kB)
Collecting packaging (from west)
  Using cached packaging-25.0-py3-none-any.whl.metadata (3.3 kB)
Collecting docopt>=0.6.2 (from pykwalify->west)
  Using cached docopt-0.6.2-py2.py3-none-any.whl
Collecting python-dateutil>=2.8.0 (from pykwalify->west)
  Using cached python_dateutil-2.9.0.post0-py2.py3-none-any.whl.metadata (8.4 kB)
Collecting ruamel.yaml>=0.16.0 (from pykwalify->west)
  Using cached ruamel.yaml-0.18.14-py3-none-any.whl.metadata (24 kB)
Collecting six>=1.5 (from python-dateutil>=2.8.0->pykwalify->west)
  Using cached six-1.17.0-py2.py3-none-any.whl.metadata (1.7 kB)
Collecting ruamel.yaml.clib>=0.2.7 (from ruamel.yaml>=0.16.0->pykwalify->west)
  Using cached ruamel.yaml.clib-0.2.12-cp313-cp313-macosx_14_0_arm64.whl.metadata (1.2 kB)
Using cached west-1.4.0-py3-none-any.whl (104 kB)
Using cached PyYAML-6.0.2-cp313-cp313-macosx_11_0_arm64.whl (171 kB)
Using cached colorama-0.4.6-py2.py3-none-any.whl (25 kB)
Using cached packaging-25.0-py3-none-any.whl (66 kB)
Using cached pykwalify-1.8.0-py2.py3-none-any.whl (24 kB)
Using cached python_dateutil-2.9.0.post0-py2.py3-none-any.whl (229 kB)
Using cached ruamel.yaml-0.18.14-py3-none-any.whl (118 kB)
Using cached ruamel.yaml.clib-0.2.12-cp313-cp313-macosx_14_0_arm64.whl (132 kB)
Using cached six-1.17.0-py2.py3-none-any.whl (11 kB)
Installing collected packages: docopt, six, ruamel.yaml.clib, PyYAML, packaging, colorama, ruamel.yaml, python-dateutil, pykwalify, west
Successfully installed PyYAML-6.0.2 colorama-0.4.6 docopt-0.6.2 packaging-25.0 pykwalify-1.8.0 python-dateutil-2.9.0.post0 ruamel.yaml-0.18.14 ruamel.yaml.clib-0.2.12 six-1.17.0 west-1.4.0

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $
(.venv) $ west init
=== Initializing in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config
--- Cloning manifest repository from https://github.com/zephyrproject-rtos/zephyr
Cloning into '/Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.west/manifest-tmp'...
remote: Enumerating objects: 1310241, done.
remote: Counting objects: 100% (221/221), done.
remote: Compressing objects: 100% (92/92), done.
remote: Total 1310241 (delta 140), reused 129 (delta 129), pack-reused 1310020 (from 1)
Receiving objects: 100% (1310241/1310241), 756.92 MiB | 22.67 MiB/s, done.
Resolving deltas: 100% (968588/968588), done.
Updating files: 100% (49317/49317), done.
FATAL ERROR: target directory already exists (/Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/zephyr)
(.venv) $ echo $?
1
(.venv) $
(.venv) $ cd ~/zephyrproject	←☆同じ場所でできないようなので、上記で実施した場所に移動する。
(.venv) $ west update
=== updating acpica (modules/lib/acpica):
HEAD is now at 8d24867bc Merge pull request #5 from dcpleung/kernel/mm_z_phys_map_unmap_rename
=== updating cmsis (modules/hal/cmsis):
HEAD is now at 512cc7e cmsis: pac_armv81.h missing
=== updating cmsis-dsp (modules/lib/cmsis-dsp):
HEAD is now at d80a49b2 do not generate warnings when scalar functions are used with MVE
=== updating cmsis-nn (modules/lib/cmsis-nn):
HEAD is now at e9328d6 manifest: zephyr module file
=== updating cmsis_6 (modules/hal/cmsis_6):
HEAD is now at 06d952b6 IAR LDR{,B,H}T fix (#242)
=== updating edtt (tools/edtt):
HEAD is now at b9ca3c7 Fix for for python >= 3.11
=== updating fatfs (modules/fs/fatfs):
HEAD is now at 18ad393 fs: Update driver to version 0.16
=== updating hal_adi (modules/hal/adi):
HEAD is now at d2886b8 feat(PeriphDrivers): Add ECC-aware flash read function for MAX32657
=== updating hal_afbr (modules/hal/afbr):
HEAD is now at 4e1eea7 general: MAKE_VERSION is defined in other modules so let's change it
=== updating hal_ambiq (modules/hal/ambiq):
HEAD is now at e921258 hal: use the cmsis_6 define name
=== updating hal_atmel (modules/hal/atmel):
HEAD is now at ca7e4c6 sam3x: spi: missing adc macro
=== updating hal_bouffalolab (modules/hal/bouffalolab):
HEAD is now at 5811738 bflb: add register files for bl60x
=== updating hal_espressif (modules/hal/espressif):
HEAD is now at 883b9e84c8 loader: adjust segment logging output
=== updating hal_ethos_u (modules/hal/ethos_u):
HEAD is now at 50ddffc Cache optimizations
=== updating hal_gigadevice (modules/hal/gigadevice):
HEAD is now at 2994b7d README.md: add pllmf and pack exception for gd32a50x
=== updating hal_infineon (modules/hal/infineon):
HEAD is now at f78b8f8 hal: infineon: Add option to disable SDIO pullups during SPI sleep
=== updating hal_intel (modules/hal/intel):
HEAD is now at 0447cd2 Update pm_regs.h
=== updating hal_microchip (modules/hal/microchip):
HEAD is now at 2c5eb6b hal: microchip: sam: Align DFP and SOC naming with mainline review
=== updating hal_nordic (modules/hal/nordic):
HEAD is now at 2f5d4e5 nrfx: Update to version 3.13.0
=== updating hal_nuvoton (modules/hal/nuvoton):
HEAD is now at be1042d hal:nuvoton:m55m1: support emac
=== updating hal_nxp (modules/hal/nxp):
HEAD is now at 2de68b60 conn_fwloader: only write CAU temperature for Wi-Fi case
=== updating hal_openisa (modules/hal/openisa):
HEAD is now at eabd530 fix-double-promotion in fsl_xcvr_trim
=== updating hal_quicklogic (modules/hal/quicklogic):
HEAD is now at bad8944 HAL: eoss3_dev: add missing `__cplusplus` handling
=== updating hal_renesas (modules/hal/renesas):
HEAD is now at 1372089 hal: renesas: rx: Initial support for RX261 SOC
=== updating hal_rpi_pico (modules/hal/rpi_pico):
HEAD is now at 5a981c7 Merge pull request #11 from hanan619/zephyr
=== updating hal_silabs (modules/hal/silabs):
HEAD is now at 13343bc simplicity_sdk: Add SDK files for EFR32MG22 SoCs
=== updating hal_st (modules/hal/st):
HEAD is now at 9f81b44 sensor/stmemsc: Align stmemsc i/f to v2.9.1
=== updating hal_stm32 (modules/hal/stm32):
HEAD is now at 1e753266 license: Update Synopsys license terms in the license file and code
=== updating hal_tdk (modules/hal/tdk):
HEAD is now at 6727477 Merge pull request #8 from tdk-invn-oss/main
=== updating hal_telink (modules/hal/telink):
HEAD is now at 4226c7f drivers: Disable BLE support
=== updating hal_ti (modules/hal/ti):
HEAD is now at 9c68778 simplelink_lpf3: cc23x0r5: Remove vims related files
=== updating hal_wch (modules/hal/wch):
HEAD is now at 6dd3137 hal: wch: update the HAL to pull in CH32V00x support
=== updating hal_wurthelektronik (modules/hal/wurthelektronik):
HEAD is now at e3e2797 Remove preprocessor warnings for not enabling float
=== updating hal_xtensa (modules/hal/xtensa):
HEAD is now at b38620c zephyr: Add SoC overlay for i.MXRT700 HiFi1 DSP
=== updating hostap (modules/lib/hostap):
HEAD is now at c55683ce5 [fromlist] SME: Add configurable driver processing time
=== updating liblc3 (modules/lib/liblc3):
HEAD is now at 48bbd3e Rename lc3 python package to lc3py, and bump version to 1.1.2
=== updating libmctp (modules/lib/libmctp):
HEAD is now at b97860e build MCTP zephyr library only when CONFIG_MCTP is enabled
=== updating libmetal (modules/hal/libmetal):
HEAD is now at 91d3863 lib: update libmetal to release v2025.04.0
=== updating littlefs (modules/fs/littlefs):
HEAD is now at 8f5ca34 Merge pull request #19 from mkaranki/update-to-v2.10.2
=== updating loramac-node (modules/lib/loramac-node):
HEAD is now at fb00b383 zephyr: configure FragDecoder using Kconfig
=== updating lvgl (modules/lib/gui/lvgl):
HEAD is now at b03edc8e6 fix: ifdef function to avoid unused function build warning
=== updating mbedtls (modules/crypto/mbedtls):
HEAD is now at 85440ef5f Merge pull request #74 from ceolin/v3.6.4
=== updating mcuboot (bootloader/mcuboot):
HEAD is now at 4e108f70 boot: zephyr: adjust sample.yaml to pass USB deprecation process
=== updating mipi-sys-t (modules/debug/mipi-sys-t):
HEAD is now at 33e5c23 Fix for warning of potential error using = instead of ==
=== updating nanopb (modules/lib/nanopb):
HEAD is now at 7307ce3 Update README.md (#1042)
=== updating net-tools (tools/net-tools):
HEAD is now at 64bf49a http/https-server: Use byte array for payload
=== updating nrf_hw_models (modules/bsim_hw_models/nrf_hw_models):
HEAD is now at 40403f5 TIMER: Bugfix: Be sure to not use more than BITMODE bits
=== updating nrf_wifi (modules/lib/nrf_wifi):
HEAD is now at 787eea1 Fix double pull of raw TX header
=== updating open-amp (modules/lib/open-amp):
HEAD is now at c30a6d8 lib: update open-amp lib to SHA 3737f8b18ad2
=== updating openthread (modules/lib/openthread):
HEAD is now at 3ae741f95 [instance] fix index computation in multi-instances context (#11099)
=== updating percepio (modules/debug/percepio):
HEAD is now at 49e6dc2 Merge branch 'main' into zephyr
=== updating picolibc (modules/lib/picolibc):
HEAD is now at 560946f26 Delete obsoleted _syslist.h
=== updating segger (modules/debug/segger):
HEAD is now at cf56b1d readme: Add readme
=== updating trusted-firmware-a (modules/tee/tf-a/trusted-firmware-a):
HEAD is now at 713ffbf96 Merge pull request #4 from ceolin/v2.10.4
=== updating trusted-firmware-m (modules/tee/tf-m/trusted-firmware-m):
HEAD is now at 021e2bbd5 mbedtls: guard ecc_conv_scalar_to_mpi based on usage
=== updating uoscore-uedhoc (modules/lib/uoscore-uedhoc):
HEAD is now at 54abc10 Merge pull request #5 from rlubos/upmerge-02-2025
=== updating zcbor (modules/lib/zcbor):
HEAD is now at 9b07780 Update version to 0.9.1
(.venv) $ echo $?
0
(.venv) $
(.venv) $ ll -a
total 0
drwxr-x---+ 81 asakunotomohiro  staff  2592  8 11 23:12 ../
drwxr-xr-x   8 asakunotomohiro  staff   256  8 11 22:11 .venv/
drwxr-xr-x   9 asakunotomohiro  staff   288  8 11 21:51 modules/
drwxr-xr-x   4 asakunotomohiro  staff   128  8 11 21:50 tools/
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 21:50 bootloader/
drwxr-xr-x   8 asakunotomohiro  staff   256  8 11 21:50 ./
drwxr-xr-x   3 asakunotomohiro  staff    96  8 11 21:47 .west/
drwxr-xr-x  51 asakunotomohiro  staff  1632  8 11 21:47 zephyr/
(.venv) $ west zephyr-export
Zephyr (/Users/asakunotomohiro/zephyrproject/zephyr/share/zephyr-package/cmake)
has been added to the user package registry in:
~/.cmake/packages/Zephyr

ZephyrUnittest (/Users/asakunotomohiro/zephyrproject/zephyr/share/zephyrunittest-package/cmake)
has been added to the user package registry in:
~/.cmake/packages/ZephyrUnittest

(.venv) $ west packages pip --install	←☆またインストール(省略されないの？)。
Ignoring windows-curses: markers 'sys_platform == "win32"' don't match your environment
Ignoring python-magic-bin: markers 'sys_platform == "win32"' don't match your environment
Collecting pyelftools>=0.29 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 7))
  Using cached pyelftools-0.32-py3-none-any.whl.metadata (372 bytes)
Requirement already satisfied: PyYAML>=6.0 in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 11)) (6.0.2)
Requirement already satisfied: pykwalify in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 14)) (1.8.0)
Collecting canopen (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 17))
  Using cached canopen-2.4.1-py3-none-any.whl.metadata (7.0 kB)
Requirement already satisfied: packaging in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 18)) (25.0)
Collecting patool>=2.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 19))
  Using cached patool-4.0.1-py2.py3-none-any.whl.metadata (4.5 kB)
Collecting psutil>=5.6.6 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 20))
  Using cached psutil-7.0.0-cp36-abi3-macosx_11_0_arm64.whl.metadata (22 kB)
Collecting pylink-square (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 21))
  Using cached pylink_square-1.6.0-py2.py3-none-any.whl.metadata (5.8 kB)
Collecting pyserial (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 22))
  Using cached pyserial-3.5-py2.py3-none-any.whl.metadata (1.6 kB)
Collecting requests>=2.32.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Using cached requests-2.32.4-py3-none-any.whl.metadata (4.9 kB)
Collecting semver (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 24))
  Using cached semver-3.0.4-py3-none-any.whl.metadata (6.8 kB)
Collecting tqdm>=4.67.1 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 25))
  Using cached tqdm-4.67.1-py3-none-any.whl.metadata (57 kB)
Collecting reuse (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached reuse-5.0.2-cp313-cp313-macosx_15_0_arm64.whl
Collecting anytree (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 29))
  Using cached anytree-2.13.0-py3-none-any.whl.metadata (8.0 kB)
Collecting intelhex (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 32))
  Using cached intelhex-2.3.0-py2.py3-none-any.whl.metadata (2.7 kB)
Requirement already satisfied: west>=0.14.0 in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 36)) (1.4.0)
Requirement already satisfied: colorama in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 7)) (0.4.6)
Collecting ply>=3.10 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 10))
  Using cached ply-3.11-py2.py3-none-any.whl.metadata (844 bytes)
Collecting gcovr>=6.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 13))
  Using cached gcovr-8.3-py3-none-any.whl.metadata (10 kB)
Collecting coverage (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 14))
  Using cached coverage-7.10.3-cp313-cp313-macosx_11_0_arm64.whl.metadata (8.9 kB)
Collecting pytest (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 17))
  Using cached pytest-8.4.1-py3-none-any.whl.metadata (7.7 kB)
Collecting mypy (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 18))
  Using cached mypy-1.17.1-cp313-cp313-macosx_11_0_arm64.whl.metadata (2.2 kB)
Collecting junitparser>=3.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 21))
  Using cached junitparser-4.0.2-py3-none-any.whl.metadata (9.5 kB)
Collecting pyocd>=0.35.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached pyocd-0.38.0-py3-none-any.whl.metadata (11 kB)
Collecting tabulate (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 9))
  Using cached tabulate-0.9.0-py3-none-any.whl.metadata (34 kB)
Collecting natsort (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 10))
  Using cached natsort-8.4.0-py3-none-any.whl.metadata (21 kB)
Collecting cbor>=1.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 13))
  Using cached cbor-1.0.0-cp313-cp313-macosx_15_0_arm64.whl
Collecting python-can>=4.3.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 19))
  Using cached python_can-4.6.0-py3-none-any.whl.metadata (8.7 kB)
Collecting spdx-tools (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Using cached spdx_tools-0.8.3-py3-none-any.whl.metadata (14 kB)
Collecting gitpython>=3.1.41 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 7))
  Using cached gitpython-3.1.45-py3-none-any.whl.metadata (13 kB)
Collecting gitlint (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Using cached gitlint-0.19.1-py3-none-any.whl.metadata (3.1 kB)
Collecting junit2html (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 13))
  Using cached junit2html-31.0.2-py3-none-any.whl.metadata (393 bytes)
Collecting lpc_checksum (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 16))
  Using cached lpc_checksum-3.0.0-py3-none-any.whl.metadata (2.5 kB)
Collecting spsdk==2.6.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached spsdk-2.6.0-py3-none-any.whl.metadata (68 kB)
Collecting Pillow>=10.3.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 22))
  Using cached pillow-11.3.0-cp313-cp313-macosx_11_0_arm64.whl.metadata (9.0 kB)
Collecting PyGithub (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 25))
  Using cached pygithub-2.7.0-py3-none-any.whl.metadata (3.9 kB)
Collecting graphviz (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 28))
  Using cached graphviz-0.21-py3-none-any.whl.metadata (12 kB)
Collecting clang-format>=15.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 5))
  Using cached clang_format-20.1.8-py2.py3-none-macosx_11_0_arm64.whl.metadata (4.7 kB)
Collecting lxml>=5.3.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 8))
  Using cached lxml-6.0.0-cp313-cp313-macosx_10_13_universal2.whl.metadata (6.6 kB)
Collecting pylint>=3 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Using cached pylint-3.3.8-py3-none-any.whl.metadata (12 kB)
Collecting python-magic (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 12))
  Using cached python_magic-0.4.27-py2.py3-none-any.whl.metadata (5.8 kB)
Collecting ruff==0.11.11 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 13))
  Using cached ruff-0.11.11-py3-none-macosx_11_0_arm64.whl.metadata (25 kB)
Collecting sphinx-lint (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 14))
  Using cached sphinx_lint-1.0.0-py3-none-any.whl.metadata (5.7 kB)
Collecting unidiff (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 15))
  Using cached unidiff-0.7.5-py2.py3-none-any.whl.metadata (4.6 kB)
Collecting vermin (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 16))
  Using cached vermin-1.6.0-py2.py3-none-any.whl.metadata (18 kB)
Collecting yamllint (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 17))
  Using cached yamllint-1.37.1-py3-none-any.whl.metadata (4.3 kB)
Collecting esptool>=5.0.2 (from -r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Using cached esptool-5.0.2-py3-none-any.whl
Collecting imgtool>=2.2.0 (from -r /Users/asakunotomohiro/zephyrproject/bootloader/mcuboot/zephyr/requirements.txt (line 2))
  Using cached imgtool-2.2.0-py3-none-any.whl.metadata (614 bytes)
Collecting grpcio-tools==1.68.0 (from -r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 1))
  Using cached grpcio_tools-1.68.0-cp313-cp313-macosx_10_13_universal2.whl.metadata (5.3 kB)
Collecting setuptools>=66.1.0 (from -r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 2))
  Using cached setuptools-80.9.0-py3-none-any.whl.metadata (6.6 kB)
Collecting asn1crypto<1.6,>=1.2 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached asn1crypto-1.5.1-py2.py3-none-any.whl.metadata (13 kB)
Collecting bincopy<20.2,>=17.14.5 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached bincopy-20.1.0-py3-none-any.whl.metadata (7.2 kB)
Collecting bitstring<4.4,>=3.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached bitstring-4.3.1-py3-none-any.whl.metadata (5.3 kB)
Collecting click-command-tree<1.3 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached click_command_tree-1.2.0-1-py3-none-any.whl.metadata (1.7 kB)
Collecting click-option-group<0.6,>=0.3.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached click_option_group-0.5.7-py3-none-any.whl.metadata (5.8 kB)
Collecting click!=8.1.4,<8.2,>=7.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached click-8.1.8-py3-none-any.whl.metadata (2.3 kB)
Collecting crcmod<1.8 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached crcmod-1.7-cp313-cp313-macosx_15_0_arm64.whl
Collecting cryptography<44.1,>=42.0.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached cryptography-44.0.3-cp39-abi3-macosx_10_9_universal2.whl.metadata (5.7 kB)
Collecting deepmerge<2.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached deepmerge-2.0-py3-none-any.whl.metadata (3.5 kB)
Collecting fastjsonschema<2.22,>=2.15.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached fastjsonschema-2.21.1-py3-none-any.whl.metadata (2.2 kB)
Collecting filelock<3.18,>=3 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached filelock-3.17.0-py3-none-any.whl.metadata (2.9 kB)
Collecting hexdump<3.4 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached hexdump-3.3-py3-none-any.whl
Collecting importlib-metadata<6.12 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached importlib_metadata-6.11.0-py3-none-any.whl.metadata (4.9 kB)
Collecting libusbsio<2.2,>=2.1.12 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached libusbsio-2.1.13-py3-none-any.whl.metadata (6.0 kB)
Collecting libuuu<1.6 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached libuuu-1.5.220-py3-none-any.whl.metadata (2.5 kB)
Collecting oscrypto<1.4 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached oscrypto-1.3.0-py2.py3-none-any.whl.metadata (15 kB)
Collecting packaging (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 18))
  Using cached packaging-24.2-py3-none-any.whl.metadata (3.2 kB)
Collecting platformdirs<4.4,>=3.9.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached platformdirs-4.3.8-py3-none-any.whl.metadata (12 kB)
Collecting prettytable<3.15,>=3.12 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached prettytable-3.14.0-py3-none-any.whl.metadata (30 kB)
Collecting pyasn1<0.7,>=0.6 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached pyasn1-0.6.1-py3-none-any.whl.metadata (8.4 kB)
Requirement already satisfied: ruamel.yaml<0.19,>=0.17 in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19)) (0.18.14)
Collecting setuptools-scm<8.2 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached setuptools_scm-8.1.0-py3-none-any.whl.metadata (6.6 kB)
Collecting sly<0.6 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached sly-0.5-py3-none-any.whl.metadata (373 bytes)
Collecting spsdk-mcu-link<0.7,>=0.3.2 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached spsdk_mcu_link-0.6.5-py3-none-any.whl
Collecting spsdk-pyocd<0.4,>=0.2.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached spsdk_pyocd-0.3.2-py3-none-any.whl
Collecting typing-extensions<4.13 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached typing_extensions-4.12.2-py3-none-any.whl.metadata (3.0 kB)
Collecting x690<1.1,>=1.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached x690-1.0.0.post1-py3-none-any.whl.metadata (6.2 kB)
Collecting protobuf<6.0dev,>=5.26.1 (from grpcio-tools==1.68.0->-r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 1))
  Using cached protobuf-5.29.5-cp38-abi3-macosx_10_9_universal2.whl.metadata (592 bytes)
Collecting grpcio>=1.68.0 (from grpcio-tools==1.68.0->-r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 1))
  Using cached grpcio-1.74.0-cp313-cp313-macosx_11_0_universal2.whl.metadata (3.8 kB)
Collecting charset_normalizer<4,>=2 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Using cached charset_normalizer-3.4.3-cp313-cp313-macosx_10_13_universal2.whl.metadata (36 kB)
Collecting idna<4,>=2.5 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Using cached idna-3.10-py3-none-any.whl.metadata (10 kB)
Collecting urllib3<3,>=1.21.1 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Using cached urllib3-2.5.0-py3-none-any.whl.metadata (6.5 kB)
Collecting certifi>=2017.4.17 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Using cached certifi-2025.8.3-py3-none-any.whl.metadata (2.4 kB)
Collecting humanfriendly (from bincopy<20.2,>=17.14.5->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached humanfriendly-10.0-py2.py3-none-any.whl.metadata (9.2 kB)
Collecting argparse_addons>=0.4.0 (from bincopy<20.2,>=17.14.5->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached argparse_addons-0.12.0-py3-none-any.whl.metadata (2.8 kB)
Collecting bitarray<4.0,>=3.0.0 (from bitstring<4.4,>=3.1->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached bitarray-3.6.0-cp313-cp313-macosx_11_0_arm64.whl.metadata (35 kB)
Collecting cffi>=1.12 (from cryptography<44.1,>=42.0.0->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached cffi-1.17.1-cp313-cp313-macosx_11_0_arm64.whl.metadata (1.5 kB)
Collecting zipp>=0.5 (from importlib-metadata<6.12->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached zipp-3.23.0-py3-none-any.whl.metadata (3.6 kB)
Collecting wcwidth (from prettytable<3.15,>=3.12->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached wcwidth-0.2.13-py2.py3-none-any.whl.metadata (14 kB)
Requirement already satisfied: ruamel.yaml.clib>=0.2.7 in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from ruamel.yaml<0.19,>=0.17->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19)) (0.2.12)
Collecting wasmtime~=24.0.0 (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached wasmtime-24.0.0-py3-none-macosx_11_0_arm64.whl.metadata (7.4 kB)
Collecting pyusb~=1.2.1 (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached pyusb-1.2.1-py3-none-any.whl.metadata (2.2 kB)
Collecting hidapi~=0.14.0.post2 (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached hidapi-0.14.0.post4-cp313-cp313-macosx_11_0_arm64.whl.metadata (3.6 kB)
Collecting libusb_package (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached libusb_package-1.0.26.3-cp313-cp313-macosx_11_0_arm64.whl.metadata (6.2 kB)
Collecting pyocd>=0.35.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached pyocd-0.36.0-py3-none-any.whl.metadata (11 kB)
Collecting capstone<5.0,>=4.0 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached capstone-4.0.2-py3-none-macosx_15_0_arm64.whl
Collecting cmsis-pack-manager<1.0,>=0.5.2 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached cmsis_pack_manager-0.6.0-py3-none-macosx_10_12_universal2.whl.metadata (3.6 kB)
Collecting importlib-resources (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached importlib_resources-6.5.2-py3-none-any.whl.metadata (3.9 kB)
Collecting intervaltree<4.0,>=3.0.2 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached intervaltree-3.1.0-py2.py3-none-any.whl
Collecting lark<2.0,>=1.1.5 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached lark-1.2.2-py3-none-any.whl.metadata (1.8 kB)
Requirement already satisfied: six<2.0,>=1.15.0 in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6)) (1.17.0)
Collecting appdirs<2.0,>=1.4 (from cmsis-pack-manager<1.0,>=0.5.2->pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached appdirs-1.4.4-py2.py3-none-any.whl.metadata (9.0 kB)
Collecting sortedcontainers<3.0,>=2.0 (from intervaltree<4.0,>=3.0.2->pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Using cached sortedcontainers-2.4.0-py2.py3-none-any.whl.metadata (10 kB)
Collecting t61codec<2.0,>=1.0.1 (from x690<1.1,>=1.0->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached t61codec-1.0.1-py2.py3-none-any.whl.metadata (1.1 kB)
Requirement already satisfied: docopt>=0.6.2 in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from pykwalify->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 14)) (0.6.2)
Requirement already satisfied: python-dateutil>=2.8.0 in /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/lib/python3.13/site-packages (from pykwalify->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 14)) (2.9.0.post0)
Collecting Jinja2>=3.0.0 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached jinja2-3.1.6-py3-none-any.whl.metadata (2.9 kB)
Collecting attrs>=21.3 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached attrs-25.3.0-py3-none-any.whl.metadata (10 kB)
Collecting binaryornot>=0.4.4 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached binaryornot-0.4.4-py2.py3-none-any.whl.metadata (6.0 kB)
Collecting boolean.py>=3.8 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached boolean_py-5.0-py3-none-any.whl.metadata (2.3 kB)
Collecting license-expression>=1.0 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached license_expression-30.4.4-py3-none-any.whl.metadata (11 kB)
Collecting python-debian!=0.1.45,!=0.1.46,!=0.1.47,>=0.1.34 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached python_debian-1.0.1-py3-none-any.whl.metadata (2.7 kB)
Collecting tomlkit>=0.8 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached tomlkit-0.13.3-py3-none-any.whl.metadata (2.8 kB)
Collecting colorlog (from gcovr>=6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 13))
  Using cached colorlog-6.9.0-py3-none-any.whl.metadata (10 kB)
Collecting pygments>=2.13.0 (from gcovr>=6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 13))
  Using cached pygments-2.19.2-py3-none-any.whl.metadata (2.5 kB)
Collecting iniconfig>=1 (from pytest->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 17))
  Using cached iniconfig-2.1.0-py3-none-any.whl.metadata (2.7 kB)
Collecting pluggy<2,>=1.5 (from pytest->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 17))
  Using cached pluggy-1.6.0-py3-none-any.whl.metadata (4.8 kB)
Collecting mypy_extensions>=1.0.0 (from mypy->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 18))
  Using cached mypy_extensions-1.1.0-py3-none-any.whl.metadata (1.1 kB)
Collecting pathspec>=0.9.0 (from mypy->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 18))
  Using cached pathspec-0.12.1-py3-none-any.whl.metadata (21 kB)
Collecting wrapt~=1.10 (from python-can>=4.3.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 19))
  Using cached wrapt-1.17.2-cp313-cp313-macosx_11_0_arm64.whl.metadata (6.4 kB)
Collecting xmltodict (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Using cached xmltodict-0.14.2-py2.py3-none-any.whl.metadata (8.0 kB)
Collecting rdflib (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Using cached rdflib-7.1.4-py3-none-any.whl.metadata (11 kB)
Collecting beartype (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Using cached beartype-0.21.0-py3-none-any.whl.metadata (33 kB)
Collecting uritools (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Using cached uritools-5.0.0-py3-none-any.whl.metadata (5.0 kB)
Collecting semantic-version (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Using cached semantic_version-2.10.0-py2.py3-none-any.whl.metadata (9.7 kB)
Collecting gitdb<5,>=4.0.1 (from gitpython>=3.1.41->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 7))
  Using cached gitdb-4.0.12-py3-none-any.whl.metadata (1.2 kB)
Collecting smmap<6,>=3.0.1 (from gitdb<5,>=4.0.1->gitpython>=3.1.41->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 7))
  Using cached smmap-5.0.2-py3-none-any.whl.metadata (4.3 kB)
Collecting gitlint-core==0.19.1 (from gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Using cached gitlint_core-0.19.1-py3-none-any.whl.metadata (3.5 kB)
Collecting arrow>=1 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Using cached arrow-1.3.0-py3-none-any.whl.metadata (7.5 kB)
Collecting sh>=1.13.0 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Using cached sh-2.2.2-py3-none-any.whl.metadata (3.7 kB)
Collecting arrow>=1 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Using cached arrow-1.2.3-py3-none-any.whl.metadata (6.9 kB)
Collecting click!=8.1.4,<8.2,>=7.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached click-8.1.3-py3-none-any.whl.metadata (3.2 kB)
Collecting sh>=1.13.0 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Using cached sh-1.14.3-py2.py3-none-any.whl
Collecting pynacl>=1.4.0 (from PyGithub->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 25))
  Using cached PyNaCl-1.5.0-cp36-abi3-macosx_10_10_universal2.whl.metadata (8.7 kB)
Collecting pyjwt>=2.4.0 (from pyjwt[crypto]>=2.4.0->PyGithub->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 25))
  Using cached PyJWT-2.10.1-py3-none-any.whl.metadata (4.0 kB)
Collecting astroid<=3.4.0.dev0,>=3.3.8 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Using cached astroid-3.3.11-py3-none-any.whl.metadata (4.4 kB)
Collecting dill>=0.3.6 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Using cached dill-0.4.0-py3-none-any.whl.metadata (10 kB)
Collecting isort!=5.13,<7,>=4.2.5 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Using cached isort-6.0.1-py3-none-any.whl.metadata (11 kB)
Collecting mccabe<0.8,>=0.6 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Using cached mccabe-0.7.0-py2.py3-none-any.whl.metadata (5.0 kB)
Collecting polib (from sphinx-lint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 14))
  Using cached polib-1.2.0-py2.py3-none-any.whl.metadata (15 kB)
Collecting regex (from sphinx-lint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 14))
  Using cached regex-2025.7.34-cp313-cp313-macosx_11_0_arm64.whl.metadata (40 kB)
Collecting reedsolo<1.8,>=1.5.3 (from esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Using cached reedsolo-1.7.0-py3-none-any.whl.metadata (23 kB)
Collecting rich_click (from esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Using cached rich_click-1.8.9-py3-none-any.whl.metadata (7.9 kB)
Collecting cbor2 (from imgtool>=2.2.0->-r /Users/asakunotomohiro/zephyrproject/bootloader/mcuboot/zephyr/requirements.txt (line 2))
  Using cached cbor2-5.6.5-cp313-cp313-macosx_11_0_arm64.whl.metadata (6.0 kB)
Collecting chardet>=3.0.2 (from binaryornot>=0.4.4->reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached chardet-5.2.0-py3-none-any.whl.metadata (3.4 kB)
Collecting pycparser (from cffi>=1.12->cryptography<44.1,>=42.0.0->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Using cached pycparser-2.22-py3-none-any.whl.metadata (943 bytes)
Collecting MarkupSafe>=2.0 (from Jinja2>=3.0.0->reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Using cached MarkupSafe-3.0.2-cp313-cp313-macosx_11_0_arm64.whl.metadata (4.0 kB)
Collecting pyparsing<4,>=2.1.0 (from rdflib->spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Using cached pyparsing-3.2.3-py3-none-any.whl.metadata (5.0 kB)
Collecting rich>=10.7 (from rich_click->esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Using cached rich-14.1.0-py3-none-any.whl.metadata (18 kB)
Collecting markdown-it-py>=2.2.0 (from rich>=10.7->rich_click->esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Using cached markdown_it_py-4.0.0-py3-none-any.whl.metadata (7.3 kB)
Collecting mdurl~=0.1 (from markdown-it-py>=2.2.0->rich>=10.7->rich_click->esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Using cached mdurl-0.1.2-py3-none-any.whl.metadata (1.6 kB)
Using cached spsdk-2.6.0-py3-none-any.whl (2.0 MB)
Using cached ruff-0.11.11-py3-none-macosx_11_0_arm64.whl (10.4 MB)
Using cached grpcio_tools-1.68.0-cp313-cp313-macosx_10_13_universal2.whl (5.6 MB)
Using cached packaging-24.2-py3-none-any.whl (65 kB)
Using cached pyserial-3.5-py2.py3-none-any.whl (90 kB)
Using cached requests-2.32.4-py3-none-any.whl (64 kB)
Using cached asn1crypto-1.5.1-py2.py3-none-any.whl (105 kB)
Using cached bincopy-20.1.0-py3-none-any.whl (18 kB)
Using cached bitstring-4.3.1-py3-none-any.whl (71 kB)
Using cached bitarray-3.6.0-cp313-cp313-macosx_11_0_arm64.whl (140 kB)
Using cached charset_normalizer-3.4.3-cp313-cp313-macosx_10_13_universal2.whl (205 kB)
Using cached click_command_tree-1.2.0-1-py3-none-any.whl (3.8 kB)
Using cached click_option_group-0.5.7-py3-none-any.whl (11 kB)
Using cached cryptography-44.0.3-cp39-abi3-macosx_10_9_universal2.whl (6.7 MB)
Using cached deepmerge-2.0-py3-none-any.whl (13 kB)
Using cached fastjsonschema-2.21.1-py3-none-any.whl (23 kB)
Using cached filelock-3.17.0-py3-none-any.whl (16 kB)
Using cached idna-3.10-py3-none-any.whl (70 kB)
Using cached importlib_metadata-6.11.0-py3-none-any.whl (23 kB)
Using cached libusbsio-2.1.13-py3-none-any.whl (247 kB)
Using cached libuuu-1.5.220-py3-none-any.whl (18.4 MB)
Using cached oscrypto-1.3.0-py2.py3-none-any.whl (194 kB)
Using cached platformdirs-4.3.8-py3-none-any.whl (18 kB)
Using cached prettytable-3.14.0-py3-none-any.whl (31 kB)
Using cached protobuf-5.29.5-cp38-abi3-macosx_10_9_universal2.whl (418 kB)
Using cached pyasn1-0.6.1-py3-none-any.whl (83 kB)
Using cached setuptools_scm-8.1.0-py3-none-any.whl (43 kB)
Using cached sly-0.5-py3-none-any.whl (28 kB)
Using cached hidapi-0.14.0.post4-cp313-cp313-macosx_11_0_arm64.whl (68 kB)
Using cached pyusb-1.2.1-py3-none-any.whl (58 kB)
Using cached pyocd-0.36.0-py3-none-any.whl (14.0 MB)
Using cached pyelftools-0.32-py3-none-any.whl (188 kB)
Using cached pylink_square-1.6.0-py2.py3-none-any.whl (85 kB)
Using cached intelhex-2.3.0-py2.py3-none-any.whl (50 kB)
Using cached natsort-8.4.0-py3-none-any.whl (38 kB)
Using cached cmsis_pack_manager-0.6.0-py3-none-macosx_10_12_universal2.whl (4.1 MB)
Using cached appdirs-1.4.4-py2.py3-none-any.whl (9.6 kB)
Using cached lark-1.2.2-py3-none-any.whl (111 kB)
Using cached libusb_package-1.0.26.3-cp313-cp313-macosx_11_0_arm64.whl (59 kB)
Using cached sortedcontainers-2.4.0-py2.py3-none-any.whl (29 kB)
Using cached typing_extensions-4.12.2-py3-none-any.whl (37 kB)
Using cached urllib3-2.5.0-py3-none-any.whl (129 kB)
Using cached wasmtime-24.0.0-py3-none-macosx_11_0_arm64.whl (5.2 MB)
Using cached x690-1.0.0.post1-py3-none-any.whl (29 kB)
Using cached t61codec-1.0.1-py2.py3-none-any.whl (6.0 kB)
Using cached canopen-2.4.1-py3-none-any.whl (67 kB)
Using cached patool-4.0.1-py2.py3-none-any.whl (86 kB)
Using cached psutil-7.0.0-cp36-abi3-macosx_11_0_arm64.whl (239 kB)
Using cached semver-3.0.4-py3-none-any.whl (17 kB)
Using cached tqdm-4.67.1-py3-none-any.whl (78 kB)
Using cached anytree-2.13.0-py3-none-any.whl (45 kB)
Using cached ply-3.11-py2.py3-none-any.whl (49 kB)
Using cached gcovr-8.3-py3-none-any.whl (224 kB)
Using cached coverage-7.10.3-cp313-cp313-macosx_11_0_arm64.whl (216 kB)
Using cached pytest-8.4.1-py3-none-any.whl (365 kB)
Using cached pluggy-1.6.0-py3-none-any.whl (20 kB)
Using cached mypy-1.17.1-cp313-cp313-macosx_11_0_arm64.whl (10.1 MB)
Using cached junitparser-4.0.2-py3-none-any.whl (14 kB)
Using cached tabulate-0.9.0-py3-none-any.whl (35 kB)
Using cached python_can-4.6.0-py3-none-any.whl (276 kB)
Using cached wrapt-1.17.2-cp313-cp313-macosx_11_0_arm64.whl (38 kB)
Using cached spdx_tools-0.8.3-py3-none-any.whl (285 kB)
Using cached gitpython-3.1.45-py3-none-any.whl (208 kB)
Using cached gitdb-4.0.12-py3-none-any.whl (62 kB)
Using cached smmap-5.0.2-py3-none-any.whl (24 kB)
Using cached gitlint-0.19.1-py3-none-any.whl (2.6 kB)
Using cached gitlint_core-0.19.1-py3-none-any.whl (44 kB)
Using cached click-8.1.3-py3-none-any.whl (96 kB)
Using cached arrow-1.2.3-py3-none-any.whl (66 kB)
Using cached junit2html-31.0.2-py3-none-any.whl (17 kB)
Using cached lpc_checksum-3.0.0-py3-none-any.whl (5.1 kB)
Using cached pillow-11.3.0-cp313-cp313-macosx_11_0_arm64.whl (4.7 MB)
Using cached pygithub-2.7.0-py3-none-any.whl (416 kB)
Using cached graphviz-0.21-py3-none-any.whl (47 kB)
Using cached clang_format-20.1.8-py2.py3-none-macosx_11_0_arm64.whl (1.4 MB)
Using cached lxml-6.0.0-cp313-cp313-macosx_10_13_universal2.whl (8.4 MB)
Using cached pylint-3.3.8-py3-none-any.whl (523 kB)
Using cached astroid-3.3.11-py3-none-any.whl (275 kB)
Using cached isort-6.0.1-py3-none-any.whl (94 kB)
Using cached mccabe-0.7.0-py2.py3-none-any.whl (7.3 kB)
Using cached python_magic-0.4.27-py2.py3-none-any.whl (13 kB)
Using cached sphinx_lint-1.0.0-py3-none-any.whl (20 kB)
Using cached unidiff-0.7.5-py2.py3-none-any.whl (14 kB)
Using cached vermin-1.6.0-py2.py3-none-any.whl (90 kB)
Using cached yamllint-1.37.1-py3-none-any.whl (68 kB)
Using cached reedsolo-1.7.0-py3-none-any.whl (32 kB)
Using cached imgtool-2.2.0-py3-none-any.whl (38 kB)
Using cached setuptools-80.9.0-py3-none-any.whl (1.2 MB)
Using cached argparse_addons-0.12.0-py3-none-any.whl (3.3 kB)
Using cached attrs-25.3.0-py3-none-any.whl (63 kB)
Using cached binaryornot-0.4.4-py2.py3-none-any.whl (9.0 kB)
Using cached boolean_py-5.0-py3-none-any.whl (26 kB)
Using cached certifi-2025.8.3-py3-none-any.whl (161 kB)
Using cached cffi-1.17.1-cp313-cp313-macosx_11_0_arm64.whl (178 kB)
Using cached chardet-5.2.0-py3-none-any.whl (199 kB)
Using cached dill-0.4.0-py3-none-any.whl (119 kB)
Using cached grpcio-1.74.0-cp313-cp313-macosx_11_0_universal2.whl (11.0 MB)
Using cached importlib_resources-6.5.2-py3-none-any.whl (37 kB)
Using cached iniconfig-2.1.0-py3-none-any.whl (6.0 kB)
Using cached jinja2-3.1.6-py3-none-any.whl (134 kB)
Using cached license_expression-30.4.4-py3-none-any.whl (120 kB)
Using cached MarkupSafe-3.0.2-cp313-cp313-macosx_11_0_arm64.whl (12 kB)
Using cached mypy_extensions-1.1.0-py3-none-any.whl (5.0 kB)
Using cached pathspec-0.12.1-py3-none-any.whl (31 kB)
Using cached pygments-2.19.2-py3-none-any.whl (1.2 MB)
Using cached PyJWT-2.10.1-py3-none-any.whl (22 kB)
Using cached PyNaCl-1.5.0-cp36-abi3-macosx_10_10_universal2.whl (349 kB)
Using cached python_debian-1.0.1-py3-none-any.whl (137 kB)
Using cached tomlkit-0.13.3-py3-none-any.whl (38 kB)
Using cached zipp-3.23.0-py3-none-any.whl (10 kB)
Using cached beartype-0.21.0-py3-none-any.whl (1.2 MB)
Using cached cbor2-5.6.5-cp313-cp313-macosx_11_0_arm64.whl (67 kB)
Using cached colorlog-6.9.0-py3-none-any.whl (11 kB)
Using cached humanfriendly-10.0-py2.py3-none-any.whl (86 kB)
Using cached polib-1.2.0-py2.py3-none-any.whl (20 kB)
Using cached pycparser-2.22-py3-none-any.whl (117 kB)
Using cached rdflib-7.1.4-py3-none-any.whl (565 kB)
Using cached pyparsing-3.2.3-py3-none-any.whl (111 kB)
Using cached regex-2025.7.34-cp313-cp313-macosx_11_0_arm64.whl (285 kB)
Using cached rich_click-1.8.9-py3-none-any.whl (36 kB)
Using cached rich-14.1.0-py3-none-any.whl (243 kB)
Using cached markdown_it_py-4.0.0-py3-none-any.whl (87 kB)
Using cached mdurl-0.1.2-py3-none-any.whl (10.0 kB)
Using cached semantic_version-2.10.0-py2.py3-none-any.whl (15 kB)
Using cached uritools-5.0.0-py3-none-any.whl (10 kB)
Using cached wcwidth-0.2.13-py2.py3-none-any.whl (34 kB)
Using cached xmltodict-0.14.2-py2.py3-none-any.whl (10.0 kB)
Installing collected packages: wcwidth, unidiff, t61codec, sortedcontainers, sly, sh, reedsolo, pyserial, pyelftools, polib, ply, intelhex, hexdump, fastjsonschema, crcmod, clang-format, cbor, boolean.py, bitarray, asn1crypto, appdirs, zipp, xmltodict, x690, wrapt, vermin, urllib3, uritools, typing-extensions, tqdm, tomlkit, tabulate, smmap, setuptools, semver, semantic-version, ruff, regex, pyusb, python-magic, pyparsing, pyjwt, pygments, pycparser, pyasn1, psutil, protobuf, prettytable, pluggy, platformdirs, Pillow, patool, pathspec, packaging, oscrypto, natsort, mypy_extensions, mdurl, mccabe, MarkupSafe, lxml, lpc_checksum, license-expression, libusbsio, lark, junitparser, isort, intervaltree, iniconfig, importlib-resources, idna, humanfriendly, grpcio, graphviz, filelock, dill, deepmerge, coverage, colorlog, click, charset_normalizer, chardet, certifi, cbor2, capstone, bitstring, beartype, attrs, astroid, argparse_addons, anytree, yamllint, wasmtime, sphinx-lint, setuptools-scm, requests, rdflib, python-debian, python-can, pytest, pylint, pylink-square, mypy, markdown-it-py, libusb_package, Jinja2, importlib-metadata, hidapi, grpcio-tools, gitdb, click-option-group, click-command-tree, cffi, bincopy, binaryornot, arrow, spsdk-mcu-link, spdx-tools, rich, reuse, pynacl, libuuu, junit2html, gitpython, gitlint-core, gcovr, cryptography, cmsis-pack-manager, canopen, rich_click, pyocd, imgtool, spsdk-pyocd, PyGithub, gitlint, esptool, spsdk
  Attempting uninstall: packaging
    Found existing installation: packaging 25.0
    Uninstalling packaging-25.0:
      Successfully uninstalled packaging-25.0
Successfully installed Jinja2-3.1.6 MarkupSafe-3.0.2 Pillow-11.3.0 PyGithub-2.7.0 anytree-2.13.0 appdirs-1.4.4 argparse_addons-0.12.0 arrow-1.2.3 asn1crypto-1.5.1 astroid-3.3.11 attrs-25.3.0 beartype-0.21.0 binaryornot-0.4.4 bincopy-20.1.0 bitarray-3.6.0 bitstring-4.3.1 boolean.py-5.0 canopen-2.4.1 capstone-4.0.2 cbor-1.0.0 cbor2-5.6.5 certifi-2025.8.3 cffi-1.17.1 chardet-5.2.0 charset_normalizer-3.4.3 clang-format-20.1.8 click-8.1.3 click-command-tree-1.2.0 click-option-group-0.5.7 cmsis-pack-manager-0.6.0 colorlog-6.9.0 coverage-7.10.3 crcmod-1.7 cryptography-44.0.3 deepmerge-2.0 dill-0.4.0 esptool-5.0.2 fastjsonschema-2.21.1 filelock-3.17.0 gcovr-8.3 gitdb-4.0.12 gitlint-0.19.1 gitlint-core-0.19.1 gitpython-3.1.45 graphviz-0.21 grpcio-1.74.0 grpcio-tools-1.68.0 hexdump-3.3 hidapi-0.14.0.post4 humanfriendly-10.0 idna-3.10 imgtool-2.2.0 importlib-metadata-6.11.0 importlib-resources-6.5.2 iniconfig-2.1.0 intelhex-2.3.0 intervaltree-3.1.0 isort-6.0.1 junit2html-31.0.2 junitparser-4.0.2 lark-1.2.2 libusb_package-1.0.26.3 libusbsio-2.1.13 libuuu-1.5.220 license-expression-30.4.4 lpc_checksum-3.0.0 lxml-6.0.0 markdown-it-py-4.0.0 mccabe-0.7.0 mdurl-0.1.2 mypy-1.17.1 mypy_extensions-1.1.0 natsort-8.4.0 oscrypto-1.3.0 packaging-24.2 pathspec-0.12.1 patool-4.0.1 platformdirs-4.3.8 pluggy-1.6.0 ply-3.11 polib-1.2.0 prettytable-3.14.0 protobuf-5.29.5 psutil-7.0.0 pyasn1-0.6.1 pycparser-2.22 pyelftools-0.32 pygments-2.19.2 pyjwt-2.10.1 pylink-square-1.6.0 pylint-3.3.8 pynacl-1.5.0 pyocd-0.36.0 pyparsing-3.2.3 pyserial-3.5 pytest-8.4.1 python-can-4.6.0 python-debian-1.0.1 python-magic-0.4.27 pyusb-1.2.1 rdflib-7.1.4 reedsolo-1.7.0 regex-2025.7.34 requests-2.32.4 reuse-5.0.2 rich-14.1.0 rich_click-1.8.9 ruff-0.11.11 semantic-version-2.10.0 semver-3.0.4 setuptools-80.9.0 setuptools-scm-8.1.0 sh-1.14.3 sly-0.5 smmap-5.0.2 sortedcontainers-2.4.0 spdx-tools-0.8.3 sphinx-lint-1.0.0 spsdk-2.6.0 spsdk-mcu-link-0.6.5 spsdk-pyocd-0.3.2 t61codec-1.0.1 tabulate-0.9.0 tomlkit-0.13.3 tqdm-4.67.1 typing-extensions-4.12.2 unidiff-0.7.5 uritools-5.0.0 urllib3-2.5.0 vermin-1.6.0 wasmtime-24.0.0 wcwidth-0.2.13 wrapt-1.17.2 x690-1.0.0.post1 xmltodict-0.14.2 yamllint-1.37.1 zipp-3.23.0

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $ echo $?
0
(.venv) $
(.venv) $ cd ~/zephyrproject/zephyr	←☆また同じ場所で、同じことをする。
(.venv) $ pwd
/Users/asakunotomohiro/zephyrproject/zephyr
(.venv) $ west sdk install	←☆インストール実施。
Found '/Users/asakunotomohiro/zephyrproject/zephyr/SDK_VERSION', installing version 0.17.2.
Fetching Zephyr SDK list...
Zephyr SDK version 0.17.2 is already installed at /Users/asakunotomohiro/zephyr-sdk-0.17.2. Using it.
Zephyr SDK 0.17.2 Setup

Registering Zephyr SDK CMake package ...
Zephyr-sdk (/Users/asakunotomohiro/zephyr-sdk-0.17.2/cmake)
has been added to the user package registry in:
~/.cmake/packages/Zephyr-sdk


All done.
Zephyr SDK 0.17.2 Setup

Installing host tools ...
SKIPPED: macOS host tools are not available yet.

All done.
(.venv) $ echo $?
0
(.venv) $
(.venv) $ west build -p always -b test20250811 .	←☆何を指定すればいいの？
usage: west [-h] [-z ZEPHYR_BASE] [-v] [-q] [-V] <command> ...
west: unknown command "build"; workspace /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config does not define this extension command -- try "west help" and "west -vv status"
(.venv) $ west build -p always -b keyboardio_preonic keyboardio-preonic-zmk-config	←☆どうすればいい？
ERROR: samples/keyboardio-preonic-zmk-config doesn't contain a CMakeLists.txt
FATAL ERROR: refusing to proceed without --force due to above error
(.venv) $
(.venv) $ west build -p always -b reel_board samples/basic/blinky
-- west build: making build dir /Users/asakunotomohiro/zephyrproject/zephyr/build pristine
-- west build: generating a build system
Loading Zephyr default modules (Zephyr base).
-- Application: /Users/asakunotomohiro/zephyrproject/zephyr/samples/basic/blinky
-- CMake version: 4.1.0
-- Found Python3: /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/bin/python3.13 (found suitable version "3.13.5", minimum required is "3.10") found components: Interpreter
-- Cache files will be written to: /Users/asakunotomohiro/Library/Caches/zephyr
-- Zephyr version: 4.2.99 (/Users/asakunotomohiro/zephyrproject/zephyr)
-- Found west (found suitable version "1.4.0", minimum required is "0.14.0")
-- Board: reel_board, Revision: 1, qualifiers: nrf52840
-- ZEPHYR_TOOLCHAIN_VARIANT not set, trying to locate Zephyr SDK
-- Found host-tools: zephyr 0.17.2 (/Users/asakunotomohiro/zephyr-sdk-0.17.2)
-- Found toolchain: zephyr 0.17.2 (/Users/asakunotomohiro/zephyr-sdk-0.17.2)
-- Found Dtc: /opt/homebrew/bin/dtc (found suitable version "1.7.2", minimum required is "1.4.6")
-- Found BOARD.dts: /Users/asakunotomohiro/zephyrproject/zephyr/boards/phytec/reel_board/reel_board.dts
-- Generated zephyr.dts: /Users/asakunotomohiro/zephyrproject/zephyr/build/zephyr/zephyr.dts
-- Generated pickled edt: /Users/asakunotomohiro/zephyrproject/zephyr/build/zephyr/edt.pickle
-- Generated devicetree_generated.h: /Users/asakunotomohiro/zephyrproject/zephyr/build/zephyr/include/generated/zephyr/devicetree_generated.h
Parsing /Users/asakunotomohiro/zephyrproject/zephyr/Kconfig
Loaded configuration '/Users/asakunotomohiro/zephyrproject/zephyr/boards/phytec/reel_board/reel_board_defconfig'
Merged configuration '/Users/asakunotomohiro/zephyrproject/zephyr/samples/basic/blinky/prj.conf'
Configuration saved to '/Users/asakunotomohiro/zephyrproject/zephyr/build/zephyr/.config'
Kconfig header saved to '/Users/asakunotomohiro/zephyrproject/zephyr/build/zephyr/include/generated/zephyr/autoconf.h'
-- Found GnuLd: /Users/asakunotomohiro/zephyr-sdk-0.17.2/arm-zephyr-eabi/arm-zephyr-eabi/bin/ld.bfd (found version "2.38")
-- The C compiler identification is GNU 12.2.0
-- The CXX compiler identification is GNU 12.2.0
-- The ASM compiler identification is GNU
-- Found assembler: /Users/asakunotomohiro/zephyr-sdk-0.17.2/arm-zephyr-eabi/bin/arm-zephyr-eabi-gcc
CMake Warning at /Users/asakunotomohiro/zephyrproject/zephyr/CMakeLists.txt:139 (message):
  The environment variable 'CPPFLAGS' was set to
  -I/usr/local/opt/openjdk/include, but Zephyr ignores flags from the
  environment.  Use 'cmake -DEXTRA_CPPFLAGS=-I/usr/local/opt/openjdk/include'
  instead.


CMake Warning at /Users/asakunotomohiro/zephyrproject/zephyr/CMakeLists.txt:139 (message):
  The environment variable 'LDFLAGS' was set to
  -L/opt/homebrew/opt/arm-none-eabi-gcc@9/lib, but Zephyr ignores flags from
  the environment.  Use 'cmake
  -DEXTRA_LDFLAGS=-L/opt/homebrew/opt/arm-none-eabi-gcc@9/lib' instead.


-- Using ccache: /opt/homebrew/bin/ccache
-- Found gen_kobject_list: /Users/asakunotomohiro/zephyrproject/zephyr/scripts/build/gen_kobject_list.py
-- Configuring done (12.5s)
-- Generating done (0.3s)
-- Build files have been written to: /Users/asakunotomohiro/zephyrproject/zephyr/build
-- west build: building application
[1/154] Preparing syscall dependency handling

[3/154] Generating include/generated/zephyr/version.h
-- Zephyr version: 4.2.99 (/Users/asakunotomohiro/zephyrproject/zephyr), build: v4.2.0-1472-g0e3cd5b83ab0
[154/154] Linking C executable zephyr/zephyr.elf
Memory region         Used Size  Region Size  %age Used
           FLASH:       23696 B         1 MB      2.26%
             RAM:        4376 B       256 KB      1.67%
        IDT_LIST:          0 GB        32 KB      0.00%
Generating files from /Users/asakunotomohiro/zephyrproject/zephyr/build/zephyr/zephyr.elf for board: reel_board
(.venv) $ echo $?
0
(.venv) $
(.venv) $ deactivate
$
```
全くわからない。  


<a id="keyboard_kaleidoscope_makesetup"></a>
### Kaleidoscope環境構築(セットアップ)
何のための作業なのかわからないが、公式では、コンパイラツールチェイン(?)・arduino-cli・プラットフォームサポートのためにやるようだ。  


```terminal
$ make setup
Building in quiet mode. For a lot more information, add 'VERBOSE=1' to the beginning of your call to /Library/Developer/CommandLineTools/usr/bin/make
Error during build: Platform 'keyboardio:avr' not found: platform not installed
Platform keyboardio:avr is not found in any known index
Maybe you need to add a 3rd party URL?
Config file written to: /Users/asakunotomohiro/study勉強用Githubリポジトリ/kaleidoscope/.arduino/data/arduino-cli.yaml
Downloading index: package_index.tar.bz2 downloaded
Downloading index: package_kaleidoscope_devel_index.json downloaded
Downloading index: package_index.tar.bz2 downloaded
　　　・
　　　・
　　　・
Configuring tool....
keyboardio:CMSIS@5.7.0をインストールしました
Installing arduino:openocd@0.11.0-arduino2...
Configuring tool....
arduino:openocd@0.11.0-arduino2をインストールしました
Installing platform keyboardio:nrf52@2025.8.7232800...
Configuring platform....
Platform keyboardio:nrf52@2025.8.7232800 installed
$ echo $?
0
$
```


<a id="keyboard_kaleidoscope_makecompile"></a>
### Kaleidoscope環境構築(コンパイル)
ファームウェアのコンパイル実施。  

```terminal
$ ll
total 128
-rwxr-xr-x  1 asakunotomohiro  staff  27191  8  9 23:38 generate_layout.py*
-rw-r--r--  1 asakunotomohiro  staff  21414  8  9 23:38 Preonic.ino
-rw-r--r--  1 asakunotomohiro  staff     39  8  9 21:21 sketch.yaml
-rw-r--r--  1 asakunotomohiro  staff     74  8  9 21:21 sketch.json
-rw-r--r--  1 asakunotomohiro  staff   1209  8  9 21:21 Makefile
$ pwd
/Users/asakunotomohiro/study勉強用Githubリポジトリ/kaleidoscope/plugins/Kaleidoscope-Hardware-Keyboardio-Preonic/examples/Devices/Keyboardio/Preonic
$ make compile
Using Kaleidoscope from /Users/asakunotomohiro/study勉強用Githubリポジトリ/kaleidoscope/
Building in quiet mode. For a lot more information, add 'VERBOSE=1' to the beginning of your call to /Library/Developer/CommandLineTools/usr/bin/make
/Users/asakunotomohiro/study勉強用Githubリポジトリ/kaleidoscope/.arduino/data/packages/keyboardio/hardware/nrf52/2025.8.7232800/tools/uf2conv/uf2conv.py:177: SyntaxWarning: invalid escape sequence '\s'
  words = re.split('\s+', line)
Firmware build at /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T//kaleidoscope-asakunotomohiro/output/858009756-Preonic.ino/Preonic-v1.99.9-238-g1f8a9a.hex
$ echo $?
0
$ ll
total 128
-rwxr-xr-x  1 asakunotomohiro  staff  27191  8  9 23:38 generate_layout.py*
-rw-r--r--  1 asakunotomohiro  staff  21414  8  9 23:38 Preonic.ino
-rw-r--r--  1 asakunotomohiro  staff     39  8  9 21:21 sketch.yaml
-rw-r--r--  1 asakunotomohiro  staff     74  8  9 21:21 sketch.json
-rw-r--r--  1 asakunotomohiro  staff   1209  8  9 21:21 Makefile
$ ll /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T//kaleidoscope-asakunotomohiro/output/858009756-Preonic.ino/Preonic-v1.99.9-238-g1f8a9a.hex
-rw-r--r--  1 asakunotomohiro  staff  729460  8 11 12:22 /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T//kaleidoscope-asakunotomohiro/output/858009756-Preonic.ino/Preonic-v1.99.9-238-g1f8a9a.hex
$ date
2025年 8月11日 月曜日 12時34分04秒 JST
$
```


<a id="keyboard_kaleidoscope_makeflash"></a>
### Kaleidoscope環境構築(フラッシュ)
上記でコンパイルしたhexファイルを焼き付ける(ファームウェアのインストール)。  

```terminal
$ make flash
$
```



以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
