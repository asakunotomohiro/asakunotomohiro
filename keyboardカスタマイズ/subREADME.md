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
  Downloading colorama-0.4.6-py2.py3-none-any.whl.metadata (17 kB)
Collecting PyYAML>=5.1 (from west)
  Downloading PyYAML-6.0.2-cp313-cp313-macosx_11_0_arm64.whl.metadata (2.1 kB)
Collecting pykwalify (from west)
  Downloading pykwalify-1.8.0-py2.py3-none-any.whl.metadata (5.3 kB)
Collecting packaging (from west)
  Downloading packaging-25.0-py3-none-any.whl.metadata (3.3 kB)
Collecting docopt>=0.6.2 (from pykwalify->west)
  Downloading docopt-0.6.2.tar.gz (25 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting python-dateutil>=2.8.0 (from pykwalify->west)
  Downloading python_dateutil-2.9.0.post0-py2.py3-none-any.whl.metadata (8.4 kB)
Collecting ruamel.yaml>=0.16.0 (from pykwalify->west)
  Downloading ruamel.yaml-0.18.14-py3-none-any.whl.metadata (24 kB)
Collecting six>=1.5 (from python-dateutil>=2.8.0->pykwalify->west)
  Using cached six-1.17.0-py2.py3-none-any.whl.metadata (1.7 kB)
Collecting ruamel.yaml.clib>=0.2.7 (from ruamel.yaml>=0.16.0->pykwalify->west)
  Downloading ruamel.yaml.clib-0.2.12-cp313-cp313-macosx_14_0_arm64.whl.metadata (1.2 kB)
Downloading west-1.4.0-py3-none-any.whl (104 kB)
Downloading PyYAML-6.0.2-cp313-cp313-macosx_11_0_arm64.whl (171 kB)
Downloading colorama-0.4.6-py2.py3-none-any.whl (25 kB)
Downloading packaging-25.0-py3-none-any.whl (66 kB)
Downloading pykwalify-1.8.0-py2.py3-none-any.whl (24 kB)
Downloading python_dateutil-2.9.0.post0-py2.py3-none-any.whl (229 kB)
Downloading ruamel.yaml-0.18.14-py3-none-any.whl (118 kB)
Downloading ruamel.yaml.clib-0.2.12-cp313-cp313-macosx_14_0_arm64.whl (132 kB)
Using cached six-1.17.0-py2.py3-none-any.whl (11 kB)
Building wheels for collected packages: docopt
  Building wheel for docopt (pyproject.toml) ... done
  Created wheel for docopt: filename=docopt-0.6.2-py2.py3-none-any.whl size=13783 sha256=90c55f6a16d6249cd7b7e584a3ffef9876d4782837ea97aaa37dc139ea63bcb4
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/0b/1d/03/175286677fb5a1341cc3e4755bf8ec0ed08f3329afd67446b0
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
remote: Compressing objects: 100% (180/180), done.
remote: Total 144870 (delta 1130), reused 1080 (delta 1080), pack-reused 143610 (from 2)
Receiving objects: 100% (144870/144870), 158.58 MiB | 23.36 MiB/s, done.
Resolving deltas: 100% (103004/103004), done.
From https://github.com/zephyrproject-rtos/acpica
 * [new branch]          master      -> refs/west/master
 * [new branch]          zephyr      -> refs/west/zephyr
 * [new branch]          zephyr-v3.5 -> refs/west/zephyr-v3.5
HEAD is now at 8d24867bc Merge pull request #5 from dcpleung/kernel/mm_z_phys_map_unmap_rename
HEAD is now at 8d24867bc Merge pull request #5 from dcpleung/kernel/mm_z_phys_map_unmap_rename
=== updating cmsis (modules/hal/cmsis):
--- cmsis: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/cmsis/.git/
--- cmsis: fetching, need revision 512cc7e895e8491696b61f7ba8066b4a182569b8
remote: Enumerating objects: 1413, done.
remote: Counting objects: 100% (225/225), done.
remote: Compressing objects: 100% (118/118), done.
remote: Total 1413 (delta 139), reused 108 (delta 107), pack-reused 1188 (from 2)
Receiving objects: 100% (1413/1413), 3.16 MiB | 12.70 MiB/s, done.
Resolving deltas: 100% (1017/1017), done.
From https://github.com/zephyrproject-rtos/cmsis
 * [new branch]      master     -> refs/west/master
HEAD is now at 512cc7e cmsis: pac_armv81.h missing
HEAD is now at 512cc7e cmsis: pac_armv81.h missing
=== updating cmsis-dsp (modules/lib/cmsis-dsp):
--- cmsis-dsp: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/cmsis-dsp/.git/
--- cmsis-dsp: fetching, need revision d80a49b2bb186317dc1db4ac88da49c0ab77e6e7
remote: Enumerating objects: 25787, done.
remote: Counting objects: 100% (834/834), done.
remote: Compressing objects: 100% (360/360), done.
remote: Total 25787 (delta 580), reused 476 (delta 474), pack-reused 24953 (from 2)
Receiving objects: 100% (25787/25787), 60.04 MiB | 19.38 MiB/s, done.
Resolving deltas: 100% (16151/16151), done.
From https://github.com/zephyrproject-rtos/cmsis-dsp
 * [new branch]        main       -> refs/west/main
 * [new branch]        zephyr     -> refs/west/zephyr
 * [new branch]        zephyr-3.6 -> refs/west/zephyr-3.6
 * [new branch]        zephyr-4.0 -> refs/west/zephyr-4.0
HEAD is now at d80a49b2 do not generate warnings when scalar functions are used with MVE
HEAD is now at d80a49b2 do not generate warnings when scalar functions are used with MVE
=== updating cmsis-nn (modules/lib/cmsis-nn):
--- cmsis-nn: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/cmsis-nn/.git/
--- cmsis-nn: fetching, need revision e9328d612ea3ea7d0d210d3ac16ea8667c01abdd
remote: Enumerating objects: 11618, done.
remote: Counting objects: 100% (680/680), done.
remote: Compressing objects: 100% (146/146), done.
remote: Total 11618 (delta 622), reused 534 (delta 534), pack-reused 10938 (from 2)
Receiving objects: 100% (11618/11618), 5.85 MiB | 7.36 MiB/s, done.
Resolving deltas: 100% (7449/7449), done.
From https://github.com/zephyrproject-rtos/cmsis-nn
 * [new branch]      main          -> refs/west/main
 * [new branch]      zephyr        -> refs/west/zephyr
 * [new branch]      zephyr-v6.0.0 -> refs/west/zephyr-v6.0.0
 * [new branch]      zephyr-v7.0.0 -> refs/west/zephyr-v7.0.0
HEAD is now at e9328d6 manifest: zephyr module file
HEAD is now at e9328d6 manifest: zephyr module file
=== updating cmsis_6 (modules/hal/cmsis_6):
--- cmsis_6: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/cmsis_6/.git/
--- cmsis_6: fetching, need revision 06d952b6713a2ca41c9224a62075e4059402a151
remote: Enumerating objects: 18017, done.
remote: Counting objects: 100% (875/875), done.
remote: Compressing objects: 100% (181/181), done.
remote: Total 18017 (delta 725), reused 694 (delta 694), pack-reused 17142 (from 2)
Receiving objects: 100% (18017/18017), 32.60 MiB | 18.58 MiB/s, done.
Resolving deltas: 100% (12223/12223), done.
From https://github.com/zephyrproject-rtos/CMSIS_6
 * [new branch]        main       -> refs/west/main
HEAD is now at 06d952b6 IAR LDR{,B,H}T fix (#242)
HEAD is now at 06d952b6 IAR LDR{,B,H}T fix (#242)
=== updating edtt (tools/edtt):
--- edtt: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/tools/edtt/.git/
--- edtt: fetching, need revision b9ca3c7030518f07b7937dacf970d37a47865a76
remote: Enumerating objects: 1249, done.
remote: Counting objects: 100% (200/200), done.
remote: Compressing objects: 100% (84/84), done.
remote: Total 1249 (delta 116), reused 199 (delta 116), pack-reused 1049 (from 1)
Receiving objects: 100% (1249/1249), 741.97 KiB | 5.05 MiB/s, done.
Resolving deltas: 100% (900/900), done.
From https://github.com/zephyrproject-rtos/edtt
 * [new branch]      le-audio      -> refs/west/le-audio
 * [new branch]      main          -> refs/west/main
 * [new branch]      public_master -> refs/west/public_master
HEAD is now at b9ca3c7 Fix for for python >= 3.11
HEAD is now at b9ca3c7 Fix for for python >= 3.11
=== updating fatfs (modules/fs/fatfs):
--- fatfs: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/fs/fatfs/.git/
--- fatfs: fetching, need revision 18ad3932f7f18b59abf99cb2f8a6cd5d6746cfe0
remote: Enumerating objects: 199, done.
remote: Counting objects: 100% (63/63), done.
remote: Compressing objects: 100% (38/38), done.
remote: Total 199 (delta 30), reused 37 (delta 23), pack-reused 136 (from 1)
Receiving objects: 100% (199/199), 1.57 MiB | 6.67 MiB/s, done.
Resolving deltas: 100% (109/109), done.
From https://github.com/zephyrproject-rtos/fatfs
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 18ad393 fs: Update driver to version 0.16
HEAD is now at 18ad393 fs: Update driver to version 0.16
=== updating hal_adi (modules/hal/adi):
--- hal_adi: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/adi/.git/
--- hal_adi: fetching, need revision d2886b8b8e3f71058a221f6351a8200fba80f229
remote: Enumerating objects: 8780, done.
remote: Counting objects: 100% (591/591), done.
remote: Compressing objects: 100% (307/307), done.
remote: Total 8780 (delta 419), reused 289 (delta 284), pack-reused 8189 (from 1)
Receiving objects: 100% (8780/8780), 4.46 MiB | 14.44 MiB/s, done.
Resolving deltas: 100% (7404/7404), done.
From https://github.com/zephyrproject-rtos/hal_adi
 * [new branch]      main       -> refs/west/main
HEAD is now at d2886b8 feat(PeriphDrivers): Add ECC-aware flash read function for MAX32657
HEAD is now at d2886b8 feat(PeriphDrivers): Add ECC-aware flash read function for MAX32657
=== updating hal_afbr (modules/hal/afbr):
--- hal_afbr: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/afbr/.git/
--- hal_afbr: fetching, need revision 4e1eea7ea283db9d9ce529b0e9f89c0b5c2660e3
remote: Enumerating objects: 73, done.
remote: Counting objects: 100% (73/73), done.
remote: Compressing objects: 100% (46/46), done.
remote: Total 73 (delta 20), reused 70 (delta 19), pack-reused 0 (from 0)
Unpacking objects: 100% (73/73), 91.82 KiB | 1.24 MiB/s, done.
From https://github.com/zephyrproject-rtos/hal_afbr
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at 4e1eea7 general: MAKE_VERSION is defined in other modules so let's change it
HEAD is now at 4e1eea7 general: MAKE_VERSION is defined in other modules so let's change it
=== updating hal_ambiq (modules/hal/ambiq):
--- hal_ambiq: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/ambiq/.git/
--- hal_ambiq: fetching, need revision e9212585cd7c4e1cc189f7d530b8a028d5e8ecf5
remote: Enumerating objects: 1363, done.
remote: Counting objects: 100% (725/725), done.
remote: Compressing objects: 100% (195/195), done.
remote: Total 1363 (delta 590), reused 530 (delta 530), pack-reused 638 (from 2)
Receiving objects: 100% (1363/1363), 4.60 MiB | 6.64 MiB/s, done.
Resolving deltas: 100% (964/964), done.
From https://github.com/zephyrproject-rtos/hal_ambiq
 * [new branch]      main       -> refs/west/main
HEAD is now at e921258 hal: use the cmsis_6 define name
HEAD is now at e921258 hal: use the cmsis_6 define name
=== updating hal_atmel (modules/hal/atmel):
--- hal_atmel: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/atmel/.git/
--- hal_atmel: fetching, need revision ca7e4c6920f44b9d677ed5995ffa169f18a54cdf
remote: Enumerating objects: 4589, done.
remote: Counting objects: 100% (1530/1530), done.
remote: Compressing objects: 100% (502/502), done.
Receiving objects: 100% (4589/4589), 6.34 MiB | 16.27 MiB/s, done.
remote: Total 4589 (delta 1295), reused 1032 (delta 1028), pack-reused 3059 (from 3)
Resolving deltas: 100% (3349/3349), done.
From https://github.com/zephyrproject-rtos/hal_atmel
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at ca7e4c6 sam3x: spi: missing adc macro
HEAD is now at ca7e4c6 sam3x: spi: missing adc macro
=== updating hal_bouffalolab (modules/hal/bouffalolab):
--- hal_bouffalolab: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/bouffalolab/.git/
--- hal_bouffalolab: fetching, need revision 5811738e2be348f30dc97d78280f2735d5d14084
remote: Enumerating objects: 444, done.
remote: Counting objects: 100% (444/444), done.
remote: Compressing objects: 100% (293/293), done.
remote: Total 444 (delta 158), reused 421 (delta 138), pack-reused 0 (from 0)
Receiving objects: 100% (444/444), 986.24 KiB | 6.24 MiB/s, done.
Resolving deltas: 100% (158/158), done.
From https://github.com/zephyrproject-rtos/hal_bouffalolab
 * [new branch]      main       -> refs/west/main
HEAD is now at 5811738 bflb: add register files for bl60x
HEAD is now at 5811738 bflb: add register files for bl60x
=== updating hal_espressif (modules/hal/espressif):
--- hal_espressif: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/.git/
--- hal_espressif: fetching, need revision 883b9e84c86bab3ffef8572330cdaad8c1b289bc
remote: Enumerating objects: 312061, done.
remote: Counting objects: 100% (38/38), done.
remote: Compressing objects: 100% (35/35), done.
remote: Total 312061 (delta 13), reused 3 (delta 3), pack-reused 312023 (from 2)
Receiving objects: 100% (312061/312061), 170.86 MiB | 22.63 MiB/s, done.
Resolving deltas: 100% (227277/227277), done.
From https://github.com/zephyrproject-rtos/hal_espressif
 * [new branch]            hal_idf-4.3-zep-3.6 -> refs/west/hal_idf-4.3-zep-3.6
 * [new branch]            hal_idf-4.4_zep-3.7 -> refs/west/hal_idf-4.4_zep-3.7
 * [new branch]            hal_idf-5.1_zep-4.0 -> refs/west/hal_idf-5.1_zep-4.0
 * [new branch]            hal_idf-5.1_zep-4.2 -> refs/west/hal_idf-5.1_zep-4.2
 * [new branch]            hal_v4.2            -> refs/west/hal_v4.2
 * [new branch]            hal_v4.4            -> refs/west/hal_v4.4
 * [new branch]            main                -> refs/west/main
 * [new branch]            zephyr              -> refs/west/zephyr
 * [new tag]               release/v4.3        -> release/v4.3
 * [new tag]               snapshot/1          -> snapshot/1
HEAD is now at 883b9e84c8 loader: adjust segment logging output
HEAD is now at 883b9e84c8 loader: adjust segment logging output
=== updating hal_ethos_u (modules/hal/ethos_u):
--- hal_ethos_u: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/ethos_u/.git/
--- hal_ethos_u: fetching, need revision 50ddffca1cc700112f25ad9bc077915a0355ee5d
remote: Enumerating objects: 686, done.
remote: Counting objects: 100% (686/686), done.
remote: Compressing objects: 100% (319/319), done.
remote: Total 686 (delta 426), reused 595 (delta 359), pack-reused 0 (from 0)
Receiving objects: 100% (686/686), 555.00 KiB | 4.05 MiB/s, done.
Resolving deltas: 100% (426/426), done.
From https://github.com/zephyrproject-rtos/hal_ethos_u
 * [new branch]      main             -> refs/west/main
 * [new branch]      upmerge_20220209 -> refs/west/upmerge_20220209
HEAD is now at 50ddffc Cache optimizations
HEAD is now at 50ddffc Cache optimizations
=== updating hal_gigadevice (modules/hal/gigadevice):
--- hal_gigadevice: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/gigadevice/.git/
--- hal_gigadevice: fetching, need revision 2994b7dde8b0b0fa9b9c0ccb13474b6a486cddc3
remote: Enumerating objects: 1490, done.
remote: Counting objects: 100% (1040/1040), done.
remote: Compressing objects: 100% (395/395), done.
remote: Total 1490 (delta 740), reused 744 (delta 616), pack-reused 450 (from 1)
Receiving objects: 100% (1490/1490), 1.83 MiB | 9.42 MiB/s, done.
Resolving deltas: 100% (865/865), done.
From https://github.com/zephyrproject-rtos/hal_gigadevice
 * [new branch]      main       -> refs/west/main
HEAD is now at 2994b7d README.md: add pllmf and pack exception for gd32a50x
HEAD is now at 2994b7d README.md: add pllmf and pack exception for gd32a50x
=== updating hal_infineon (modules/hal/infineon):
--- hal_infineon: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/infineon/.git/
--- hal_infineon: fetching, need revision f78b8f8202db0115dc41aedda6f77dee8985254f
remote: Enumerating objects: 7295, done.
remote: Counting objects: 100% (824/824), done.
remote: Compressing objects: 100% (283/283), done.
remote: Total 7295 (delta 595), reused 548 (delta 539), pack-reused 6471 (from 1)
Receiving objects: 100% (7295/7295), 13.88 MiB | 15.94 MiB/s, done.
Resolving deltas: 100% (4641/4641), done.
From https://github.com/zephyrproject-rtos/hal_infineon
 * [new branch]      IFX_develop -> refs/west/IFX_develop
 * [new branch]      master      -> refs/west/master
HEAD is now at f78b8f8 hal: infineon: Add option to disable SDIO pullups during SPI sleep
HEAD is now at f78b8f8 hal: infineon: Add option to disable SDIO pullups during SPI sleep
=== updating hal_intel (modules/hal/intel):
--- hal_intel: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/intel/.git/
--- hal_intel: fetching, need revision 0447cd22e74d7ca243653f21cfd6e38c016630c6
remote: Enumerating objects: 881, done.
remote: Counting objects: 100% (325/325), done.
remote: Compressing objects: 100% (139/139), done.
remote: Total 881 (delta 214), reused 186 (delta 186), pack-reused 556 (from 1)
Receiving objects: 100% (881/881), 304.62 KiB | 2.90 MiB/s, done.
Resolving deltas: 100% (397/397), done.
From https://github.com/zephyrproject-rtos/hal_intel
 * [new branch]      main       -> refs/west/main
HEAD is now at 0447cd2 Update pm_regs.h
HEAD is now at 0447cd2 Update pm_regs.h
=== updating hal_microchip (modules/hal/microchip):
--- hal_microchip: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/microchip/.git/
--- hal_microchip: fetching, need revision 2c5eb6b7b9ef3a442ff9d9536fbc63b2028c2d0e
remote: Enumerating objects: 3648, done.
remote: Counting objects: 100% (1124/1124), done.
remote: Compressing objects: 100% (281/281), done.
remote: Total 3648 (delta 911), reused 847 (delta 841), pack-reused 2524 (from 1)
Receiving objects: 100% (3648/3648), 5.72 MiB | 11.88 MiB/s, done.
Resolving deltas: 100% (2550/2550), done.
From https://github.com/zephyrproject-rtos/hal_microchip
 * [new branch]      main         -> refs/west/main
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 2c5eb6b hal: microchip: sam: Align DFP and SOC naming with mainline review
HEAD is now at 2c5eb6b hal: microchip: sam: Align DFP and SOC naming with mainline review
=== updating hal_nordic (modules/hal/nordic):
--- hal_nordic: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/nordic/.git/
--- hal_nordic: fetching, need revision 2f5d4e5868ab573eac932fa4bc142565073c3c04
remote: Enumerating objects: 12004, done.
remote: Counting objects: 100% (1952/1952), done.
remote: Compressing objects: 100% (349/349), done.
remote: Total 12004 (delta 1678), reused 1605 (delta 1602), pack-reused 10052 (from 1)
Receiving objects: 100% (12004/12004), 31.27 MiB | 13.59 MiB/s, done.
Resolving deltas: 100% (9081/9081), done.
From https://github.com/zephyrproject-rtos/hal_nordic
 * [new branch]      Temperature_service_sub_disabling -> refs/west/Temperature_service_sub_disabling
 * [new branch]      master                            -> refs/west/master
 * [new branch]      v1.14-branch                      -> refs/west/v1.14-branch
 * [new tag]         nrfx-2.10.0                       -> nrfx-2.10.0
 * [new tag]         nrfx-2.11.0                       -> nrfx-2.11.0
 * [new tag]         nrfx-3.0.0                        -> nrfx-3.0.0
 * [new tag]         nrfx-3.12.1                       -> nrfx-3.12.1
 * [new tag]         nrfx-3.9.0                        -> nrfx-3.9.0
HEAD is now at 2f5d4e5 nrfx: Update to version 3.13.0
HEAD is now at 2f5d4e5 nrfx: Update to version 3.13.0
=== updating hal_nuvoton (modules/hal/nuvoton):
--- hal_nuvoton: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/nuvoton/.git/
--- hal_nuvoton: fetching, need revision be1042dc8a96ebe9ea4c5d714f07c617539106d6
remote: Enumerating objects: 1110, done.
remote: Counting objects: 100% (566/566), done.
remote: Compressing objects: 100% (346/346), done.
remote: Total 1110 (delta 263), reused 430 (delta 215), pack-reused 544 (from 1)
Receiving objects: 100% (1110/1110), 2.98 MiB | 11.74 MiB/s, done.
Resolving deltas: 100% (594/594), done.
From https://github.com/zephyrproject-rtos/hal_nuvoton
 * [new branch]      master     -> refs/west/master
HEAD is now at be1042d hal:nuvoton:m55m1: support emac
HEAD is now at be1042d hal:nuvoton:m55m1: support emac
=== updating hal_nxp (modules/hal/nxp):
--- hal_nxp: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/nxp/.git/
--- hal_nxp: fetching, need revision 2de68b601cc95417466707f1b99149820b0556ec
remote: Enumerating objects: 58346, done.
remote: Counting objects: 100% (6472/6472), done.
remote: Compressing objects: 100% (1643/1643), done.
remote: Total 58346 (delta 5039), reused 4829 (delta 4829), pack-reused 51874 (from 3)
Receiving objects: 100% (58346/58346), 376.26 MiB | 20.00 MiB/s, done.
Resolving deltas: 100% (38552/38552), done.
From https://github.com/zephyrproject-rtos/hal_nxp
 * [new branch]        master       -> refs/west/master
 * [new branch]        v1.14-branch -> refs/west/v1.14-branch
Updating files: 100% (13371/13371), done.
HEAD is now at 2de68b60 conn_fwloader: only write CAU temperature for Wi-Fi case
HEAD is now at 2de68b60 conn_fwloader: only write CAU temperature for Wi-Fi case
=== updating hal_openisa (modules/hal/openisa):
--- hal_openisa: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/openisa/.git/
--- hal_openisa: fetching, need revision eabd530a64d71de91d907bad257cd61aacf607bc
remote: Enumerating objects: 264, done.
remote: Counting objects: 100% (46/46), done.
remote: Compressing objects: 100% (25/25), done.
remote: Total 264 (delta 13), reused 36 (delta 13), pack-reused 218 (from 1)
Receiving objects: 100% (264/264), 856.68 KiB | 6.08 MiB/s, done.
Resolving deltas: 100% (71/71), done.
From https://github.com/zephyrproject-rtos/hal_openisa
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at eabd530 fix-double-promotion in fsl_xcvr_trim
HEAD is now at eabd530 fix-double-promotion in fsl_xcvr_trim
=== updating hal_quicklogic (modules/hal/quicklogic):
--- hal_quicklogic: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/quicklogic/.git/
--- hal_quicklogic: fetching, need revision bad894440fe72c814864798c8e3a76d13edffb6c
remote: Enumerating objects: 74, done.
remote: Counting objects: 100% (74/74), done.
remote: Compressing objects: 100% (55/55), done.
remote: Total 74 (delta 17), reused 66 (delta 15), pack-reused 0 (from 0)
Unpacking objects: 100% (74/74), 76.13 KiB | 1.17 MiB/s, done.
From https://github.com/zephyrproject-rtos/hal_quicklogic
 * [new branch]      master     -> refs/west/master
HEAD is now at bad8944 HAL: eoss3_dev: add missing `__cplusplus` handling
HEAD is now at bad8944 HAL: eoss3_dev: add missing `__cplusplus` handling
=== updating hal_renesas (modules/hal/renesas):
--- hal_renesas: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/renesas/.git/
--- hal_renesas: fetching, need revision 1372089250bf0d8afc46a7efc3ecf080003ead22
remote: Enumerating objects: 8040, done.
remote: Counting objects: 100% (4218/4218), done.
remote: Compressing objects: 100% (1187/1187), done.
remote: Total 8040 (delta 3454), reused 3203 (delta 2964), pack-reused 3822 (from 2)
Receiving objects: 100% (8040/8040), 8.82 MiB | 14.16 MiB/s, done.
Resolving deltas: 100% (5397/5397), done.
From https://github.com/zephyrproject-rtos/hal_renesas
 * [new branch]      main       -> refs/west/main
HEAD is now at 1372089 hal: renesas: rx: Initial support for RX261 SOC
HEAD is now at 1372089 hal: renesas: rx: Initial support for RX261 SOC
=== updating hal_rpi_pico (modules/hal/rpi_pico):
--- hal_rpi_pico: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/rpi_pico/.git/
--- hal_rpi_pico: fetching, need revision 5a981c7c29e3846646549a1902183684f0147e1d
remote: Enumerating objects: 11606, done.
remote: Counting objects: 100% (2/2), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 11606 (delta 0), reused 0 (delta 0), pack-reused 11604 (from 2)
Receiving objects: 100% (11606/11606), 4.82 MiB | 8.84 MiB/s, done.
Resolving deltas: 100% (6317/6317), done.
From https://github.com/zephyrproject-rtos/hal_rpi_pico
 * [new branch]      zephyr     -> refs/west/zephyr
 * [new tag]         1.0.0      -> 1.0.0
 * [new tag]         1.0.1      -> 1.0.1
 * [new tag]         1.1.0      -> 1.1.0
 * [new tag]         1.1.1      -> 1.1.1
 * [new tag]         1.1.2      -> 1.1.2
 * [new tag]         1.2.0      -> 1.2.0
 * [new tag]         1.3.0      -> 1.3.0
HEAD is now at 5a981c7 Merge pull request #11 from hanan619/zephyr
HEAD is now at 5a981c7 Merge pull request #11 from hanan619/zephyr
=== updating hal_silabs (modules/hal/silabs):
--- hal_silabs: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/silabs/.git/
--- hal_silabs: fetching, need revision 13343bccf850eb7b6541f6e71a8d2a880209850b
remote: Enumerating objects: 10338, done.
remote: Counting objects: 100% (2033/2033), done.
remote: Compressing objects: 100% (421/421), done.
remote: Total 10338 (delta 1741), reused 1617 (delta 1611), pack-reused 8305 (from 2)
Receiving objects: 100% (10338/10338), 17.29 MiB | 20.61 MiB/s, done.
Resolving deltas: 100% (6985/6985), done.
From https://github.com/zephyrproject-rtos/hal_silabs
 * [new branch]      main       -> refs/west/main
HEAD is now at 13343bc simplicity_sdk: Add SDK files for EFR32MG22 SoCs
HEAD is now at 13343bc simplicity_sdk: Add SDK files for EFR32MG22 SoCs
=== updating hal_st (modules/hal/st):
--- hal_st: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/st/.git/
--- hal_st: fetching, need revision 9f81b4427e955885398805b7bca0da3a8cd9109c
remote: Enumerating objects: 8876, done.
remote: Counting objects: 100% (532/532), done.
remote: Compressing objects: 100% (306/306), done.
remote: Total 8876 (delta 251), reused 358 (delta 106), pack-reused 8344 (from 1)
Receiving objects: 100% (8876/8876), 25.80 MiB | 18.84 MiB/s, done.
Resolving deltas: 100% (6819/6819), done.
From https://github.com/zephyrproject-rtos/hal_st
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 9f81b44 sensor/stmemsc: Align stmemsc i/f to v2.9.1
HEAD is now at 9f81b44 sensor/stmemsc: Align stmemsc i/f to v2.9.1
=== updating hal_stm32 (modules/hal/stm32):
--- hal_stm32: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/stm32/.git/
--- hal_stm32: fetching, need revision 1e753266ddfb4b07a8a0b1ec566e9637ea45d5ef
remote: Enumerating objects: 43053, done.
remote: Counting objects: 100% (12818/12818), done.
remote: Compressing objects: 100% (1254/1254), done.
remote: Total 43053 (delta 12110), reused 11564 (delta 11564), pack-reused 30235 (from 2)
Receiving objects: 100% (43053/43053), 123.42 MiB | 18.35 MiB/s, done.
Resolving deltas: 100% (39064/39064), done.
From https://github.com/zephyrproject-rtos/hal_stm32
 * [new branch]        main                              -> refs/west/main
 * [new branch]        master                            -> refs/west/master
 * [new branch]        no-pagesize                       -> refs/west/no-pagesize
 * [new branch]        revert-184-dev_cube_update_c3.6.0 -> refs/west/revert-184-dev_cube_update_c3.6.0
 * [new branch]        v3.7-branch                       -> refs/west/v3.7-branch
Updating files: 100% (7650/7650), done.
HEAD is now at 1e753266 license: Update Synopsys license terms in the license file and code
HEAD is now at 1e753266 license: Update Synopsys license terms in the license file and code
=== updating hal_tdk (modules/hal/tdk):
--- hal_tdk: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/tdk/.git/
--- hal_tdk: fetching, need revision 6727477af1e46fa43878102489b9672a9d24e39f
remote: Enumerating objects: 145, done.
remote: Counting objects: 100% (76/76), done.
remote: Compressing objects: 100% (62/62), done.
remote: Total 145 (delta 21), reused 23 (delta 11), pack-reused 69 (from 1)
Receiving objects: 100% (145/145), 148.72 KiB | 2.61 MiB/s, done.
Resolving deltas: 100% (38/38), done.
From https://github.com/zephyrproject-rtos/hal_tdk
 * [new branch]      main       -> refs/west/main
HEAD is now at 6727477 Merge pull request #8 from tdk-invn-oss/main
HEAD is now at 6727477 Merge pull request #8 from tdk-invn-oss/main
=== updating hal_telink (modules/hal/telink):
--- hal_telink: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/telink/.git/
--- hal_telink: fetching, need revision 4226c7fc17d5a34e557d026d428fc766191a0800
remote: Enumerating objects: 336, done.
remote: Counting objects: 100% (249/249), done.
remote: Compressing objects: 100% (158/158), done.
remote: Total 336 (delta 141), reused 91 (delta 91), pack-reused 87 (from 1)
Receiving objects: 100% (336/336), 352.90 KiB | 3.07 MiB/s, done.
Resolving deltas: 100% (163/163), done.
From https://github.com/zephyrproject-rtos/hal_telink
 * [new branch]      main       -> refs/west/main
HEAD is now at 4226c7f drivers: Disable BLE support
HEAD is now at 4226c7f drivers: Disable BLE support
=== updating hal_ti (modules/hal/ti):
--- hal_ti: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/ti/.git/
--- hal_ti: fetching, need revision 9c687784a13581c8b7574ccae0b93b35be903fcd
remote: Enumerating objects: 3362, done.
remote: Counting objects: 100% (921/921), done.
remote: Compressing objects: 100% (289/289), done.
remote: Total 3362 (delta 669), reused 631 (delta 631), pack-reused 2441 (from 2)
Receiving objects: 100% (3362/3362), 6.23 MiB | 16.07 MiB/s, done.
Resolving deltas: 100% (1840/1840), done.
From https://github.com/zephyrproject-rtos/hal_ti
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 9c68778 simplelink_lpf3: cc23x0r5: Remove vims related files
HEAD is now at 9c68778 simplelink_lpf3: cc23x0r5: Remove vims related files
=== updating hal_wch (modules/hal/wch):
--- hal_wch: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/wch/.git/
--- hal_wch: fetching, need revision 6dd313768b5f4cc69baeac4ce6e59f2038eb8ce5
remote: Enumerating objects: 26, done.
remote: Counting objects: 100% (26/26), done.
remote: Compressing objects: 100% (15/15), done.
remote: Total 26 (delta 11), reused 21 (delta 9), pack-reused 0 (from 0)
Unpacking objects: 100% (26/26), 239.15 KiB | 2.13 MiB/s, done.
From https://github.com/zephyrproject-rtos/hal_wch
 * [new branch]      main       -> refs/west/main
HEAD is now at 6dd3137 hal: wch: update the HAL to pull in CH32V00x support
HEAD is now at 6dd3137 hal: wch: update the HAL to pull in CH32V00x support
=== updating hal_wurthelektronik (modules/hal/wurthelektronik):
--- hal_wurthelektronik: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/wurthelektronik/.git/
--- hal_wurthelektronik: fetching, need revision e3e2797b224fc48fdef1bc3e5a12a7c73108bba2
remote: Enumerating objects: 126, done.
remote: Counting objects: 100% (126/126), done.
remote: Compressing objects: 100% (73/73), done.
remote: Total 126 (delta 68), reused 104 (delta 51), pack-reused 0 (from 0)
Receiving objects: 100% (126/126), 133.40 KiB | 2.22 MiB/s, done.
Resolving deltas: 100% (68/68), done.
From https://github.com/zephyrproject-rtos/hal_wurthelektronik
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at e3e2797 Remove preprocessor warnings for not enabling float
HEAD is now at e3e2797 Remove preprocessor warnings for not enabling float
=== updating hal_xtensa (modules/hal/xtensa):
--- hal_xtensa: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/xtensa/.git/
--- hal_xtensa: fetching, need revision b38620c7cc61e349e192ed86a54940a5cd0636b7
remote: Enumerating objects: 533, done.
remote: Counting objects: 100% (225/225), done.
remote: Compressing objects: 100% (135/135), done.
remote: Total 533 (delta 122), reused 119 (delta 65), pack-reused 308 (from 1)
Receiving objects: 100% (533/533), 472.48 KiB | 4.00 MiB/s, done.
Resolving deltas: 100% (271/271), done.
From https://github.com/zephyrproject-rtos/hal_xtensa
 * [new branch]      master     -> refs/west/master
HEAD is now at b38620c zephyr: Add SoC overlay for i.MXRT700 HiFi1 DSP
HEAD is now at b38620c zephyr: Add SoC overlay for i.MXRT700 HiFi1 DSP
=== updating hostap (modules/lib/hostap):
--- hostap: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/hostap/.git/
--- hostap: fetching, need revision c55683ce514953277be5566fceb38c4c2485f1e1
remote: Enumerating objects: 127140, done.
remote: Counting objects: 100% (5832/5832), done.
remote: Compressing objects: 100% (238/238), done.
remote: Total 127140 (delta 5681), reused 5607 (delta 5594), pack-reused 121308 (from 3)
Receiving objects: 100% (127140/127140), 29.06 MiB | 17.81 MiB/s, done.
Resolving deltas: 100% (104107/104107), done.
From https://github.com/zephyrproject-rtos/hostap
 * [new branch]          main        -> refs/west/main
 * [new tag]             hostap_2_11 -> hostap_2_11
HEAD is now at c55683ce5 [fromlist] SME: Add configurable driver processing time
HEAD is now at c55683ce5 [fromlist] SME: Add configurable driver processing time
=== updating liblc3 (modules/lib/liblc3):
--- liblc3: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/liblc3/.git/
--- liblc3: fetching, need revision 48bbd3eacd36e99a57317a0a4867002e0b09e183
remote: Enumerating objects: 995, done.
remote: Counting objects: 100% (339/339), done.
remote: Compressing objects: 100% (92/92), done.
remote: Total 995 (delta 280), reused 247 (delta 247), pack-reused 656 (from 2)
Receiving objects: 100% (995/995), 1.86 MiB | 7.14 MiB/s, done.
Resolving deltas: 100% (640/640), done.
From https://github.com/zephyrproject-rtos/liblc3
 * [new branch]      main       -> refs/west/main
HEAD is now at 48bbd3e Rename lc3 python package to lc3py, and bump version to 1.1.2
HEAD is now at 48bbd3e Rename lc3 python package to lc3py, and bump version to 1.1.2
=== updating libmctp (modules/lib/libmctp):
--- libmctp: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/libmctp/.git/
--- libmctp: fetching, need revision b97860e78998551af99931ece149eeffc538bdb1
remote: Enumerating objects: 1323, done.
remote: Counting objects: 100% (629/629), done.
remote: Compressing objects: 100% (84/84), done.
remote: Total 1323 (delta 561), reused 545 (delta 545), pack-reused 694 (from 2)
Receiving objects: 100% (1323/1323), 324.20 KiB | 2.79 MiB/s, done.
Resolving deltas: 100% (862/862), done.
From https://github.com/zephyrproject-rtos/libmctp
 * [new branch]      master     -> refs/west/master
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at b97860e build MCTP zephyr library only when CONFIG_MCTP is enabled
HEAD is now at b97860e build MCTP zephyr library only when CONFIG_MCTP is enabled
=== updating libmetal (modules/hal/libmetal):
--- libmetal: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/hal/libmetal/.git/
--- libmetal: fetching, need revision 91d38634d1882f0a2151966f8c5c230ce1c0de7b
remote: Enumerating objects: 1079, done.
remote: Counting objects: 100% (235/235), done.
remote: Compressing objects: 100% (102/102), done.
remote: Total 1079 (delta 158), reused 143 (delta 133), pack-reused 844 (from 1)
Receiving objects: 100% (1079/1079), 254.21 KiB | 3.14 MiB/s, done.
Resolving deltas: 100% (689/689), done.
From https://github.com/zephyrproject-rtos/libmetal
 * [new branch]      main         -> refs/west/main
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 91d3863 lib: update libmetal to release v2025.04.0
HEAD is now at 91d3863 lib: update libmetal to release v2025.04.0
=== updating littlefs (modules/fs/littlefs):
--- littlefs: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/fs/littlefs/.git/
--- littlefs: fetching, need revision 8f5ca347843363882619d8f96c00d8dbd88a8e79
remote: Enumerating objects: 4490, done.
remote: Counting objects: 100% (2286/2286), done.
remote: Compressing objects: 100% (726/726), done.
remote: Total 4490 (delta 1586), reused 2186 (delta 1518), pack-reused 2204 (from 1)
Receiving objects: 100% (4490/4490), 2.16 MiB | 7.51 MiB/s, done.
Resolving deltas: 100% (3145/3145), done.
From https://github.com/zephyrproject-rtos/littlefs
 * [new branch]      zephyr          -> refs/west/zephyr
 * [new tag]         littlefs-v2.1.0 -> littlefs-v2.1.0
 * [new tag]         littlefs-v2.1.1 -> littlefs-v2.1.1
 * [new tag]         littlefs-v2.1.2 -> littlefs-v2.1.2
 * [new tag]         littlefs-v2.1.3 -> littlefs-v2.1.3
 * [new tag]         littlefs-v2.1.4 -> littlefs-v2.1.4
 * [new tag]         littlefs-v2.2.0 -> littlefs-v2.2.0
HEAD is now at 8f5ca34 Merge pull request #19 from mkaranki/update-to-v2.10.2
HEAD is now at 8f5ca34 Merge pull request #19 from mkaranki/update-to-v2.10.2
=== updating loramac-node (modules/lib/loramac-node):
--- loramac-node: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/loramac-node/.git/
--- loramac-node: fetching, need revision fb00b383072518c918e2258b0916c996f2d4eebe
remote: Enumerating objects: 27566, done.
remote: Counting objects: 100% (1180/1180), done.
remote: Compressing objects: 100% (119/119), done.
remote: Total 27566 (delta 1068), reused 1061 (delta 1061), pack-reused 26386 (from 1)
Receiving objects: 100% (27566/27566), 23.37 MiB | 15.67 MiB/s, done.
Resolving deltas: 100% (18202/18202), done.
From https://github.com/zephyrproject-rtos/loramac-node
 * [new branch]        master        -> refs/west/master
 * [new branch]        v4.5.2-zephyr -> refs/west/v4.5.2-zephyr
 * [new branch]        v4.6.0-zephyr -> refs/west/v4.6.0-zephyr
 * [new branch]        v4.7.0-zephyr -> refs/west/v4.7.0-zephyr
 * [new branch]        zephyr        -> refs/west/zephyr
 * [new branch]        zephyr-v2.6   -> refs/west/zephyr-v2.6
 * [new tag]           4.4.2-rc.4    -> 4.4.2-rc.4
 * [new tag]           V3.4          -> V3.4
 * [new tag]           v2.0          -> v2.0
 * [new tag]           v2.1          -> v2.1
 * [new tag]           v2.2          -> v2.2
 * [new tag]           v2.3.RC1      -> v2.3.RC1
 * [new tag]           v2.3.RC2      -> v2.3.RC2
 * [new tag]           v3.0          -> v3.0
 * [new tag]           v3.1          -> v3.1
 * [new tag]           v3.2          -> v3.2
 * [new tag]           v3.3          -> v3.3
 * [new tag]           v3.4.1        -> v3.4.1
 * [new tag]           v4.0.0        -> v4.0.0
 * [new tag]           v4.1.0        -> v4.1.0
 * [new tag]           v4.2.0        -> v4.2.0
 * [new tag]           v4.3.0        -> v4.3.0
 * [new tag]           v4.3.1        -> v4.3.1
 * [new tag]           v4.3.2        -> v4.3.2
 * [new tag]           v4.4.0        -> v4.4.0
 * [new tag]           v4.4.1        -> v4.4.1
 * [new tag]           v4.4.2        -> v4.4.2
 * [new tag]           v4.4.2-rc.1   -> v4.4.2-rc.1
 * [new tag]           v4.4.2-rc.2   -> v4.4.2-rc.2
 * [new tag]           v4.4.2-rc.3   -> v4.4.2-rc.3
 * [new tag]           v4.4.2-rc.5   -> v4.4.2-rc.5
 * [new tag]           v4.4.2-rc.6   -> v4.4.2-rc.6
 * [new tag]           v4.4.2-rc.7   -> v4.4.2-rc.7
 * [new tag]           v4.4.3        -> v4.4.3
 * [new tag]           v4.4.3_zephyr -> v4.4.3_zephyr
HEAD is now at fb00b383 zephyr: configure FragDecoder using Kconfig
HEAD is now at fb00b383 zephyr: configure FragDecoder using Kconfig
=== updating lvgl (modules/lib/gui/lvgl):
--- lvgl: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/gui/lvgl/.git/
--- lvgl: fetching, need revision b03edc8e6282a963cd312cd0b409eb5ce263ea75
remote: Enumerating objects: 113312, done.
remote: Total 113312 (delta 0), reused 0 (delta 0), pack-reused 113312 (from 1)
Receiving objects: 100% (113312/113312), 352.83 MiB | 21.58 MiB/s, done.
Resolving deltas: 100% (85298/85298), done.
From https://github.com/zephyrproject-rtos/lvgl
 * [new branch]          master            -> refs/west/master
 * [new branch]          v4.0-branch       -> refs/west/v4.0-branch
 * [new branch]          zephyr            -> refs/west/zephyr
 * [new branch]          zephyr_2025_06_11 -> refs/west/zephyr_2025_06_11
HEAD is now at b03edc8e6 fix: ifdef function to avoid unused function build warning
HEAD is now at b03edc8e6 fix: ifdef function to avoid unused function build warning
=== updating mbedtls (modules/crypto/mbedtls):
--- mbedtls: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/crypto/mbedtls/.git/
--- mbedtls: fetching, need revision 85440ef5fffa95d0e9971e9163719189cf34d979
remote: Enumerating objects: 197776, done.
remote: Counting objects: 100% (17352/17352), done.
remote: Compressing objects: 100% (675/675), done.
remote: Total 197776 (delta 16806), reused 17019 (delta 16668), pack-reused 180424 (from 2)
Receiving objects: 100% (197776/197776), 81.09 MiB | 16.13 MiB/s, done.
Resolving deltas: 100% (154775/154775), done.
From https://github.com/zephyrproject-rtos/mbedtls
 * [new branch]          lts/2.26        -> refs/west/lts/2.26
 * [new branch]          lts/2.28        -> refs/west/lts/2.28
 * [new branch]          master          -> refs/west/master
 * [new branch]          mbedtls-2.28    -> refs/west/mbedtls-2.28
 * [new branch]          tls-2.26-branch -> refs/west/tls-2.26-branch
 * [new branch]          v1.14-branch    -> refs/west/v1.14-branch
 * [new branch]          zephyr          -> refs/west/zephyr
 * [new tag]             v3.0.0          -> v3.0.0
HEAD is now at 85440ef5f Merge pull request #74 from ceolin/v3.6.4
HEAD is now at 85440ef5f Merge pull request #74 from ceolin/v3.6.4
=== updating mcuboot (bootloader/mcuboot):
--- mcuboot: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/bootloader/mcuboot/.git/
--- mcuboot: fetching, need revision 4e108f702b5322fb59344ae4976e3d73c973ef12
remote: Enumerating objects: 20651, done.
remote: Counting objects: 100% (3594/3594), done.
remote: Compressing objects: 100% (769/769), done.
remote: Total 20651 (delta 3190), reused 2825 (delta 2825), pack-reused 17057 (from 3)
Receiving objects: 100% (20651/20651), 6.13 MiB | 17.68 MiB/s, done.
Resolving deltas: 100% (13951/13951), done.
From https://github.com/zephyrproject-rtos/mcuboot
 * [new branch]        backport-upstream-v3.4-branch      -> refs/west/backport-upstream-v3.4-branch
 * [new branch]        backport-upstream-v3.4-branch-sync -> refs/west/backport-upstream-v3.4-branch-sync
 * [new branch]        main                               -> refs/west/main
 * [new branch]        new-history                        -> refs/west/new-history
 * [new branch]        upstream-sync                      -> refs/west/upstream-sync
 * [new branch]        v3.7-branch                        -> refs/west/v3.7-branch
 * [new branch]        zephyr-v3.3.0-snapshot             -> refs/west/zephyr-v3.3.0-snapshot
 * [new tag]           1.7.0-rc1                          -> 1.7.0-rc1
 * [new tag]           v0.9-rc1                           -> v0.9-rc1
 * [new tag]           v0.9-test1                         -> v0.9-test1
 * [new tag]           v0.9.0                             -> v0.9.0
 * [new tag]           v0.9.0-rc2                         -> v0.9.0-rc2
 * [new tag]           v1.0.0                             -> v1.0.0
 * [new tag]           v1.0.0-rc1                         -> v1.0.0-rc1
 * [new tag]           v1.0.0-rc2                         -> v1.0.0-rc2
 * [new tag]           v1.0.0-rc3                         -> v1.0.0-rc3
 * [new tag]           v1.1.0                             -> v1.1.0
 * [new tag]           v1.1.0-rc1                         -> v1.1.0-rc1
 * [new tag]           v1.1.0-rc2                         -> v1.1.0-rc2
 * [new tag]           v1.10.0                            -> v1.10.0
 * [new tag]           v1.10.0-rc1                        -> v1.10.0-rc1
 * [new tag]           v1.2.0                             -> v1.2.0
 * [new tag]           v1.2.0-rc1                         -> v1.2.0-rc1
 * [new tag]           v1.2.0-rc2                         -> v1.2.0-rc2
 * [new tag]           v1.2.0-rc3                         -> v1.2.0-rc3
 * [new tag]           v1.2.0-rc4                         -> v1.2.0-rc4
 * [new tag]           v1.2.0-rc5                         -> v1.2.0-rc5
 * [new tag]           v1.3.0                             -> v1.3.0
 * [new tag]           v1.3.0-rc1                         -> v1.3.0-rc1
 * [new tag]           v1.3.0-rc2                         -> v1.3.0-rc2
 * [new tag]           v1.3.0-rc3                         -> v1.3.0-rc3
 * [new tag]           v1.3.1                             -> v1.3.1
 * [new tag]           v1.3.1-rc1                         -> v1.3.1-rc1
 * [new tag]           v1.4.0                             -> v1.4.0
 * [new tag]           v1.4.0-rc1                         -> v1.4.0-rc1
 * [new tag]           v1.4.0-rc2                         -> v1.4.0-rc2
 * [new tag]           v1.5.0                             -> v1.5.0
 * [new tag]           v1.5.0-rc1                         -> v1.5.0-rc1
 * [new tag]           v1.5.0-rc2                         -> v1.5.0-rc2
 * [new tag]           v1.6.0                             -> v1.6.0
 * [new tag]           v1.6.0-rc1                         -> v1.6.0-rc1
 * [new tag]           v1.6.0-rc2                         -> v1.6.0-rc2
 * [new tag]           v1.7.0                             -> v1.7.0
 * [new tag]           v1.7.0-rc2                         -> v1.7.0-rc2
 * [new tag]           v1.7.1                             -> v1.7.1
 * [new tag]           v1.7.2                             -> v1.7.2
 * [new tag]           v1.7.2-rc1                         -> v1.7.2-rc1
 * [new tag]           v1.7.2-rc2                         -> v1.7.2-rc2
 * [new tag]           v1.8.0                             -> v1.8.0
 * [new tag]           v1.8.0-rc1                         -> v1.8.0-rc1
 * [new tag]           v1.8.0-rc2                         -> v1.8.0-rc2
 * [new tag]           v1.9.0                             -> v1.9.0
 * [new tag]           v1.9.0-rc1                         -> v1.9.0-rc1
 * [new tag]           v1.9.0-rc2                         -> v1.9.0-rc2
 * [new tag]           v2.0.0                             -> v2.0.0
 * [new tag]           v2.0.0-rc1                         -> v2.0.0-rc1
 * [new tag]           v2.1.0-rc1                         -> v2.1.0-rc1
 * [new tag]           zephyr-snapshot-1                  -> zephyr-snapshot-1
 * [new tag]           zephyr-v3.3.0-snapshot             -> zephyr-v3.3.0-snapshot
 * [new tag]           zephyr-v3.4.0-snapshot             -> zephyr-v3.4.0-snapshot
HEAD is now at 4e108f70 boot: zephyr: adjust sample.yaml to pass USB deprecation process
HEAD is now at 4e108f70 boot: zephyr: adjust sample.yaml to pass USB deprecation process
=== updating mipi-sys-t (modules/debug/mipi-sys-t):
--- mipi-sys-t: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/debug/mipi-sys-t/.git/
--- mipi-sys-t: fetching, need revision 33e5c23cbedda5ba12dbe50c4baefb362a791001
remote: Enumerating objects: 218, done.
remote: Counting objects: 100% (36/36), done.
remote: Compressing objects: 100% (30/30), done.
remote: Total 218 (delta 16), reused 11 (delta 6), pack-reused 182 (from 1)
Receiving objects: 100% (218/218), 444.84 KiB | 5.11 MiB/s, done.
Resolving deltas: 100% (71/71), done.
From https://github.com/zephyrproject-rtos/mipi-sys-t
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at 33e5c23 Fix for warning of potential error using = instead of ==
HEAD is now at 33e5c23 Fix for warning of potential error using = instead of ==
=== updating nanopb (modules/lib/nanopb):
--- nanopb: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/.git/
--- nanopb: fetching, need revision 7307ce399b81ddcb3c3a5dc862c52d4754328d38
remote: Enumerating objects: 9631, done.
remote: Counting objects: 100% (523/523), done.
remote: Compressing objects: 100% (266/266), done.
remote: Total 9631 (delta 345), reused 260 (delta 256), pack-reused 9108 (from 5)
Receiving objects: 100% (9631/9631), 4.56 MiB | 13.74 MiB/s, done.
Resolving deltas: 100% (6113/6113), done.
From https://github.com/zephyrproject-rtos/nanopb
 * [new branch]      cifuzz_test4           -> refs/west/cifuzz_test4
 * [new branch]      dev_dynamic_nanopb_pb2 -> refs/west/dev_dynamic_nanopb_pb2
 * [new branch]      dev_markdown_docs      -> refs/west/dev_markdown_docs
 * [new branch]      maintenance_0.1        -> refs/west/maintenance_0.1
 * [new branch]      maintenance_0.2        -> refs/west/maintenance_0.2
 * [new branch]      maintenance_0.3        -> refs/west/maintenance_0.3
 * [new branch]      master                 -> refs/west/master
 * [new branch]      zephyr                 -> refs/west/zephyr
 * [new tag]         0.2.9.5                -> 0.2.9.5
 * [new tag]         0.3.6                  -> 0.3.6
 * [new tag]         0.3.7                  -> 0.3.7
 * [new tag]         0.3.8                  -> 0.3.8
 * [new tag]         0.3.9                  -> 0.3.9
 * [new tag]         0.3.9.1                -> 0.3.9.1
 * [new tag]         0.3.9.2                -> 0.3.9.2
 * [new tag]         0.3.9.3                -> 0.3.9.3
 * [new tag]         0.3.9.4                -> 0.3.9.4
 * [new tag]         0.3.9.5                -> 0.3.9.5
 * [new tag]         0.3.9.6                -> 0.3.9.6
 * [new tag]         0.3.9.7                -> 0.3.9.7
 * [new tag]         0.3.9.8                -> 0.3.9.8
 * [new tag]         0.4.0                  -> 0.4.0
 * [new tag]         0.4.1                  -> 0.4.1
 * [new tag]         0.4.2                  -> 0.4.2
 * [new tag]         0.4.3                  -> 0.4.3
 * [new tag]         0.4.4                  -> 0.4.4
 * [new tag]         0.4.5                  -> 0.4.5
 * [new tag]         nanopb-0.1.0           -> nanopb-0.1.0
 * [new tag]         nanopb-0.1.1           -> nanopb-0.1.1
 * [new tag]         nanopb-0.1.2           -> nanopb-0.1.2
 * [new tag]         nanopb-0.1.3           -> nanopb-0.1.3
 * [new tag]         nanopb-0.1.4           -> nanopb-0.1.4
 * [new tag]         nanopb-0.1.5           -> nanopb-0.1.5
 * [new tag]         nanopb-0.1.6           -> nanopb-0.1.6
 * [new tag]         nanopb-0.1.7           -> nanopb-0.1.7
 * [new tag]         nanopb-0.1.8           -> nanopb-0.1.8
 * [new tag]         nanopb-0.1.9           -> nanopb-0.1.9
 * [new tag]         nanopb-0.1.9.1         -> nanopb-0.1.9.1
 * [new tag]         nanopb-0.2.0           -> nanopb-0.2.0
 * [new tag]         nanopb-0.2.1           -> nanopb-0.2.1
 * [new tag]         nanopb-0.2.2           -> nanopb-0.2.2
 * [new tag]         nanopb-0.2.3           -> nanopb-0.2.3
 * [new tag]         nanopb-0.2.4           -> nanopb-0.2.4
 * [new tag]         nanopb-0.2.5           -> nanopb-0.2.5
 * [new tag]         nanopb-0.2.6           -> nanopb-0.2.6
 * [new tag]         nanopb-0.2.7           -> nanopb-0.2.7
 * [new tag]         nanopb-0.2.8           -> nanopb-0.2.8
 * [new tag]         nanopb-0.2.9           -> nanopb-0.2.9
 * [new tag]         nanopb-0.2.9.1         -> nanopb-0.2.9.1
 * [new tag]         nanopb-0.2.9.2         -> nanopb-0.2.9.2
 * [new tag]         nanopb-0.2.9.3         -> nanopb-0.2.9.3
 * [new tag]         nanopb-0.2.9.4         -> nanopb-0.2.9.4
 * [new tag]         nanopb-0.2.9.5         -> nanopb-0.2.9.5
 * [new tag]         nanopb-0.3.0           -> nanopb-0.3.0
 * [new tag]         nanopb-0.3.1           -> nanopb-0.3.1
 * [new tag]         nanopb-0.3.2           -> nanopb-0.3.2
 * [new tag]         nanopb-0.3.3           -> nanopb-0.3.3
 * [new tag]         nanopb-0.3.4           -> nanopb-0.3.4
 * [new tag]         nanopb-0.3.5           -> nanopb-0.3.5
 * [new tag]         nanopb-0.3.6           -> nanopb-0.3.6
 * [new tag]         nanopb-0.3.7           -> nanopb-0.3.7
 * [new tag]         nanopb-0.3.8           -> nanopb-0.3.8
 * [new tag]         nanopb-0.3.9           -> nanopb-0.3.9
 * [new tag]         nanopb-0.3.9.1         -> nanopb-0.3.9.1
 * [new tag]         nanopb-0.3.9.2         -> nanopb-0.3.9.2
 * [new tag]         nanopb-0.3.9.3         -> nanopb-0.3.9.3
 * [new tag]         nanopb-0.3.9.4         -> nanopb-0.3.9.4
 * [new tag]         nanopb-0.3.9.5         -> nanopb-0.3.9.5
 * [new tag]         nanopb-0.3.9.6         -> nanopb-0.3.9.6
 * [new tag]         nanopb-0.3.9.7         -> nanopb-0.3.9.7
 * [new tag]         nanopb-0.3.9.8         -> nanopb-0.3.9.8
 * [new tag]         nanopb-0.4.0           -> nanopb-0.4.0
 * [new tag]         nanopb-0.4.0-dev       -> nanopb-0.4.0-dev
 * [new tag]         nanopb-0.4.1           -> nanopb-0.4.1
 * [new tag]         nanopb-0.4.2           -> nanopb-0.4.2
 * [new tag]         nanopb-0.4.3           -> nanopb-0.4.3
 * [new tag]         nanopb-0.4.4           -> nanopb-0.4.4
 * [new tag]         nanopb-0.4.5           -> nanopb-0.4.5
HEAD is now at 7307ce3 Update README.md (#1042)
HEAD is now at 7307ce3 Update README.md (#1042)
=== updating net-tools (tools/net-tools):
--- net-tools: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/tools/net-tools/.git/
--- net-tools: fetching, need revision 64bf49ad9b6d1d1f9d24bf8b94d82d9bcb52f61a
remote: Enumerating objects: 1621, done.
remote: Counting objects: 100% (67/67), done.
remote: Compressing objects: 100% (38/38), done.
remote: Total 1621 (delta 47), reused 32 (delta 29), pack-reused 1554 (from 2)
Receiving objects: 100% (1621/1621), 2.69 MiB | 11.70 MiB/s, done.
Resolving deltas: 100% (589/589), done.
From https://github.com/zephyrproject-rtos/net-tools
 * [new branch]      master     -> refs/west/master
HEAD is now at 64bf49a http/https-server: Use byte array for payload
HEAD is now at 64bf49a http/https-server: Use byte array for payload
=== updating nrf_hw_models (modules/bsim_hw_models/nrf_hw_models):
--- nrf_hw_models: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/bsim_hw_models/nrf_hw_models/.git/
--- nrf_hw_models: fetching, need revision 40403f5f2805cca210d2a47c8717d89c4e816cda
remote: Enumerating objects: 3804, done.
remote: Counting objects: 100% (520/520), done.
remote: Compressing objects: 100% (264/264), done.
remote: Total 3804 (delta 350), reused 386 (delta 254), pack-reused 3284 (from 1)
Receiving objects: 100% (3804/3804), 1.48 MiB | 6.72 MiB/s, done.
Resolving deltas: 100% (2589/2589), done.
From https://github.com/zephyrproject-rtos/nrf_hw_models
 * [new branch]      main              -> refs/west/main
 * [new branch]      master            -> refs/west/master
 * [new branch]      zephyr_2025_01_14 -> refs/west/zephyr_2025_01_14
 * [new branch]      zephyr_2025_01_22 -> refs/west/zephyr_2025_01_22
HEAD is now at 40403f5 TIMER: Bugfix: Be sure to not use more than BITMODE bits
HEAD is now at 40403f5 TIMER: Bugfix: Be sure to not use more than BITMODE bits
=== updating nrf_wifi (modules/lib/nrf_wifi):
--- nrf_wifi: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/nrf_wifi/.git/
--- nrf_wifi: fetching, need revision 787eea1a3c8dd13c86214e204a919e6f9bcebf91
remote: Enumerating objects: 1148, done.
remote: Counting objects: 100% (422/422), done.
remote: Compressing objects: 100% (234/234), done.
Receiving objects: 100% (1148/1148), 529.16 KiB | 3.86 MiB/s, done.
remote: Total 1148 (delta 242), reused 235 (delta 171), pack-reused 726 (from 2)
Resolving deltas: 100% (521/521), done.
From https://github.com/zephyrproject-rtos/nrf_wifi
 * [new branch]      fix_deinit_rx_race -> refs/west/fix_deinit_rx_race
 * [new branch]      main               -> refs/west/main
 * [new branch]      nrf70_bm_branch    -> refs/west/nrf70_bm_branch
HEAD is now at 787eea1 Fix double pull of raw TX header
HEAD is now at 787eea1 Fix double pull of raw TX header
=== updating open-amp (modules/lib/open-amp):
--- open-amp: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/open-amp/.git/
--- open-amp: fetching, need revision c30a6d8b92fcebdb797fc1a7698e8729e250f637
remote: Enumerating objects: 721, done.
remote: Counting objects: 100% (154/154), done.
remote: Compressing objects: 100% (103/103), done.
remote: Total 721 (delta 78), reused 58 (delta 51), pack-reused 567 (from 3)
Receiving objects: 100% (721/721), 1.72 MiB | 6.11 MiB/s, done.
Resolving deltas: 100% (333/333), done.
From https://github.com/zephyrproject-rtos/open-amp
 * [new branch]      bump_v2024.05.0 -> refs/west/bump_v2024.05.0
 * [new branch]      main            -> refs/west/main
 * [new branch]      v1.14-branch    -> refs/west/v1.14-branch
 * [new tag]         old_master      -> old_master
HEAD is now at c30a6d8 lib: update open-amp lib to SHA 3737f8b18ad2
HEAD is now at c30a6d8 lib: update open-amp lib to SHA 3737f8b18ad2
=== updating openthread (modules/lib/openthread):
--- openthread: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/openthread/.git/
--- openthread: fetching, need revision 3ae741f95e7dfb391dec35c48742862049eb62e8
remote: Enumerating objects: 117393, done.
remote: Counting objects: 100% (1025/1025), done.
remote: Compressing objects: 100% (81/81), done.
remote: Total 117393 (delta 979), reused 944 (delta 944), pack-reused 116368 (from 2)
Receiving objects: 100% (117393/117393), 95.99 MiB | 22.57 MiB/s, done.
Resolving deltas: 100% (94416/94416), done.
From https://github.com/zephyrproject-rtos/openthread
 * [new branch]          main       -> refs/west/main
 * [new branch]          zephyr     -> refs/west/zephyr
HEAD is now at 3ae741f95 [instance] fix index computation in multi-instances context (#11099)
HEAD is now at 3ae741f95 [instance] fix index computation in multi-instances context (#11099)
=== updating percepio (modules/debug/percepio):
--- percepio: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/debug/percepio/.git/
--- percepio: fetching, need revision 49e6dc202aa38c2a3edbafcc2dab85dec6aee973
remote: Enumerating objects: 2709, done.
remote: Counting objects: 100% (644/644), done.
remote: Compressing objects: 100% (255/255), done.
remote: Total 2709 (delta 340), reused 499 (delta 281), pack-reused 2065 (from 1)
Receiving objects: 100% (2709/2709), 1.00 MiB | 6.92 MiB/s, done.
Resolving deltas: 100% (1532/1532), done.
From https://github.com/zephyrproject-rtos/percepio
 * [new branch]      main                   -> refs/west/main
 * [new branch]      zephyr                 -> refs/west/zephyr
 * [new branch]      zephyr_v4_10_2_hotfix1 -> refs/west/zephyr_v4_10_2_hotfix1
HEAD is now at 49e6dc2 Merge branch 'main' into zephyr
HEAD is now at 49e6dc2 Merge branch 'main' into zephyr
=== updating picolibc (modules/lib/picolibc):
--- picolibc: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/picolibc/.git/
--- picolibc: fetching, need revision 560946f26db075c296beea5b39d99e6de43c9010
remote: Enumerating objects: 249539, done.
remote: Counting objects: 100% (2572/2572), done.
remote: Compressing objects: 100% (705/705), done.
remote: Total 249539 (delta 1988), reused 1867 (delta 1867), pack-reused 246967 (from 3)
Receiving objects: 100% (249539/249539), 135.41 MiB | 23.42 MiB/s, done.
Resolving deltas: 100% (201302/201302), done.
From https://github.com/zephyrproject-rtos/picolibc
 * [new branch]          Z-emcb-cygwin_daemon                           -> refs/west/Z-emcb-cygwin_daemon
 * [new branch]          aarch64                                        -> refs/west/aarch64
 * [new branch]          add-fakeroots-dir                              -> refs/west/add-fakeroots-dir
 * [new branch]          amd64_to_x86_64                                -> refs/west/amd64_to_x86_64
 * [new branch]          ancient-clang                                  -> refs/west/ancient-clang
 * [new branch]          arc-20081103-branch                            -> refs/west/arc-20081103-branch
 * [new branch]          arc-insight_6_8-branch                         -> refs/west/arc-insight_6_8-branch
 * [new branch]          arc-strchr                                     -> refs/west/arc-strchr
 * [new branch]          arm-read-tp-cleanup                            -> refs/west/arm-read-tp-cleanup
 * [new branch]          binutils-2_10-branch                           -> refs/west/binutils-2_10-branch
 * [new branch]          binutils-2_11-branch                           -> refs/west/binutils-2_11-branch
 * [new branch]          binutils-2_12-branch                           -> refs/west/binutils-2_12-branch
 * [new branch]          binutils-2_13-branch                           -> refs/west/binutils-2_13-branch
 * [new branch]          binutils-2_14-branch                           -> refs/west/binutils-2_14-branch
 * [new branch]          binutils-2_15-branch                           -> refs/west/binutils-2_15-branch
 * [new branch]          binutils-2_16-branch                           -> refs/west/binutils-2_16-branch
 * [new branch]          binutils-2_17-branch                           -> refs/west/binutils-2_17-branch
 * [new branch]          binutils-2_18-branch                           -> refs/west/binutils-2_18-branch
 * [new branch]          binutils-2_19-branch                           -> refs/west/binutils-2_19-branch
 * [new branch]          binutils-2_20-branch                           -> refs/west/binutils-2_20-branch
 * [new branch]          binutils-2_21-branch                           -> refs/west/binutils-2_21-branch
 * [new branch]          binutils-2_22-branch                           -> refs/west/binutils-2_22-branch
 * [new branch]          binutils-2_22_branch                           -> refs/west/binutils-2_22_branch
 * [new branch]          binutils-2_23-branch                           -> refs/west/binutils-2_23-branch
 * [new branch]          binutils-2_24-branch                           -> refs/west/binutils-2_24-branch
 * [new branch]          binutils-arc-20080908-branch                   -> refs/west/binutils-arc-20080908-branch
 * [new branch]          binutils-arc-20081103-branch                   -> refs/west/binutils-arc-20081103-branch
 * [new branch]          binutils-csl-2_17-branch                       -> refs/west/binutils-csl-2_17-branch
 * [new branch]          binutils-csl-arm-2005q1-branch                 -> refs/west/binutils-csl-arm-2005q1-branch
 * [new branch]          binutils-csl-gxxpro-3_4-branch                 -> refs/west/binutils-csl-gxxpro-3_4-branch
 * [new branch]          branch-1.4.6                                   -> refs/west/branch-1.4.6
 * [new branch]          branch-1.8.4                                   -> refs/west/branch-1.8.4
 * [new branch]          c++11-fix                                      -> refs/west/c++11-fix
 * [new branch]          c-sky                                          -> refs/west/c-sky
 * [new branch]          cagney-unwind-20030108-branch                  -> refs/west/cagney-unwind-20030108-branch
 * [new branch]          cagney_bfdfile-20040213-branch                 -> refs/west/cagney_bfdfile-20040213-branch
 * [new branch]          cagney_bigcore-20040122-branch                 -> refs/west/cagney_bigcore-20040122-branch
 * [new branch]          cagney_convert-20030606-branch                 -> refs/west/cagney_convert-20030606-branch
 * [new branch]          cagney_fileio-20030521-branch                  -> refs/west/cagney_fileio-20030521-branch
 * [new branch]          cagney_frameaddr-20030403-branch               -> refs/west/cagney_frameaddr-20030403-branch
 * [new branch]          cagney_framebase-20030326-branch               -> refs/west/cagney_framebase-20030326-branch
 * [new branch]          cagney_lazyid-20030317-branch                  -> refs/west/cagney_lazyid-20030317-branch
 * [new branch]          cagney_offbyone-20030303-branch                -> refs/west/cagney_offbyone-20030303-branch
 * [new branch]          cagney_regbuf-20020515-branch                  -> refs/west/cagney_regbuf-20020515-branch
 * [new branch]          cagney_sysregs-20020825-branch                 -> refs/west/cagney_sysregs-20020825-branch
 * [new branch]          cagney_tramp-20040309-branch                   -> refs/west/cagney_tramp-20040309-branch
 * [new branch]          cagney_writestrings-20030508-branch            -> refs/west/cagney_writestrings-20030508-branch
 * [new branch]          cagney_x86i386-20030821-branch                 -> refs/west/cagney_x86i386-20030821-branch
 * [new branch]          callout                                        -> refs/west/callout
 * [new branch]          carlton_dictionary-branch                      -> refs/west/carlton_dictionary-branch
 * [new branch]          cgen-1_1-branch                                -> refs/west/cgen-1_1-branch
 * [new branch]          cgf-deleteme                                   -> refs/west/cgf-deleteme
 * [new branch]          cgf-dev-branch                                 -> refs/west/cgf-dev-branch
 * [new branch]          cmake                                          -> refs/west/cmake
 * [new branch]          cmake-no-tls                                   -> refs/west/cmake-no-tls
 * [new branch]          cmake-small-ultoa                              -> refs/west/cmake-small-ultoa
 * [new branch]          cmake-wcsftime                                 -> refs/west/cmake-wcsftime
 * [new branch]          cr-0x3b58                                      -> refs/west/cr-0x3b58
 * [new branch]          cr-0x5e6                                       -> refs/west/cr-0x5e6
 * [new branch]          cr-0x5ef                                       -> refs/west/cr-0x5ef
 * [new branch]          cr-0x5f1                                       -> refs/west/cr-0x5f1
 * [new branch]          cr-0x9b                                        -> refs/west/cr-0x9b
 * [new branch]          cr-0x9c                                        -> refs/west/cr-0x9c
 * [new branch]          cr-0x9d                                        -> refs/west/cr-0x9d
 * [new branch]          cr-0x9e                                        -> refs/west/cr-0x9e
 * [new branch]          csl-arm-20050325-branch                        -> refs/west/csl-arm-20050325-branch
 * [new branch]          cv-branch                                      -> refs/west/cv-branch
 * [new branch]          cv-branch-2                                    -> refs/west/cv-branch-2
 * [new branch]          cv-post-1_7_9                                  -> refs/west/cv-post-1_7_9
 * [new branch]          cygnus                                         -> refs/west/cygnus
 * [new branch]          cygwin-1-1-4                                   -> refs/west/cygwin-1-1-4
 * [new branch]          cygwin-1-3-1                                   -> refs/west/cygwin-1-3-1
 * [new branch]          cygwin-1-3-10-1                                -> refs/west/cygwin-1-3-10-1
 * [new branch]          cygwin-1-3-11-3                                -> refs/west/cygwin-1-3-11-3
 * [new branch]          cygwin-1-3-12-1                                -> refs/west/cygwin-1-3-12-1
 * [new branch]          cygwin-1-3-13-1                                -> refs/west/cygwin-1-3-13-1
 * [new branch]          cygwin-1-3-13-2                                -> refs/west/cygwin-1-3-13-2
 * [new branch]          cygwin-1-3-14-1                                -> refs/west/cygwin-1-3-14-1
 * [new branch]          cygwin-1-3-15-1                                -> refs/west/cygwin-1-3-15-1
 * [new branch]          cygwin-1-3-16-1                                -> refs/west/cygwin-1-3-16-1
 * [new branch]          cygwin-1-3-17-1                                -> refs/west/cygwin-1-3-17-1
 * [new branch]          cygwin-1-3-18-1                                -> refs/west/cygwin-1-3-18-1
 * [new branch]          cygwin-1-3-19-1                                -> refs/west/cygwin-1-3-19-1
 * [new branch]          cygwin-1-3-2                                   -> refs/west/cygwin-1-3-2
 * [new branch]          cygwin-1-3-3                                   -> refs/west/cygwin-1-3-3
 * [new branch]          cygwin-1-3-4                                   -> refs/west/cygwin-1-3-4
 * [new branch]          cygwin-1-3-5                                   -> refs/west/cygwin-1-3-5
 * [new branch]          cygwin-1-3-5-2                                 -> refs/west/cygwin-1-3-5-2
 * [new branch]          cygwin-1-3-5-3                                 -> refs/west/cygwin-1-3-5-3
 * [new branch]          cygwin-1-3-6-1                                 -> refs/west/cygwin-1-3-6-1
 * [new branch]          cygwin-1-3-6-2                                 -> refs/west/cygwin-1-3-6-2
 * [new branch]          cygwin-1-3-6-3                                 -> refs/west/cygwin-1-3-6-3
 * [new branch]          cygwin-1-3-6-4                                 -> refs/west/cygwin-1-3-6-4
 * [new branch]          cygwin-1-3-6-5                                 -> refs/west/cygwin-1-3-6-5
 * [new branch]          cygwin-1-3-6-6                                 -> refs/west/cygwin-1-3-6-6
 * [new branch]          cygwin-1-3-7-1                                 -> refs/west/cygwin-1-3-7-1
 * [new branch]          cygwin-1-3-8-1                                 -> refs/west/cygwin-1-3-8-1
 * [new branch]          cygwin-1-3-9                                   -> refs/west/cygwin-1-3-9
 * [new branch]          cygwin-1_7_29-release-branchpoint              -> refs/west/cygwin-1_7_29-release-branchpoint
 * [new branch]          cygwin-2.0                                     -> refs/west/cygwin-2.0
 * [new branch]          cygwin-3_0-branch                              -> refs/west/cygwin-3_0-branch
 * [new branch]          cygwin-64bit-branch                            -> refs/west/cygwin-64bit-branch
 * [new branch]          cygwin-64bit-premerge-branch                   -> refs/west/cygwin-64bit-premerge-branch
 * [new branch]          cygwin-acl                                     -> refs/west/cygwin-acl
 * [new branch]          cygwin_daemon                                  -> refs/west/cygwin_daemon
 * [new branch]          debian                                         -> refs/west/debian
 * [new branch]          dje-cgen-play1-branch                          -> refs/west/dje-cgen-play1-branch
 * [new branch]          docker-builder-packages.txt-hash               -> refs/west/docker-builder-packages.txt-hash
 * [new branch]          drow-cplus-branch                              -> refs/west/drow-cplus-branch
 * [new branch]          drow-reverse-20070409-branch                   -> refs/west/drow-reverse-20070409-branch
 * [new branch]          drow_intercu-20040221-branch                   -> refs/west/drow_intercu-20040221-branch
 * [new branch]          ezannoni_pie-20030916-branch                   -> refs/west/ezannoni_pie-20030916-branch
 * [new branch]          ezannoni_pie-20040323-branch                   -> refs/west/ezannoni_pie-20040323-branch
 * [new branch]          fifo_doover3                                   -> refs/west/fifo_doover3
 * [new branch]          fix-c++-x86-longjmp                            -> refs/west/fix-c++-x86-longjmp
 * [new branch]          fixes-newlib                                   -> refs/west/fixes-newlib
 * [new branch]          float-inlines                                  -> refs/west/float-inlines
 * [new branch]          fp-zeuch                                       -> refs/west/fp-zeuch
 * [new branch]          gcc-startfile-path                             -> refs/west/gcc-startfile-path
 * [new branch]          gdb-csl-20060226-branch                        -> refs/west/gdb-csl-20060226-branch
 * [new branch]          gdb-csl-arm-20051020-branch                    -> refs/west/gdb-csl-arm-20051020-branch
 * [new branch]          gdb-csl-available-20060303-branch              -> refs/west/gdb-csl-available-20060303-branch
 * [new branch]          gdb-csl-gxxpro-6_3-branch                      -> refs/west/gdb-csl-gxxpro-6_3-branch
 * [new branch]          gdb-csl-symbian-20060226-branch                -> refs/west/gdb-csl-symbian-20060226-branch
 * [new branch]          gdb-premipsmulti-2000-06-06-branch             -> refs/west/gdb-premipsmulti-2000-06-06-branch
 * [new branch]          gdb_5_0-2000-04-10-branch                      -> refs/west/gdb_5_0-2000-04-10-branch
 * [new branch]          gdb_5_1-2001-07-29-branch                      -> refs/west/gdb_5_1-2001-07-29-branch
 * [new branch]          gdb_5_1_0_1-2002-01-03-branch                  -> refs/west/gdb_5_1_0_1-2002-01-03-branch
 * [new branch]          gdb_5_2-branch                                 -> refs/west/gdb_5_2-branch
 * [new branch]          gdb_5_3-branch                                 -> refs/west/gdb_5_3-branch
 * [new branch]          gdb_6_0-branch                                 -> refs/west/gdb_6_0-branch
 * [new branch]          gdb_6_1-branch                                 -> refs/west/gdb_6_1-branch
 * [new branch]          gdb_6_2-branch                                 -> refs/west/gdb_6_2-branch
 * [new branch]          gdb_6_3-branch                                 -> refs/west/gdb_6_3-branch
 * [new branch]          gdb_6_4-branch                                 -> refs/west/gdb_6_4-branch
 * [new branch]          gdb_6_5-branch                                 -> refs/west/gdb_6_5-branch
 * [new branch]          gdb_6_6-branch                                 -> refs/west/gdb_6_6-branch
 * [new branch]          gdb_6_7-branch                                 -> refs/west/gdb_6_7-branch
 * [new branch]          gdb_6_8-branch                                 -> refs/west/gdb_6_8-branch
 * [new branch]          gdb_7_0-branch                                 -> refs/west/gdb_7_0-branch
 * [new branch]          gdb_7_1-branch                                 -> refs/west/gdb_7_1-branch
 * [new branch]          gdb_7_2-branch                                 -> refs/west/gdb_7_2-branch
 * [new branch]          gdb_7_3-branch                                 -> refs/west/gdb_7_3-branch
 * [new branch]          gdb_7_4-branch                                 -> refs/west/gdb_7_4-branch
 * [new branch]          gdb_7_5-branch                                 -> refs/west/gdb_7_5-branch
 * [new branch]          gdb_7_6-branch                                 -> refs/west/gdb_7_6-branch
 * [new branch]          gdb_s390-2001-09-26-branch                     -> refs/west/gdb_s390-2001-09-26-branch
 * [new branch]          gh                                             -> refs/west/gh
 * [new branch]          insight_6_8-branch                             -> refs/west/insight_6_8-branch
 * [new branch]          interps-20030202-branch                        -> refs/west/interps-20030202-branch
 * [new branch]          isblank-extern-inline                          -> refs/west/isblank-extern-inline
 * [new branch]          jimb-gdb_6_2-e500-branch                       -> refs/west/jimb-gdb_6_2-e500-branch
 * [new branch]          jimb-macro-020506-branch                       -> refs/west/jimb-macro-020506-branch
 * [new branch]          jimb-ppc64-linux-20030509-branch               -> refs/west/jimb-ppc64-linux-20030509-branch
 * [new branch]          jimb-ppc64-linux-20030528-branch               -> refs/west/jimb-ppc64-linux-20030528-branch
 * [new branch]          jimb-ppc64-linux-20030613-branch               -> refs/west/jimb-ppc64-linux-20030613-branch
 * [new branch]          jimb-rda-nptl-branch                           -> refs/west/jimb-rda-nptl-branch
 * [new branch]          kettenis-i386newframe-20030308-branch          -> refs/west/kettenis-i386newframe-20030308-branch
 * [new branch]          kettenis_i386newframe-20030406-branch          -> refs/west/kettenis_i386newframe-20030406-branch
 * [new branch]          kettenis_i386newframe-20030419-branch          -> refs/west/kettenis_i386newframe-20030419-branch
 * [new branch]          kettenis_sparc-20030918-branch                 -> refs/west/kettenis_sparc-20030918-branch
 * [new branch]          kseitz_interps-20020528-branch                 -> refs/west/kseitz_interps-20020528-branch
 * [new branch]          locking-docs                                   -> refs/west/locking-docs
 * [new branch]          main                                           -> refs/west/main
 * [new branch]          mingw-std-ns-branch                            -> refs/west/mingw-std-ns-branch
 * [new branch]          mingwex                                        -> refs/west/mingwex
 * [new branch]          msnyder-checkpoint-072509-branch               -> refs/west/msnyder-checkpoint-072509-branch
 * [new branch]          msnyder-fork-checkpoint-branch                 -> refs/west/msnyder-fork-checkpoint-branch
 * [new branch]          msnyder-reverse-20060331-branch                -> refs/west/msnyder-reverse-20060331-branch
 * [new branch]          msnyder-reverse-20060502-branch                -> refs/west/msnyder-reverse-20060502-branch
 * [new branch]          msnyder-reverse-20080609-branch                -> refs/west/msnyder-reverse-20080609-branch
 * [new branch]          msnyder-tracepoint-checkpoint-branch           -> refs/west/msnyder-tracepoint-checkpoint-branch
 * [new branch]          msp430                                         -> refs/west/msp430
 * [new branch]          multiprocess-20081120-branch                   -> refs/west/multiprocess-20081120-branch
 * [new branch]          newlib                                         -> refs/west/newlib
 * [new branch]          newlib-1_17_0-arc                              -> refs/west/newlib-1_17_0-arc
 * [new branch]          newlib-autotools-branch                        -> refs/west/newlib-autotools-branch
 * [new branch]          newlib-csl-20060320-branch                     -> refs/west/newlib-csl-20060320-branch
 * [new branch]          nickrob-async-20060513-branch                  -> refs/west/nickrob-async-20060513-branch
 * [new branch]          non-linux-ln                                   -> refs/west/non-linux-ln
 * [new branch]          noreparent                                     -> refs/west/noreparent
 * [new branch]          offbyone-20030313-branch                       -> refs/west/offbyone-20030313-branch
 * [new branch]          posix-limits                                   -> refs/west/posix-limits
 * [new branch]          pre-regex                                      -> refs/west/pre-regex
 * [new branch]          pregp02r1                                      -> refs/west/pregp02r1
 * [new branch]          proposed-for-0.18                              -> refs/west/proposed-for-0.18
 * [new branch]          proposed-zephyr-4.2                            -> refs/west/proposed-zephyr-4.2
 * [new branch]          readline_4_3-import-branch                     -> refs/west/readline_4_3-import-branch
 * [new branch]          readline_5_1-import-branch                     -> refs/west/readline_5_1-import-branch
 * [new branch]          reverse-20080717-branch                        -> refs/west/reverse-20080717-branch
 * [new branch]          reverse-20080930-branch                        -> refs/west/reverse-20080930-branch
 * [new branch]          reverse-20081226-branch                        -> refs/west/reverse-20081226-branch
 * [new branch]          revert-zephyr-linker-fix                       -> refs/west/revert-zephyr-linker-fix
 * [new branch]          riscv-zicsr                                    -> refs/west/riscv-zicsr
 * [new branch]          semihost-2.0-all                               -> refs/west/semihost-2.0-all
 * [new branch]          sid-20020905-branch                            -> refs/west/sid-20020905-branch
 * [new branch]          signal-rewrite                                 -> refs/west/signal-rewrite
 * [new branch]          sysroot-skip-checks                            -> refs/west/sysroot-skip-checks
 * [new branch]          tcltk840-20020924-branch                       -> refs/west/tcltk840-20020924-branch
 * [new branch]          tls                                            -> refs/west/tls
 * [new branch]          topic-zephyr-3.7                               -> refs/west/topic-zephyr-3.7
 * [new branch]          topic/af_unix                                  -> refs/west/topic/af_unix
 * [new branch]          topic/ansification                             -> refs/west/topic/ansification
 * [new branch]          topic/fifo                                     -> refs/west/topic/fifo
 * [new branch]          topic/forkables                                -> refs/west/topic/forkables
 * [new branch]          topic/locales                                  -> refs/west/topic/locales
 * [new branch]          topic/posix_acl_funcs                          -> refs/west/topic/posix_acl_funcs
 * [new branch]          topic/ssp                                      -> refs/west/topic/ssp
 * [new branch]          undo-specs-prefix-patch                        -> refs/west/undo-specs-prefix-patch
 * [new branch]          unlabeled-1.1.1.1.2                            -> refs/west/unlabeled-1.1.1.1.2
 * [new branch]          unlabeled-1.100.2                              -> refs/west/unlabeled-1.100.2
 * [new branch]          unlabeled-1.1010.2                             -> refs/west/unlabeled-1.1010.2
 * [new branch]          unlabeled-1.1019.2                             -> refs/west/unlabeled-1.1019.2
 * [new branch]          unlabeled-1.1042.2                             -> refs/west/unlabeled-1.1042.2
 * [new branch]          unlabeled-1.1042.2.1.4                         -> refs/west/unlabeled-1.1042.2.1.4
 * [new branch]          unlabeled-1.1042.2.1.4.2.4                     -> refs/west/unlabeled-1.1042.2.1.4.2.4
 * [new branch]          unlabeled-1.1042.2.1.4.2.4.2.2                 -> refs/west/unlabeled-1.1042.2.1.4.2.4.2.2
 * [new branch]          unlabeled-1.105.2                              -> refs/west/unlabeled-1.105.2
 * [new branch]          unlabeled-1.106.2                              -> refs/west/unlabeled-1.106.2
 * [new branch]          unlabeled-1.106.8                              -> refs/west/unlabeled-1.106.8
 * [new branch]          unlabeled-1.107.12                             -> refs/west/unlabeled-1.107.12
 * [new branch]          unlabeled-1.11.2                               -> refs/west/unlabeled-1.11.2
 * [new branch]          unlabeled-1.112.4                              -> refs/west/unlabeled-1.112.4
 * [new branch]          unlabeled-1.116.4                              -> refs/west/unlabeled-1.116.4
 * [new branch]          unlabeled-1.12.20                              -> refs/west/unlabeled-1.12.20
 * [new branch]          unlabeled-1.12.30                              -> refs/west/unlabeled-1.12.30
 * [new branch]          unlabeled-1.12.4                               -> refs/west/unlabeled-1.12.4
 * [new branch]          unlabeled-1.120.2                              -> refs/west/unlabeled-1.120.2
 * [new branch]          unlabeled-1.125.2                              -> refs/west/unlabeled-1.125.2
 * [new branch]          unlabeled-1.13.10                              -> refs/west/unlabeled-1.13.10
 * [new branch]          unlabeled-1.13.2                               -> refs/west/unlabeled-1.13.2
 * [new branch]          unlabeled-1.13.30                              -> refs/west/unlabeled-1.13.30
 * [new branch]          unlabeled-1.13.4                               -> refs/west/unlabeled-1.13.4
 * [new branch]          unlabeled-1.133.2                              -> refs/west/unlabeled-1.133.2
 * [new branch]          unlabeled-1.134.4                              -> refs/west/unlabeled-1.134.4
 * [new branch]          unlabeled-1.135.4                              -> refs/west/unlabeled-1.135.4
 * [new branch]          unlabeled-1.1370.2                             -> refs/west/unlabeled-1.1370.2
 * [new branch]          unlabeled-1.142.2                              -> refs/west/unlabeled-1.142.2
 * [new branch]          unlabeled-1.143.4                              -> refs/west/unlabeled-1.143.4
 * [new branch]          unlabeled-1.144.2                              -> refs/west/unlabeled-1.144.2
 * [new branch]          unlabeled-1.15.10                              -> refs/west/unlabeled-1.15.10
 * [new branch]          unlabeled-1.15.2                               -> refs/west/unlabeled-1.15.2
 * [new branch]          unlabeled-1.1527.4                             -> refs/west/unlabeled-1.1527.4
 * [new branch]          unlabeled-1.153.2                              -> refs/west/unlabeled-1.153.2
 * [new branch]          unlabeled-1.1563.2                             -> refs/west/unlabeled-1.1563.2
 * [new branch]          unlabeled-1.1656.2                             -> refs/west/unlabeled-1.1656.2
 * [new branch]          unlabeled-1.167.4                              -> refs/west/unlabeled-1.167.4
 * [new branch]          unlabeled-1.17.2                               -> refs/west/unlabeled-1.17.2
 * [new branch]          unlabeled-1.17.4                               -> refs/west/unlabeled-1.17.4
 * [new branch]          unlabeled-1.1710.2                             -> refs/west/unlabeled-1.1710.2
 * [new branch]          unlabeled-1.172.4                              -> refs/west/unlabeled-1.172.4
 * [new branch]          unlabeled-1.18.10                              -> refs/west/unlabeled-1.18.10
 * [new branch]          unlabeled-1.18.2                               -> refs/west/unlabeled-1.18.2
 * [new branch]          unlabeled-1.1806.2                             -> refs/west/unlabeled-1.1806.2
 * [new branch]          unlabeled-1.1856.2                             -> refs/west/unlabeled-1.1856.2
 * [new branch]          unlabeled-1.188.2                              -> refs/west/unlabeled-1.188.2
 * [new branch]          unlabeled-1.188.2.1.8                          -> refs/west/unlabeled-1.188.2.1.8
 * [new branch]          unlabeled-1.188.2.1.8.2.2                      -> refs/west/unlabeled-1.188.2.1.8.2.2
 * [new branch]          unlabeled-1.19.12                              -> refs/west/unlabeled-1.19.12
 * [new branch]          unlabeled-1.2.2                                -> refs/west/unlabeled-1.2.2
 * [new branch]          unlabeled-1.20.4                               -> refs/west/unlabeled-1.20.4
 * [new branch]          unlabeled-1.21.2                               -> refs/west/unlabeled-1.21.2
 * [new branch]          unlabeled-1.21.4                               -> refs/west/unlabeled-1.21.4
 * [new branch]          unlabeled-1.22.2                               -> refs/west/unlabeled-1.22.2
 * [new branch]          unlabeled-1.22.4                               -> refs/west/unlabeled-1.22.4
 * [new branch]          unlabeled-1.226.2                              -> refs/west/unlabeled-1.226.2
 * [new branch]          unlabeled-1.23.16                              -> refs/west/unlabeled-1.23.16
 * [new branch]          unlabeled-1.23.2                               -> refs/west/unlabeled-1.23.2
 * [new branch]          unlabeled-1.23.4                               -> refs/west/unlabeled-1.23.4
 * [new branch]          unlabeled-1.231.4                              -> refs/west/unlabeled-1.231.4
 * [new branch]          unlabeled-1.234.16                             -> refs/west/unlabeled-1.234.16
 * [new branch]          unlabeled-1.235.2                              -> refs/west/unlabeled-1.235.2
 * [new branch]          unlabeled-1.238.4                              -> refs/west/unlabeled-1.238.4
 * [new branch]          unlabeled-1.24.16                              -> refs/west/unlabeled-1.24.16
 * [new branch]          unlabeled-1.24.2                               -> refs/west/unlabeled-1.24.2
 * [new branch]          unlabeled-1.24.4                               -> refs/west/unlabeled-1.24.4
 * [new branch]          unlabeled-1.248.2                              -> refs/west/unlabeled-1.248.2
 * [new branch]          unlabeled-1.253.2                              -> refs/west/unlabeled-1.253.2
 * [new branch]          unlabeled-1.27.12                              -> refs/west/unlabeled-1.27.12
 * [new branch]          unlabeled-1.27.8                               -> refs/west/unlabeled-1.27.8
 * [new branch]          unlabeled-1.30.4                               -> refs/west/unlabeled-1.30.4
 * [new branch]          unlabeled-1.31.4                               -> refs/west/unlabeled-1.31.4
 * [new branch]          unlabeled-1.32.16                              -> refs/west/unlabeled-1.32.16
 * [new branch]          unlabeled-1.32.2                               -> refs/west/unlabeled-1.32.2
 * [new branch]          unlabeled-1.35.12                              -> refs/west/unlabeled-1.35.12
 * [new branch]          unlabeled-1.38.4                               -> refs/west/unlabeled-1.38.4
 * [new branch]          unlabeled-1.39.2                               -> refs/west/unlabeled-1.39.2
 * [new branch]          unlabeled-1.44.2                               -> refs/west/unlabeled-1.44.2
 * [new branch]          unlabeled-1.44.4                               -> refs/west/unlabeled-1.44.4
 * [new branch]          unlabeled-1.45.2                               -> refs/west/unlabeled-1.45.2
 * [new branch]          unlabeled-1.45.8                               -> refs/west/unlabeled-1.45.8
 * [new branch]          unlabeled-1.46.4                               -> refs/west/unlabeled-1.46.4
 * [new branch]          unlabeled-1.48.16                              -> refs/west/unlabeled-1.48.16
 * [new branch]          unlabeled-1.5.16                               -> refs/west/unlabeled-1.5.16
 * [new branch]          unlabeled-1.5.2                                -> refs/west/unlabeled-1.5.2
 * [new branch]          unlabeled-1.50.2                               -> refs/west/unlabeled-1.50.2
 * [new branch]          unlabeled-1.50.6                               -> refs/west/unlabeled-1.50.6
 * [new branch]          unlabeled-1.52.2                               -> refs/west/unlabeled-1.52.2
 * [new branch]          unlabeled-1.53.6                               -> refs/west/unlabeled-1.53.6
 * [new branch]          unlabeled-1.54.4                               -> refs/west/unlabeled-1.54.4
 * [new branch]          unlabeled-1.64.2                               -> refs/west/unlabeled-1.64.2
 * [new branch]          unlabeled-1.65.12                              -> refs/west/unlabeled-1.65.12
 * [new branch]          unlabeled-1.65.4                               -> refs/west/unlabeled-1.65.4
 * [new branch]          unlabeled-1.66.2                               -> refs/west/unlabeled-1.66.2
 * [new branch]          unlabeled-1.69.4                               -> refs/west/unlabeled-1.69.4
 * [new branch]          unlabeled-1.74.4                               -> refs/west/unlabeled-1.74.4
 * [new branch]          unlabeled-1.75.4                               -> refs/west/unlabeled-1.75.4
 * [new branch]          unlabeled-1.8.2                                -> refs/west/unlabeled-1.8.2
 * [new branch]          unlabeled-1.81.2                               -> refs/west/unlabeled-1.81.2
 * [new branch]          unlabeled-1.83.4                               -> refs/west/unlabeled-1.83.4
 * [new branch]          unlabeled-1.86.2                               -> refs/west/unlabeled-1.86.2
 * [new branch]          unlabeled-1.88.2                               -> refs/west/unlabeled-1.88.2
 * [new branch]          unlabeled-1.90.2                               -> refs/west/unlabeled-1.90.2
 * [new branch]          unlabeled-1.90.2.1.4                           -> refs/west/unlabeled-1.90.2.1.4
 * [new branch]          unlabeled-1.93.2                               -> refs/west/unlabeled-1.93.2
 * [new branch]          vendor                                         -> refs/west/vendor
 * [new branch]          x86-more-32                                    -> refs/west/x86-more-32
 * [new branch]          zephyr-1.8.10                                  -> refs/west/zephyr-1.8.10
 * [new branch]          zephyr-4.2                                     -> refs/west/zephyr-4.2
 * [new branch]          zephyr-add-library                             -> refs/west/zephyr-add-library
 * [new branch]          zephyr-deprecated                              -> refs/west/zephyr-deprecated
 * [new branch]          zephyr-hacks                                   -> refs/west/zephyr-hacks
 * [new branch]          zephyr-no-lto                                  -> refs/west/zephyr-no-lto
 * [new branch]          zephyr-no-posix-define                         -> refs/west/zephyr-no-posix-define
 * [new branch]          zephyr-posix                                   -> refs/west/zephyr-posix
 * [new branch]          zephyr-sdk-0.17                                -> refs/west/zephyr-sdk-0.17
 * [new branch]          zephyr-sdk-v0.17-branch                        -> refs/west/zephyr-sdk-v0.17-branch
 * [new branch]          zephyr-source                                  -> refs/west/zephyr-source
 * [new tag]             1.0                                            -> 1.0
 * [new tag]             1.0-1                                          -> 1.0-1
 * [new tag]             1.1                                            -> 1.1
 * [new tag]             1.1-1                                          -> 1.1-1
 * [new tag]             1.1-2                                          -> 1.1-2
 * [new tag]             1.1.1                                          -> 1.1.1
 * [new tag]             1.1.1-1                                        -> 1.1.1-1
 * [new tag]             1.2                                            -> 1.2
 * [new tag]             1.2-1                                          -> 1.2-1
 * [new tag]             1.2.1                                          -> 1.2.1
 * [new tag]             1.2.1-1                                        -> 1.2.1-1
 * [new tag]             1.3                                            -> 1.3
 * [new tag]             1.3-1                                          -> 1.3-1
 * [new tag]             1.4                                            -> 1.4
 * [new tag]             1.4-1                                          -> 1.4-1
 * [new tag]             1.4.1                                          -> 1.4.1
 * [new tag]             1.4.1-1                                        -> 1.4.1-1
 * [new tag]             1.4.1-2                                        -> 1.4.1-2
 * [new tag]             1.4.2                                          -> 1.4.2
 * [new tag]             1.4.2-1                                        -> 1.4.2-1
 * [new tag]             1.4.2-2                                        -> 1.4.2-2
 * [new tag]             1.4.2-3                                        -> 1.4.2-3
 * [new tag]             1.4.3                                          -> 1.4.3
 * [new tag]             1.4.3-1                                        -> 1.4.3-1
 * [new tag]             1.4.4                                          -> 1.4.4
 * [new tag]             1.4.4-1                                        -> 1.4.4-1
 * [new tag]             1.4.5                                          -> 1.4.5
 * [new tag]             1.4.5-1                                        -> 1.4.5-1
 * [new tag]             1.4.6                                          -> 1.4.6
 * [new tag]             1.4.6-1                                        -> 1.4.6-1
 * [new tag]             1.4.7                                          -> 1.4.7
 * [new tag]             1.4.7-1                                        -> 1.4.7-1
 * [new tag]             1.4.7-2                                        -> 1.4.7-2
 * [new tag]             1.5                                            -> 1.5
 * [new tag]             1.5-1                                          -> 1.5-1
 * [new tag]             1.5.1                                          -> 1.5.1
 * [new tag]             1.5.1-1                                        -> 1.5.1-1
 * [new tag]             1.5.1-2                                        -> 1.5.1-2
 * [new tag]             1.6                                            -> 1.6
 * [new tag]             1.6-1                                          -> 1.6-1
 * [new tag]             1.6.1                                          -> 1.6.1
 * [new tag]             1.6.1-1                                        -> 1.6.1-1
 * [new tag]             1.6.2                                          -> 1.6.2
 * [new tag]             1.6.2-1                                        -> 1.6.2-1
 * [new tag]             1.7                                            -> 1.7
 * [new tag]             1.7-1                                          -> 1.7-1
 * [new tag]             1.7.1                                          -> 1.7.1
 * [new tag]             1.7.1-1                                        -> 1.7.1-1
 * [new tag]             1.7.2                                          -> 1.7.2
 * [new tag]             1.7.2-1                                        -> 1.7.2-1
 * [new tag]             1.7.2-2                                        -> 1.7.2-2
 * [new tag]             1.7.3                                          -> 1.7.3
 * [new tag]             1.7.3-1                                        -> 1.7.3-1
 * [new tag]             1.7.3-2                                        -> 1.7.3-2
 * [new tag]             1.7.4                                          -> 1.7.4
 * [new tag]             1.7.4-1                                        -> 1.7.4-1
 * [new tag]             1.7.5                                          -> 1.7.5
 * [new tag]             1.7.5-1                                        -> 1.7.5-1
 * [new tag]             1.7.6                                          -> 1.7.6
 * [new tag]             1.7.6-1                                        -> 1.7.6-1
 * [new tag]             1.7.8                                          -> 1.7.8
 * [new tag]             1.7.9                                          -> 1.7.9
 * [new tag]             1.8.1                                          -> 1.8.1
 * [new tag]             1.8.2                                          -> 1.8.2
 * [new tag]             1.8.2-1                                        -> 1.8.2-1
 * [new tag]             1.8.4                                          -> 1.8.4
 * [new tag]             1.8.6                                          -> 1.8.6
 * [new tag]             1.8.7                                          -> 1.8.7
 * [new tag]             1.8.8                                          -> 1.8.8
 * [new tag]             1.8.9                                          -> 1.8.9
 * [new tag]             3.1.0.2019.08.08                               -> 3.1.0.2019.08.08
 * [new tag]             3.1.0.2019.08.08-1                             -> 3.1.0.2019.08.08-1
 * [new tag]             3.1.0.2019.08.14                               -> 3.1.0.2019.08.14
 * [new tag]             3.1.0.2019.08.14-1                             -> 3.1.0.2019.08.14-1
 * [new tag]             EOL_registry_mounts                            -> EOL_registry_mounts
 * [new tag]             Z-cygwin_daemon_merge-new_HEAD                 -> Z-cygwin_daemon_merge-new_HEAD
 * [new tag]             Z-cygwin_daemon_merge_HEAD                     -> Z-cygwin_daemon_merge_HEAD
 * [new tag]             after-mmap-privanon-noreserve                  -> after-mmap-privanon-noreserve
 * [new tag]             after-mmap-revamp                              -> after-mmap-revamp
 * [new tag]             arc-20081103-branchpoint                       -> arc-20081103-branchpoint
 * [new tag]             arc-insight_6_8-branchpoint                    -> arc-insight_6_8-branchpoint
 * [new tag]             arc-sim-20090309                               -> arc-sim-20090309
 * [new tag]             before-mmap-revamp                             -> before-mmap-revamp
 * [new tag]             binu_ss_19990502                               -> binu_ss_19990502
 * [new tag]             binu_ss_19990602                               -> binu_ss_19990602
 * [new tag]             binu_ss_19990721                               -> binu_ss_19990721
 * [new tag]             binutils-2_10                                  -> binutils-2_10
 * [new tag]             binutils-2_10-branchpoint                      -> binutils-2_10-branchpoint
 * [new tag]             binutils-2_10_1                                -> binutils-2_10_1
 * [new tag]             binutils-2_11                                  -> binutils-2_11
 * [new tag]             binutils-2_11_1                                -> binutils-2_11_1
 * [new tag]             binutils-2_11_2                                -> binutils-2_11_2
 * [new tag]             binutils-2_12                                  -> binutils-2_12
 * [new tag]             binutils-2_12-branchpoint                      -> binutils-2_12-branchpoint
 * [new tag]             binutils-2_12_1                                -> binutils-2_12_1
 * [new tag]             binutils-2_13                                  -> binutils-2_13
 * [new tag]             binutils-2_13-branchpoint                      -> binutils-2_13-branchpoint
 * [new tag]             binutils-2_13_1                                -> binutils-2_13_1
 * [new tag]             binutils-2_13_2                                -> binutils-2_13_2
 * [new tag]             binutils-2_13_2_1                              -> binutils-2_13_2_1
 * [new tag]             binutils-2_14                                  -> binutils-2_14
 * [new tag]             binutils-2_14-branchpoint                      -> binutils-2_14-branchpoint
 * [new tag]             binutils-2_15                                  -> binutils-2_15
 * [new tag]             binutils-2_15-branchpoint                      -> binutils-2_15-branchpoint
 * [new tag]             binutils-2_16                                  -> binutils-2_16
 * [new tag]             binutils-2_16-branchpoint                      -> binutils-2_16-branchpoint
 * [new tag]             binutils-2_16_1                                -> binutils-2_16_1
 * [new tag]             binutils-2_17                                  -> binutils-2_17
 * [new tag]             binutils-2_17-branchpoint                      -> binutils-2_17-branchpoint
 * [new tag]             binutils-2_18                                  -> binutils-2_18
 * [new tag]             binutils-2_18-branchpoint                      -> binutils-2_18-branchpoint
 * [new tag]             binutils-2_19                                  -> binutils-2_19
 * [new tag]             binutils-2_19-branchpoint                      -> binutils-2_19-branchpoint
 * [new tag]             binutils-2_19_1                                -> binutils-2_19_1
 * [new tag]             binutils-2_20                                  -> binutils-2_20
 * [new tag]             binutils-2_20-branchpoint                      -> binutils-2_20-branchpoint
 * [new tag]             binutils-2_20_1                                -> binutils-2_20_1
 * [new tag]             binutils-2_21                                  -> binutils-2_21
 * [new tag]             binutils-2_21-branchpoint                      -> binutils-2_21-branchpoint
 * [new tag]             binutils-2_21_1                                -> binutils-2_21_1
 * [new tag]             binutils-2_22                                  -> binutils-2_22
 * [new tag]             binutils-2_22-branchpoint                      -> binutils-2_22-branchpoint
 * [new tag]             binutils-2_23                                  -> binutils-2_23
 * [new tag]             binutils-2_23-branchpoint                      -> binutils-2_23-branchpoint
 * [new tag]             binutils-2_23_1                                -> binutils-2_23_1
 * [new tag]             binutils-2_23_2                                -> binutils-2_23_2
 * [new tag]             binutils-2_24-branchpoint                      -> binutils-2_24-branchpoint
 * [new tag]             binutils-arc-20080908-branchpoint              -> binutils-arc-20080908-branchpoint
 * [new tag]             binutils-arc-20081103-branchpoint              -> binutils-arc-20081103-branchpoint
 * [new tag]             binutils-csl-2_17-branchpoint                  -> binutils-csl-2_17-branchpoint
 * [new tag]             binutils-csl-arm-2005q1-branchpoint            -> binutils-csl-arm-2005q1-branchpoint
 * [new tag]             binutils-csl-arm-2005q1a                       -> binutils-csl-arm-2005q1a
 * [new tag]             binutils-csl-arm-2005q1b                       -> binutils-csl-arm-2005q1b
 * [new tag]             binutils-csl-arm-2006q1-6                      -> binutils-csl-arm-2006q1-6
 * [new tag]             binutils-csl-arm-2006q3-19                     -> binutils-csl-arm-2006q3-19
 * [new tag]             binutils-csl-arm-2006q3-21                     -> binutils-csl-arm-2006q3-21
 * [new tag]             binutils-csl-arm-2006q3-26                     -> binutils-csl-arm-2006q3-26
 * [new tag]             binutils-csl-arm-2006q3-27                     -> binutils-csl-arm-2006q3-27
 * [new tag]             binutils-csl-coldfire-4_1-10                   -> binutils-csl-coldfire-4_1-10
 * [new tag]             binutils-csl-coldfire-4_1-11                   -> binutils-csl-coldfire-4_1-11
 * [new tag]             binutils-csl-coldfire-4_1-28                   -> binutils-csl-coldfire-4_1-28
 * [new tag]             binutils-csl-coldfire-4_1-30                   -> binutils-csl-coldfire-4_1-30
 * [new tag]             binutils-csl-coldfire-4_1-32                   -> binutils-csl-coldfire-4_1-32
 * [new tag]             binutils-csl-gxxpro-3_4-branchpoint            -> binutils-csl-gxxpro-3_4-branchpoint
 * [new tag]             binutils-csl-innovasic-fido-3_4_4-33           -> binutils-csl-innovasic-fido-3_4_4-33
 * [new tag]             binutils-csl-morpho-4_1-4                      -> binutils-csl-morpho-4_1-4
 * [new tag]             binutils-csl-palmsource-arm-prelinker-1_0-1    -> binutils-csl-palmsource-arm-prelinker-1_0-1
 * [new tag]             binutils-csl-renesas-4_1-6                     -> binutils-csl-renesas-4_1-6
 * [new tag]             binutils-csl-renesas-4_1-7                     -> binutils-csl-renesas-4_1-7
 * [new tag]             binutils-csl-renesas-4_1-8                     -> binutils-csl-renesas-4_1-8
 * [new tag]             binutils-csl-renesas-4_1-9                     -> binutils-csl-renesas-4_1-9
 * [new tag]             binutils-csl-sourcerygxx-3_4_4-17              -> binutils-csl-sourcerygxx-3_4_4-17
 * [new tag]             binutils-csl-sourcerygxx-3_4_4-19              -> binutils-csl-sourcerygxx-3_4_4-19
 * [new tag]             binutils-csl-sourcerygxx-3_4_4-21              -> binutils-csl-sourcerygxx-3_4_4-21
 * [new tag]             binutils-csl-sourcerygxx-3_4_4-25              -> binutils-csl-sourcerygxx-3_4_4-25
 * [new tag]             binutils-csl-sourcerygxx-3_4_4-32              -> binutils-csl-sourcerygxx-3_4_4-32
 * [new tag]             binutils-csl-sourcerygxx-4_1-12                -> binutils-csl-sourcerygxx-4_1-12
 * [new tag]             binutils-csl-sourcerygxx-4_1-13                -> binutils-csl-sourcerygxx-4_1-13
 * [new tag]             binutils-csl-sourcerygxx-4_1-14                -> binutils-csl-sourcerygxx-4_1-14
 * [new tag]             binutils-csl-sourcerygxx-4_1-15                -> binutils-csl-sourcerygxx-4_1-15
 * [new tag]             binutils-csl-sourcerygxx-4_1-17                -> binutils-csl-sourcerygxx-4_1-17
 * [new tag]             binutils-csl-sourcerygxx-4_1-18                -> binutils-csl-sourcerygxx-4_1-18
 * [new tag]             binutils-csl-sourcerygxx-4_1-19                -> binutils-csl-sourcerygxx-4_1-19
 * [new tag]             binutils-csl-sourcerygxx-4_1-20                -> binutils-csl-sourcerygxx-4_1-20
 * [new tag]             binutils-csl-sourcerygxx-4_1-21                -> binutils-csl-sourcerygxx-4_1-21
 * [new tag]             binutils-csl-sourcerygxx-4_1-22                -> binutils-csl-sourcerygxx-4_1-22
 * [new tag]             binutils-csl-sourcerygxx-4_1-23                -> binutils-csl-sourcerygxx-4_1-23
 * [new tag]             binutils-csl-sourcerygxx-4_1-24                -> binutils-csl-sourcerygxx-4_1-24
 * [new tag]             binutils-csl-sourcerygxx-4_1-25                -> binutils-csl-sourcerygxx-4_1-25
 * [new tag]             binutils-csl-sourcerygxx-4_1-26                -> binutils-csl-sourcerygxx-4_1-26
 * [new tag]             binutils-csl-sourcerygxx-4_1-27                -> binutils-csl-sourcerygxx-4_1-27
 * [new tag]             binutils-csl-sourcerygxx-4_1-28                -> binutils-csl-sourcerygxx-4_1-28
 * [new tag]             binutils-csl-sourcerygxx-4_1-29                -> binutils-csl-sourcerygxx-4_1-29
 * [new tag]             binutils-csl-sourcerygxx-4_1-30                -> binutils-csl-sourcerygxx-4_1-30
 * [new tag]             binutils-csl-sourcerygxx-4_1-32                -> binutils-csl-sourcerygxx-4_1-32
 * [new tag]             binutils-csl-sourcerygxx-4_1-4                 -> binutils-csl-sourcerygxx-4_1-4
 * [new tag]             binutils-csl-sourcerygxx-4_1-5                 -> binutils-csl-sourcerygxx-4_1-5
 * [new tag]             binutils-csl-sourcerygxx-4_1-6                 -> binutils-csl-sourcerygxx-4_1-6
 * [new tag]             binutils-csl-sourcerygxx-4_1-7                 -> binutils-csl-sourcerygxx-4_1-7
 * [new tag]             binutils-csl-sourcerygxx-4_1-8                 -> binutils-csl-sourcerygxx-4_1-8
 * [new tag]             binutils-csl-sourcerygxx-4_1-9                 -> binutils-csl-sourcerygxx-4_1-9
 * [new tag]             binutils-csl-wrs-linux-3_4_4-20                -> binutils-csl-wrs-linux-3_4_4-20
 * [new tag]             binutils-csl-wrs-linux-3_4_4-21                -> binutils-csl-wrs-linux-3_4_4-21
 * [new tag]             binutils-csl-wrs-linux-3_4_4-22                -> binutils-csl-wrs-linux-3_4_4-22
 * [new tag]             binutils-csl-wrs-linux-3_4_4-23                -> binutils-csl-wrs-linux-3_4_4-23
 * [new tag]             binutils-csl-wrs-linux-3_4_4-24                -> binutils-csl-wrs-linux-3_4_4-24
 * [new tag]             binutils_latest_snapshot                       -> binutils_latest_snapshot
 * [new tag]             cagney-unwind-20030108-branchpoint             -> cagney-unwind-20030108-branchpoint
 * [new tag]             cagney_bfdfile-20040213-branchpoint            -> cagney_bfdfile-20040213-branchpoint
 * [new tag]             cagney_bigcore-20040122-branchpoint            -> cagney_bigcore-20040122-branchpoint
 * [new tag]             cagney_convert-20030606-branchpoint            -> cagney_convert-20030606-branchpoint
 * [new tag]             cagney_fileio-20030521-branchpoint             -> cagney_fileio-20030521-branchpoint
 * [new tag]             cagney_frameaddr-20030403-branchpoint          -> cagney_frameaddr-20030403-branchpoint
 * [new tag]             cagney_frameaddr-20030409-mergepoint           -> cagney_frameaddr-20030409-mergepoint
 * [new tag]             cagney_framebase-20030326-branchpoint          -> cagney_framebase-20030326-branchpoint
 * [new tag]             cagney_framebase-20030330-mergepoint           -> cagney_framebase-20030330-mergepoint
 * [new tag]             cagney_lazyid-20030317-branchpoint             -> cagney_lazyid-20030317-branchpoint
 * [new tag]             cagney_offbyone-20030303-branchpoint           -> cagney_offbyone-20030303-branchpoint
 * [new tag]             cagney_regbuf-20020515-branchpoint             -> cagney_regbuf-20020515-branchpoint
 * [new tag]             cagney_sysregs-20020825-branchpoint            -> cagney_sysregs-20020825-branchpoint
 * [new tag]             cagney_tramp-20040309-branchpoint              -> cagney_tramp-20040309-branchpoint
 * [new tag]             cagney_tramp-20040321-mergepoint               -> cagney_tramp-20040321-mergepoint
 * [new tag]             cagney_writestrings-20030508-branchpoint       -> cagney_writestrings-20030508-branchpoint
 * [new tag]             cagney_x86i386-20030821-branchpoint            -> cagney_x86i386-20030821-branchpoint
 * [new tag]             carlton-dictionary-20031111-merge              -> carlton-dictionary-20031111-merge
 * [new tag]             carlton_dictionary-20020920-branchpoint        -> carlton_dictionary-20020920-branchpoint
 * [new tag]             carlton_dictionary-20020927-merge              -> carlton_dictionary-20020927-merge
 * [new tag]             carlton_dictionary-20021011-merge              -> carlton_dictionary-20021011-merge
 * [new tag]             carlton_dictionary-20021025-merge              -> carlton_dictionary-20021025-merge
 * [new tag]             carlton_dictionary-20021115-merge              -> carlton_dictionary-20021115-merge
 * [new tag]             carlton_dictionary-20021223-merge              -> carlton_dictionary-20021223-merge
 * [new tag]             carlton_dictionary-20030207-merge              -> carlton_dictionary-20030207-merge
 * [new tag]             carlton_dictionary-20030305-merge              -> carlton_dictionary-20030305-merge
 * [new tag]             carlton_dictionary-20030416-merge              -> carlton_dictionary-20030416-merge
 * [new tag]             carlton_dictionary-20030430-merge              -> carlton_dictionary-20030430-merge
 * [new tag]             carlton_dictionary-20030523-merge              -> carlton_dictionary-20030523-merge
 * [new tag]             carlton_dictionary-20030627-merge              -> carlton_dictionary-20030627-merge
 * [new tag]             carlton_dictionary-20030805-merge              -> carlton_dictionary-20030805-merge
 * [new tag]             carlton_dictionary-20030917-merge              -> carlton_dictionary-20030917-merge
 * [new tag]             carlton_dictionary-20031215-merge              -> carlton_dictionary-20031215-merge
 * [new tag]             carlton_dictionary-20040126-merge              -> carlton_dictionary-20040126-merge
 * [new tag]             cgen-1_1-branchpoint                           -> cgen-1_1-branchpoint
 * [new tag]             cgen-snapshot-20071001                         -> cgen-snapshot-20071001
 * [new tag]             cgen-snapshot-20071101                         -> cgen-snapshot-20071101
 * [new tag]             cgen-snapshot-20071201                         -> cgen-snapshot-20071201
 * [new tag]             cgen-snapshot-20080101                         -> cgen-snapshot-20080101
 * [new tag]             cgen-snapshot-20080201                         -> cgen-snapshot-20080201
 * [new tag]             cgen-snapshot-20080301                         -> cgen-snapshot-20080301
 * [new tag]             cgen-snapshot-20080401                         -> cgen-snapshot-20080401
 * [new tag]             cgen-snapshot-20080501                         -> cgen-snapshot-20080501
 * [new tag]             cgen-snapshot-20080601                         -> cgen-snapshot-20080601
 * [new tag]             cgen-snapshot-20080701                         -> cgen-snapshot-20080701
 * [new tag]             cgen-snapshot-20080801                         -> cgen-snapshot-20080801
 * [new tag]             cgen-snapshot-20080901                         -> cgen-snapshot-20080901
 * [new tag]             cgen-snapshot-20081001                         -> cgen-snapshot-20081001
 * [new tag]             cgen-snapshot-20081101                         -> cgen-snapshot-20081101
 * [new tag]             cgen-snapshot-20081201                         -> cgen-snapshot-20081201
 * [new tag]             cgen-snapshot-20090101                         -> cgen-snapshot-20090101
 * [new tag]             cgen-snapshot-20090201                         -> cgen-snapshot-20090201
 * [new tag]             cgen-snapshot-20090301                         -> cgen-snapshot-20090301
 * [new tag]             cgen-snapshot-20090401                         -> cgen-snapshot-20090401
 * [new tag]             cgen-snapshot-20090501                         -> cgen-snapshot-20090501
 * [new tag]             cgen-snapshot-20090601                         -> cgen-snapshot-20090601
 * [new tag]             cgen-snapshot-20090701                         -> cgen-snapshot-20090701
 * [new tag]             cgen-snapshot-20090801                         -> cgen-snapshot-20090801
 * [new tag]             cgen-snapshot-20090901                         -> cgen-snapshot-20090901
 * [new tag]             cgen-snapshot-20091001                         -> cgen-snapshot-20091001
 * [new tag]             cgen-snapshot-20091101                         -> cgen-snapshot-20091101
 * [new tag]             cgen-snapshot-20091201                         -> cgen-snapshot-20091201
 * [new tag]             cgen-snapshot-20100101                         -> cgen-snapshot-20100101
 * [new tag]             cgen-snapshot-20100201                         -> cgen-snapshot-20100201
 * [new tag]             cgen-snapshot-20100301                         -> cgen-snapshot-20100301
 * [new tag]             cgen-snapshot-20100401                         -> cgen-snapshot-20100401
 * [new tag]             cgen-snapshot-20100501                         -> cgen-snapshot-20100501
 * [new tag]             cgen-snapshot-20100601                         -> cgen-snapshot-20100601
 * [new tag]             cgen-snapshot-20100701                         -> cgen-snapshot-20100701
 * [new tag]             cgen-snapshot-20100801                         -> cgen-snapshot-20100801
 * [new tag]             cgen-snapshot-20100901                         -> cgen-snapshot-20100901
 * [new tag]             cgen-snapshot-20101001                         -> cgen-snapshot-20101001
 * [new tag]             cgen-snapshot-20101101                         -> cgen-snapshot-20101101
 * [new tag]             cgen-snapshot-20101201                         -> cgen-snapshot-20101201
 * [new tag]             cgen-snapshot-20110101                         -> cgen-snapshot-20110101
 * [new tag]             cgen-snapshot-20110201                         -> cgen-snapshot-20110201
 * [new tag]             cgen-snapshot-20110301                         -> cgen-snapshot-20110301
 * [new tag]             cgen-snapshot-20110401                         -> cgen-snapshot-20110401
 * [new tag]             cgen-snapshot-20110501                         -> cgen-snapshot-20110501
 * [new tag]             cgen-snapshot-20110601                         -> cgen-snapshot-20110601
 * [new tag]             cgen-snapshot-20110701                         -> cgen-snapshot-20110701
 * [new tag]             cgen-snapshot-20110801                         -> cgen-snapshot-20110801
 * [new tag]             cgen-snapshot-20110901                         -> cgen-snapshot-20110901
 * [new tag]             cgen-snapshot-20111001                         -> cgen-snapshot-20111001
 * [new tag]             cgen-snapshot-20111101                         -> cgen-snapshot-20111101
 * [new tag]             cgen-snapshot-20111201                         -> cgen-snapshot-20111201
 * [new tag]             cgen-snapshot-20120101                         -> cgen-snapshot-20120101
 * [new tag]             cgen-snapshot-20120201                         -> cgen-snapshot-20120201
 * [new tag]             cgen-snapshot-20120301                         -> cgen-snapshot-20120301
 * [new tag]             cgen-snapshot-20120401                         -> cgen-snapshot-20120401
 * [new tag]             cgen-snapshot-20120501                         -> cgen-snapshot-20120501
 * [new tag]             cgen-snapshot-20120601                         -> cgen-snapshot-20120601
 * [new tag]             cgen-snapshot-20120701                         -> cgen-snapshot-20120701
 * [new tag]             cgen-snapshot-20120801                         -> cgen-snapshot-20120801
 * [new tag]             cgen-snapshot-20120901                         -> cgen-snapshot-20120901
 * [new tag]             cgen-snapshot-20121001                         -> cgen-snapshot-20121001
 * [new tag]             cgen-snapshot-20121101                         -> cgen-snapshot-20121101
 * [new tag]             cgen-snapshot-20121201                         -> cgen-snapshot-20121201
 * [new tag]             cgen-snapshot-20130101                         -> cgen-snapshot-20130101
 * [new tag]             cgen-snapshot-20130201                         -> cgen-snapshot-20130201
 * [new tag]             cgen-snapshot-20130301                         -> cgen-snapshot-20130301
 * [new tag]             cgen-snapshot-20130401                         -> cgen-snapshot-20130401
 * [new tag]             cgen-snapshot-20130501                         -> cgen-snapshot-20130501
 * [new tag]             cgen-snapshot-20130601                         -> cgen-snapshot-20130601
 * [new tag]             cgen-snapshot-20130701                         -> cgen-snapshot-20130701
 * [new tag]             cgen-snapshot-20130801                         -> cgen-snapshot-20130801
 * [new tag]             cgen-snapshot-20130901                         -> cgen-snapshot-20130901
 * [new tag]             cgen-snapshot-20131001                         -> cgen-snapshot-20131001
 * [new tag]             cgen-snapshot-20131101                         -> cgen-snapshot-20131101
 * [new tag]             cgen-snapshot-20131201                         -> cgen-snapshot-20131201
 * [new tag]             cgen-snapshot-20140101                         -> cgen-snapshot-20140101
 * [new tag]             cgen-snapshot-20140201                         -> cgen-snapshot-20140201
 * [new tag]             cgen-snapshot-20140301                         -> cgen-snapshot-20140301
 * [new tag]             cgen-snapshot-20140401                         -> cgen-snapshot-20140401
 * [new tag]             cgen-snapshot-20140501                         -> cgen-snapshot-20140501
 * [new tag]             cgen-snapshot-20140601                         -> cgen-snapshot-20140601
 * [new tag]             cgen-snapshot-20140701                         -> cgen-snapshot-20140701
 * [new tag]             cgen-snapshot-20140801                         -> cgen-snapshot-20140801
 * [new tag]             cgen-snapshot-20140901                         -> cgen-snapshot-20140901
 * [new tag]             cgen-snapshot-20141001                         -> cgen-snapshot-20141001
 * [new tag]             cgen-snapshot-20141101                         -> cgen-snapshot-20141101
 * [new tag]             cgen-snapshot-20141201                         -> cgen-snapshot-20141201
 * [new tag]             cgen-snapshot-20150101                         -> cgen-snapshot-20150101
 * [new tag]             cgen-snapshot-20150201                         -> cgen-snapshot-20150201
 * [new tag]             cgen-snapshot-20150301                         -> cgen-snapshot-20150301
 * [new tag]             cgf-more-exit-sync                             -> cgf-more-exit-sync
 * [new tag]             corinna-01                                     -> corinna-01
 * [new tag]             cr-0x99                                        -> cr-0x99
 * [new tag]             csl-arm-2003-q4                                -> csl-arm-2003-q4
 * [new tag]             csl-arm-2004-q1                                -> csl-arm-2004-q1
 * [new tag]             csl-arm-2004-q1a                               -> csl-arm-2004-q1a
 * [new tag]             csl-arm-2004-q3                                -> csl-arm-2004-q3
 * [new tag]             csl-arm-2004-q3d                               -> csl-arm-2004-q3d
 * [new tag]             csl-arm-20050325-branchpoint                   -> csl-arm-20050325-branchpoint
 * [new tag]             cygnus_cvs_20020108_pre                        -> cygnus_cvs_20020108_pre
 * [new tag]             cygwin-1-1-5                                   -> cygwin-1-1-5
 * [new tag]             cygwin-1-1-6                                   -> cygwin-1-1-6
 * [new tag]             cygwin-1-1-7                                   -> cygwin-1-1-7
 * [new tag]             cygwin-1-1-8                                   -> cygwin-1-1-8
 * [new tag]             cygwin-1-3-19-1-branchpoint                    -> cygwin-1-3-19-1-branchpoint
 * [new tag]             cygwin-1_1_1                                   -> cygwin-1_1_1
 * [new tag]             cygwin-1_7_1-release                           -> cygwin-1_7_1-release
 * [new tag]             cygwin-1_7_10-release                          -> cygwin-1_7_10-release
 * [new tag]             cygwin-1_7_11-release                          -> cygwin-1_7_11-release
 * [new tag]             cygwin-1_7_12-release                          -> cygwin-1_7_12-release
 * [new tag]             cygwin-1_7_14-release                          -> cygwin-1_7_14-release
 * [new tag]             cygwin-1_7_14_2-release                        -> cygwin-1_7_14_2-release
 * [new tag]             cygwin-1_7_15-release                          -> cygwin-1_7_15-release
 * [new tag]             cygwin-1_7_16-release                          -> cygwin-1_7_16-release
 * [new tag]             cygwin-1_7_17-release                          -> cygwin-1_7_17-release
 * [new tag]             cygwin-1_7_18-release                          -> cygwin-1_7_18-release
 * [new tag]             cygwin-1_7_19-release                          -> cygwin-1_7_19-release
 * [new tag]             cygwin-1_7_2-release                           -> cygwin-1_7_2-release
 * [new tag]             cygwin-1_7_20-release                          -> cygwin-1_7_20-release
 * [new tag]             cygwin-1_7_21-release                          -> cygwin-1_7_21-release
 * [new tag]             cygwin-1_7_22-release                          -> cygwin-1_7_22-release
 * [new tag]             cygwin-1_7_23-release                          -> cygwin-1_7_23-release
 * [new tag]             cygwin-1_7_24-release                          -> cygwin-1_7_24-release
 * [new tag]             cygwin-1_7_25-release                          -> cygwin-1_7_25-release
 * [new tag]             cygwin-1_7_26-release                          -> cygwin-1_7_26-release
 * [new tag]             cygwin-1_7_27-release                          -> cygwin-1_7_27-release
 * [new tag]             cygwin-1_7_28-release                          -> cygwin-1_7_28-release
 * [new tag]             cygwin-1_7_29-release                          -> cygwin-1_7_29-release
 * [new tag]             cygwin-1_7_3-release                           -> cygwin-1_7_3-release
 * [new tag]             cygwin-1_7_30-release                          -> cygwin-1_7_30-release
 * [new tag]             cygwin-1_7_31-release                          -> cygwin-1_7_31-release
 * [new tag]             cygwin-1_7_32-release                          -> cygwin-1_7_32-release
 * [new tag]             cygwin-1_7_33-release                          -> cygwin-1_7_33-release
 * [new tag]             cygwin-1_7_34-release                          -> cygwin-1_7_34-release
 * [new tag]             cygwin-1_7_35-release                          -> cygwin-1_7_35-release
 * [new tag]             cygwin-1_7_4-release                           -> cygwin-1_7_4-release
 * [new tag]             cygwin-1_7_5-release                           -> cygwin-1_7_5-release
 * [new tag]             cygwin-1_7_7-release                           -> cygwin-1_7_7-release
 * [new tag]             cygwin-1_7_8-release                           -> cygwin-1_7_8-release
 * [new tag]             cygwin-1_7_9-release                           -> cygwin-1_7_9-release
 * [new tag]             cygwin-2_0_0-release                           -> cygwin-2_0_0-release
 * [new tag]             cygwin-2_0_1-release                           -> cygwin-2_0_1-release
 * [new tag]             cygwin-2_0_2-release                           -> cygwin-2_0_2-release
 * [new tag]             cygwin-2_0_3-release                           -> cygwin-2_0_3-release
 * [new tag]             cygwin-2_0_4-release                           -> cygwin-2_0_4-release
 * [new tag]             cygwin-2_10_0-release                          -> cygwin-2_10_0-release
 * [new tag]             cygwin-2_11_0-release                          -> cygwin-2_11_0-release
 * [new tag]             cygwin-2_11_1-release                          -> cygwin-2_11_1-release
 * [new tag]             cygwin-2_11_2-release                          -> cygwin-2_11_2-release
 * [new tag]             cygwin-2_1_0-release                           -> cygwin-2_1_0-release
 * [new tag]             cygwin-2_2_0-release                           -> cygwin-2_2_0-release
 * [new tag]             cygwin-2_2_1-release                           -> cygwin-2_2_1-release
 * [new tag]             cygwin-2_3_0-release                           -> cygwin-2_3_0-release
 * [new tag]             cygwin-2_3_1-relase                            -> cygwin-2_3_1-relase
 * [new tag]             cygwin-2_3_1-release                           -> cygwin-2_3_1-release
 * [new tag]             cygwin-2_4_0-release                           -> cygwin-2_4_0-release
 * [new tag]             cygwin-2_4_1-release                           -> cygwin-2_4_1-release
 * [new tag]             cygwin-2_5_0-release                           -> cygwin-2_5_0-release
 * [new tag]             cygwin-2_5_1-release                           -> cygwin-2_5_1-release
 * [new tag]             cygwin-2_5_2-release                           -> cygwin-2_5_2-release
 * [new tag]             cygwin-2_6_0-release                           -> cygwin-2_6_0-release
 * [new tag]             cygwin-2_6_1-release                           -> cygwin-2_6_1-release
 * [new tag]             cygwin-2_7_0-release                           -> cygwin-2_7_0-release
 * [new tag]             cygwin-2_8_0-release                           -> cygwin-2_8_0-release
 * [new tag]             cygwin-2_8_1-release                           -> cygwin-2_8_1-release
 * [new tag]             cygwin-2_8_2-release                           -> cygwin-2_8_2-release
 * [new tag]             cygwin-2_9_0-release                           -> cygwin-2_9_0-release
 * [new tag]             cygwin-3_0_0-release                           -> cygwin-3_0_0-release
 * [new tag]             cygwin-3_0_1-release                           -> cygwin-3_0_1-release
 * [new tag]             cygwin-3_0_2-release                           -> cygwin-3_0_2-release
 * [new tag]             cygwin-3_0_3-release                           -> cygwin-3_0_3-release
 * [new tag]             cygwin-3_0_4-release                           -> cygwin-3_0_4-release
 * [new tag]             cygwin-3_0_5-release                           -> cygwin-3_0_5-release
 * [new tag]             cygwin-3_0_6-release                           -> cygwin-3_0_6-release
 * [new tag]             cygwin-3_0_7-release                           -> cygwin-3_0_7-release
 * [new tag]             cygwin-3_1_0-release                           -> cygwin-3_1_0-release
 * [new tag]             cygwin-3_1_1-release                           -> cygwin-3_1_1-release
 * [new tag]             cygwin-3_1_2-release                           -> cygwin-3_1_2-release
 * [new tag]             cygwin-3_1_3-release                           -> cygwin-3_1_3-release
 * [new tag]             cygwin-3_1_4-release                           -> cygwin-3_1_4-release
 * [new tag]             cygwin-64bit-postmerge                         -> cygwin-64bit-postmerge
 * [new tag]             cygwin-64bit-premerge                          -> cygwin-64bit-premerge
 * [new tag]             cygwin-pre-user-db                             -> cygwin-pre-user-db
 * [new tag]             cygwin_daemon_merge_HEAD                       -> cygwin_daemon_merge_HEAD
 * [new tag]             debian-2.10.0-1                                -> debian-2.10.0-1
 * [new tag]             dje-cgen-play1-branchpoint                     -> dje-cgen-play1-branchpoint
 * [new tag]             drop_9x_support_start                          -> drop_9x_support_start
 * [new tag]             drow-cplus-branchpoint                         -> drow-cplus-branchpoint
 * [new tag]             drow-cplus-merge-20021020                      -> drow-cplus-merge-20021020
 * [new tag]             drow-cplus-merge-20021025                      -> drow-cplus-merge-20021025
 * [new tag]             drow-cplus-merge-20031214                      -> drow-cplus-merge-20031214
 * [new tag]             drow-cplus-merge-20031220                      -> drow-cplus-merge-20031220
 * [new tag]             drow-cplus-merge-20031224                      -> drow-cplus-merge-20031224
 * [new tag]             drow-cplus-merge-20040113                      -> drow-cplus-merge-20040113
 * [new tag]             drow-cplus-merge-20040208                      -> drow-cplus-merge-20040208
 * [new tag]             drow-reverse-20070409-branchpoint              -> drow-reverse-20070409-branchpoint
 * [new tag]             drow_intercu-20040221-branchpoint              -> drow_intercu-20040221-branchpoint
 * [new tag]             drow_intercu-merge-20040327                    -> drow_intercu-merge-20040327
 * [new tag]             drow_intercu-merge-20040402                    -> drow_intercu-merge-20040402
 * [new tag]             drow_intercu-merge-20040915                    -> drow_intercu-merge-20040915
 * [new tag]             drow_intercu-merge-20040921                    -> drow_intercu-merge-20040921
 * [new tag]             egcs_20000222                                  -> egcs_20000222
 * [new tag]             ezannoni_pie-20030916-branchpoint              -> ezannoni_pie-20030916-branchpoint
 * [new tag]             ezannoni_pie-20040323-branchpoint              -> ezannoni_pie-20040323-branchpoint
 * [new tag]             gdb-csl-20060226-branch-local-2                -> gdb-csl-20060226-branch-local-2
 * [new tag]             gdb-csl-20060226-branch-merge-to-csl-local-1   -> gdb-csl-20060226-branch-merge-to-csl-local-1
 * [new tag]             gdb-csl-20060226-branch-merge-to-csl-symbian-1 -> gdb-csl-20060226-branch-merge-to-csl-symbian-1
 * [new tag]             gdb-csl-20060226-branchpoint                   -> gdb-csl-20060226-branchpoint
 * [new tag]             gdb-csl-arm-20050325-2005-q1a                  -> gdb-csl-arm-20050325-2005-q1a
 * [new tag]             gdb-csl-arm-20050325-2005-q1b                  -> gdb-csl-arm-20050325-2005-q1b
 * [new tag]             gdb-csl-arm-20051020-branchpoint               -> gdb-csl-arm-20051020-branchpoint
 * [new tag]             gdb-csl-arm-2006q1-6                           -> gdb-csl-arm-2006q1-6
 * [new tag]             gdb-csl-available-20060303-branchpoint         -> gdb-csl-available-20060303-branchpoint
 * [new tag]             gdb-csl-coldfire-4_1-10                        -> gdb-csl-coldfire-4_1-10
 * [new tag]             gdb-csl-coldfire-4_1-11                        -> gdb-csl-coldfire-4_1-11
 * [new tag]             gdb-csl-gxxpro-6_3-branchpoint                 -> gdb-csl-gxxpro-6_3-branchpoint
 * [new tag]             gdb-csl-morpho-4_1-4                           -> gdb-csl-morpho-4_1-4
 * [new tag]             gdb-csl-sourcerygxx-3_4_4-17                   -> gdb-csl-sourcerygxx-3_4_4-17
 * [new tag]             gdb-csl-sourcerygxx-3_4_4-19                   -> gdb-csl-sourcerygxx-3_4_4-19
 * [new tag]             gdb-csl-sourcerygxx-3_4_4-21                   -> gdb-csl-sourcerygxx-3_4_4-21
 * [new tag]             gdb-csl-sourcerygxx-3_4_4-25                   -> gdb-csl-sourcerygxx-3_4_4-25
 * [new tag]             gdb-csl-sourcerygxx-4_1-12                     -> gdb-csl-sourcerygxx-4_1-12
 * [new tag]             gdb-csl-sourcerygxx-4_1-13                     -> gdb-csl-sourcerygxx-4_1-13
 * [new tag]             gdb-csl-sourcerygxx-4_1-14                     -> gdb-csl-sourcerygxx-4_1-14
 * [new tag]             gdb-csl-sourcerygxx-4_1-17                     -> gdb-csl-sourcerygxx-4_1-17
 * [new tag]             gdb-csl-sourcerygxx-4_1-4                      -> gdb-csl-sourcerygxx-4_1-4
 * [new tag]             gdb-csl-sourcerygxx-4_1-5                      -> gdb-csl-sourcerygxx-4_1-5
 * [new tag]             gdb-csl-sourcerygxx-4_1-6                      -> gdb-csl-sourcerygxx-4_1-6
 * [new tag]             gdb-csl-sourcerygxx-4_1-7                      -> gdb-csl-sourcerygxx-4_1-7
 * [new tag]             gdb-csl-sourcerygxx-4_1-8                      -> gdb-csl-sourcerygxx-4_1-8
 * [new tag]             gdb-csl-sourcerygxx-4_1-9                      -> gdb-csl-sourcerygxx-4_1-9
 * [new tag]             gdb-csl-symbian-20060226-branchpoint           -> gdb-csl-symbian-20060226-branchpoint
 * [new tag]             gdb-csl-symbian-6_4_50_20060226-10             -> gdb-csl-symbian-6_4_50_20060226-10
 * [new tag]             gdb-csl-symbian-6_4_50_20060226-11             -> gdb-csl-symbian-6_4_50_20060226-11
 * [new tag]             gdb-csl-symbian-6_4_50_20060226-12             -> gdb-csl-symbian-6_4_50_20060226-12
 * [new tag]             gdb-csl-symbian-6_4_50_20060226-8              -> gdb-csl-symbian-6_4_50_20060226-8
 * [new tag]             gdb-csl-symbian-6_4_50_20060226-9              -> gdb-csl-symbian-6_4_50_20060226-9
 * [new tag]             gdb-premipsmulti-2000-06-06-branchpoint        -> gdb-premipsmulti-2000-06-06-branchpoint
 * [new tag]             gdb_4_18_2-2000-05-18-release                  -> gdb_4_18_2-2000-05-18-release
 * [new tag]             gdb_4_95_0-2000-04-27-snapshot                 -> gdb_4_95_0-2000-04-27-snapshot
 * [new tag]             gdb_4_95_1-2000-05-11-snapshot                 -> gdb_4_95_1-2000-05-11-snapshot
 * [new tag]             gdb_5_0-2000-04-10-branchpoint                 -> gdb_5_0-2000-04-10-branchpoint
 * [new tag]             gdb_5_0-2000-05-19-release                     -> gdb_5_0-2000-05-19-release
 * [new tag]             gdb_5_1-2001-07-29-branchpoint                 -> gdb_5_1-2001-07-29-branchpoint
 * [new tag]             gdb_5_1-2001-11-21-release                     -> gdb_5_1-2001-11-21-release
 * [new tag]             gdb_5_1_0_1-2002-01-03-branchpoint             -> gdb_5_1_0_1-2002-01-03-branchpoint
 * [new tag]             gdb_5_1_0_1-2002-01-03-release                 -> gdb_5_1_0_1-2002-01-03-release
 * [new tag]             gdb_5_1_1-2002-01-24-release                   -> gdb_5_1_1-2002-01-24-release
 * [new tag]             gdb_5_2-2002-03-03-branchpoint                 -> gdb_5_2-2002-03-03-branchpoint
 * [new tag]             gdb_5_2-2002-04-29-release                     -> gdb_5_2-2002-04-29-release
 * [new tag]             gdb_5_2_1-2002-07-23-release                   -> gdb_5_2_1-2002-07-23-release
 * [new tag]             gdb_5_3-2002-09-04-branchpoint                 -> gdb_5_3-2002-09-04-branchpoint
 * [new tag]             gdb_5_3-2002-12-12-release                     -> gdb_5_3-2002-12-12-release
 * [new tag]             gdb_6_0-2003-06-23-branchpoint                 -> gdb_6_0-2003-06-23-branchpoint
 * [new tag]             gdb_6_0-2003-10-04-release                     -> gdb_6_0-2003-10-04-release
 * [new tag]             gdb_6_1-2004-03-01-gmt-branchpoint             -> gdb_6_1-2004-03-01-gmt-branchpoint
 * [new tag]             gdb_6_1-2004-04-05-release                     -> gdb_6_1-2004-04-05-release
 * [new tag]             gdb_6_1_1-20040616-release                     -> gdb_6_1_1-20040616-release
 * [new tag]             gdb_6_2-2004-07-10-gmt-branchpoint             -> gdb_6_2-2004-07-10-gmt-branchpoint
 * [new tag]             gdb_6_2-20040730-release                       -> gdb_6_2-20040730-release
 * [new tag]             gdb_6_3-20041019-branchpoint                   -> gdb_6_3-20041019-branchpoint
 * [new tag]             gdb_6_3-20041109-release                       -> gdb_6_3-20041109-release
 * [new tag]             gdb_6_4-2005-11-01-branchpoint                 -> gdb_6_4-2005-11-01-branchpoint
 * [new tag]             gdb_6_4-20051202-release                       -> gdb_6_4-20051202-release
 * [new tag]             gdb_6_5-2006-05-14-branchpoint                 -> gdb_6_5-2006-05-14-branchpoint
 * [new tag]             gdb_6_5-20060621-release                       -> gdb_6_5-20060621-release
 * [new tag]             gdb_6_6-2006-11-15-branchpoint                 -> gdb_6_6-2006-11-15-branchpoint
 * [new tag]             gdb_6_6-2006-12-18-release                     -> gdb_6_6-2006-12-18-release
 * [new tag]             gdb_6_7-2007-09-07-branchpoint                 -> gdb_6_7-2007-09-07-branchpoint
 * [new tag]             gdb_6_7-2007-10-10-release                     -> gdb_6_7-2007-10-10-release
 * [new tag]             gdb_6_7_1-2007-10-29-release                   -> gdb_6_7_1-2007-10-29-release
 * [new tag]             gdb_6_8-2008-02-26-branchpoint                 -> gdb_6_8-2008-02-26-branchpoint
 * [new tag]             gdb_6_8-2008-03-27-release                     -> gdb_6_8-2008-03-27-release
 * [new tag]             gdb_7_0-2009-09-16-branchpoint                 -> gdb_7_0-2009-09-16-branchpoint
 * [new tag]             gdb_7_0-2009-10-06-release                     -> gdb_7_0-2009-10-06-release
 * [new tag]             gdb_7_0_1-2009-12-22-release                   -> gdb_7_0_1-2009-12-22-release
 * [new tag]             gdb_7_1-2010-02-18-branchpoint                 -> gdb_7_1-2010-02-18-branchpoint
 * [new tag]             gdb_7_1-2010-03-18-release                     -> gdb_7_1-2010-03-18-release
 * [new tag]             gdb_7_2-2010-07-07-branchpoint                 -> gdb_7_2-2010-07-07-branchpoint
 * [new tag]             gdb_7_2-2010-09-02-release                     -> gdb_7_2-2010-09-02-release
 * [new tag]             gdb_7_3-2011-04-01-branchpoint                 -> gdb_7_3-2011-04-01-branchpoint
 * [new tag]             gdb_7_3-2011-07-26-release                     -> gdb_7_3-2011-07-26-release
 * [new tag]             gdb_7_3_1-2011-09-04-release                   -> gdb_7_3_1-2011-09-04-release
 * [new tag]             gdb_7_4-2011-12-13-branchpoint                 -> gdb_7_4-2011-12-13-branchpoint
 * [new tag]             gdb_7_4-2012-01-24-release                     -> gdb_7_4-2012-01-24-release
 * [new tag]             gdb_7_4_1-2012-04-26-release                   -> gdb_7_4_1-2012-04-26-release
 * [new tag]             gdb_7_5-2012-07-18-branchpoint                 -> gdb_7_5-2012-07-18-branchpoint
 * [new tag]             gdb_7_5-2012-08-17-release                     -> gdb_7_5-2012-08-17-release
 * [new tag]             gdb_7_5_1-2012-11-29-release                   -> gdb_7_5_1-2012-11-29-release
 * [new tag]             gdb_7_6-2013-03-12-branchpoint                 -> gdb_7_6-2013-03-12-branchpoint
 * [new tag]             gdb_7_6-2013-04-26-release                     -> gdb_7_6-2013-04-26-release
 * [new tag]             gdb_7_6_1-2013-08-30-release                   -> gdb_7_6_1-2013-08-30-release
 * [new tag]             gdb_s390-2001-09-26-branchpoint                -> gdb_s390-2001-09-26-branchpoint
 * [new tag]             hmm                                            -> hmm
 * [new tag]             insight-precleanup-2001-01-01                  -> insight-precleanup-2001-01-01
 * [new tag]             insight_6_5-20061003-release                   -> insight_6_5-20061003-release
 * [new tag]             insight_6_6-20070208-release                   -> insight_6_6-20070208-release
 * [new tag]             insight_6_8-branchpoint                        -> insight_6_8-branchpoint
 * [new tag]             interps-20030202-branchpoint                   -> interps-20030202-branchpoint
 * [new tag]             jimb-gdb_6_2-e500-branchpoint                  -> jimb-gdb_6_2-e500-branchpoint
 * [new tag]             jimb-macro-020506-branchpoint                  -> jimb-macro-020506-branchpoint
 * [new tag]             jimb-ppc64-linux-20030509-branchpoint          -> jimb-ppc64-linux-20030509-branchpoint
 * [new tag]             jimb-ppc64-linux-20030528-branchpoint          -> jimb-ppc64-linux-20030528-branchpoint
 * [new tag]             jimb-ppc64-linux-20030613-branchpoint          -> jimb-ppc64-linux-20030613-branchpoint
 * [new tag]             jimb-rda-nptl-branchpoint                      -> jimb-rda-nptl-branchpoint
 * [new tag]             kettenis-i386newframe-20030308-branchpoint     -> kettenis-i386newframe-20030308-branchpoint
 * [new tag]             kettenis-i386newframe-20030316-mergepoint      -> kettenis-i386newframe-20030316-mergepoint
 * [new tag]             kettenis_i386newframe-20030406-branchpoint     -> kettenis_i386newframe-20030406-branchpoint
 * [new tag]             kettenis_i386newframe-20030419-branchpoint     -> kettenis_i386newframe-20030419-branchpoint
 * [new tag]             kettenis_i386newframe-20030504-mergepoint      -> kettenis_i386newframe-20030504-mergepoint
 * [new tag]             kettenis_i386newframe-20030517-mergepoint      -> kettenis_i386newframe-20030517-mergepoint
 * [new tag]             kettenis_sparc-20030918-branchpoint            -> kettenis_sparc-20030918-branchpoint
 * [new tag]             kseitz_interps-20020528-branchpoint            -> kseitz_interps-20020528-branchpoint
 * [new tag]             kseitz_interps-20020829-merge                  -> kseitz_interps-20020829-merge
 * [new tag]             kseitz_interps-20020930-merge                  -> kseitz_interps-20020930-merge
 * [new tag]             kseitz_interps-20021103-merge                  -> kseitz_interps-20021103-merge
 * [new tag]             kseitz_interps-20021105-merge                  -> kseitz_interps-20021105-merge
 * [new tag]             mingw-runtime-2_0                              -> mingw-runtime-2_0
 * [new tag]             mingw-runtime-2_4                              -> mingw-runtime-2_4
 * [new tag]             msnyder-checkpoint-072509-branchpoint          -> msnyder-checkpoint-072509-branchpoint
 * [new tag]             msnyder-fork-checkpoint-branchpoint            -> msnyder-fork-checkpoint-branchpoint
 * [new tag]             msnyder-reverse-20060331-branchpoint           -> msnyder-reverse-20060331-branchpoint
 * [new tag]             msnyder-reverse-20060502-branchpoint           -> msnyder-reverse-20060502-branchpoint
 * [new tag]             msnyder-reverse-20080609-branchpoint           -> msnyder-reverse-20080609-branchpoint
 * [new tag]             msnyder-tracepoint-checkpoint-branchpoint      -> msnyder-tracepoint-checkpoint-branchpoint
 * [new tag]             multiprocess-20081120-branchpoint              -> multiprocess-20081120-branchpoint
 * [new tag]             newlib-1_10_0                                  -> newlib-1_10_0
 * [new tag]             newlib-1_11_0                                  -> newlib-1_11_0
 * [new tag]             newlib-1_12_0                                  -> newlib-1_12_0
 * [new tag]             newlib-1_13_0                                  -> newlib-1_13_0
 * [new tag]             newlib-1_14_0                                  -> newlib-1_14_0
 * [new tag]             newlib-1_15_0                                  -> newlib-1_15_0
 * [new tag]             newlib-1_16_0                                  -> newlib-1_16_0
 * [new tag]             newlib-1_17_0                                  -> newlib-1_17_0
 * [new tag]             newlib-1_18_0                                  -> newlib-1_18_0
 * [new tag]             newlib-1_19_0                                  -> newlib-1_19_0
 * [new tag]             newlib-1_20_0                                  -> newlib-1_20_0
 * [new tag]             newlib-1_9_0                                   -> newlib-1_9_0
 * [new tag]             newlib-2000-02-17                              -> newlib-2000-02-17
 * [new tag]             newlib-2_0_0                                   -> newlib-2_0_0
 * [new tag]             newlib-2_1_0                                   -> newlib-2_1_0
 * [new tag]             newlib-2_2_0                                   -> newlib-2_2_0
 * [new tag]             newlib-2_3_0                                   -> newlib-2_3_0
 * [new tag]             newlib-2_4_0                                   -> newlib-2_4_0
 * [new tag]             newlib-2_5_0                                   -> newlib-2_5_0
 * [new tag]             newlib-3.0.0                                   -> newlib-3.0.0
 * [new tag]             newlib-3.1.0                                   -> newlib-3.1.0
 * [new tag]             newlib-3.2.0                                   -> newlib-3.2.0
 * [new tag]             newlib-3.3.0                                   -> newlib-3.3.0
 * [new tag]             newlib-csl-20060320-branchpoint                -> newlib-csl-20060320-branchpoint
 * [new tag]             newlib-csl-arm-2005-q1a                        -> newlib-csl-arm-2005-q1a
 * [new tag]             newlib-csl-arm-2005-q1b                        -> newlib-csl-arm-2005-q1b
 * [new tag]             newlib-csl-arm-2006q1-6                        -> newlib-csl-arm-2006q1-6
 * [new tag]             newlib-csl-arm-2006q3-19                       -> newlib-csl-arm-2006q3-19
 * [new tag]             newlib-csl-arm-2006q3-21                       -> newlib-csl-arm-2006q3-21
 * [new tag]             newlib-csl-arm-2006q3-26                       -> newlib-csl-arm-2006q3-26
 * [new tag]             newlib-csl-arm-2006q3-27                       -> newlib-csl-arm-2006q3-27
 * [new tag]             newlib-csl-coldfire-4_1-28                     -> newlib-csl-coldfire-4_1-28
 * [new tag]             newlib-csl-coldfire-4_1-30                     -> newlib-csl-coldfire-4_1-30
 * [new tag]             newlib-csl-coldfire-4_1-32                     -> newlib-csl-coldfire-4_1-32
 * [new tag]             newlib-csl-innovasic-fido-3_4_4-33             -> newlib-csl-innovasic-fido-3_4_4-33
 * [new tag]             newlib-csl-sourcerygxx-3_4_4-25                -> newlib-csl-sourcerygxx-3_4_4-25
 * [new tag]             newlib-csl-sourcerygxx-4_1-12                  -> newlib-csl-sourcerygxx-4_1-12
 * [new tag]             newlib-csl-sourcerygxx-4_1-13                  -> newlib-csl-sourcerygxx-4_1-13
 * [new tag]             newlib-csl-sourcerygxx-4_1-14                  -> newlib-csl-sourcerygxx-4_1-14
 * [new tag]             newlib-csl-sourcerygxx-4_1-17                  -> newlib-csl-sourcerygxx-4_1-17
 * [new tag]             newlib-csl-sourcerygxx-4_1-18                  -> newlib-csl-sourcerygxx-4_1-18
 * [new tag]             newlib-csl-sourcerygxx-4_1-19                  -> newlib-csl-sourcerygxx-4_1-19
 * [new tag]             newlib-csl-sourcerygxx-4_1-21                  -> newlib-csl-sourcerygxx-4_1-21
 * [new tag]             newlib-csl-sourcerygxx-4_1-23                  -> newlib-csl-sourcerygxx-4_1-23
 * [new tag]             newlib-csl-sourcerygxx-4_1-24                  -> newlib-csl-sourcerygxx-4_1-24
 * [new tag]             newlib-csl-sourcerygxx-4_1-26                  -> newlib-csl-sourcerygxx-4_1-26
 * [new tag]             newlib-csl-sourcerygxx-4_1-27                  -> newlib-csl-sourcerygxx-4_1-27
 * [new tag]             newlib-csl-sourcerygxx-4_1-28                  -> newlib-csl-sourcerygxx-4_1-28
 * [new tag]             newlib-csl-sourcerygxx-4_1-30                  -> newlib-csl-sourcerygxx-4_1-30
 * [new tag]             newlib-csl-sourcerygxx-4_1-32                  -> newlib-csl-sourcerygxx-4_1-32
 * [new tag]             newlib-csl-sourcerygxx-4_1-4                   -> newlib-csl-sourcerygxx-4_1-4
 * [new tag]             newlib-csl-sourcerygxx-4_1-5                   -> newlib-csl-sourcerygxx-4_1-5
 * [new tag]             newlib-csl-sourcerygxx-4_1-6                   -> newlib-csl-sourcerygxx-4_1-6
 * [new tag]             newlib-csl-sourcerygxx-4_1-7                   -> newlib-csl-sourcerygxx-4_1-7
 * [new tag]             newlib-csl-sourcerygxx-4_1-8                   -> newlib-csl-sourcerygxx-4_1-8
 * [new tag]             newlib-csl-sourcerygxx-4_1-9                   -> newlib-csl-sourcerygxx-4_1-9
 * [new tag]             newlib-snapshot-20150323                       -> newlib-snapshot-20150323
 * [new tag]             newlib-snapshot-20150423                       -> newlib-snapshot-20150423
 * [new tag]             newlib-snapshot-20150526                       -> newlib-snapshot-20150526
 * [new tag]             newlib-snapshot-20150623                       -> newlib-snapshot-20150623
 * [new tag]             newlib-snapshot-20150723                       -> newlib-snapshot-20150723
 * [new tag]             newlib-snapshot-20150824                       -> newlib-snapshot-20150824
 * [new tag]             newlib-snapshot-20150924                       -> newlib-snapshot-20150924
 * [new tag]             newlib-snapshot-20151023                       -> newlib-snapshot-20151023
 * [new tag]             newlib-snapshot-20160104                       -> newlib-snapshot-20160104
 * [new tag]             newlib-snapshot-20160226                       -> newlib-snapshot-20160226
 * [new tag]             newlib-snapshot-20160527                       -> newlib-snapshot-20160527
 * [new tag]             newlib-snapshot-20160923                       -> newlib-snapshot-20160923
 * [new tag]             newlib-snapshot-20170228                       -> newlib-snapshot-20170228
 * [new tag]             newlib-snapshot-20170323                       -> newlib-snapshot-20170323
 * [new tag]             newlib-snapshot-20170421                       -> newlib-snapshot-20170421
 * [new tag]             newlib-snapshot-20170519                       -> newlib-snapshot-20170519
 * [new tag]             newlib-snapshot-20170623                       -> newlib-snapshot-20170623
 * [new tag]             newlib-snapshot-20170720                       -> newlib-snapshot-20170720
 * [new tag]             newlib-snapshot-20170818                       -> newlib-snapshot-20170818
 * [new tag]             newlib-snapshot-20170922                       -> newlib-snapshot-20170922
 * [new tag]             newlib-snapshot-20171222                       -> newlib-snapshot-20171222
 * [new tag]             newlib-snapshot-20180118                       -> newlib-snapshot-20180118
 * [new tag]             newlib-snapshot-20180226                       -> newlib-snapshot-20180226
 * [new tag]             newlib-snapshot-20180720                       -> newlib-snapshot-20180720
 * [new tag]             newlib-snapshot-20180802                       -> newlib-snapshot-20180802
 * [new tag]             newlib-snapshot-20180831                       -> newlib-snapshot-20180831
 * [new tag]             newlib-snapshot-20181231                       -> newlib-snapshot-20181231
 * [new tag]             newlib-snapshot-20200102                       -> newlib-snapshot-20200102
 * [new tag]             nickrob-async-20060513-branchpoint             -> nickrob-async-20060513-branchpoint
 * [new tag]             nickrob-async-20060828-mergepoint              -> nickrob-async-20060828-mergepoint
 * [new tag]             offbyone-20030313-branchpoint                  -> offbyone-20030313-branchpoint
 * [new tag]             post-ptmalloc3                                 -> post-ptmalloc3
 * [new tag]             post_wait_sig_exit                             -> post_wait_sig_exit
 * [new tag]             pre-cgf-merge                                  -> pre-cgf-merge
 * [new tag]             pre-cygwin-heap                                -> pre-cygwin-heap
 * [new tag]             pre-no-this                                    -> pre-no-this
 * [new tag]             pre-notty                                      -> pre-notty
 * [new tag]             pre-posix-scan                                 -> pre-posix-scan
 * [new tag]             pre-ptmalloc3                                  -> pre-ptmalloc3
 * [new tag]             pre-ptymaster-archetype                        -> pre-ptymaster-archetype
 * [new tag]             pre-ripout-set_console_state_for_spawn         -> pre-ripout-set_console_state_for_spawn
 * [new tag]             pre-sigrewrite                                 -> pre-sigrewrite
 * [new tag]             pre_wait_sig_exit                              -> pre_wait_sig_exit
 * [new tag]             predaemon                                      -> predaemon
 * [new tag]             prefifo                                        -> prefifo
 * [new tag]             preoverlapped                                  -> preoverlapped
 * [new tag]             readline_4_3-import-branchpoint                -> readline_4_3-import-branchpoint
 * [new tag]             readline_5_1-import-branchpoint                -> readline_5_1-import-branchpoint
 * [new tag]             reparent-point                                 -> reparent-point
 * [new tag]             repo-unification-2000-02-06                    -> repo-unification-2000-02-06
 * [new tag]             reverse-20080717-branchpoint                   -> reverse-20080717-branchpoint
 * [new tag]             reverse-20080930-branchpoint                   -> reverse-20080930-branchpoint
 * [new tag]             reverse-20081226-branchpoint                   -> reverse-20081226-branchpoint
 * [new tag]             sid-20020905-branchpoint                       -> sid-20020905-branchpoint
 * [new tag]             sid-snapshot-20071001                          -> sid-snapshot-20071001
 * [new tag]             sid-snapshot-20071101                          -> sid-snapshot-20071101
 * [new tag]             sid-snapshot-20071201                          -> sid-snapshot-20071201
 * [new tag]             sid-snapshot-20080101                          -> sid-snapshot-20080101
 * [new tag]             sid-snapshot-20080201                          -> sid-snapshot-20080201
 * [new tag]             sid-snapshot-20080301                          -> sid-snapshot-20080301
 * [new tag]             sid-snapshot-20080401                          -> sid-snapshot-20080401
 * [new tag]             sid-snapshot-20080403                          -> sid-snapshot-20080403
 * [new tag]             sid-snapshot-20080501                          -> sid-snapshot-20080501
 * [new tag]             sid-snapshot-20080601                          -> sid-snapshot-20080601
 * [new tag]             sid-snapshot-20080701                          -> sid-snapshot-20080701
 * [new tag]             sid-snapshot-20080801                          -> sid-snapshot-20080801
 * [new tag]             sid-snapshot-20080901                          -> sid-snapshot-20080901
 * [new tag]             sid-snapshot-20081001                          -> sid-snapshot-20081001
 * [new tag]             sid-snapshot-20081101                          -> sid-snapshot-20081101
 * [new tag]             sid-snapshot-20081201                          -> sid-snapshot-20081201
 * [new tag]             sid-snapshot-20090101                          -> sid-snapshot-20090101
 * [new tag]             sid-snapshot-20090201                          -> sid-snapshot-20090201
 * [new tag]             sid-snapshot-20090301                          -> sid-snapshot-20090301
 * [new tag]             sid-snapshot-20090401                          -> sid-snapshot-20090401
 * [new tag]             sid-snapshot-20090501                          -> sid-snapshot-20090501
 * [new tag]             sid-snapshot-20090601                          -> sid-snapshot-20090601
 * [new tag]             sid-snapshot-20090701                          -> sid-snapshot-20090701
 * [new tag]             sid-snapshot-20090801                          -> sid-snapshot-20090801
 * [new tag]             sid-snapshot-20090901                          -> sid-snapshot-20090901
 * [new tag]             sid-snapshot-20091001                          -> sid-snapshot-20091001
 * [new tag]             sid-snapshot-20091101                          -> sid-snapshot-20091101
 * [new tag]             sid-snapshot-20091201                          -> sid-snapshot-20091201
 * [new tag]             sid-snapshot-20100101                          -> sid-snapshot-20100101
 * [new tag]             sid-snapshot-20100201                          -> sid-snapshot-20100201
 * [new tag]             sid-snapshot-20100301                          -> sid-snapshot-20100301
 * [new tag]             sid-snapshot-20100401                          -> sid-snapshot-20100401
 * [new tag]             sid-snapshot-20100501                          -> sid-snapshot-20100501
 * [new tag]             sid-snapshot-20100601                          -> sid-snapshot-20100601
 * [new tag]             sid-snapshot-20100701                          -> sid-snapshot-20100701
 * [new tag]             sid-snapshot-20100801                          -> sid-snapshot-20100801
 * [new tag]             sid-snapshot-20100901                          -> sid-snapshot-20100901
 * [new tag]             sid-snapshot-20101001                          -> sid-snapshot-20101001
 * [new tag]             sid-snapshot-20101101                          -> sid-snapshot-20101101
 * [new tag]             sid-snapshot-20101201                          -> sid-snapshot-20101201
 * [new tag]             sid-snapshot-20110101                          -> sid-snapshot-20110101
 * [new tag]             sid-snapshot-20110201                          -> sid-snapshot-20110201
 * [new tag]             sid-snapshot-20110301                          -> sid-snapshot-20110301
 * [new tag]             sid-snapshot-20110401                          -> sid-snapshot-20110401
 * [new tag]             sid-snapshot-20110501                          -> sid-snapshot-20110501
 * [new tag]             sid-snapshot-20110601                          -> sid-snapshot-20110601
 * [new tag]             sid-snapshot-20110701                          -> sid-snapshot-20110701
 * [new tag]             sid-snapshot-20110801                          -> sid-snapshot-20110801
 * [new tag]             sid-snapshot-20110901                          -> sid-snapshot-20110901
 * [new tag]             sid-snapshot-20111001                          -> sid-snapshot-20111001
 * [new tag]             sid-snapshot-20111101                          -> sid-snapshot-20111101
 * [new tag]             sid-snapshot-20111201                          -> sid-snapshot-20111201
 * [new tag]             sid-snapshot-20120101                          -> sid-snapshot-20120101
 * [new tag]             sid-snapshot-20120201                          -> sid-snapshot-20120201
 * [new tag]             sid-snapshot-20120301                          -> sid-snapshot-20120301
 * [new tag]             sid-snapshot-20120401                          -> sid-snapshot-20120401
 * [new tag]             sid-snapshot-20120501                          -> sid-snapshot-20120501
 * [new tag]             sid-snapshot-20120601                          -> sid-snapshot-20120601
 * [new tag]             sid-snapshot-20120701                          -> sid-snapshot-20120701
 * [new tag]             sid-snapshot-20120801                          -> sid-snapshot-20120801
 * [new tag]             sid-snapshot-20120901                          -> sid-snapshot-20120901
 * [new tag]             sid-snapshot-20121001                          -> sid-snapshot-20121001
 * [new tag]             sid-snapshot-20121101                          -> sid-snapshot-20121101
 * [new tag]             sid-snapshot-20121201                          -> sid-snapshot-20121201
 * [new tag]             sid-snapshot-20130101                          -> sid-snapshot-20130101
 * [new tag]             sid-snapshot-20130201                          -> sid-snapshot-20130201
 * [new tag]             sid-snapshot-20130301                          -> sid-snapshot-20130301
 * [new tag]             sid-snapshot-20130401                          -> sid-snapshot-20130401
 * [new tag]             sid-snapshot-20130501                          -> sid-snapshot-20130501
 * [new tag]             sid-snapshot-20130601                          -> sid-snapshot-20130601
 * [new tag]             sid-snapshot-20130701                          -> sid-snapshot-20130701
 * [new tag]             sid-snapshot-20130801                          -> sid-snapshot-20130801
 * [new tag]             sid-snapshot-20130901                          -> sid-snapshot-20130901
 * [new tag]             sid-snapshot-20131001                          -> sid-snapshot-20131001
 * [new tag]             sid-snapshot-20131101                          -> sid-snapshot-20131101
 * [new tag]             sid-snapshot-20131201                          -> sid-snapshot-20131201
 * [new tag]             sid-snapshot-20140101                          -> sid-snapshot-20140101
 * [new tag]             sid-snapshot-20140201                          -> sid-snapshot-20140201
 * [new tag]             sid-snapshot-20140301                          -> sid-snapshot-20140301
 * [new tag]             sid-snapshot-20140401                          -> sid-snapshot-20140401
 * [new tag]             sid-snapshot-20140501                          -> sid-snapshot-20140501
 * [new tag]             sid-snapshot-20140601                          -> sid-snapshot-20140601
 * [new tag]             sid-snapshot-20140701                          -> sid-snapshot-20140701
 * [new tag]             sid-snapshot-20140801                          -> sid-snapshot-20140801
 * [new tag]             sid-snapshot-20140901                          -> sid-snapshot-20140901
 * [new tag]             sid-snapshot-20141001                          -> sid-snapshot-20141001
 * [new tag]             sid-snapshot-20141101                          -> sid-snapshot-20141101
 * [new tag]             sid-snapshot-20141201                          -> sid-snapshot-20141201
 * [new tag]             sid-snapshot-20150101                          -> sid-snapshot-20150101
 * [new tag]             sid-snapshot-20150201                          -> sid-snapshot-20150201
 * [new tag]             sid-snapshot-20150301                          -> sid-snapshot-20150301
 * [new tag]             tcltk840-20020924-branchpoint                  -> tcltk840-20020924-branchpoint
 * [new tag]             w32api-1_5                                     -> w32api-1_5
 * [new tag]             w32api-2_2                                     -> w32api-2_2
 * [new tag]             winsup-2000-02-17                              -> winsup-2000-02-17
 * [new tag]             x86_64versiong3                                -> x86_64versiong3
HEAD is now at 560946f26 Delete obsoleted _syslist.h
HEAD is now at 560946f26 Delete obsoleted _syslist.h
=== updating segger (modules/debug/segger):
--- segger: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/debug/segger/.git/
--- segger: fetching, need revision cf56b1d9c80f81a26e2ac5727c9cf177116a4692
remote: Enumerating objects: 304, done.
remote: Counting objects: 100% (99/99), done.
remote: Compressing objects: 100% (55/55), done.
remote: Total 304 (delta 57), reused 56 (delta 43), pack-reused 205 (from 1)
Receiving objects: 100% (304/304), 231.72 KiB | 2.52 MiB/s, done.
Resolving deltas: 100% (154/154), done.
From https://github.com/zephyrproject-rtos/segger
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at cf56b1d readme: Add readme
HEAD is now at cf56b1d readme: Add readme
=== updating trusted-firmware-a (modules/tee/tf-a/trusted-firmware-a):
--- trusted-firmware-a: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/tee/tf-a/trusted-firmware-a/.git/
--- trusted-firmware-a: fetching, need revision 713ffbf96c5bcbdeab757423f10f73eb304eff07
remote: Enumerating objects: 125929, done.
remote: Counting objects: 100% (1/1), done.
remote: Total 125929 (delta 0), reused 0 (delta 0), pack-reused 125928 (from 1)
Receiving objects: 100% (125929/125929), 32.80 MiB | 19.37 MiB/s, done.
Resolving deltas: 100% (81824/81824), done.
From https://github.com/zephyrproject-rtos/trusted-firmware-a
 * [new branch]          master            -> refs/west/master
 * [new tag]             arm_cca_v0.1      -> arm_cca_v0.1
 * [new tag]             arm_cca_v0.2      -> arm_cca_v0.2
 * [new tag]             arm_cca_v0.3      -> arm_cca_v0.3
 * [new tag]             for-v0.4-rc0      -> for-v0.4-rc0
 * [new tag]             for-v0.4/05.20    -> for-v0.4/05.20
 * [new tag]             for-v0.4/05.21    -> for-v0.4/05.21
 * [new tag]             for-v0.4/05.22    -> for-v0.4/05.22
 * [new tag]             v0.2              -> v0.2
 * [new tag]             v0.3              -> v0.3
 * [new tag]             v0.3-Juno         -> v0.3-Juno
 * [new tag]             v0.3-Juno-0.2     -> v0.3-Juno-0.2
 * [new tag]             v0.3-Juno-0.3     -> v0.3-Juno-0.3
 * [new tag]             v0.4              -> v0.4
 * [new tag]             v0.4-Juno-0.4     -> v0.4-Juno-0.4
 * [new tag]             v0.4-Juno-0.4-rc0 -> v0.4-Juno-0.4-rc0
 * [new tag]             v0.4-Juno-0.5     -> v0.4-Juno-0.5
 * [new tag]             v0.4-Juno-0.5-rc0 -> v0.4-Juno-0.5-rc0
 * [new tag]             v0.4-Juno-0.5-rc1 -> v0.4-Juno-0.5-rc1
 * [new tag]             v0.4-Juno-0.6-rc0 -> v0.4-Juno-0.6-rc0
 * [new tag]             v0.4-Juno-0.6-rc1 -> v0.4-Juno-0.6-rc1
 * [new tag]             v0.4-rc1          -> v0.4-rc1
 * [new tag]             v0.4-rc2          -> v0.4-rc2
 * [new tag]             v1.0              -> v1.0
 * [new tag]             v1.0-rc0          -> v1.0-rc0
 * [new tag]             v1.1              -> v1.1
 * [new tag]             v1.1-Juno-0.1     -> v1.1-Juno-0.1
 * [new tag]             v1.1-rc0          -> v1.1-rc0
 * [new tag]             v1.1-rc1          -> v1.1-rc1
 * [new tag]             v1.1-rc2          -> v1.1-rc2
 * [new tag]             v1.1-rc3          -> v1.1-rc3
 * [new tag]             v1.2              -> v1.2
 * [new tag]             v1.2-rc0          -> v1.2-rc0
 * [new tag]             v1.3              -> v1.3
 * [new tag]             v1.3-rc0          -> v1.3-rc0
 * [new tag]             v1.3_rc1          -> v1.3_rc1
 * [new tag]             v1.3_rc2          -> v1.3_rc2
 * [new tag]             v1.4              -> v1.4
 * [new tag]             v1.4-rc0          -> v1.4-rc0
 * [new tag]             v1.5              -> v1.5
 * [new tag]             v1.5-rc0          -> v1.5-rc0
 * [new tag]             v1.5-rc1          -> v1.5-rc1
 * [new tag]             v1.5-rc2          -> v1.5-rc2
 * [new tag]             v1.5-rc3          -> v1.5-rc3
 * [new tag]             v1.6              -> v1.6
 * [new tag]             v1.6-rc0          -> v1.6-rc0
 * [new tag]             v1.6-rc1          -> v1.6-rc1
 * [new tag]             v2.0              -> v2.0
 * [new tag]             v2.0-rc0          -> v2.0-rc0
 * [new tag]             v2.1              -> v2.1
 * [new tag]             v2.1-rc0          -> v2.1-rc0
 * [new tag]             v2.1-rc1          -> v2.1-rc1
 * [new tag]             v2.2              -> v2.2
 * [new tag]             v2.2-rc0          -> v2.2-rc0
 * [new tag]             v2.2-rc1          -> v2.2-rc1
 * [new tag]             v2.2-rc2          -> v2.2-rc2
 * [new tag]             v2.3              -> v2.3
 * [new tag]             v2.3-rc0          -> v2.3-rc0
 * [new tag]             v2.3-rc1          -> v2.3-rc1
 * [new tag]             v2.3-rc2          -> v2.3-rc2
 * [new tag]             v2.4              -> v2.4
 * [new tag]             v2.4-rc0          -> v2.4-rc0
 * [new tag]             v2.4-rc1          -> v2.4-rc1
 * [new tag]             v2.4-rc2          -> v2.4-rc2
 * [new tag]             v2.5              -> v2.5
 * [new tag]             v2.5-rc0          -> v2.5-rc0
 * [new tag]             v2.5-rc1          -> v2.5-rc1
 * [new tag]             v2.6              -> v2.6
 * [new tag]             v2.6-rc0          -> v2.6-rc0
 * [new tag]             v2.6-rc1          -> v2.6-rc1
 * [new tag]             v2.7              -> v2.7
 * [new tag]             v2.7-rc0          -> v2.7-rc0
 * [new tag]             v2.7-rc1          -> v2.7-rc1
 * [new tag]             v2.7.0            -> v2.7.0
HEAD is now at 713ffbf96 Merge pull request #4 from ceolin/v2.10.4
HEAD is now at 713ffbf96 Merge pull request #4 from ceolin/v2.10.4
=== updating trusted-firmware-m (modules/tee/tf-m/trusted-firmware-m):
--- trusted-firmware-m: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/tee/tf-m/trusted-firmware-m/.git/
--- trusted-firmware-m: fetching, need revision 021e2bbd50c215e41710a72e05abce3224f074a7
remote: Enumerating objects: 107538, done.
remote: Counting objects: 100% (8520/8520), done.
remote: Compressing objects: 100% (871/871), done.
remote: Total 107538 (delta 7998), reused 7649 (delta 7649), pack-reused 99018 (from 3)
Receiving objects: 100% (107538/107538), 54.33 MiB | 20.99 MiB/s, done.
Resolving deltas: 100% (75796/75796), done.
From https://github.com/zephyrproject-rtos/trusted-firmware-m
 * [new branch]          main                -> refs/west/main
 * [new branch]          tf-m-2.1.2-branch   -> refs/west/tf-m-2.1.2-branch
 * [new branch]          tf-m-2.2.x-branch   -> refs/west/tf-m-2.2.x-branch
 * [new branch]          v3.7-branch         -> refs/west/v3.7-branch
 * [new tag]             master-before-split -> master-before-split
 * [new tag]             zephyr-tf-m-2.1.2   -> zephyr-tf-m-2.1.2
HEAD is now at 021e2bbd5 mbedtls: guard ecc_conv_scalar_to_mpi based on usage
HEAD is now at 021e2bbd5 mbedtls: guard ecc_conv_scalar_to_mpi based on usage
=== updating uoscore-uedhoc (modules/lib/uoscore-uedhoc):
--- uoscore-uedhoc: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/uoscore-uedhoc/.git/
--- uoscore-uedhoc: fetching, need revision 54abc109c9c0adfd53c70077744c14e454f04f4a
remote: Enumerating objects: 7321, done.
remote: Counting objects: 100% (7321/7321), done.
remote: Compressing objects: 100% (1909/1909), done.
remote: Total 7321 (delta 5426), reused 7128 (delta 5236), pack-reused 0 (from 0)
Receiving objects: 100% (7321/7321), 2.38 MiB | 5.03 MiB/s, done.
Resolving deltas: 100% (5426/5426), done.
From https://github.com/zephyrproject-rtos/uoscore-uedhoc
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at 54abc10 Merge pull request #5 from rlubos/upmerge-02-2025
HEAD is now at 54abc10 Merge pull request #5 from rlubos/upmerge-02-2025
=== updating zcbor (modules/lib/zcbor):
--- zcbor: initializing
Initialized empty Git repository in /Users/asakunotomohiro/zephyrproject/modules/lib/zcbor/.git/
--- zcbor: fetching, need revision 9b07780aca6fb21f82a241ba386ad9b379809337
remote: Enumerating objects: 5877, done.
remote: Counting objects: 100% (1651/1651), done.
remote: Compressing objects: 100% (406/406), done.
remote: Total 5877 (delta 1387), reused 1245 (delta 1245), pack-reused 4226 (from 2)
Receiving objects: 100% (5877/5877), 1.67 MiB | 8.95 MiB/s, done.
Resolving deltas: 100% (3560/3560), done.
From https://github.com/zephyrproject-rtos/zcbor
 * [new branch]      main              -> refs/west/main
 * [new branch]      release/0.6.1     -> refs/west/release/0.6.1
 * [new branch]      release/0.8.2     -> refs/west/release/0.8.2
 * [new tag]         0.1.0             -> 0.1.0
 * [new tag]         0.2.0             -> 0.2.0
 * [new tag]         0.3.0             -> 0.3.0
 * [new tag]         0.3.1             -> 0.3.1
 * [new tag]         0.4.0             -> 0.4.0
 * [new tag]         0.5.0             -> 0.5.0
 * [new tag]         0.5.1             -> 0.5.1
 * [new tag]         0.6.0             -> 0.6.0
 * [new tag]         0.8.0             -> 0.8.0
 * [new tag]         0.8.1             -> 0.8.1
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
Requirement already satisfied: PyYAML>=6.0 in ./.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 11)) (6.0.2)
Requirement already satisfied: pykwalify in ./.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 14)) (1.8.0)
Collecting canopen (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 17))
  Downloading canopen-2.4.1-py3-none-any.whl.metadata (7.0 kB)
Requirement already satisfied: packaging in ./.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 18)) (25.0)
Collecting patool>=2.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 19))
  Downloading patool-4.0.1-py2.py3-none-any.whl.metadata (4.5 kB)
