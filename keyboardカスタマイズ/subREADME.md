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
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/python-tk/3.13/manifests/3.13.5
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/ccache/manifests/4.11.3_1
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/qemu/manifests/10.0.3
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/dtc/manifests/1.7.2
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/libmagic/manifests/5.46
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/wget/manifests/1.25.0
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/open-ocd/manifests/0.12.0_1
###################################################################################################################### 100.0%
==> Fetching cmake
==> Downloading https://ghcr.io/v2/homebrew/core/cmake/blobs/sha256:bb2ee3355e256efa31d82a907265e646d0d48c49cae5b2edd3b578b55
###################################################################################################################### 100.0%
==> Fetching ninja
==> Downloading https://ghcr.io/v2/homebrew/core/ninja/blobs/sha256:873e06703ff0d22140b1683b6272b65a57a3e87b506b7904ad82b6018
###################################################################################################################### 100.0%
==> Fetching dependencies for python-tk@3.13: libtommath and tcl-tk
==> Downloading https://ghcr.io/v2/homebrew/core/libtommath/manifests/1.3.0
###################################################################################################################### 100.0%
==> Fetching libtommath
==> Downloading https://ghcr.io/v2/homebrew/core/libtommath/blobs/sha256:180de0f47bf4ce7ec3a513db509d368e148b42e50cf310666bf9
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/tcl-tk/manifests/9.0.2-1
###################################################################################################################### 100.0%
==> Fetching tcl-tk
==> Downloading https://ghcr.io/v2/homebrew/core/tcl-tk/blobs/sha256:d3ad9d348307b2cbee9008df4f402f52e97e3fd77b67dc790a0f4137
###################################################################################################################### 100.0%
==> Fetching python-tk@3.13
==> Downloading https://ghcr.io/v2/homebrew/core/python-tk/3.13/blobs/sha256:83547b1424b6a70e116cb761800b4502898ea8be846d3ef8
###################################################################################################################### 100.0%
==> Fetching dependencies for ccache: blake3, fmt, hiredis and xxhash
==> Downloading https://ghcr.io/v2/homebrew/core/blake3/manifests/1.8.2
###################################################################################################################### 100.0%
==> Fetching blake3
==> Downloading https://ghcr.io/v2/homebrew/core/blake3/blobs/sha256:601904a1b1f08581bc60847875b444ccd2c23f11aa68acb8d635ae57
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/fmt/manifests/11.2.0
###################################################################################################################### 100.0%
==> Fetching fmt
==> Downloading https://ghcr.io/v2/homebrew/core/fmt/blobs/sha256:2993c31d6b043978465fb9c81571acb7742b064e7da1757d894cde11d38
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/hiredis/manifests/1.3.0
###################################################################################################################### 100.0%
==> Fetching hiredis
==> Downloading https://ghcr.io/v2/homebrew/core/hiredis/blobs/sha256:d3bb6a7fd40584c74321d404d0c459f11e3d612c329a5f95367c372
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/xxhash/manifests/0.8.3
###################################################################################################################### 100.0%
==> Fetching xxhash
==> Downloading https://ghcr.io/v2/homebrew/core/xxhash/blobs/sha256:89bd0369c7033c364428cf03daad6f58ca5e5defd8dc585b8f0bc6a1
###################################################################################################################### 100.0%
==> Fetching ccache
==> Downloading https://ghcr.io/v2/homebrew/core/ccache/blobs/sha256:e99e59f16c682d93fe0b9b5c7681cdce749f0b90291108fa74edcad5
###################################################################################################################### 100.0%
==> Fetching dependencies for qemu: gettext, capstone, dtc, unbound, gnutls, libpng, libslirp, libssh, ncurses, pixman, snappy and vde
==> Downloading https://ghcr.io/v2/homebrew/core/gettext/manifests/0.26
###################################################################################################################### 100.0%
==> Fetching gettext
==> Downloading https://ghcr.io/v2/homebrew/core/gettext/blobs/sha256:b25ac1e62443f8f79eadc3dadf6d3af954d4cbc33a0577fc626aa0c
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/capstone/manifests/5.0.6
###################################################################################################################### 100.0%
==> Fetching capstone
==> Downloading https://ghcr.io/v2/homebrew/core/capstone/blobs/sha256:eb410c79448b4cb73f7b34ad6fd733d60c493d0f884be84ec40cef
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/dtc/manifests/1.7.2
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/ed84da36a88c21945d4e425f140280305e493c750a27bc01887a737260f06105--dtc-1.7.2.bottle_manifest.json
==> Fetching dtc
==> Downloading https://ghcr.io/v2/homebrew/core/dtc/blobs/sha256:4b99efbc9d6522d1237038a22fc3417fa282d979e94db58a783a4b0ef93
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/unbound/manifests/1.23.1
###################################################################################################################### 100.0%
==> Fetching unbound
==> Downloading https://ghcr.io/v2/homebrew/core/unbound/blobs/sha256:e11348122c286c37c6264313f202dc3775c26ed15f657dc22846dcb
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/gnutls/manifests/3.8.10
###################################################################################################################### 100.0%
==> Fetching gnutls
==> Downloading https://ghcr.io/v2/homebrew/core/gnutls/blobs/sha256:62b817f56075b97caddec5777728d0851de6d126a12458914e4a90f6
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/libpng/manifests/1.6.50
###################################################################################################################### 100.0%
==> Fetching libpng
==> Downloading https://ghcr.io/v2/homebrew/core/libpng/blobs/sha256:0e84944536d6bf2c7cfd393a4576acf5c0ced03992d156685a7f83c7
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/libslirp/manifests/4.9.1
###################################################################################################################### 100.0%
==> Fetching libslirp
==> Downloading https://ghcr.io/v2/homebrew/core/libslirp/blobs/sha256:12a9e671b10f09a59a51c9eb9010baa5d5a787f8404ff7a3ed7094
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/libssh/manifests/0.11.2
###################################################################################################################### 100.0%
==> Fetching libssh
==> Downloading https://ghcr.io/v2/homebrew/core/libssh/blobs/sha256:8f9af47712038dc23da1618d4a90e73e39f167bbc971a77b1c838445
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/ncurses/manifests/6.5
###################################################################################################################### 100.0%
==> Fetching ncurses
==> Downloading https://ghcr.io/v2/homebrew/core/ncurses/blobs/sha256:4a529cb864994c26766c55ae8e506297523b36319e0f5f5af0faf82
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/pixman/manifests/0.46.4
###################################################################################################################### 100.0%
==> Fetching pixman
==> Downloading https://ghcr.io/v2/homebrew/core/pixman/blobs/sha256:47c77f5ccc98501480075a102c991846fe45743d10aa6ae9618b0e1c
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/snappy/manifests/1.2.2
###################################################################################################################### 100.0%
==> Fetching snappy
==> Downloading https://ghcr.io/v2/homebrew/core/snappy/blobs/sha256:326d8c9a73e0990a43fefe96d2e29355fcd6f42906710017bd1a3baf
###################################################################################################################### 100.0%
==> Downloading https://ghcr.io/v2/homebrew/core/vde/manifests/2.3.3
###################################################################################################################### 100.0%
==> Fetching vde
==> Downloading https://ghcr.io/v2/homebrew/core/vde/blobs/sha256:1e3ffe05a0f354b3909f74d3374fc036156c438147f5ac8dd34a8f74707
###################################################################################################################### 100.0%
==> Fetching qemu
==> Downloading https://ghcr.io/v2/homebrew/core/qemu/blobs/sha256:96b93973c0525c02ec320fd8eb68e025df78e163a61a123cccc0e36fb6
###################################################################################################################### 100.0%
==> Fetching libmagic
==> Downloading https://ghcr.io/v2/homebrew/core/libmagic/blobs/sha256:72bb18819cf63d14cdc3c830d586bd93e542f5cf2cdbbc579bfcd5
###################################################################################################################### 100.0%
==> Fetching wget
==> Downloading https://ghcr.io/v2/homebrew/core/wget/blobs/sha256:a93dd95c5d63036e026b526e000d33fae7fb44d9a8fda5afc89bff1124
###################################################################################################################### 100.0%
==> Fetching open-ocd
==> Downloading https://ghcr.io/v2/homebrew/core/open-ocd/blobs/sha256:68476caa858a611c3026458d2d00620c5b9eddcdcf63f6d36e06ca
###################################################################################################################### 100.0%
==> Pouring cmake--4.1.0.arm64_sequoia.bottle.tar.gz
==> Caveats
To install the CMake documentation, run:
  brew install cmake-docs