Collecting psutil>=5.6.6 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 20))
  Downloading psutil-7.0.0-cp36-abi3-macosx_11_0_arm64.whl.metadata (22 kB)
Collecting pylink-square (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 21))
  Downloading pylink_square-1.6.0-py2.py3-none-any.whl.metadata (5.8 kB)
Collecting pyserial (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 22))
  Using cached pyserial-3.5-py2.py3-none-any.whl.metadata (1.6 kB)
Collecting requests>=2.32.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Downloading requests-2.32.4-py3-none-any.whl.metadata (4.9 kB)
Collecting semver (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 24))
  Downloading semver-3.0.4-py3-none-any.whl.metadata (6.8 kB)
Collecting tqdm>=4.67.1 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 25))
  Downloading tqdm-4.67.1-py3-none-any.whl.metadata (57 kB)
Collecting reuse (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading reuse-5.0.2.tar.gz (358 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting anytree (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 29))
  Downloading anytree-2.13.0-py3-none-any.whl.metadata (8.0 kB)
Collecting intelhex (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 32))
  Downloading intelhex-2.3.0-py2.py3-none-any.whl.metadata (2.7 kB)
Requirement already satisfied: west>=0.14.0 in ./.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 36)) (1.4.0)
Requirement already satisfied: colorama in ./.venv/lib/python3.13/site-packages (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 7)) (0.4.6)
Collecting ply>=3.10 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 10))
  Downloading ply-3.11-py2.py3-none-any.whl.metadata (844 bytes)
Collecting gcovr>=6.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 13))
  Downloading gcovr-8.3-py3-none-any.whl.metadata (10 kB)
Collecting coverage (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 14))
  Downloading coverage-7.10.3-cp313-cp313-macosx_11_0_arm64.whl.metadata (8.9 kB)
Collecting pytest (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 17))
  Downloading pytest-8.4.1-py3-none-any.whl.metadata (7.7 kB)
Collecting mypy (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 18))
  Downloading mypy-1.17.1-cp313-cp313-macosx_11_0_arm64.whl.metadata (2.2 kB)
Collecting junitparser>=3.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 21))
  Downloading junitparser-4.0.2-py3-none-any.whl.metadata (9.5 kB)
Collecting pyocd>=0.35.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading pyocd-0.38.0-py3-none-any.whl.metadata (11 kB)
Collecting tabulate (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 9))
  Downloading tabulate-0.9.0-py3-none-any.whl.metadata (34 kB)
Collecting natsort (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 10))
  Downloading natsort-8.4.0-py3-none-any.whl.metadata (21 kB)
Collecting cbor>=1.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 13))
  Downloading cbor-1.0.0.tar.gz (20 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting python-can>=4.3.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 19))
  Downloading python_can-4.6.0-py3-none-any.whl.metadata (8.7 kB)