==> Summary
🍺  /opt/homebrew/Cellar/cmake/4.1.0: 3,913 files, 58.6MB
==> Running `brew cleanup cmake`...
Disable this behaviour by setting `HOMEBREW_NO_INSTALL_CLEANUP=1`.
Hide these hints with `HOMEBREW_NO_ENV_HINTS=1` (see `man brew`).
==> Pouring ninja--1.13.1.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/ninja/1.13.1: 10 files, 439.7KB
==> Running `brew cleanup ninja`...
==> Installing dependencies for python-tk@3.13: libtommath and tcl-tk
==> Installing python-tk@3.13 dependency: libtommath
==> Downloading https://ghcr.io/v2/homebrew/core/libtommath/manifests/1.3.0
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/ef0348de57a0a05db93896c0262f3ca870cb09716b9ece7572affab5e7e52423--libtommath-1.3.0.bottle_manifest.json
==> Pouring libtommath--1.3.0.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libtommath/1.3.0: 12 files, 530.6KB
==> Installing python-tk@3.13 dependency: tcl-tk
==> Downloading https://ghcr.io/v2/homebrew/core/tcl-tk/manifests/9.0.2-1
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/b0ce47aefec3fd44267564e91c062f7927484013add3b4a5c0a8867696afd355--tcl-tk-9.0.2-1.bottle_manifest.json
==> Pouring tcl-tk--9.0.2.arm64_sequoia.bottle.1.tar.gz
🍺  /opt/homebrew/Cellar/tcl-tk/9.0.2: 3,157 files, 38.1MB
==> Installing python-tk@3.13
==> Pouring python-tk@3.13--3.13.5.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/python-tk@3.13/3.13.5: 6 files, 160.9KB
==> Running `brew cleanup python-tk@3.13`...
==> Installing dependencies for ccache: blake3, fmt, hiredis and xxhash
==> Installing ccache dependency: blake3
==> Downloading https://ghcr.io/v2/homebrew/core/blake3/manifests/1.8.2
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/fd8aa2201dffd4a0db6644c9eff70b8c0d1a0a643ed362fc54f77d3a80fd3478--blake3-1.8.2.bottle_manifest.json
==> Pouring blake3--1.8.2.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/blake3/1.8.2: 13 files, 94.8KB
==> Installing ccache dependency: fmt
==> Downloading https://ghcr.io/v2/homebrew/core/fmt/manifests/11.2.0
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/b2b745c1a4876928bc7e18761de1d83662c2e4a5ac992f8f059579850db6fb36--fmt-11.2.0.bottle_manifest.json
==> Pouring fmt--11.2.0.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/fmt/11.2.0: 29 files, 1MB
==> Installing ccache dependency: hiredis
==> Downloading https://ghcr.io/v2/homebrew/core/hiredis/manifests/1.3.0
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/3b794b72d22c70fbaa25fdada9fa1613da0c754151bdbd9118fb9008b989a1c8--hiredis-1.3.0.bottle_manifest.json
==> Pouring hiredis--1.3.0.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/hiredis/1.3.0: 53 files, 476KB
==> Installing ccache dependency: xxhash
==> Downloading https://ghcr.io/v2/homebrew/core/xxhash/manifests/0.8.3
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/50d7a45c8aca7a38ebe38c4b8fb63fa7404dc4c360092f1e301c275fcc585cf0--xxhash-0.8.3.bottle_manifest.json
==> Pouring xxhash--0.8.3.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/xxhash/0.8.3: 28 files, 544.0KB
==> Installing ccache
==> Pouring ccache--4.11.3_1.arm64_sequoia.bottle.tar.gz
==> Caveats
To install symlinks for compilers that will automatically use
ccache, prepend this directory to your PATH:
  /opt/homebrew/opt/ccache/libexec