Collecting spdx-tools (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Downloading spdx_tools-0.8.3-py3-none-any.whl.metadata (14 kB)
Collecting gitpython>=3.1.41 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 7))
  Downloading gitpython-3.1.45-py3-none-any.whl.metadata (13 kB)
Collecting gitlint (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Downloading gitlint-0.19.1-py3-none-any.whl.metadata (3.1 kB)
Collecting junit2html (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 13))
  Downloading junit2html-31.0.2-py3-none-any.whl.metadata (393 bytes)
Collecting lpc_checksum (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 16))
  Downloading lpc_checksum-3.0.0-py3-none-any.whl.metadata (2.5 kB)
Collecting spsdk==2.6.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading spsdk-2.6.0-py3-none-any.whl.metadata (68 kB)
Collecting Pillow>=10.3.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 22))
  Downloading pillow-11.3.0-cp313-cp313-macosx_11_0_arm64.whl.metadata (9.0 kB)
Collecting PyGithub (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 25))
  Downloading pygithub-2.7.0-py3-none-any.whl.metadata (3.9 kB)
Collecting graphviz (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 28))
  Downloading graphviz-0.21-py3-none-any.whl.metadata (12 kB)
Collecting clang-format>=15.0.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 5))
  Downloading clang_format-20.1.8-py2.py3-none-macosx_11_0_arm64.whl.metadata (4.7 kB)