If this is an upgrade and you have previously added the symlinks to
your PATH, you may need to modify it to the path specified above so
it points to the current version.

NOTE: ccache can prevent some software from compiling.
ALSO NOTE: The brew command, by design, will never use ccache.
==> Summary
🍺  /opt/homebrew/Cellar/ccache/4.11.3_1: 85 files, 1.4MB
==> Running `brew cleanup ccache`...
==> Installing dependencies for qemu: gettext, capstone, dtc, unbound, gnutls, libpng, libslirp, libssh, ncurses, pixman, snappy and vde
==> Installing qemu dependency: gettext
==> Downloading https://ghcr.io/v2/homebrew/core/gettext/manifests/0.26
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/d28158ffec04fae757cdbeb46750e8e2ed43b7b17ada49d72a5bda2cff4cd6ed--gettext-0.26.bottle_manifest.json
==> Pouring gettext--0.26.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/gettext/0.26: 2,428 files, 28.2MB
==> Installing qemu dependency: capstone
==> Downloading https://ghcr.io/v2/homebrew/core/capstone/manifests/5.0.6
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/e37f1aeaac48c7927bf63b0f77f747803f569a0d7001d01cc360d43059a32b53--capstone-5.0.6.bottle_manifest.json
==> Pouring capstone--5.0.6.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/capstone/5.0.6: 31 files, 22.4MB
==> Installing qemu dependency: dtc
==> Downloading https://ghcr.io/v2/homebrew/core/dtc/manifests/1.7.2
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/ed84da36a88c21945d4e425f140280305e493c750a27bc01887a737260f06105--dtc-1.7.2.bottle_manifest.json
==> Pouring dtc--1.7.2.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/dtc/1.7.2: 19 files, 627KB
==> Installing qemu dependency: unbound
==> Downloading https://ghcr.io/v2/homebrew/core/unbound/manifests/1.23.1
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/eb9c80f241ee2769d09d033722855010c47e89366271236c043bdf4ce27b87e6--unbound-1.23.1.bottle_manifest.json
==> Pouring unbound--1.23.1.arm64_sequoia.bottle.tar.gz
==> Downloading https://formulae.brew.sh/api/formula.jws.json
🍺  /opt/homebrew/Cellar/unbound/1.23.1: 59 files, 6.2MB
==> Installing qemu dependency: gnutls
==> Downloading https://ghcr.io/v2/homebrew/core/gnutls/manifests/3.8.10
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/c898467b88b87dd70e27cf5320bf2eac03bb12867d2741112463128d3af1f639--gnutls-3.8.10.bottle_manifest.json
==> Pouring gnutls--3.8.10.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/gnutls/3.8.10: 1,296 files, 11.5MB
==> Installing qemu dependency: libpng
==> Downloading https://ghcr.io/v2/homebrew/core/libpng/manifests/1.6.50
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/2f04a12c6ccd384325ef3d025d3e5e42fe9cfc1e07c01cd9dd48ad9b57affc4b--libpng-1.6.50.bottle_manifest.json
==> Pouring libpng--1.6.50.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libpng/1.6.50: 28 files, 1.3MB
==> Installing qemu dependency: libslirp
==> Downloading https://ghcr.io/v2/homebrew/core/libslirp/manifests/4.9.1
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/26c6da5c12d5f11ca5b8e2bb40dce3760c180c0e64c5bb6fb4ba4f31ad3c8e63--libslirp-4.9.1.bottle_manifest.json
==> Pouring libslirp--4.9.1.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libslirp/4.9.1: 12 files, 431.6KB
==> Installing qemu dependency: libssh
==> Downloading https://ghcr.io/v2/homebrew/core/libssh/manifests/0.11.2
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/a33d28fa74a9f8f84cf3be90fbe018cd47f2a170a0c6670b79fae9b3308de923--libssh-0.11.2.bottle_manifest.json
==> Pouring libssh--0.11.2.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libssh/0.11.2: 25 files, 1.5MB
==> Installing qemu dependency: ncurses
==> Downloading https://ghcr.io/v2/homebrew/core/ncurses/manifests/6.5
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/b2f8ce4e08b15832435170efd265346225ee388d5baab3d5c50e3a77c5673b5a--ncurses-6.5.bottle_manifest.json
==> Pouring ncurses--6.5.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/ncurses/6.5: 4,052 files, 9.9MB
==> Installing qemu dependency: pixman
==> Downloading https://ghcr.io/v2/homebrew/core/pixman/manifests/0.46.4
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/46f8ebb55ee93ac9c441b90114c800d1281ac1ac5e72933697bf6f3df5b42cfd--pixman-0.46.4.bottle_manifest.json
==> Pouring pixman--0.46.4.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/pixman/0.46.4: 10 files, 688KB
==> Installing qemu dependency: snappy
==> Downloading https://ghcr.io/v2/homebrew/core/snappy/manifests/1.2.2
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/df557ce14572532f881fab983b2733f9309e751f8eb27fed71262a67f828c09d--snappy-1.2.2.bottle_manifest.json
==> Pouring snappy--1.2.2.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/snappy/1.2.2: 19 files, 174.2KB
==> Installing qemu dependency: vde
==> Downloading https://ghcr.io/v2/homebrew/core/vde/manifests/2.3.3
Already downloaded: /Users/asakunotomohiro/Library/Caches/Homebrew/downloads/4e9503141162571c2cd21e89a9e61f524a7403ffe5ffe269f4a39ce5aef9f210--vde-2.3.3.bottle_manifest.json
==> Pouring vde--2.3.3.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/vde/2.3.3: 67 files, 1.3MB
==> Installing qemu
==> Pouring qemu--10.0.3.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/qemu/10.0.3: 169 files, 681.8MB
==> Running `brew cleanup qemu`...
==> Running `brew cleanup dtc`...
==> Pouring libmagic--5.46.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/libmagic/5.46: 360 files, 12.1MB
==> Running `brew cleanup libmagic`...
==> Pouring wget--1.25.0.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/wget/1.25.0: 92 files, 4.5MB
==> Running `brew cleanup wget`...
==> Pouring open-ocd--0.12.0_1.arm64_sequoia.bottle.tar.gz
🍺  /opt/homebrew/Cellar/open-ocd/0.12.0_1: 907 files, 7.3MB
==> Running `brew cleanup open-ocd`...
==> No outdated dependents to upgrade!
==> Caveats
Emacs Lisp files have been installed to:
  /opt/homebrew/share/emacs/site-lisp/cmake
zsh completions have been installed to:
  /opt/homebrew/share/zsh/site-functions
==> cmake
To install the CMake documentation, run:
  brew install cmake-docs
==> ccache
To install symlinks for compilers that will automatically use
ccache, prepend this directory to your PATH:
  /opt/homebrew/opt/ccache/libexec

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
ccache version 4.11.3
Features: file-storage http-storage redis+unix-storage redis-storage

Copyright (C) 2002-2007 Andrew Tridgell
Copyright (C) 2009-2025 Joel Rosdahl and other contributors

See <https://ccache.dev/credits.html> for a complete list of contributors.

This program is free software; you can redistribute it and/or modify it under
the terms of the GNU General Public License as published by the Free Software
Foundation; either version 3 of the License, or (at your option) any later
version.
$ qemu --version	←☆インストール問題なくできているが？
zsh: command not found: qemu
$ dtc --version
Version: DTC 1.7.2
$ libmagic --version	←☆インストール問題なくできているが？
zsh: command not found: libmagic
$ wget --version
GNU Wget 1.25.0 built on darwin24.1.0.

-cares +digest -gpgme +https +ipv6 +iri +large-file -metalink +nls 
+ntlm +opie -psl +ssl/openssl 

Wgetrc: 
    /opt/homebrew/etc/wgetrc (system)