Collecting lxml>=5.3.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 8))
  Downloading lxml-6.0.0-cp313-cp313-macosx_10_13_universal2.whl.metadata (6.6 kB)
Collecting pylint>=3 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Downloading pylint-3.3.8-py3-none-any.whl.metadata (12 kB)
Collecting python-magic (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 12))
  Downloading python_magic-0.4.27-py2.py3-none-any.whl.metadata (5.8 kB)
Collecting ruff==0.11.11 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 13))
  Downloading ruff-0.11.11-py3-none-macosx_11_0_arm64.whl.metadata (25 kB)
Collecting sphinx-lint (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 14))
  Downloading sphinx_lint-1.0.0-py3-none-any.whl.metadata (5.7 kB)
Collecting unidiff (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 15))
  Downloading unidiff-0.7.5-py2.py3-none-any.whl.metadata (4.6 kB)
Collecting vermin (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 16))
  Downloading vermin-1.6.0-py2.py3-none-any.whl.metadata (18 kB)
Collecting yamllint (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 17))
  Downloading yamllint-1.37.1-py3-none-any.whl.metadata (4.3 kB)
Collecting esptool>=5.0.2 (from -r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Downloading esptool-5.0.2.tar.gz (374 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting imgtool>=2.2.0 (from -r /Users/asakunotomohiro/zephyrproject/bootloader/mcuboot/zephyr/requirements.txt (line 2))
  Downloading imgtool-2.2.0-py3-none-any.whl.metadata (614 bytes)
Collecting grpcio-tools==1.68.0 (from -r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 1))
  Downloading grpcio_tools-1.68.0-cp313-cp313-macosx_10_13_universal2.whl.metadata (5.3 kB)
Collecting setuptools>=66.1.0 (from -r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 2))
  Using cached setuptools-80.9.0-py3-none-any.whl.metadata (6.6 kB)
Collecting asn1crypto<1.6,>=1.2 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading asn1crypto-1.5.1-py2.py3-none-any.whl.metadata (13 kB)
Collecting bincopy<20.2,>=17.14.5 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading bincopy-20.1.0-py3-none-any.whl.metadata (7.2 kB)
Collecting bitstring<4.4,>=3.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading bitstring-4.3.1-py3-none-any.whl.metadata (5.3 kB)
Collecting click-command-tree<1.3 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading click_command_tree-1.2.0-1-py3-none-any.whl.metadata (1.7 kB)
Collecting click-option-group<0.6,>=0.3.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading click_option_group-0.5.7-py3-none-any.whl.metadata (5.8 kB)
Collecting click!=8.1.4,<8.2,>=7.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading click-8.1.8-py3-none-any.whl.metadata (2.3 kB)
Collecting crcmod<1.8 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading crcmod-1.7.tar.gz (89 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting cryptography<44.1,>=42.0.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading cryptography-44.0.3-cp39-abi3-macosx_10_9_universal2.whl.metadata (5.7 kB)
Collecting deepmerge<2.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading deepmerge-2.0-py3-none-any.whl.metadata (3.5 kB)
Collecting fastjsonschema<2.22,>=2.15.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading fastjsonschema-2.21.1-py3-none-any.whl.metadata (2.2 kB)
Collecting filelock<3.18,>=3 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading filelock-3.17.0-py3-none-any.whl.metadata (2.9 kB)
Collecting hexdump<3.4 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading hexdump-3.3.zip (12 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting importlib-metadata<6.12 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading importlib_metadata-6.11.0-py3-none-any.whl.metadata (4.9 kB)
Collecting libusbsio<2.2,>=2.1.12 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading libusbsio-2.1.13-py3-none-any.whl.metadata (6.0 kB)
Collecting libuuu<1.6 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading libuuu-1.5.220-py3-none-any.whl.metadata (2.5 kB)
Collecting oscrypto<1.4 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading oscrypto-1.3.0-py2.py3-none-any.whl.metadata (15 kB)
Collecting packaging (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 18))
  Downloading packaging-24.2-py3-none-any.whl.metadata (3.2 kB)
Collecting platformdirs<4.4,>=3.9.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading platformdirs-4.3.8-py3-none-any.whl.metadata (12 kB)
Collecting prettytable<3.15,>=3.12 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading prettytable-3.14.0-py3-none-any.whl.metadata (30 kB)
Collecting pyasn1<0.7,>=0.6 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading pyasn1-0.6.1-py3-none-any.whl.metadata (8.4 kB)
Requirement already satisfied: ruamel.yaml<0.19,>=0.17 in ./.venv/lib/python3.13/site-packages (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19)) (0.18.14)
Collecting setuptools-scm<8.2 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading setuptools_scm-8.1.0-py3-none-any.whl.metadata (6.6 kB)
Collecting sly<0.6 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading sly-0.5-py3-none-any.whl.metadata (373 bytes)
Collecting spsdk-mcu-link<0.7,>=0.3.2 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading spsdk_mcu_link-0.6.5.tar.gz (165 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting spsdk-pyocd<0.4,>=0.2.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading spsdk_pyocd-0.3.2.tar.gz (8.2 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting typing-extensions<4.13 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading typing_extensions-4.12.2-py3-none-any.whl.metadata (3.0 kB)
Collecting x690<1.1,>=1.0 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading x690-1.0.0.post1-py3-none-any.whl.metadata (6.2 kB)
Collecting protobuf<6.0dev,>=5.26.1 (from grpcio-tools==1.68.0->-r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 1))
  Downloading protobuf-5.29.5-cp38-abi3-macosx_10_9_universal2.whl.metadata (592 bytes)
Collecting grpcio>=1.68.0 (from grpcio-tools==1.68.0->-r /Users/asakunotomohiro/zephyrproject/modules/lib/nanopb/extra/requirements.txt (line 1))
  Downloading grpcio-1.74.0-cp313-cp313-macosx_11_0_universal2.whl.metadata (3.8 kB)
Collecting charset_normalizer<4,>=2 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Downloading charset_normalizer-3.4.3-cp313-cp313-macosx_10_13_universal2.whl.metadata (36 kB)
Collecting idna<4,>=2.5 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Downloading idna-3.10-py3-none-any.whl.metadata (10 kB)
Collecting urllib3<3,>=1.21.1 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Downloading urllib3-2.5.0-py3-none-any.whl.metadata (6.5 kB)
Collecting certifi>=2017.4.17 (from requests>=2.32.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 23))
  Downloading certifi-2025.8.3-py3-none-any.whl.metadata (2.4 kB)