ロケール: 
    /opt/homebrew/Cellar/wget/1.25.0/share/locale 
コンパイル: 
    clang -DHAVE_CONFIG_H -DSYSTEM_WGETRC="/opt/homebrew/etc/wgetrc" 
    -DLOCALEDIR="/opt/homebrew/Cellar/wget/1.25.0/share/locale" -I. 
    -I../lib -I../lib -I/opt/homebrew/opt/openssl@3/include 
    -I/opt/homebrew/Cellar/libidn2/2.3.7/include -DNDEBUG -g -O2 
リンク: 
    clang -I/opt/homebrew/Cellar/libidn2/2.3.7/include -DNDEBUG -g -O2 
    -L/opt/homebrew/Cellar/libidn2/2.3.7/lib -lidn2 
    -L/opt/homebrew/opt/openssl@3/lib -lssl -lcrypto -ldl -lz 
    ../lib/libgnu.a -liconv -lintl -Wl,-framework -Wl,CoreFoundation 
    -Wl,-framework -Wl,CoreServices -lunistring 

Copyright (C) 2015 Free Software Foundation, Inc.
ライセンス GPLv3+: GNU GPL バージョン 3 あるいはそれ以降のバージョン
<http://www.gnu.org/licenses/gpl.html>.
このソフトウェアはフリーソフトウェアです。自由に変更、再配布ができます。
法律が許すかぎり、全くの無保証です。

Hrvoje Niksic <hniksic@xemacs.org> によって書かれました。
バグ報告や質問は<bug-wget@gnu.org>へ
$ openocd --version
Open On-Chip Debugger 0.12.0
Licensed under GNU GPL v2
For bug reports, read
	http://openocd.org/doc/doxygen/bugs.html
$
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