Collecting humanfriendly (from bincopy<20.2,>=17.14.5->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading humanfriendly-10.0-py2.py3-none-any.whl.metadata (9.2 kB)
Collecting argparse_addons>=0.4.0 (from bincopy<20.2,>=17.14.5->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading argparse_addons-0.12.0-py3-none-any.whl.metadata (2.8 kB)
Collecting bitarray<4.0,>=3.0.0 (from bitstring<4.4,>=3.1->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading bitarray-3.6.0-cp313-cp313-macosx_11_0_arm64.whl.metadata (35 kB)
Collecting cffi>=1.12 (from cryptography<44.1,>=42.0.0->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading cffi-1.17.1-cp313-cp313-macosx_11_0_arm64.whl.metadata (1.5 kB)
Collecting zipp>=0.5 (from importlib-metadata<6.12->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading zipp-3.23.0-py3-none-any.whl.metadata (3.6 kB)
Collecting wcwidth (from prettytable<3.15,>=3.12->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading wcwidth-0.2.13-py2.py3-none-any.whl.metadata (14 kB)
Requirement already satisfied: ruamel.yaml.clib>=0.2.7 in ./.venv/lib/python3.13/site-packages (from ruamel.yaml<0.19,>=0.17->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19)) (0.2.12)
Collecting wasmtime~=24.0.0 (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading wasmtime-24.0.0-py3-none-macosx_11_0_arm64.whl.metadata (7.4 kB)
Collecting pyusb~=1.2.1 (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading pyusb-1.2.1-py3-none-any.whl.metadata (2.2 kB)
Collecting hidapi~=0.14.0.post2 (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading hidapi-0.14.0.post4-cp313-cp313-macosx_11_0_arm64.whl.metadata (3.6 kB)
Collecting libusb_package (from spsdk-mcu-link<0.7,>=0.3.2->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading libusb_package-1.0.26.3-cp313-cp313-macosx_11_0_arm64.whl.metadata (6.2 kB)
Collecting pyocd>=0.35.0 (from -r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading pyocd-0.36.0-py3-none-any.whl.metadata (11 kB)
Collecting capstone<5.0,>=4.0 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading capstone-4.0.2.tar.gz (2.0 MB)
     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.0/2.0 MB 2.9 MB/s eta 0:00:00
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting cmsis-pack-manager<1.0,>=0.5.2 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading cmsis_pack_manager-0.6.0-py3-none-macosx_10_12_universal2.whl.metadata (3.6 kB)
Collecting importlib-resources (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading importlib_resources-6.5.2-py3-none-any.whl.metadata (3.9 kB)
Collecting intervaltree<4.0,>=3.0.2 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading intervaltree-3.1.0.tar.gz (32 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting lark<2.0,>=1.1.5 (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading lark-1.2.2-py3-none-any.whl.metadata (1.8 kB)
Requirement already satisfied: six<2.0,>=1.15.0 in ./.venv/lib/python3.13/site-packages (from pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6)) (1.17.0)
Collecting appdirs<2.0,>=1.4 (from cmsis-pack-manager<1.0,>=0.5.2->pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading appdirs-1.4.4-py2.py3-none-any.whl.metadata (9.0 kB)
Collecting sortedcontainers<3.0,>=2.0 (from intervaltree<4.0,>=3.0.2->pyocd>=0.35.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 6))
  Downloading sortedcontainers-2.4.0-py2.py3-none-any.whl.metadata (10 kB)
Collecting t61codec<2.0,>=1.0.1 (from x690<1.1,>=1.0->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading t61codec-1.0.1-py2.py3-none-any.whl.metadata (1.1 kB)
Requirement already satisfied: docopt>=0.6.2 in ./.venv/lib/python3.13/site-packages (from pykwalify->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 14)) (0.6.2)
Requirement already satisfied: python-dateutil>=2.8.0 in ./.venv/lib/python3.13/site-packages (from pykwalify->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 14)) (2.9.0.post0)
Collecting Jinja2>=3.0.0 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading jinja2-3.1.6-py3-none-any.whl.metadata (2.9 kB)
Collecting attrs>=21.3 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading attrs-25.3.0-py3-none-any.whl.metadata (10 kB)
Collecting binaryornot>=0.4.4 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading binaryornot-0.4.4-py2.py3-none-any.whl.metadata (6.0 kB)
Collecting boolean.py>=3.8 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading boolean_py-5.0-py3-none-any.whl.metadata (2.3 kB)
Collecting license-expression>=1.0 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading license_expression-30.4.4-py3-none-any.whl.metadata (11 kB)
Collecting python-debian!=0.1.45,!=0.1.46,!=0.1.47,>=0.1.34 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading python_debian-1.0.1-py3-none-any.whl.metadata (2.7 kB)
Collecting tomlkit>=0.8 (from reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading tomlkit-0.13.3-py3-none-any.whl.metadata (2.8 kB)
Collecting colorlog (from gcovr>=6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 13))
  Downloading colorlog-6.9.0-py3-none-any.whl.metadata (10 kB)
Collecting pygments>=2.13.0 (from gcovr>=6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 13))
  Downloading pygments-2.19.2-py3-none-any.whl.metadata (2.5 kB)
Collecting iniconfig>=1 (from pytest->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 17))
  Downloading iniconfig-2.1.0-py3-none-any.whl.metadata (2.7 kB)
Collecting pluggy<2,>=1.5 (from pytest->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 17))
  Downloading pluggy-1.6.0-py3-none-any.whl.metadata (4.8 kB)
Collecting mypy_extensions>=1.0.0 (from mypy->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 18))
  Downloading mypy_extensions-1.1.0-py3-none-any.whl.metadata (1.1 kB)
Collecting pathspec>=0.9.0 (from mypy->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-build-test.txt (line 18))
  Downloading pathspec-0.12.1-py3-none-any.whl.metadata (21 kB)
Collecting wrapt~=1.10 (from python-can>=4.3.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 19))
  Downloading wrapt-1.17.2-cp313-cp313-macosx_11_0_arm64.whl.metadata (6.4 kB)
Collecting xmltodict (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Downloading xmltodict-0.14.2-py2.py3-none-any.whl.metadata (8.0 kB)
Collecting rdflib (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Downloading rdflib-7.1.4-py3-none-any.whl.metadata (11 kB)
Collecting beartype (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Downloading beartype-0.21.0-py3-none-any.whl.metadata (33 kB)
Collecting uritools (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Downloading uritools-5.0.0-py3-none-any.whl.metadata (5.0 kB)
Collecting semantic-version (from spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Downloading semantic_version-2.10.0-py2.py3-none-any.whl.metadata (9.7 kB)
Collecting gitdb<5,>=4.0.1 (from gitpython>=3.1.41->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 7))
  Downloading gitdb-4.0.12-py3-none-any.whl.metadata (1.2 kB)
Collecting smmap<6,>=3.0.1 (from gitdb<5,>=4.0.1->gitpython>=3.1.41->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 7))
  Downloading smmap-5.0.2-py3-none-any.whl.metadata (4.3 kB)
Collecting gitlint-core==0.19.1 (from gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Downloading gitlint_core-0.19.1-py3-none-any.whl.metadata (3.5 kB)
Collecting arrow>=1 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Downloading arrow-1.3.0-py3-none-any.whl.metadata (7.5 kB)
Collecting sh>=1.13.0 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Downloading sh-2.2.2-py3-none-any.whl.metadata (3.7 kB)
Collecting arrow>=1 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Downloading arrow-1.2.3-py3-none-any.whl.metadata (6.9 kB)
Collecting click!=8.1.4,<8.2,>=7.1 (from spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading click-8.1.3-py3-none-any.whl.metadata (3.2 kB)
Collecting sh>=1.13.0 (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 10))
  Downloading sh-1.14.3.tar.gz (62 kB)
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting pynacl>=1.4.0 (from PyGithub->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 25))
  Downloading PyNaCl-1.5.0-cp36-abi3-macosx_10_10_universal2.whl.metadata (8.7 kB)
Collecting pyjwt>=2.4.0 (from pyjwt[crypto]>=2.4.0->PyGithub->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 25))
  Downloading PyJWT-2.10.1-py3-none-any.whl.metadata (4.0 kB)
Collecting astroid<=3.4.0.dev0,>=3.3.8 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Downloading astroid-3.3.11-py3-none-any.whl.metadata (4.4 kB)
Collecting dill>=0.3.6 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Downloading dill-0.4.0-py3-none-any.whl.metadata (10 kB)
Collecting isort!=5.13,<7,>=4.2.5 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Downloading isort-6.0.1-py3-none-any.whl.metadata (11 kB)
Collecting mccabe<0.8,>=0.6 (from pylint>=3->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 10))
  Downloading mccabe-0.7.0-py2.py3-none-any.whl.metadata (5.0 kB)
Collecting polib (from sphinx-lint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 14))
  Downloading polib-1.2.0-py2.py3-none-any.whl.metadata (15 kB)
Collecting regex (from sphinx-lint->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-compliance.txt (line 14))
  Downloading regex-2025.7.34-cp313-cp313-macosx_11_0_arm64.whl.metadata (40 kB)
Collecting reedsolo<1.8,>=1.5.3 (from esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Downloading reedsolo-1.7.0-py3-none-any.whl.metadata (23 kB)
Collecting rich_click (from esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Downloading rich_click-1.8.9-py3-none-any.whl.metadata (7.9 kB)
Collecting cbor2 (from imgtool>=2.2.0->-r /Users/asakunotomohiro/zephyrproject/bootloader/mcuboot/zephyr/requirements.txt (line 2))
  Downloading cbor2-5.6.5-cp313-cp313-macosx_11_0_arm64.whl.metadata (6.0 kB)
Collecting chardet>=3.0.2 (from binaryornot>=0.4.4->reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading chardet-5.2.0-py3-none-any.whl.metadata (3.4 kB)
Collecting pycparser (from cffi>=1.12->cryptography<44.1,>=42.0.0->spsdk==2.6.0->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-extras.txt (line 19))
  Downloading pycparser-2.22-py3-none-any.whl.metadata (943 bytes)
Collecting MarkupSafe>=2.0 (from Jinja2>=3.0.0->reuse->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-base.txt (line 26))
  Downloading MarkupSafe-3.0.2-cp313-cp313-macosx_11_0_arm64.whl.metadata (4.0 kB)
Collecting pyparsing<4,>=2.1.0 (from rdflib->spdx-tools->-r /Users/asakunotomohiro/zephyrproject/zephyr/scripts/requirements-run-test.txt (line 22))
  Downloading pyparsing-3.2.3-py3-none-any.whl.metadata (5.0 kB)
Collecting rich>=10.7 (from rich_click->esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Downloading rich-14.1.0-py3-none-any.whl.metadata (18 kB)
Collecting markdown-it-py>=2.2.0 (from rich>=10.7->rich_click->esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Downloading markdown_it_py-4.0.0-py3-none-any.whl.metadata (7.3 kB)
Collecting mdurl~=0.1 (from markdown-it-py>=2.2.0->rich>=10.7->rich_click->esptool>=5.0.2->-r /Users/asakunotomohiro/zephyrproject/modules/hal/espressif/zephyr/requirements.txt (line 1))
  Downloading mdurl-0.1.2-py3-none-any.whl.metadata (1.6 kB)
Downloading spsdk-2.6.0-py3-none-any.whl (2.0 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.0/2.0 MB 2.9 MB/s eta 0:00:00
Downloading ruff-0.11.11-py3-none-macosx_11_0_arm64.whl (10.4 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 10.4/10.4 MB 8.2 MB/s eta 0:00:00
Downloading grpcio_tools-1.68.0-cp313-cp313-macosx_10_13_universal2.whl (5.6 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 5.6/5.6 MB 2.3 MB/s eta 0:00:00
Downloading packaging-24.2-py3-none-any.whl (65 kB)
Using cached pyserial-3.5-py2.py3-none-any.whl (90 kB)
Downloading requests-2.32.4-py3-none-any.whl (64 kB)
Downloading asn1crypto-1.5.1-py2.py3-none-any.whl (105 kB)
Downloading bincopy-20.1.0-py3-none-any.whl (18 kB)
Downloading bitstring-4.3.1-py3-none-any.whl (71 kB)
Downloading bitarray-3.6.0-cp313-cp313-macosx_11_0_arm64.whl (140 kB)
Downloading charset_normalizer-3.4.3-cp313-cp313-macosx_10_13_universal2.whl (205 kB)
Downloading click_command_tree-1.2.0-1-py3-none-any.whl (3.8 kB)
Downloading click_option_group-0.5.7-py3-none-any.whl (11 kB)
Downloading cryptography-44.0.3-cp39-abi3-macosx_10_9_universal2.whl (6.7 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 6.7/6.7 MB 6.1 MB/s eta 0:00:00
Downloading deepmerge-2.0-py3-none-any.whl (13 kB)
Downloading fastjsonschema-2.21.1-py3-none-any.whl (23 kB)
Downloading filelock-3.17.0-py3-none-any.whl (16 kB)
Downloading idna-3.10-py3-none-any.whl (70 kB)
Downloading importlib_metadata-6.11.0-py3-none-any.whl (23 kB)
Downloading libusbsio-2.1.13-py3-none-any.whl (247 kB)
Downloading libuuu-1.5.220-py3-none-any.whl (18.4 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 18.4/18.4 MB 14.6 MB/s eta 0:00:00
Downloading oscrypto-1.3.0-py2.py3-none-any.whl (194 kB)
Downloading platformdirs-4.3.8-py3-none-any.whl (18 kB)
Downloading prettytable-3.14.0-py3-none-any.whl (31 kB)
Downloading protobuf-5.29.5-cp38-abi3-macosx_10_9_universal2.whl (418 kB)
Downloading pyasn1-0.6.1-py3-none-any.whl (83 kB)
Downloading setuptools_scm-8.1.0-py3-none-any.whl (43 kB)
Downloading sly-0.5-py3-none-any.whl (28 kB)
Downloading hidapi-0.14.0.post4-cp313-cp313-macosx_11_0_arm64.whl (68 kB)
Downloading pyusb-1.2.1-py3-none-any.whl (58 kB)
Downloading pyocd-0.36.0-py3-none-any.whl (14.0 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 14.0/14.0 MB 7.6 MB/s eta 0:00:00
Downloading pyelftools-0.32-py3-none-any.whl (188 kB)
Downloading pylink_square-1.6.0-py2.py3-none-any.whl (85 kB)
Downloading intelhex-2.3.0-py2.py3-none-any.whl (50 kB)
Downloading natsort-8.4.0-py3-none-any.whl (38 kB)
Downloading cmsis_pack_manager-0.6.0-py3-none-macosx_10_12_universal2.whl (4.1 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 4.1/4.1 MB 4.0 MB/s eta 0:00:00
Downloading appdirs-1.4.4-py2.py3-none-any.whl (9.6 kB)
Downloading lark-1.2.2-py3-none-any.whl (111 kB)
Downloading libusb_package-1.0.26.3-cp313-cp313-macosx_11_0_arm64.whl (59 kB)
Downloading sortedcontainers-2.4.0-py2.py3-none-any.whl (29 kB)
Downloading typing_extensions-4.12.2-py3-none-any.whl (37 kB)
Downloading urllib3-2.5.0-py3-none-any.whl (129 kB)
Downloading wasmtime-24.0.0-py3-none-macosx_11_0_arm64.whl (5.2 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 5.2/5.2 MB 3.6 MB/s eta 0:00:00
Downloading x690-1.0.0.post1-py3-none-any.whl (29 kB)
Downloading t61codec-1.0.1-py2.py3-none-any.whl (6.0 kB)
Downloading canopen-2.4.1-py3-none-any.whl (67 kB)
Downloading patool-4.0.1-py2.py3-none-any.whl (86 kB)
Downloading psutil-7.0.0-cp36-abi3-macosx_11_0_arm64.whl (239 kB)
Downloading semver-3.0.4-py3-none-any.whl (17 kB)
Downloading tqdm-4.67.1-py3-none-any.whl (78 kB)
Downloading anytree-2.13.0-py3-none-any.whl (45 kB)
Downloading ply-3.11-py2.py3-none-any.whl (49 kB)
Downloading gcovr-8.3-py3-none-any.whl (224 kB)
Downloading coverage-7.10.3-cp313-cp313-macosx_11_0_arm64.whl (216 kB)
Downloading pytest-8.4.1-py3-none-any.whl (365 kB)
Downloading pluggy-1.6.0-py3-none-any.whl (20 kB)
Downloading mypy-1.17.1-cp313-cp313-macosx_11_0_arm64.whl (10.1 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 10.1/10.1 MB 2.3 MB/s eta 0:00:00
Downloading junitparser-4.0.2-py3-none-any.whl (14 kB)
Downloading tabulate-0.9.0-py3-none-any.whl (35 kB)
Downloading python_can-4.6.0-py3-none-any.whl (276 kB)
Downloading wrapt-1.17.2-cp313-cp313-macosx_11_0_arm64.whl (38 kB)
Downloading spdx_tools-0.8.3-py3-none-any.whl (285 kB)
Downloading gitpython-3.1.45-py3-none-any.whl (208 kB)
Downloading gitdb-4.0.12-py3-none-any.whl (62 kB)
Downloading smmap-5.0.2-py3-none-any.whl (24 kB)
Downloading gitlint-0.19.1-py3-none-any.whl (2.6 kB)
Downloading gitlint_core-0.19.1-py3-none-any.whl (44 kB)
Downloading click-8.1.3-py3-none-any.whl (96 kB)
Downloading arrow-1.2.3-py3-none-any.whl (66 kB)
Downloading junit2html-31.0.2-py3-none-any.whl (17 kB)
Downloading lpc_checksum-3.0.0-py3-none-any.whl (5.1 kB)
Downloading pillow-11.3.0-cp313-cp313-macosx_11_0_arm64.whl (4.7 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 4.7/4.7 MB 1.4 MB/s eta 0:00:00
Downloading pygithub-2.7.0-py3-none-any.whl (416 kB)
Downloading graphviz-0.21-py3-none-any.whl (47 kB)
Downloading clang_format-20.1.8-py2.py3-none-macosx_11_0_arm64.whl (1.4 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.4/1.4 MB 1.4 MB/s eta 0:00:00
Downloading lxml-6.0.0-cp313-cp313-macosx_10_13_universal2.whl (8.4 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 8.4/8.4 MB 1.2 MB/s eta 0:00:00
Downloading pylint-3.3.8-py3-none-any.whl (523 kB)
Downloading astroid-3.3.11-py3-none-any.whl (275 kB)
Downloading isort-6.0.1-py3-none-any.whl (94 kB)
Downloading mccabe-0.7.0-py2.py3-none-any.whl (7.3 kB)
Downloading python_magic-0.4.27-py2.py3-none-any.whl (13 kB)
Downloading sphinx_lint-1.0.0-py3-none-any.whl (20 kB)
Downloading unidiff-0.7.5-py2.py3-none-any.whl (14 kB)
Downloading vermin-1.6.0-py2.py3-none-any.whl (90 kB)
Downloading yamllint-1.37.1-py3-none-any.whl (68 kB)
Downloading reedsolo-1.7.0-py3-none-any.whl (32 kB)
Downloading imgtool-2.2.0-py3-none-any.whl (38 kB)
Using cached setuptools-80.9.0-py3-none-any.whl (1.2 MB)
Downloading argparse_addons-0.12.0-py3-none-any.whl (3.3 kB)
Downloading attrs-25.3.0-py3-none-any.whl (63 kB)
Downloading binaryornot-0.4.4-py2.py3-none-any.whl (9.0 kB)
Downloading boolean_py-5.0-py3-none-any.whl (26 kB)
Downloading certifi-2025.8.3-py3-none-any.whl (161 kB)
Downloading cffi-1.17.1-cp313-cp313-macosx_11_0_arm64.whl (178 kB)
Downloading chardet-5.2.0-py3-none-any.whl (199 kB)
Downloading dill-0.4.0-py3-none-any.whl (119 kB)
Downloading grpcio-1.74.0-cp313-cp313-macosx_11_0_universal2.whl (11.0 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 11.0/11.0 MB 1.3 MB/s eta 0:00:00
Downloading importlib_resources-6.5.2-py3-none-any.whl (37 kB)
Downloading iniconfig-2.1.0-py3-none-any.whl (6.0 kB)
Downloading jinja2-3.1.6-py3-none-any.whl (134 kB)
Downloading license_expression-30.4.4-py3-none-any.whl (120 kB)
Downloading MarkupSafe-3.0.2-cp313-cp313-macosx_11_0_arm64.whl (12 kB)
Downloading mypy_extensions-1.1.0-py3-none-any.whl (5.0 kB)
Downloading pathspec-0.12.1-py3-none-any.whl (31 kB)
Downloading pygments-2.19.2-py3-none-any.whl (1.2 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.2/1.2 MB 1.9 MB/s eta 0:00:00
Downloading PyJWT-2.10.1-py3-none-any.whl (22 kB)
Downloading PyNaCl-1.5.0-cp36-abi3-macosx_10_10_universal2.whl (349 kB)
Downloading python_debian-1.0.1-py3-none-any.whl (137 kB)
Downloading tomlkit-0.13.3-py3-none-any.whl (38 kB)
Downloading zipp-3.23.0-py3-none-any.whl (10 kB)
Downloading beartype-0.21.0-py3-none-any.whl (1.2 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.2/1.2 MB 1.1 MB/s eta 0:00:00
Downloading cbor2-5.6.5-cp313-cp313-macosx_11_0_arm64.whl (67 kB)
Downloading colorlog-6.9.0-py3-none-any.whl (11 kB)
Downloading humanfriendly-10.0-py2.py3-none-any.whl (86 kB)
Downloading polib-1.2.0-py2.py3-none-any.whl (20 kB)
Downloading pycparser-2.22-py3-none-any.whl (117 kB)
Downloading rdflib-7.1.4-py3-none-any.whl (565 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 565.1/565.1 kB 1.8 MB/s eta 0:00:00
Downloading pyparsing-3.2.3-py3-none-any.whl (111 kB)
Downloading regex-2025.7.34-cp313-cp313-macosx_11_0_arm64.whl (285 kB)
Downloading rich_click-1.8.9-py3-none-any.whl (36 kB)
Downloading rich-14.1.0-py3-none-any.whl (243 kB)
Downloading markdown_it_py-4.0.0-py3-none-any.whl (87 kB)
Downloading mdurl-0.1.2-py3-none-any.whl (10.0 kB)
Downloading semantic_version-2.10.0-py2.py3-none-any.whl (15 kB)
Downloading uritools-5.0.0-py3-none-any.whl (10 kB)
Downloading wcwidth-0.2.13-py2.py3-none-any.whl (34 kB)
Downloading xmltodict-0.14.2-py2.py3-none-any.whl (10.0 kB)
Building wheels for collected packages: crcmod, hexdump, spsdk-mcu-link, spsdk-pyocd, capstone, intervaltree, reuse, cbor, sh, esptool
  Building wheel for crcmod (pyproject.toml) ... done
  Created wheel for crcmod: filename=crcmod-1.7-cp313-cp313-macosx_15_0_arm64.whl size=22191 sha256=913590ac694ed6b46e2cb272b9d1e16677c1bb4474f267788e02aa5e0f230969
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/c5/b4/7d/51d3485a8022501c7f7dba78b6c945088ff93d40142c9a96f4
  Building wheel for hexdump (pyproject.toml) ... done
  Created wheel for hexdump: filename=hexdump-3.3-py3-none-any.whl size=8932 sha256=ef73794c244280290e98436b4a0976d6e3f5597912bee4096f97f2211f7b8565
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/81/1e/a4/a5d574c8c252ae76a079e54c46bc368f905107f0877ec4c437
  Building wheel for spsdk-mcu-link (pyproject.toml) ... done
  Created wheel for spsdk-mcu-link: filename=spsdk_mcu_link-0.6.5-py3-none-any.whl size=169582 sha256=5b9676e03b8f69141dea62858dc1e8b7925ac0131a9ab2ca00152ce6a3fd4cd2
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/f4/bf/0f/74970b1c7679e73e336e1d68d0ef9f3cd4687e9f04d4c8978f
  Building wheel for spsdk-pyocd (pyproject.toml) ... done
  Created wheel for spsdk-pyocd: filename=spsdk_pyocd-0.3.2-py3-none-any.whl size=7432 sha256=fc96c7f53bfad9bd25385ba6f2801d61a5624f50d0e6d80c63cac92991a2f275
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/60/20/74/74f280087e39fed4277d458a173624d54f834f7d9b8d1a6c1f
  Building wheel for capstone (pyproject.toml) ... done
  Created wheel for capstone: filename=capstone-4.0.2-py3-none-macosx_15_0_arm64.whl size=1775828 sha256=375d2b1a11872e06c0be0ca9b1c14d7693df93b49041246c0b9f89fa61cd7e5e
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/74/2b/b8/bb9e7a62335715baa88eb260270af4a04666ce32b5a9b8c822
  Building wheel for intervaltree (pyproject.toml) ... done
  Created wheel for intervaltree: filename=intervaltree-3.1.0-py2.py3-none-any.whl size=26190 sha256=48feb85644c14b6915e3c6682c4d637e11a59e29ff088fac1c7baee26fccddcd
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/a7/d2/99/50f53015b573c9b65ff643d7f213fc7784dad87976e79cf02c
  Building wheel for reuse (pyproject.toml) ... done
  Created wheel for reuse: filename=reuse-5.0.2-cp313-cp313-macosx_15_0_arm64.whl size=183991 sha256=a7a85375d90794f82a2d04241429de84051a4cb059665219cf95ab99d9b629e5
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/b9/ab/27/7fed9fe3743416627e60f9feab4ba8c678851186dbb81789cf
  Building wheel for cbor (pyproject.toml) ... done
  Created wheel for cbor: filename=cbor-1.0.0-cp313-cp313-macosx_15_0_arm64.whl size=20375 sha256=920e4231b983bee56b418d110a9fd68c812fbd6cf42cb0661cce95a38e49ba5a
  Stored in directory: /Users/asakunotomohiro/Library/Caches/pip/wheels/03/01/db/836b80476f4d5f634a40b15f4121e7b095a028bd0fdc95c319
  Building wheel for sh (pyproject.toml) ... done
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
