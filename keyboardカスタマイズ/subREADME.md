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
     zmkを用いたビルドは諦める。  
  1. [Kaleidoscopeのzmk環境構築(クローン)](#keyboard_zmk_clone)  
  1. [Kaleidoscopeのクローンリポジトリの最新化](#keyboard_kaleidoscope_modernization)  
  1. [利用断念---> ~~zmkに必須のソフトウェアインストール(ZEPHYRプロジェクトの環境構築)~~](#keyboard_zmk_dependenceInstall)  
  1. [利用断念---> ~~zmk環境構築用に環境変数設定~~](#keyboard_zmk_environmentVar)  
  1. [利用断念---> ~~zmk環境構築用としてPythonの仮想環境にwestインストール~~](#keyboard_zmk_installwestPythonVirtualEnv)  
  1. [利用断念---> ~~zmk環境構築用としてZephyr SDKのインストール。~~](#keyboard_zmk_installZephyrsdk)  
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
~~[インストール手順書](https://docs.zephyrproject.org/latest/develop/getting_started/index.html)に従う~~。  
[インストール手順書](https://zmk.dev/docs/development/local-toolchain/setup/native#3-get-zephyr-and-install-python-dependencies)に従う。  

<details><summary>ボツ。</summary>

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

</details>

以下、zmkのネイティブ環境の構築作業(仮想環境への構築ではない)。
```terminal
$ git clone https://github.com/keyboardio/keyboardio-preonic-zmk-module zmk.keyboardio-preonic
Cloning into 'zmk.keyboardio-preonic'...
remote: Enumerating objects: 143, done.
remote: Counting objects: 100% (66/66), done.
remote: Compressing objects: 100% (34/34), done.
remote: Total 143 (delta 34), reused 47 (delta 26), pack-reused 77 (from 1)
Receiving objects: 100% (143/143), 24.73 KiB | 1.54 MiB/s, done.
Resolving deltas: 100% (47/47), done.
$ git clone https://github.com/zmkfirmware/zmk zmk.zmkfirmware
Cloning into 'zmk.zmkfirmware'...
remote: Enumerating objects: 29454, done.
remote: Counting objects: 100% (156/156), done.
remote: Compressing objects: 100% (114/114), done.
remote: Total 29454 (delta 108), reused 42 (delta 42), pack-reused 29298 (from 3)
Receiving objects: 100% (29454/29454), 25.99 MiB | 21.78 MiB/s, done.
Resolving deltas: 100% (21135/21135), done.
$ cd zmk.zmkfirmware
$ west init -l app/
zsh: command not found: west
$ source ~/zephyrproject/.venv/bin/activate
(.venv) $ pip3 install -U west
Requirement already satisfied: west in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (1.4.0)
Requirement already satisfied: colorama in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from west) (0.4.6)
Requirement already satisfied: PyYAML>=5.1 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from west) (6.0.2)
Requirement already satisfied: pykwalify in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from west) (1.8.0)
Requirement already satisfied: packaging in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from west) (24.2)
Requirement already satisfied: docopt>=0.6.2 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pykwalify->west) (0.6.2)
Requirement already satisfied: python-dateutil>=2.8.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pykwalify->west) (2.9.0.post0)
Requirement already satisfied: ruamel.yaml>=0.16.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pykwalify->west) (0.18.14)
Requirement already satisfied: six>=1.5 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from python-dateutil>=2.8.0->pykwalify->west) (1.17.0)
Requirement already satisfied: ruamel.yaml.clib>=0.2.7 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from ruamel.yaml>=0.16.0->pykwalify->west) (0.2.12)

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $ west init -l app/
=== Initializing from existing manifest repository app
--- Creating /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/.west and local configuration file
=== Initialized. Now run "west update" inside /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware.
(.venv) $ west update	←☆ビルドに失敗した場合、このコマンドは使わないのが吉(Zephyrよりzmkが古いため)しかし、'--fetch-opt="--depth=3"'というオプションは無効。
=== updating zephyr (zephyr):
--- zephyr: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/zephyr/.git/
--- zephyr: fetching, need revision v3.5.0+zmk-fixes
remote: Enumerating objects: 145498, done.
remote: Counting objects: 100% (145498/145498), done.
remote: Compressing objects: 100% (84264/84264), done.
remote: Total 145498 (delta 76728), reused 111826 (delta 54626), pack-reused 0 (from 0)
Receiving objects: 100% (145498/145498), 297.94 MiB | 23.47 MiB/s, done.
Resolving deltas: 100% (76728/76728), done.
From https://github.com/zmkfirmware/zephyr
 * branch                v3.5.0+zmk-fixes -> FETCH_HEAD
 * [new tag]             v1.0.0         -> v1.0.0
 * [new tag]             v1.1.0         -> v1.1.0
 * [new tag]             v1.1.0-rc1     -> v1.1.0-rc1
 * [new tag]             v1.10.0        -> v1.10.0
 * [new tag]             v1.10.0-rc1    -> v1.10.0-rc1
 * [new tag]             v1.10.0-rc2    -> v1.10.0-rc2
 * [new tag]             v1.10.0-rc3    -> v1.10.0-rc3
 * [new tag]             v1.11.0        -> v1.11.0
 * [new tag]             v1.11.0-rc1    -> v1.11.0-rc1
 * [new tag]             v1.11.0-rc2    -> v1.11.0-rc2
 * [new tag]             v1.11.0-rc3    -> v1.11.0-rc3
 * [new tag]             v1.12.0        -> v1.12.0
 * [new tag]             v1.12.0-rc1    -> v1.12.0-rc1
 * [new tag]             v1.12.0-rc2    -> v1.12.0-rc2
 * [new tag]             v1.12.0-rc3    -> v1.12.0-rc3
 * [new tag]             v1.13.0        -> v1.13.0
 * [new tag]             v1.13.0-rc1    -> v1.13.0-rc1
 * [new tag]             v1.13.0-rc2    -> v1.13.0-rc2
 * [new tag]             v1.13.0-rc3    -> v1.13.0-rc3
 * [new tag]             v1.14.0        -> v1.14.0
 * [new tag]             v1.14.0-rc1    -> v1.14.0-rc1
 * [new tag]             v1.14.0-rc2    -> v1.14.0-rc2
 * [new tag]             v1.14.0-rc3    -> v1.14.0-rc3
 * [new tag]             v1.14.1        -> v1.14.1
 * [new tag]             v1.14.1-rc1    -> v1.14.1-rc1
 * [new tag]             v1.14.1-rc2    -> v1.14.1-rc2
 * [new tag]             v1.14.1-rc3    -> v1.14.1-rc3
 * [new tag]             v1.14.2        -> v1.14.2
 * [new tag]             v1.2.0         -> v1.2.0
 * [new tag]             v1.2.0-rc1     -> v1.2.0-rc1
 * [new tag]             v1.2.0-rc2     -> v1.2.0-rc2
 * [new tag]             v1.3.0         -> v1.3.0
 * [new tag]             v1.3.0-rc1     -> v1.3.0-rc1
 * [new tag]             v1.3.0-rc2     -> v1.3.0-rc2
 * [new tag]             v1.4.0         -> v1.4.0
 * [new tag]             v1.4.0-rc1     -> v1.4.0-rc1
 * [new tag]             v1.4.0-rc2     -> v1.4.0-rc2
 * [new tag]             v1.4.0-rc3     -> v1.4.0-rc3
 * [new tag]             v1.5.0         -> v1.5.0
 * [new tag]             v1.5.0-rc0     -> v1.5.0-rc0
 * [new tag]             v1.5.0-rc1     -> v1.5.0-rc1
 * [new tag]             v1.5.0-rc2     -> v1.5.0-rc2
 * [new tag]             v1.5.0-rc3     -> v1.5.0-rc3
 * [new tag]             v1.5.0-rc4     -> v1.5.0-rc4
 * [new tag]             v1.6.0         -> v1.6.0
 * [new tag]             v1.6.0-rc1     -> v1.6.0-rc1
 * [new tag]             v1.6.0-rc2     -> v1.6.0-rc2
 * [new tag]             v1.6.0-rc3     -> v1.6.0-rc3
 * [new tag]             v1.6.0-rc4     -> v1.6.0-rc4
 * [new tag]             v1.6.1         -> v1.6.1
 * [new tag]             v1.6.1-rc      -> v1.6.1-rc
 * [new tag]             v1.6.99        -> v1.6.99
 * [new tag]             v1.7.0         -> v1.7.0
 * [new tag]             v1.7.0-rc1     -> v1.7.0-rc1
 * [new tag]             v1.7.0-rc2     -> v1.7.0-rc2
 * [new tag]             v1.7.0-rc3     -> v1.7.0-rc3
 * [new tag]             v1.7.0-rc4     -> v1.7.0-rc4
 * [new tag]             v1.7.1         -> v1.7.1
 * [new tag]             v1.7.1-rc      -> v1.7.1-rc
 * [new tag]             v1.7.99        -> v1.7.99
 * [new tag]             v1.8.0         -> v1.8.0
 * [new tag]             v1.8.0-rc1     -> v1.8.0-rc1
 * [new tag]             v1.8.0-rc2     -> v1.8.0-rc2
 * [new tag]             v1.8.0-rc3     -> v1.8.0-rc3
 * [new tag]             v1.8.0-rc4     -> v1.8.0-rc4
 * [new tag]             v1.8.99        -> v1.8.99
 * [new tag]             v1.9.0         -> v1.9.0
 * [new tag]             v1.9.0-rc1     -> v1.9.0-rc1
 * [new tag]             v1.9.0-rc2     -> v1.9.0-rc2
 * [new tag]             v1.9.0-rc3     -> v1.9.0-rc3
 * [new tag]             v1.9.0-rc4     -> v1.9.0-rc4
 * [new tag]             v1.9.1         -> v1.9.1
 * [new tag]             v1.9.2         -> v1.9.2
 * [new tag]             v2.0.0         -> v2.0.0
 * [new tag]             v2.0.0-rc1     -> v2.0.0-rc1
 * [new tag]             v2.0.0-rc2     -> v2.0.0-rc2
 * [new tag]             v2.0.0-rc3     -> v2.0.0-rc3
 * [new tag]             v2.1.0         -> v2.1.0
 * [new tag]             v2.1.0-rc1     -> v2.1.0-rc1
 * [new tag]             v2.1.0-rc2     -> v2.1.0-rc2
 * [new tag]             v2.1.0-rc3     -> v2.1.0-rc3
 * [new tag]             v2.2.0         -> v2.2.0
 * [new tag]             v2.2.0-rc1     -> v2.2.0-rc1
 * [new tag]             v2.2.0-rc2     -> v2.2.0-rc2
 * [new tag]             v2.2.0-rc3     -> v2.2.0-rc3
 * [new tag]             v2.2.1         -> v2.2.1
 * [new tag]             v2.3.0         -> v2.3.0
 * [new tag]             v2.3.0-rc1     -> v2.3.0-rc1
 * [new tag]             v2.3.0-rc2     -> v2.3.0-rc2
 * [new tag]             v2.4.0         -> v2.4.0
 * [new tag]             v2.4.0-rc1     -> v2.4.0-rc1
 * [new tag]             v2.4.0-rc2     -> v2.4.0-rc2
 * [new tag]             v2.4.0-rc3     -> v2.4.0-rc3
 * [new tag]             zephyr-v1.0.0  -> zephyr-v1.0.0
 * [new tag]             zephyr-v1.1.0  -> zephyr-v1.1.0
 * [new tag]             zephyr-v1.10.0 -> zephyr-v1.10.0
 * [new tag]             zephyr-v1.11.0 -> zephyr-v1.11.0
 * [new tag]             zephyr-v1.12.0 -> zephyr-v1.12.0
 * [new tag]             zephyr-v1.13.0 -> zephyr-v1.13.0
 * [new tag]             zephyr-v1.14.0 -> zephyr-v1.14.0
 * [new tag]             zephyr-v1.14.1 -> zephyr-v1.14.1
 * [new tag]             zephyr-v1.2.0  -> zephyr-v1.2.0
 * [new tag]             zephyr-v1.3.0  -> zephyr-v1.3.0
 * [new tag]             zephyr-v1.4.0  -> zephyr-v1.4.0
 * [new tag]             zephyr-v1.5.0  -> zephyr-v1.5.0
 * [new tag]             zephyr-v1.6.0  -> zephyr-v1.6.0
 * [new tag]             zephyr-v1.6.1  -> zephyr-v1.6.1
 * [new tag]             zephyr-v1.7.0  -> zephyr-v1.7.0
 * [new tag]             zephyr-v1.7.1  -> zephyr-v1.7.1
 * [new tag]             zephyr-v1.8.0  -> zephyr-v1.8.0
 * [new tag]             zephyr-v1.9.0  -> zephyr-v1.9.0
 * [new tag]             zephyr-v1.9.1  -> zephyr-v1.9.1
 * [new tag]             zephyr-v1.9.2  -> zephyr-v1.9.2
 * [new tag]             zephyr-v2.0.0  -> zephyr-v2.0.0
 * [new tag]             zephyr-v2.1.0  -> zephyr-v2.1.0
 * [new tag]             zephyr-v2.2.0  -> zephyr-v2.2.0
 * [new tag]             zephyr-v2.2.1  -> zephyr-v2.2.1
 * [new tag]             zephyr-v2.3.0  -> zephyr-v2.3.0
 * [new tag]             zephyr-v2.4.0  -> zephyr-v2.4.0
Updating files: 100% (29856/29856), done.
HEAD is now at 628a0d85e manifest: Bump Nordic HAL to pull in API/UART changes.
HEAD is now at 628a0d85e manifest: Bump Nordic HAL to pull in API/UART changes.
=== updating nanopb (modules/lib/nanopb):
--- nanopb: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/nanopb/.git/
--- nanopb: fetching, need revision 8c60555d6277a0360c876bd85d491fc4fb0cd74a
remote: Enumerating objects: 9157, done.
remote: Counting objects: 100% (388/388), done.
remote: Compressing objects: 100% (169/169), done.
remote: Total 9157 (delta 275), reused 219 (delta 219), pack-reused 8769 (from 3)
Receiving objects: 100% (9157/9157), 4.31 MiB | 15.55 MiB/s, done.
Resolving deltas: 100% (5855/5855), done.
From https://github.com/zmkfirmware/nanopb
 * [new branch]      cifuzz_test4                           -> refs/west/cifuzz_test4
 * [new branch]      dependabot/pip/extra/setuptools-70.0.0 -> refs/west/dependabot/pip/extra/setuptools-70.0.0
 * [new branch]      dev_dynamic_nanopb_pb2                 -> refs/west/dev_dynamic_nanopb_pb2
 * [new branch]      dev_markdown_docs                      -> refs/west/dev_markdown_docs
 * [new branch]      maintenance_0.1                        -> refs/west/maintenance_0.1
 * [new branch]      maintenance_0.2                        -> refs/west/maintenance_0.2
 * [new branch]      maintenance_0.3                        -> refs/west/maintenance_0.3
 * [new branch]      master                                 -> refs/west/master
 * [new branch]      optimize/reduce-stack-usage            -> refs/west/optimize/reduce-stack-usage
 * [new branch]      zephyr                                 -> refs/west/zephyr
 * [new branch]      zmk                                    -> refs/west/zmk
 * [new tag]         0.2.9.5                                -> 0.2.9.5
 * [new tag]         0.3.6                                  -> 0.3.6
 * [new tag]         0.3.7                                  -> 0.3.7
 * [new tag]         0.3.8                                  -> 0.3.8
 * [new tag]         0.3.9                                  -> 0.3.9
 * [new tag]         0.3.9.1                                -> 0.3.9.1
 * [new tag]         0.3.9.2                                -> 0.3.9.2
 * [new tag]         0.3.9.3                                -> 0.3.9.3
 * [new tag]         0.3.9.4                                -> 0.3.9.4
 * [new tag]         0.3.9.5                                -> 0.3.9.5
 * [new tag]         0.3.9.6                                -> 0.3.9.6
 * [new tag]         0.3.9.7                                -> 0.3.9.7
 * [new tag]         0.3.9.8                                -> 0.3.9.8
 * [new tag]         0.4.0                                  -> 0.4.0
 * [new tag]         0.4.1                                  -> 0.4.1
 * [new tag]         0.4.2                                  -> 0.4.2
 * [new tag]         0.4.3                                  -> 0.4.3
 * [new tag]         0.4.4                                  -> 0.4.4
 * [new tag]         0.4.5                                  -> 0.4.5
 * [new tag]         nanopb-0.1.0                           -> nanopb-0.1.0
 * [new tag]         nanopb-0.1.1                           -> nanopb-0.1.1
 * [new tag]         nanopb-0.1.2                           -> nanopb-0.1.2
 * [new tag]         nanopb-0.1.3                           -> nanopb-0.1.3
 * [new tag]         nanopb-0.1.4                           -> nanopb-0.1.4
 * [new tag]         nanopb-0.1.5                           -> nanopb-0.1.5
 * [new tag]         nanopb-0.1.6                           -> nanopb-0.1.6
 * [new tag]         nanopb-0.1.7                           -> nanopb-0.1.7
 * [new tag]         nanopb-0.1.8                           -> nanopb-0.1.8
 * [new tag]         nanopb-0.1.9                           -> nanopb-0.1.9
 * [new tag]         nanopb-0.1.9.1                         -> nanopb-0.1.9.1
 * [new tag]         nanopb-0.2.0                           -> nanopb-0.2.0
 * [new tag]         nanopb-0.2.1                           -> nanopb-0.2.1
 * [new tag]         nanopb-0.2.2                           -> nanopb-0.2.2
 * [new tag]         nanopb-0.2.3                           -> nanopb-0.2.3
 * [new tag]         nanopb-0.2.4                           -> nanopb-0.2.4
 * [new tag]         nanopb-0.2.5                           -> nanopb-0.2.5
 * [new tag]         nanopb-0.2.6                           -> nanopb-0.2.6
 * [new tag]         nanopb-0.2.7                           -> nanopb-0.2.7
 * [new tag]         nanopb-0.2.8                           -> nanopb-0.2.8
 * [new tag]         nanopb-0.2.9                           -> nanopb-0.2.9
 * [new tag]         nanopb-0.2.9.1                         -> nanopb-0.2.9.1
 * [new tag]         nanopb-0.2.9.2                         -> nanopb-0.2.9.2
 * [new tag]         nanopb-0.2.9.3                         -> nanopb-0.2.9.3
 * [new tag]         nanopb-0.2.9.4                         -> nanopb-0.2.9.4
 * [new tag]         nanopb-0.2.9.5                         -> nanopb-0.2.9.5
 * [new tag]         nanopb-0.3.0                           -> nanopb-0.3.0
 * [new tag]         nanopb-0.3.1                           -> nanopb-0.3.1
 * [new tag]         nanopb-0.3.2                           -> nanopb-0.3.2
 * [new tag]         nanopb-0.3.3                           -> nanopb-0.3.3
 * [new tag]         nanopb-0.3.4                           -> nanopb-0.3.4
 * [new tag]         nanopb-0.3.5                           -> nanopb-0.3.5
 * [new tag]         nanopb-0.3.6                           -> nanopb-0.3.6
 * [new tag]         nanopb-0.3.7                           -> nanopb-0.3.7
 * [new tag]         nanopb-0.3.8                           -> nanopb-0.3.8
 * [new tag]         nanopb-0.3.9                           -> nanopb-0.3.9
 * [new tag]         nanopb-0.3.9.1                         -> nanopb-0.3.9.1
 * [new tag]         nanopb-0.3.9.2                         -> nanopb-0.3.9.2
 * [new tag]         nanopb-0.3.9.3                         -> nanopb-0.3.9.3
 * [new tag]         nanopb-0.3.9.4                         -> nanopb-0.3.9.4
 * [new tag]         nanopb-0.3.9.5                         -> nanopb-0.3.9.5
 * [new tag]         nanopb-0.3.9.6                         -> nanopb-0.3.9.6
 * [new tag]         nanopb-0.3.9.7                         -> nanopb-0.3.9.7
 * [new tag]         nanopb-0.3.9.8                         -> nanopb-0.3.9.8
 * [new tag]         nanopb-0.4.0                           -> nanopb-0.4.0
 * [new tag]         nanopb-0.4.0-dev                       -> nanopb-0.4.0-dev
 * [new tag]         nanopb-0.4.1                           -> nanopb-0.4.1
 * [new tag]         nanopb-0.4.2                           -> nanopb-0.4.2
 * [new tag]         nanopb-0.4.3                           -> nanopb-0.4.3
 * [new tag]         nanopb-0.4.4                           -> nanopb-0.4.4
 * [new tag]         nanopb-0.4.5                           -> nanopb-0.4.5
HEAD is now at 8c60555 Merge pull request #4 from petejohanson/build/find-protoc-fixes
HEAD is now at 8c60555 Merge pull request #4 from petejohanson/build/find-protoc-fixes
=== updating zmk-studio-messages (modules/msgs/zmk-studio-messages):
--- zmk-studio-messages: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/msgs/zmk-studio-messages/.git/
--- zmk-studio-messages: fetching, need revision 6cb4c283e76209d59c45fbcb218800cd19e9339d
remote: Enumerating objects: 101, done.
remote: Counting objects: 100% (101/101), done.
remote: Compressing objects: 100% (53/53), done.
remote: Total 101 (delta 34), reused 94 (delta 27), pack-reused 0 (from 0)
Receiving objects: 100% (101/101), 12.80 KiB | 2.13 MiB/s, done.
Resolving deltas: 100% (34/34), done.
From https://github.com/zmkfirmware/zmk-studio-messages
 * [new branch]      main       -> refs/west/main
HEAD is now at 6cb4c28 refactor: Return detailed save changes response.
HEAD is now at 6cb4c28 refactor: Return detailed save changes response.
=== updating acpica (modules/lib/acpica):
--- acpica: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/acpica/.git/
--- acpica: fetching, need revision 0333c2af13179f9b33d495cf7cb9a509f751cbb1
remote: Enumerating objects: 144870, done.
remote: Counting objects: 100% (1260/1260), done.
remote: Compressing objects: 100% (180/180), done.
remote: Total 144870 (delta 1130), reused 1080 (delta 1080), pack-reused 143610 (from 2)
Receiving objects: 100% (144870/144870), 158.58 MiB | 18.49 MiB/s, done.
Resolving deltas: 100% (103004/103004), done.
From https://github.com/zephyrproject-rtos/acpica
 * [new branch]          master      -> refs/west/master
 * [new branch]          zephyr      -> refs/west/zephyr
 * [new branch]          zephyr-v3.5 -> refs/west/zephyr-v3.5
HEAD is now at 0333c2af1 os_specific: zephyr: add generic platform support
HEAD is now at 0333c2af1 os_specific: zephyr: add generic platform support
=== updating canopennode (modules/lib/canopennode):
--- canopennode: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/canopennode/.git/
--- canopennode: fetching, need revision dec12fa3f0d790cafa8414a4c2930ea71ab72ffd
remote: Enumerating objects: 1902, done.
remote: Counting objects: 100% (1902/1902), done.
remote: Compressing objects: 100% (555/555), done.
remote: Total 1902 (delta 1372), reused 1867 (delta 1342), pack-reused 0 (from 0)
Receiving objects: 100% (1902/1902), 1.05 MiB | 6.88 MiB/s, done.
Resolving deltas: 100% (1372/1372), done.
From https://github.com/zephyrproject-rtos/canopennode
 * [new branch]      master            -> refs/west/master
 * [new branch]      zephyr            -> refs/west/zephyr
 * [new tag]         zephyr-snapshot-1 -> zephyr-snapshot-1
HEAD is now at dec12fa stack: map CANopenNode crc16_ccitt() to Zephyr crc16_itu_t()
HEAD is now at dec12fa stack: map CANopenNode crc16_ccitt() to Zephyr crc16_itu_t()
=== updating cmsis (modules/hal/cmsis):
--- cmsis: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/cmsis/.git/
--- cmsis: fetching, need revision 5a00331455dd74e31e80efa383a489faea0590e3
remote: Enumerating objects: 1413, done.
remote: Counting objects: 100% (225/225), done.
remote: Compressing objects: 100% (118/118), done.
remote: Total 1413 (delta 139), reused 108 (delta 107), pack-reused 1188 (from 2)
Receiving objects: 100% (1413/1413), 3.16 MiB | 6.47 MiB/s, done.
Resolving deltas: 100% (1017/1017), done.
From https://github.com/zephyrproject-rtos/cmsis
 * [new branch]      master     -> refs/west/master
HEAD is now at 5a00331 remove cmsis-dsp and cmsis-nn
HEAD is now at 5a00331 remove cmsis-dsp and cmsis-nn
=== updating cmsis-dsp (modules/lib/cmsis-dsp):
--- cmsis-dsp: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/cmsis-dsp/.git/
--- cmsis-dsp: fetching, need revision ff7b5fd1ea5f094665c090c343ec44e74dc0b193
remote: Enumerating objects: 25792, done.
remote: Counting objects: 100% (830/830), done.
remote: Compressing objects: 100% (360/360), done.
remote: Total 25792 (delta 574), reused 470 (delta 470), pack-reused 24962 (from 2)
Receiving objects: 100% (25792/25792), 60.04 MiB | 17.17 MiB/s, done.
Resolving deltas: 100% (16153/16153), done.
From https://github.com/zephyrproject-rtos/cmsis-dsp
 * [new branch]        main       -> refs/west/main
 * [new branch]        zephyr     -> refs/west/zephyr
 * [new branch]        zephyr-3.6 -> refs/west/zephyr-3.6
 * [new branch]        zephyr-4.0 -> refs/west/zephyr-4.0
HEAD is now at ff7b5fd1 compute Library: fix inline function that is not static
HEAD is now at ff7b5fd1 compute Library: fix inline function that is not static
=== updating cmsis-nn (modules/lib/cmsis-nn):
--- cmsis-nn: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/cmsis-nn/.git/
--- cmsis-nn: fetching, need revision 0c8669d81381ccf3b1a01d699f3b68b50134a99f
remote: Enumerating objects: 11618, done.
remote: Counting objects: 100% (680/680), done.
remote: Compressing objects: 100% (146/146), done.
remote: Total 11618 (delta 622), reused 534 (delta 534), pack-reused 10938 (from 2)
Receiving objects: 100% (11618/11618), 5.85 MiB | 20.45 MiB/s, done.
Resolving deltas: 100% (7449/7449), done.
From https://github.com/zephyrproject-rtos/cmsis-nn
 * [new branch]      main          -> refs/west/main
 * [new branch]      zephyr        -> refs/west/zephyr
 * [new branch]      zephyr-v6.0.0 -> refs/west/zephyr-v6.0.0
 * [new branch]      zephyr-v7.0.0 -> refs/west/zephyr-v7.0.0
HEAD is now at 0c8669d Merge pull request #1 from XenuIsWatching/zephyr
HEAD is now at 0c8669d Merge pull request #1 from XenuIsWatching/zephyr
=== updating fatfs (modules/fs/fatfs):
--- fatfs: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/fs/fatfs/.git/
--- fatfs: fetching, need revision 427159bf95ea49b7680facffaa29ad506b42709b
remote: Enumerating objects: 199, done.
remote: Counting objects: 100% (63/63), done.
remote: Compressing objects: 100% (38/38), done.
remote: Total 199 (delta 30), reused 37 (delta 23), pack-reused 136 (from 1)
Receiving objects: 100% (199/199), 1.57 MiB | 9.14 MiB/s, done.
Resolving deltas: 100% (109/109), done.
From https://github.com/zephyrproject-rtos/fatfs
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 427159b zephyr: fix ffconf.h override use of STRINGIZE
HEAD is now at 427159b zephyr: fix ffconf.h override use of STRINGIZE
=== updating hal_ambiq (modules/hal/ambiq):
--- hal_ambiq: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/ambiq/.git/
--- hal_ambiq: fetching, need revision 0a7c99325aa73a1ef777501da91c2c6608661e56
remote: Enumerating objects: 1363, done.
remote: Counting objects: 100% (725/725), done.
remote: Compressing objects: 100% (195/195), done.
remote: Total 1363 (delta 590), reused 530 (delta 530), pack-reused 638 (from 2)
Receiving objects: 100% (1363/1363), 4.60 MiB | 14.18 MiB/s, done.
Resolving deltas: 100% (964/964), done.
From https://github.com/zephyrproject-rtos/hal_ambiq
 * [new branch]      main       -> refs/west/main
HEAD is now at 0a7c993 modules: hal_ambiq: Add Ambiq Apollo4 Blue Plus SoC
HEAD is now at 0a7c993 modules: hal_ambiq: Add Ambiq Apollo4 Blue Plus SoC
=== updating hal_atmel (modules/hal/atmel):
--- hal_atmel: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/atmel/.git/
--- hal_atmel: fetching, need revision 5ab43007eda3f380c125f957f03638d2e8d1144d
remote: Enumerating objects: 4598, done.
remote: Counting objects: 100% (1539/1539), done.
remote: Compressing objects: 100% (509/509), done.
remote: Total 4598 (delta 1298), reused 1036 (delta 1030), pack-reused 3059 (from 3)
Receiving objects: 100% (4598/4598), 6.35 MiB | 15.03 MiB/s, done.
Resolving deltas: 100% (3352/3352), done.
From https://github.com/zephyrproject-rtos/hal_atmel
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 5ab4300 Remove LITTLE_ENDIAN and __LITTLE_ENDIAN defines
HEAD is now at 5ab4300 Remove LITTLE_ENDIAN and __LITTLE_ENDIAN defines
=== updating hal_espressif (modules/hal/espressif):
--- hal_espressif: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/espressif/.git/
--- hal_espressif: fetching, need revision 31fc5758f3507f8f0af00b1dea1a0df7af99bfc0
remote: Enumerating objects: 312071, done.
remote: Counting objects: 100% (48/48), done.
remote: Compressing objects: 100% (44/44), done.
remote: Total 312071 (delta 13), reused 6 (delta 4), pack-reused 312023 (from 2)
Receiving objects: 100% (312071/312071), 172.06 MiB | 17.13 MiB/s, done.
Resolving deltas: 100% (226973/226973), done.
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
Updating files: 100% (9886/9886), done.
HEAD is now at 31fc5758f3 random: rename header file as in Zephyr.
HEAD is now at 31fc5758f3 random: rename header file as in Zephyr.
=== updating hal_ethos_u (modules/hal/ethos_u):
--- hal_ethos_u: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/ethos_u/.git/
--- hal_ethos_u: fetching, need revision 90ada2ea5681b2a2722a10d2898eac34c2510791
remote: Enumerating objects: 686, done.
remote: Counting objects: 100% (686/686), done.
remote: Compressing objects: 100% (319/319), done.
remote: Total 686 (delta 426), reused 595 (delta 359), pack-reused 0 (from 0)
Receiving objects: 100% (686/686), 555.00 KiB | 3.78 MiB/s, done.
Resolving deltas: 100% (426/426), done.
From https://github.com/zephyrproject-rtos/hal_ethos_u
 * [new branch]      main             -> refs/west/main
 * [new branch]      upmerge_20220209 -> refs/west/upmerge_20220209
HEAD is now at 90ada2e Clarify README regarding CPU choice
HEAD is now at 90ada2e Clarify README regarding CPU choice
=== updating hal_gigadevice (modules/hal/gigadevice):
--- hal_gigadevice: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/gigadevice/.git/
--- hal_gigadevice: fetching, need revision 2994b7dde8b0b0fa9b9c0ccb13474b6a486cddc3
remote: Enumerating objects: 1490, done.
remote: Counting objects: 100% (1040/1040), done.
remote: Compressing objects: 100% (395/395), done.
remote: Total 1490 (delta 740), reused 744 (delta 616), pack-reused 450 (from 1)
Receiving objects: 100% (1490/1490), 1.83 MiB | 9.61 MiB/s, done.
Resolving deltas: 100% (865/865), done.
From https://github.com/zephyrproject-rtos/hal_gigadevice
 * [new branch]      main       -> refs/west/main
HEAD is now at 2994b7d README.md: add pllmf and pack exception for gd32a50x
HEAD is now at 2994b7d README.md: add pllmf and pack exception for gd32a50x
=== updating hal_intel (modules/hal/intel):
--- hal_intel: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/intel/.git/
--- hal_intel: fetching, need revision b3b43d4e3da7ba483611bbbea7ef8af92c69df31
remote: Enumerating objects: 881, done.
remote: Counting objects: 100% (325/325), done.
remote: Compressing objects: 100% (139/139), done.
remote: Total 881 (delta 214), reused 186 (delta 186), pack-reused 556 (from 1)
Receiving objects: 100% (881/881), 304.62 KiB | 2.18 MiB/s, done.
Resolving deltas: 100% (397/397), done.
From https://github.com/zephyrproject-rtos/hal_intel
 * [new branch]      main       -> refs/west/main
HEAD is now at b3b43d4 pm: fix handling reset prep in incorrect place
HEAD is now at b3b43d4 pm: fix handling reset prep in incorrect place
=== updating hal_nordic (modules/hal/nordic):
--- hal_nordic: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/nordic/.git/
--- hal_nordic: fetching, need revision 884c4d61746bc35fbd379c169fc87ddb56c6461d
remote: Enumerating objects: 12006, done.
remote: Counting objects: 100% (2266/2266), done.
remote: Compressing objects: 100% (371/371), done.
remote: Total 12006 (delta 1988), reused 1897 (delta 1894), pack-reused 9740 (from 1)
Receiving objects: 100% (12006/12006), 31.18 MiB | 18.92 MiB/s, done.
Resolving deltas: 100% (9107/9107), done.
From https://github.com/zephyrproject-rtos/hal_nordic
 * [new branch]      Temperature_service_sub_disabling -> refs/west/Temperature_service_sub_disabling
 * [new branch]      master                            -> refs/west/master
 * [new branch]      v1.14-branch                      -> refs/west/v1.14-branch
 * [new tag]         nrfx-2.10.0                       -> nrfx-2.10.0
 * [new tag]         nrfx-2.11.0                       -> nrfx-2.11.0
 * [new tag]         nrfx-3.0.0                        -> nrfx-3.0.0
 * [new tag]         nrfx-3.12.1                       -> nrfx-3.12.1
 * [new tag]         nrfx-3.9.0                        -> nrfx-3.9.0
HEAD is now at 884c4d6 nrfx: Update to version 3.6.0
HEAD is now at 884c4d6 nrfx: Update to version 3.6.0
=== updating hal_nuvoton (modules/hal/nuvoton):
--- hal_nuvoton: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/nuvoton/.git/
--- hal_nuvoton: fetching, need revision 3e0a4c4d3328b2f72b164219add19d5308b53cb5
remote: Enumerating objects: 1110, done.
remote: Counting objects: 100% (566/566), done.
remote: Compressing objects: 100% (346/346), done.
remote: Total 1110 (delta 263), reused 430 (delta 215), pack-reused 544 (from 1)
Receiving objects: 100% (1110/1110), 2.98 MiB | 13.51 MiB/s, done.
Resolving deltas: 100% (594/594), done.
From https://github.com/zephyrproject-rtos/hal_nuvoton
 * [new branch]      master     -> refs/west/master
HEAD is now at 3e0a4c4 hal: NuMaker M46x: revise API name of M460 FMC erase bank
HEAD is now at 3e0a4c4 hal: NuMaker M46x: revise API name of M460 FMC erase bank
=== updating hal_quicklogic (modules/hal/quicklogic):
--- hal_quicklogic: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/quicklogic/.git/
--- hal_quicklogic: fetching, need revision b3a66fe6d04d87fd1533a5c8de51d0599fcd08d0
remote: Enumerating objects: 74, done.
remote: Counting objects: 100% (74/74), done.
remote: Compressing objects: 100% (55/55), done.
remote: Total 74 (delta 17), reused 66 (delta 15), pack-reused 0 (from 0)
Unpacking objects: 100% (74/74), 76.13 KiB | 1.46 MiB/s, done.
From https://github.com/zephyrproject-rtos/hal_quicklogic
 * [new branch]      master     -> refs/west/master
HEAD is now at b3a66fe Remove references to FPGA IP core drivers
HEAD is now at b3a66fe Remove references to FPGA IP core drivers
=== updating hal_renesas (modules/hal/renesas):
--- hal_renesas: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/renesas/.git/
--- hal_renesas: fetching, need revision a6cf2af9140e014fbbc48d2b6deb802231dd369f
remote: Enumerating objects: 8316, done.
remote: Counting objects: 100% (3428/3428), done.
remote: Compressing objects: 100% (934/934), done.
remote: Total 8316 (delta 2959), reused 2494 (delta 2494), pack-reused 4888 (from 1)
Receiving objects: 100% (8316/8316), 8.83 MiB | 17.05 MiB/s, done.
Resolving deltas: 100% (5669/5669), done.
From https://github.com/zephyrproject-rtos/hal_renesas
 * [new branch]      main       -> refs/west/main
HEAD is now at a6cf2af Remove dynamic memory allocation from PD code
HEAD is now at a6cf2af Remove dynamic memory allocation from PD code
=== updating hal_rpi_pico (modules/hal/rpi_pico):
--- hal_rpi_pico: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/rpi_pico/.git/
--- hal_rpi_pico: fetching, need revision fba7162cc7bee06d0149622bbcaac4e41062d368
remote: Enumerating objects: 11606, done.
remote: Counting objects: 100% (2/2), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 11606 (delta 0), reused 0 (delta 0), pack-reused 11604 (from 2)
Receiving objects: 100% (11606/11606), 4.94 MiB | 16.74 MiB/s, done.
Resolving deltas: 100% (6313/6313), done.
From https://github.com/zephyrproject-rtos/hal_rpi_pico
 * [new branch]      zephyr     -> refs/west/zephyr
 * [new tag]         1.0.0      -> 1.0.0
 * [new tag]         1.0.1      -> 1.0.1
 * [new tag]         1.1.0      -> 1.1.0
 * [new tag]         1.1.1      -> 1.1.1
 * [new tag]         1.1.2      -> 1.1.2
 * [new tag]         1.2.0      -> 1.2.0
 * [new tag]         1.3.0      -> 1.3.0
HEAD is now at fba7162 Merge pull request #5 from soburi/zephyr_timer_modification
HEAD is now at fba7162 Merge pull request #5 from soburi/zephyr_timer_modification
=== updating hal_stm32 (modules/hal/stm32):
--- hal_stm32: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/stm32/.git/
--- hal_stm32: fetching, need revision 89ef0a3383edebf661073073bcdf6e2836fe90ee
remote: Enumerating objects: 43053, done.
remote: Total 43053 (delta 0), reused 0 (delta 0), pack-reused 43053 (from 1)
Receiving objects: 100% (43053/43053), 128.36 MiB | 21.20 MiB/s, done.
Resolving deltas: 100% (39023/39023), done.
From https://github.com/zephyrproject-rtos/hal_stm32
 * [new branch]        main                              -> refs/west/main
 * [new branch]        master                            -> refs/west/master
 * [new branch]        no-pagesize                       -> refs/west/no-pagesize
 * [new branch]        revert-184-dev_cube_update_c3.6.0 -> refs/west/revert-184-dev_cube_update_c3.6.0
 * [new branch]        v3.7-branch                       -> refs/west/v3.7-branch
Updating files: 100% (5559/5559), done.
HEAD is now at 89ef0a33 stm32cube: stm32h5:  ethernet: PTP clock doesn’t works
HEAD is now at 89ef0a33 stm32cube: stm32h5:  ethernet: PTP clock doesn’t works
=== updating hal_telink (modules/hal/telink):
--- hal_telink: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/telink/.git/
--- hal_telink: fetching, need revision 38573af589173259801ae6c2b34b7d4c9e626746
remote: Enumerating objects: 336, done.
remote: Counting objects: 100% (249/249), done.
remote: Compressing objects: 100% (158/158), done.
remote: Total 336 (delta 141), reused 91 (delta 91), pack-reused 87 (from 1)
Receiving objects: 100% (336/336), 352.90 KiB | 2.11 MiB/s, done.
Resolving deltas: 100% (163/163), done.
From https://github.com/zephyrproject-rtos/hal_telink
 * [new branch]      main       -> refs/west/main
HEAD is now at 38573af B91 ADC driver support
HEAD is now at 38573af B91 ADC driver support
=== updating hal_wurthelektronik (modules/hal/wurthelektronik):
--- hal_wurthelektronik: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/wurthelektronik/.git/
--- hal_wurthelektronik: fetching, need revision 24ca9873c3d608fad1fea0431836bc8f144c132e
remote: Enumerating objects: 126, done.
remote: Counting objects: 100% (126/126), done.
remote: Compressing objects: 100% (73/73), done.
remote: Total 126 (delta 68), reused 104 (delta 51), pack-reused 0 (from 0)
Receiving objects: 100% (126/126), 133.40 KiB | 2.26 MiB/s, done.
Resolving deltas: 100% (68/68), done.
From https://github.com/zephyrproject-rtos/hal_wurthelektronik
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at 24ca987 Initialized WE HAL module repository.
HEAD is now at 24ca987 Initialized WE HAL module repository.
=== updating libmetal (modules/hal/libmetal):
--- libmetal: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/hal/libmetal/.git/
--- libmetal: fetching, need revision b91611a6f47dd29fb24c46e5621e797557f80ec6
remote: Enumerating objects: 1079, done.
remote: Counting objects: 100% (235/235), done.
remote: Compressing objects: 100% (102/102), done.
remote: Total 1079 (delta 158), reused 143 (delta 133), pack-reused 844 (from 1)
Receiving objects: 100% (1079/1079), 254.21 KiB | 2.86 MiB/s, done.
Resolving deltas: 100% (689/689), done.
From https://github.com/zephyrproject-rtos/libmetal
 * [new branch]      main         -> refs/west/main
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at b91611a lib: update libmetal to release v2023.04.0
HEAD is now at b91611a lib: update libmetal to release v2023.04.0
=== updating liblc3 (modules/lib/liblc3):
--- liblc3: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/liblc3/.git/
--- liblc3: fetching, need revision 448f3de31f49a838988a162ef1e23a89ddf2d2ed
remote: Enumerating objects: 995, done.
remote: Counting objects: 100% (329/329), done.
remote: Compressing objects: 100% (94/94), done.
remote: Total 995 (delta 270), reused 235 (delta 235), pack-reused 666 (from 2)
Receiving objects: 100% (995/995), 1.87 MiB | 10.40 MiB/s, done.
Resolving deltas: 100% (638/638), done.
From https://github.com/zephyrproject-rtos/liblc3
 * [new branch]      main       -> refs/west/main
HEAD is now at 448f3de Merge pull request #8 from carlescufi/rename
HEAD is now at 448f3de Merge pull request #8 from carlescufi/rename
=== updating littlefs (modules/fs/littlefs):
--- littlefs: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/fs/littlefs/.git/
--- littlefs: fetching, need revision ca583fd297ceb48bced3c2548600dc615d67af24
remote: Enumerating objects: 4490, done.
remote: Counting objects: 100% (2286/2286), done.
remote: Compressing objects: 100% (726/726), done.
remote: Total 4490 (delta 1586), reused 2186 (delta 1518), pack-reused 2204 (from 1)
Receiving objects: 100% (4490/4490), 2.16 MiB | 9.39 MiB/s, done.
Resolving deltas: 100% (3145/3145), done.
From https://github.com/zephyrproject-rtos/littlefs
 * [new branch]      zephyr          -> refs/west/zephyr
 * [new tag]         littlefs-v2.1.0 -> littlefs-v2.1.0
 * [new tag]         littlefs-v2.1.1 -> littlefs-v2.1.1
 * [new tag]         littlefs-v2.1.2 -> littlefs-v2.1.2
 * [new tag]         littlefs-v2.1.3 -> littlefs-v2.1.3
 * [new tag]         littlefs-v2.1.4 -> littlefs-v2.1.4
 * [new tag]         littlefs-v2.2.0 -> littlefs-v2.2.0
HEAD is now at ca583fd Merge tag 'v2.5.0' of https://github.com/littlefs-project/littlefs into zephyr
HEAD is now at ca583fd Merge tag 'v2.5.0' of https://github.com/littlefs-project/littlefs into zephyr
=== updating lvgl (modules/lib/gui/lvgl):
--- lvgl: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/gui/lvgl/.git/
--- lvgl: fetching, need revision 8a6a2d1d29d17d1e4bdc94c243c146a39d635fdd
remote: Enumerating objects: 113312, done.
remote: Counting objects: 100% (136/136), done.
remote: Compressing objects: 100% (25/25), done.
remote: Total 113312 (delta 117), reused 111 (delta 111), pack-reused 113176 (from 1)
Receiving objects: 100% (113312/113312), 352.66 MiB | 22.70 MiB/s, done.
Resolving deltas: 100% (85345/85345), done.
From https://github.com/zephyrproject-rtos/lvgl
 * [new branch]          master            -> refs/west/master
 * [new branch]          v4.0-branch       -> refs/west/v4.0-branch
 * [new branch]          zephyr            -> refs/west/zephyr
 * [new branch]          zephyr_2025_06_11 -> refs/west/zephyr_2025_06_11
HEAD is now at 8a6a2d1d2 zephyr: Move gluecode back to zephyr main repository
HEAD is now at 8a6a2d1d2 zephyr: Move gluecode back to zephyr main repository
=== updating mbedtls (modules/crypto/mbedtls):
--- mbedtls: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/crypto/mbedtls/.git/
--- mbedtls: fetching, need revision c38dc78d9a8dcbe43b898cc1171ab33ba3e6fc26
remote: Enumerating objects: 197776, done.
remote: Counting objects: 100% (17352/17352), done.
remote: Compressing objects: 100% (675/675), done.
remote: Total 197776 (delta 16806), reused 17019 (delta 16668), pack-reused 180424 (from 2)
Receiving objects: 100% (197776/197776), 81.09 MiB | 23.06 MiB/s, done.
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
HEAD is now at c38dc78d9 Merge pull request #44 from d3zd3z/zephyr-3.4.0
HEAD is now at c38dc78d9 Merge pull request #44 from d3zd3z/zephyr-3.4.0
=== updating mipi-sys-t (modules/debug/mipi-sys-t):
--- mipi-sys-t: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/debug/mipi-sys-t/.git/
--- mipi-sys-t: fetching, need revision a819419603a2dfcb47f7f39092e1bc112e45d1ef
remote: Enumerating objects: 218, done.
remote: Counting objects: 100% (36/36), done.
remote: Compressing objects: 100% (30/30), done.
remote: Total 218 (delta 16), reused 11 (delta 6), pack-reused 182 (from 1)
Receiving objects: 100% (218/218), 444.84 KiB | 4.01 MiB/s, done.
Resolving deltas: 100% (71/71), done.
From https://github.com/zephyrproject-rtos/mipi-sys-t
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at a819419 library: allow building without wchar support
HEAD is now at a819419 library: allow building without wchar support
=== updating nrf_hw_models (modules/bsim_hw_models/nrf_hw_models):
--- nrf_hw_models: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/bsim_hw_models/nrf_hw_models/.git/
--- nrf_hw_models: fetching, need revision f4595802d32d103718bf50b3d390b7a450895843
remote: Enumerating objects: 3815, done.
remote: Counting objects: 100% (531/531), done.
remote: Compressing objects: 100% (272/272), done.
remote: Total 3815 (delta 357), reused 393 (delta 257), pack-reused 3284 (from 1)
Receiving objects: 100% (3815/3815), 1.49 MiB | 8.18 MiB/s, done.
Resolving deltas: 100% (2596/2596), done.
From https://github.com/zephyrproject-rtos/nrf_hw_models
 * [new branch]      main              -> refs/west/main
 * [new branch]      master            -> refs/west/master
 * [new branch]      zephyr_2025_01_14 -> refs/west/zephyr_2025_01_14
 * [new branch]      zephyr_2025_01_22 -> refs/west/zephyr_2025_01_22
HEAD is now at f459580 TEMP & ECB: Fix INTEN sideeffect prototypes
HEAD is now at f459580 TEMP & ECB: Fix INTEN sideeffect prototypes
=== updating open-amp (modules/lib/open-amp):
--- open-amp: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/open-amp/.git/
--- open-amp: fetching, need revision 42b7c577714b8f22ce82a901e19c1814af4609a8
remote: Enumerating objects: 721, done.
remote: Counting objects: 100% (159/159), done.
remote: Compressing objects: 100% (104/104), done.
remote: Total 721 (delta 83), reused 62 (delta 55), pack-reused 562 (from 3)
Receiving objects: 100% (721/721), 1.72 MiB | 8.94 MiB/s, done.
Resolving deltas: 100% (335/335), done.
From https://github.com/zephyrproject-rtos/open-amp
 * [new branch]      bump_v2024.05.0 -> refs/west/bump_v2024.05.0
 * [new branch]      main            -> refs/west/main
 * [new branch]      v1.14-branch    -> refs/west/v1.14-branch
 * [new tag]         old_master      -> old_master
HEAD is now at 42b7c57 cmake: Compile with WITH_DCACHE_RSC_TABLE
HEAD is now at 42b7c57 cmake: Compile with WITH_DCACHE_RSC_TABLE
=== updating percepio (modules/debug/percepio):
--- percepio: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/debug/percepio/.git/
--- percepio: fetching, need revision a3728efccc47dd372f40e6313589ca4c5cc7d5e9
remote: Enumerating objects: 2709, done.
remote: Counting objects: 100% (644/644), done.
remote: Compressing objects: 100% (255/255), done.
remote: Total 2709 (delta 340), reused 499 (delta 281), pack-reused 2065 (from 1)
Receiving objects: 100% (2709/2709), 1.00 MiB | 5.66 MiB/s, done.
Resolving deltas: 100% (1533/1533), done.
From https://github.com/zephyrproject-rtos/percepio
 * [new branch]      main                   -> refs/west/main
 * [new branch]      zephyr                 -> refs/west/zephyr
 * [new branch]      zephyr_v4_10_2_hotfix1 -> refs/west/zephyr_v4_10_2_hotfix1
HEAD is now at a3728ef Merge pull request #4 from peter-mitsis/pmitsis-k_mem_block
HEAD is now at a3728ef Merge pull request #4 from peter-mitsis/pmitsis-k_mem_block
=== updating picolibc (modules/lib/picolibc):
--- picolibc: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/picolibc/.git/
--- picolibc: fetching, need revision d07c38ff051386f8e09a143ea0a6c1d6d66dd1d8
remote: Enumerating objects: 249539, done.
remote: Counting objects: 100% (2617/2617), done.
remote: Compressing objects: 100% (673/673), done.
remote: Total 249539 (delta 2048), reused 1946 (delta 1944), pack-reused 246922 (from 3)
Receiving objects: 100% (249539/249539), 135.41 MiB | 20.42 MiB/s, done.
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
HEAD is now at d07c38ff0 Version 1.8.2
HEAD is now at d07c38ff0 Version 1.8.2
=== updating segger (modules/debug/segger):
--- segger: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/debug/segger/.git/
--- segger: fetching, need revision 9d0191285956cef43daf411edc2f1a7788346def
remote: Enumerating objects: 304, done.
remote: Counting objects: 100% (99/99), done.
remote: Compressing objects: 100% (55/55), done.
remote: Total 304 (delta 57), reused 56 (delta 43), pack-reused 205 (from 1)
Receiving objects: 100% (304/304), 231.72 KiB | 2.57 MiB/s, done.
Resolving deltas: 100% (154/154), done.
From https://github.com/zephyrproject-rtos/segger
 * [new branch]      master       -> refs/west/master
 * [new branch]      v1.14-branch -> refs/west/v1.14-branch
HEAD is now at 9d01912 segger: config: RTT spinlock implementation
HEAD is now at 9d01912 segger: config: RTT spinlock implementation
=== updating tinycrypt (modules/crypto/tinycrypt):
--- tinycrypt: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/crypto/tinycrypt/.git/
--- tinycrypt: fetching, need revision 3e9a49d2672ec01435ffbf0d788db6d95ef28de0
remote: Enumerating objects: 51, done.
remote: Counting objects: 100% (51/51), done.
remote: Compressing objects: 100% (32/32), done.
remote: Total 51 (delta 15), reused 49 (delta 14), pack-reused 0 (from 0)
Unpacking objects: 100% (51/51), 67.28 KiB | 675.00 KiB/s, done.
From https://github.com/zephyrproject-rtos/tinycrypt
 * [new branch]      master     -> refs/west/master
HEAD is now at 3e9a49d cmake: Fix conditional in root CMakeLists.txt
HEAD is now at 3e9a49d cmake: Fix conditional in root CMakeLists.txt
=== updating trusted-firmware-a (modules/tee/tf-a/trusted-firmware-a):
--- trusted-firmware-a: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/tee/tf-a/trusted-firmware-a/.git/
--- trusted-firmware-a: fetching, need revision 421dc050278287839f5c70019bd6aec617f2bbdb
remote: Enumerating objects: 125929, done.
remote: Counting objects: 100% (1/1), done.
remote: Total 125929 (delta 0), reused 0 (delta 0), pack-reused 125928 (from 1)
Receiving objects: 100% (125929/125929), 32.80 MiB | 17.67 MiB/s, done.
Resolving deltas: 100% (81823/81823), done.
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
HEAD is now at 421dc0502 Merge pull request #3 from SgrrZhf/topics/huizha01/2.9.0-updates
HEAD is now at 421dc0502 Merge pull request #3 from SgrrZhf/topics/huizha01/2.9.0-updates
=== updating uoscore-uedhoc (modules/lib/uoscore-uedhoc):
--- uoscore-uedhoc: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/uoscore-uedhoc/.git/
--- uoscore-uedhoc: fetching, need revision 5fe2cb613bd7e4590bd1b00c2adf181ac0229379
remote: Enumerating objects: 7321, done.
remote: Counting objects: 100% (7321/7321), done.
remote: Compressing objects: 100% (1909/1909), done.
remote: Total 7321 (delta 5426), reused 7128 (delta 5236), pack-reused 0 (from 0)
Receiving objects: 100% (7321/7321), 2.38 MiB | 12.68 MiB/s, done.
Resolving deltas: 100% (5426/5426), done.
From https://github.com/zephyrproject-rtos/uoscore-uedhoc
 * [new branch]      zephyr     -> refs/west/zephyr
HEAD is now at 5fe2cb6 2.2.1
HEAD is now at 5fe2cb6 2.2.1
=== updating zcbor (modules/lib/zcbor):
--- zcbor: initializing
Initialized empty Git repository in /Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/modules/lib/zcbor/.git/
--- zcbor: fetching, need revision 67fd8bb88d3136738661fa8bb5f9989103f4599e
remote: Enumerating objects: 5877, done.
remote: Counting objects: 100% (1572/1572), done.
remote: Compressing objects: 100% (400/400), done.
remote: Total 5877 (delta 1317), reused 1172 (delta 1172), pack-reused 4305 (from 2)
Receiving objects: 100% (5877/5877), 1.67 MiB | 4.05 MiB/s, done.
Resolving deltas: 100% (3569/3569), done.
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
HEAD is now at 67fd8bb Update version from 0.6.99 to 0.7.0
HEAD is now at 67fd8bb Update version from 0.6.99 to 0.7.0
(.venv) $
(.venv) $ west zephyr-export
Zephyr (/Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/zephyr/share/zephyr-package/cmake)
has been added to the user package registry in:
~/.cmake/packages/Zephyr

ZephyrUnittest (/Users/asakunotomohiro/study勉強用Githubリポジトリ/zmk.zmkfirmware/zephyr/share/zephyrunittest-package/cmake)
has been added to the user package registry in:
~/.cmake/packages/ZephyrUnittest

(.venv) $
(.venv) $ pip3 install -r zephyr/scripts/requirements-base.txt
Ignoring windows-curses: markers 'sys_platform == "win32"' don't match your environment
Requirement already satisfied: pyelftools>=0.27 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 7)) (0.32)
Requirement already satisfied: PyYAML>=5.1 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 11)) (6.0.2)
Requirement already satisfied: pykwalify in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 14)) (1.8.0)
Requirement already satisfied: canopen in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 17)) (2.4.1)
Requirement already satisfied: packaging in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 18)) (24.2)
Collecting progress (from -r zephyr/scripts/requirements-base.txt (line 19))
  Downloading progress-1.6.1-py3-none-any.whl.metadata (4.3 kB)
Requirement already satisfied: psutil in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 20)) (7.0.0)
Requirement already satisfied: pylink-square in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 21)) (1.6.0)
Requirement already satisfied: pyserial in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 22)) (3.5)
Requirement already satisfied: requests in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 23)) (2.32.4)
Requirement already satisfied: anytree in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 26)) (2.13.0)
Requirement already satisfied: intelhex in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 29)) (2.3.0)
Requirement already satisfied: west>=0.14.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-base.txt (line 33)) (1.4.0)
Requirement already satisfied: docopt>=0.6.2 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pykwalify->-r zephyr/scripts/requirements-base.txt (line 14)) (0.6.2)
Requirement already satisfied: python-dateutil>=2.8.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pykwalify->-r zephyr/scripts/requirements-base.txt (line 14)) (2.9.0.post0)
Requirement already satisfied: ruamel.yaml>=0.16.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pykwalify->-r zephyr/scripts/requirements-base.txt (line 14)) (0.18.14)
Requirement already satisfied: python-can>=3.0.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from canopen->-r zephyr/scripts/requirements-base.txt (line 17)) (4.6.0)
Requirement already satisfied: six in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pylink-square->-r zephyr/scripts/requirements-base.txt (line 21)) (1.17.0)
Requirement already satisfied: charset_normalizer<4,>=2 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from requests->-r zephyr/scripts/requirements-base.txt (line 23)) (3.4.3)
Requirement already satisfied: idna<4,>=2.5 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from requests->-r zephyr/scripts/requirements-base.txt (line 23)) (3.10)
Requirement already satisfied: urllib3<3,>=1.21.1 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from requests->-r zephyr/scripts/requirements-base.txt (line 23)) (2.5.0)
Requirement already satisfied: certifi>=2017.4.17 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from requests->-r zephyr/scripts/requirements-base.txt (line 23)) (2025.8.3)
Requirement already satisfied: colorama in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from west>=0.14.0->-r zephyr/scripts/requirements-base.txt (line 33)) (0.4.6)
Requirement already satisfied: wrapt~=1.10 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from python-can>=3.0.0->canopen->-r zephyr/scripts/requirements-base.txt (line 17)) (1.17.2)
Requirement already satisfied: typing_extensions>=3.10.0.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from python-can>=3.0.0->canopen->-r zephyr/scripts/requirements-base.txt (line 17)) (4.12.2)
Requirement already satisfied: ruamel.yaml.clib>=0.2.7 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from ruamel.yaml>=0.16.0->pykwalify->-r zephyr/scripts/requirements-base.txt (line 14)) (0.2.12)
Downloading progress-1.6.1-py3-none-any.whl (9.8 kB)
Installing collected packages: progress
Successfully installed progress-1.6.1

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $
(.venv) $ pip3 install -r zephyr/scripts/requirements-extras.txt
Requirement already satisfied: anytree in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 4)) (2.13.0)
Requirement already satisfied: gitlint in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 7)) (0.19.1)
Requirement already satisfied: junit2html in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 10)) (31.0.2)
Requirement already satisfied: clang-format>=15.0.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 13)) (20.1.8)
Requirement already satisfied: lpc_checksum in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 16)) (3.0.0)
Requirement already satisfied: Pillow>=10.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 19)) (11.3.0)
Requirement already satisfied: imgtool>=1.9 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 22)) (2.2.0)
Requirement already satisfied: grpcio-tools>=1.47.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 25)) (1.68.0)
Requirement already satisfied: protobuf>=3.20.3 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 26)) (5.29.5)
Requirement already satisfied: PyGithub in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 29)) (2.7.0)
Requirement already satisfied: graphviz in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from -r zephyr/scripts/requirements-extras.txt (line 32)) (0.21)
Collecting zcbor>=0.6.0 (from -r zephyr/scripts/requirements-extras.txt (line 35))
  Downloading zcbor-0.9.1-py3-none-any.whl.metadata (2.0 kB)
Requirement already satisfied: gitlint-core==0.19.1 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from gitlint-core[trusted-deps]==0.19.1->gitlint->-r zephyr/scripts/requirements-extras.txt (line 7)) (0.19.1)
Requirement already satisfied: arrow>=1 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r zephyr/scripts/requirements-extras.txt (line 7)) (1.2.3)
Requirement already satisfied: click>=8 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r zephyr/scripts/requirements-extras.txt (line 7)) (8.1.3)
Requirement already satisfied: sh>=1.13.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r zephyr/scripts/requirements-extras.txt (line 7)) (1.14.3)
Requirement already satisfied: python-dateutil>=2.7.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from arrow>=1->gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r zephyr/scripts/requirements-extras.txt (line 7)) (2.9.0.post0)
Requirement already satisfied: jinja2>=3.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from junit2html->-r zephyr/scripts/requirements-extras.txt (line 10)) (3.1.6)
Requirement already satisfied: intelhex<3.0.0,>=2.3.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from lpc_checksum->-r zephyr/scripts/requirements-extras.txt (line 16)) (2.3.0)
Requirement already satisfied: cbor2 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from imgtool>=1.9->-r zephyr/scripts/requirements-extras.txt (line 22)) (5.6.5)
Requirement already satisfied: cryptography>=40.0.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from imgtool>=1.9->-r zephyr/scripts/requirements-extras.txt (line 22)) (44.0.3)
Requirement already satisfied: pyyaml in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from imgtool>=1.9->-r zephyr/scripts/requirements-extras.txt (line 22)) (6.0.2)
Requirement already satisfied: grpcio>=1.68.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from grpcio-tools>=1.47.0->-r zephyr/scripts/requirements-extras.txt (line 25)) (1.74.0)
Requirement already satisfied: setuptools in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from grpcio-tools>=1.47.0->-r zephyr/scripts/requirements-extras.txt (line 25)) (80.9.0)
Requirement already satisfied: pynacl>=1.4.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (1.5.0)
Requirement already satisfied: requests>=2.14.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (2.32.4)
Requirement already satisfied: pyjwt>=2.4.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from pyjwt[crypto]>=2.4.0->PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (2.10.1)
Requirement already satisfied: typing-extensions>=4.5.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (4.12.2)
Requirement already satisfied: urllib3>=1.26.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (2.5.0)
Requirement already satisfied: regex>=2022.3.15 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from zcbor>=0.6.0->-r zephyr/scripts/requirements-extras.txt (line 35)) (2025.7.34)
Requirement already satisfied: cffi>=1.12 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from cryptography>=40.0.0->imgtool>=1.9->-r zephyr/scripts/requirements-extras.txt (line 22)) (1.17.1)
Requirement already satisfied: pycparser in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from cffi>=1.12->cryptography>=40.0.0->imgtool>=1.9->-r zephyr/scripts/requirements-extras.txt (line 22)) (2.22)
Requirement already satisfied: MarkupSafe>=2.0 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from jinja2>=3.0->junit2html->-r zephyr/scripts/requirements-extras.txt (line 10)) (3.0.2)
Requirement already satisfied: six>=1.5 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from python-dateutil>=2.7.0->arrow>=1->gitlint-core==0.19.1->gitlint-core[trusted-deps]==0.19.1->gitlint->-r zephyr/scripts/requirements-extras.txt (line 7)) (1.17.0)
Requirement already satisfied: charset_normalizer<4,>=2 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from requests>=2.14.0->PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (3.4.3)
Requirement already satisfied: idna<4,>=2.5 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from requests>=2.14.0->PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (3.10)
Requirement already satisfied: certifi>=2017.4.17 in /Users/asakunotomohiro/zephyrproject/.venv/lib/python3.13/site-packages (from requests>=2.14.0->PyGithub->-r zephyr/scripts/requirements-extras.txt (line 29)) (2025.8.3)
Downloading zcbor-0.9.1-py3-none-any.whl (74 kB)
Installing collected packages: zcbor
Successfully installed zcbor-0.9.1

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $
```

次の手順は、[Zephyr SDKのインストール](#keyboard_zmk_installZephyrsdk)に続く。  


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

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $ deactivate	←☆この仮想環境から抜け出る。
```


<a id="keyboard_zmk_installZephyrsdk"></a>
### zmk環境構築用としてZephyr SDKのインストール。
今回もやっていることは合っているのか？  
~~[ツールチェーンZephyr SDK](https://docs.zephyrproject.org/latest/develop/toolchains/zephyr_sdk.html)の導入方法に従うのだろう~~。  
私が持っているキーボードで言えば、**an MCU board add-on**にあたると思っているため、[Building and Flashing](https://zmk.dev/docs/development/local-toolchain/build-flash?build-opts=addonMcu)で進めていく。  

以下、ccache(キャッシュ)の削除。
```terminal
(.venv) $ ccache -s
Cacheable calls:      0 / 976 ( 0.00%)
  Hits:               0
    Direct:           0
    Preprocessed:     0
  Misses:             0
Uncacheable calls:  976 / 976 (100.0%)
Local storage:
  Cache size (GiB): 0.0 / 5.0 ( 0.00%)
(.venv) $ ccache -C
Clearing... 100.0% [===================================================================================================]
(.venv) $ ccache -s
Cacheable calls:      0 / 976 ( 0.00%)
  Hits:               0
    Direct:           0
    Preprocessed:     0
  Misses:             0
Uncacheable calls:  976 / 976 (100.0%)
Local storage:
  Cache size (GiB): 0.0 / 5.0 ( 0.00%)
(.venv) $ ccache -Cz	←☆完全なキャッシュの削除。
Clearing... 100.0% [===================================================================================================]
Statistics zeroed
(.venv) $ ccache -s
Local storage:
  Cache size (GiB): 0.0 / 5.0 ( 0.00%)
(.venv) $
(.venv) $ west build -p -b planck_rev6	←☆ビルドコマンド例。
```

<details><summary>ボツ。</summary>

```terminal
$ cd ~/zephyrproject/zephyr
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

</details>


<a id="keyboard_zmk_zephyr_kaleidoscope_python_build"></a>
### zmk環境構築用にkeyboardioのzmk環境をクローンした環境でコンパイル実施。
結果的に失敗した。  
どうすればいいのかわからない。  

モジュールのコンパイル方法：<https://zmk.dev/docs/features/modules#building-with-modules>  
[マニフェスト](https://docs.zephyrproject.org/3.5.0/develop/west/manifest.html)の書き方も調べる必要があるようだ。  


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
$ source /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/bin/activate
(.venv) $ pip install west	←☆またインストールするのか(上記でやったのに、仮想環境だったばかりに今回も同じことを実施)。
Collecting west
  Using cached west-1.4.0-py3-none-any.whl.metadata (18 kB)
Collecting colorama (from west)
　　　・
　　　・
　　　・
Using cached six-1.17.0-py2.py3-none-any.whl (11 kB)
Installing collected packages: docopt, six, ruamel.yaml.clib, PyYAML, packaging, colorama, ruamel.yaml, python-dateutil, pykwalify, west
Successfully installed PyYAML-6.0.2 colorama-0.4.6 docopt-0.6.2 packaging-25.0 pykwalify-1.8.0 python-dateutil-2.9.0.post0 ruamel.yaml-0.18.14 ruamel.yaml.clib-0.2.12 six-1.17.0 west-1.4.0

[notice] A new release of pip is available: 25.1.1 -> 25.2
[notice] To update, run: pip install --upgrade pip
(.venv) $
(.venv) $ west init	←☆初期化(失敗)。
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
　　　・
　　　・
　　　・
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
　　　・
　　　・
　　　・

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
(.venv) $ west build -p always -b reel_board samples/basic/blinky	←☆成功。
-- west build: making build dir /Users/asakunotomohiro/zephyrproject/zephyr/build pristine
-- west build: generating a build system
Loading Zephyr default modules (Zephyr base).
-- Application: /Users/asakunotomohiro/zephyrproject/zephyr/samples/basic/blinky
-- CMake version: 4.1.0
-- Found Python3: /Users/asakunotomohiro/study勉強用Githubリポジトリ/keyboardio-preonic-zmk-config/.venv/bin/python3.13 (found suitable version "3.13.5", minimum required is "3.10") found components: Interpreter
　　　・
　　　・
　　　・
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
zmkでビルドする方法は諦める。  


<a id="keyboard_kaleidoscope_modernization"></a>
### フォーク内容を最新のフォーク元に合わせる(`git remote add upstream`)。
基本は、公式の[フォークを同期する](https://docs.github.com/ja/pull-requests/collaborating-with-pull-requests/working-with-forks/syncing-a-fork)方法をとる。  
※この記述内容は、[Gitの勉強_作業メモなど何でも詰め込む.md](../Git作業メモ/Gitの勉強_作業メモなど何でも詰め込む.md#gitPocketReference21015gitremoteaddupstream)と同じ(作業結果などは異なるが)。

* 基本同期作業。  
  1. フォーク元を登録。  
     `git remote add upstream https://github.com/[プロジェクト(アカウント)名]/[リポジトリ名].git`  
  1. リモートリポジトリの最新情報をローカルリポジトリに取得する(ローカルブランチは安全)。  
     `git fetch upstream`  
  1. 現在のブランチ状況の確認。  
     `git branch -ar`  
  1. フォークのデフォルトブランチをアクティブにする。  
     `git checkout master`  
     ※フォーク元によっては、**main**になっているはず。  
  1. フォーク元の最新版コミットを取り込む。  
     `git merge upstream/master`  
     ※フォーク元によっては、**upstream/main**になっているはず。  
     ※ローカルブランチに一意のコミットがなかった場合、Gitは早送りを実行する(はず)。  
     ※マージによって、競合が発生する場合は、解消する必要がある。  

以下、オプションなしのリモートリポジトリ表示。
```terminal
$ #git clone https://github.com/asakunotomohiro/Kaleidoscope keyboardio.preonic	←☆フォークしたリポジトリ。
$ pwd
/Users/asakunotomohiro/study勉強用Githubリポジトリ/Kaleidoscope-Keyboardio-Preonic/
$ git lol
*   1f8a9a02 ce946d00 c29ba865 (HEAD -> master) 'github.com/keyboardio/Kaleidoscope'最新化。
|\
| * c29ba865 6e2080fb (upstream/master) make format
| * 6e2080fb 92534df5 Add direction-aware debouncing for Preonic rotary encoders
| * 92534df5 3941560f Format code
| * 3941560f aab24db3 Fix BLE mouse button clicks on macOS with platform-specific solution
| * aab24db3 de010df6 format code
| * de010df6 3ca1a765 format code
| * 3ca1a765 51bc26d4 Add rainbow boot greeting effect for Preonic keyboard
| * 51bc26d4 44b9bf64 Fix Preonic layout rendering for bluetooth
| * 44b9bf64 c72ecf72 Fix BLE key detection to prevent conflict with consumer brightness down
| * c72ecf72 248112fc Fix incorrect use of xQueueOverwrite on multi-item queue in BLE HID
| * 248112fc ce946d00 Fix udev ENV assignment operator syntax
|/
* ce946d00 3de90525 (origin/master, origin/HEAD) Add an API-compatible version of the Colormap plugin that's designed for the Preonic (and keyboards like it) that have LEDs that don't map 1-to-1 to the keys on the keyboard.
* 3de90525 c61d313e BLE/Bluefruit: Clean up debugging and simplify pairing logic
* c61d313e 7cf53b70 BLE/Bluefruit: Add intelligent connection validation after extended sleep
* 7cf53b70 fab9c183 Initial implementation of a Preonic device plugin
* fab9c183 641b2e9b NRF52Flash: Add filesystem health check and recovery mechanisms
* 641b2e9b d270281f Remove incomplete LED Indicators example
$ git remote -v
origin	https://github.com/asakunotomohiro/Kaleidoscope (fetch)
origin	https://github.com/asakunotomohiro/Kaleidoscope (push)
upstream	https://github.com/keyboardio/Kaleidoscope.git (fetch)	←☆過去の作業が残っていた。
upstream	https://github.com/keyboardio/Kaleidoscope.git (push)
$ #cd Kaleidoscope-Keyboardio-Preonic	←☆クローン後のディレクトリに移動(移動済み)。
$ #git tag	←☆操作不要？
$ #git log -1	←☆私の最新版は古くなっているはず。
$ #git remote add upstream https://github.com/keyboardio/Kaleidoscope.git	←☆フォーク元を登録(登録済み)。
$ #git remote -v	←☆操作省略。
$ git fetch upstream	←☆リモートリポジトリの最新情報をローカルリポジトリに取得する。
remote: Enumerating objects: 312, done.
remote: Counting objects: 100% (210/210), done.
remote: Compressing objects: 100% (33/33), done.
remote: Total 312 (delta 175), reused 181 (delta 174), pack-reused 102 (from 1)
Receiving objects: 100% (312/312), 50.50 KiB | 630.00 KiB/s, done.
Resolving deltas: 100% (215/215), completed with 27 local objects.
From https://github.com/keyboardio/Kaleidoscope
 * [new branch]        f/preonic-storage-updates          -> upstream/f/preonic-storage-updates
 * [new branch]        feature/preonic-encoder-debouncing -> upstream/feature/preonic-encoder-debouncing
   c29ba865..223c9b47  master                             -> upstream/master
$ git branch	←☆ローカルブランチ確認。
* master
$ git branch -avr	←☆現在のブランチ状況の確認。
  origin/HEAD                                       -> origin/master
  origin/master                                     ce946d00 Add an API-compatible version of the Colormap plugin that's designed for the Preonic (and keyboards like it) that have LEDs that don't map 1-to-1 to the keys on the keyboard.
  upstream/atreus2/example-layout                   381f4da6 wip: switch to number rows
  upstream/b/autoshift/enable-for-the-model100      b37f8299 Model100: Enable the AutoShift & AutoShiftConfig plugins by default
  upstream/bugfix/quiet-warnings                    d119c2c9 Clean up a couple of warnings related to default colormaps and palettes that were causing warnings when building against a newer compiler.
  upstream/charshift/configuration                  0cc060e4 wip: focus fix
  upstream/device/normcore                          d8c5b089 sketch of normcore keyboard
  upstream/epan/build/cmake                         978097bb Generate device.h to avoid cmake problem with computed includes.
  upstream/epan/build/justlib                       601bfdba Delete obsolete fake-gtest library.
  upstream/epan/testing/hello-simulator             25b4ba32 [Broken] gtest-arduino is supposed being build, but the .a is nowhere to be found.
  upstream/epan/testing/issue-840                   5b178816 Issue #840: Fix verified by test. Regression test added.
  upstream/epan/testing/main                        ef2b587b Add wrap-up items to testing/TODO.txt.
  upstream/epan/testing/readable                    def72e6d Remove test dependency on change to KeyboardioHID/src/HIDReportObserver.h.
  upstream/examples/factory-firmware                b2d4b8b3 ci
  upstream/f/automatic-build-nightly                ff86fe1e Automatically publish a kaleidoscope bundle on every commit for Arduino users who want to live on the bleading edge
  upstream/f/device-keyboardio-alto                 88e8d9e2 force a rebuild of our BSPs
  upstream/f/driver/keyboardiohid                   567a84a7 Document incorporation of KeyboardioHID as a driver in NEWS.md
  upstream/f/driver/keyboardiohid-orig              290a4db2 The simulator hadn't been updated for these changes
  upstream/f/exhale-docs                            63f59daa * A first pass at trying to get doxygen and exhale and breathe to play   nice so we can have api-level docs
  upstream/f/generate-keymap-data-file              b256ff47 Format code
  upstream/f/keyboardio-model-100                   9d9b16dc Astyle
  upstream/f/keymap-cache-redesign                  a98074ae Move the live composite keymap cache back into the Layer object
  upstream/f/layernames/bound-checks                3bee0ae7 wip
  upstream/f/model101                               7b39908b update copyrights
  upstream/f/plugin-mixins                          640ef190 port the rest of the 'onNameQuery' implementations over to the mixin
  upstream/f/preonic-storage-updates                ec4f9b7a Hopefullly fix Kaleidoscope storage corruption by eliminating seek(0) pattern
  upstream/f/qukeys/timeout-config                  85a7afe4 Qukeys: Add a bare-bones QukeysConfig plugin
  upstream/f/remove-mixed-eeprom-and-progmem-layers 99ca12e0 A first pass at removing mixed progmem and EEPROM Keymaps
  upstream/f/samd-testbed                           620fbdb6 For the moment, install the adafruit boards, since that's where we get the compiler and tools we want for the samd
  upstream/f/sonic-themes                           a13658bc wip sonic themes plugin.
  upstream/f/testing-event-queue                    ab7e4187 Update Redial testcase to use default keymap
  upstream/feature/preonic-encoder-debouncing       7f826a7f Hopefullly fix Kaleidoscope storage corruption by eliminating seek(0) pattern
  upstream/hardware/ploopy                          6db44b88 wip: ploopyenc
  upstream/idleleds/suspend-resume                  8d0a9ac0 IdleLEDs: Implement a .suspend() and a .resume() method
  upstream/jesse/space-cadet                        621ebf79 First pass at a build for the spacecadet that compiles
  upstream/macros/rearchitecture                    46038df0 Macros: Make it possible to read macros from sources other than PROGMEM
  upstream/master                                   223c9b47 format led indocators
  upstream/plugin/custom-key-labels                 066f2158 [wip] New plugin: CustomKeyLabels
  upstream/pointing-device                          bb95be48 wip
  upstream/pr_host_keymap                           c929f13d Added all available Linux XKB keymaps
  upstream/testing                                  736d13bd wip: docker stuff
  upstream/tmp/zagdul                               ad6f7bb0 remove some debugging
  upstream/wip/rcm-stm32                            9b6d6595 wip
  upstream/wip/refactor-focus                       961853e3 A very rough WIP of a potential refactor of focus. It compiles but I haven't even uploaded it to a device.
$ git checkout master	←☆フォークのデフォルトブランチをアクティブにする(すでにアクティブ)。
$ git merge upstream/master	←☆フォーク元の最新版コミットを取り込む。
$ git branch
$ gitll
$ git log -2
$
```


<a id="keyboard_kaleidoscope_makesetup"></a>
### Kaleidoscope環境構築(セットアップ)
何のための作業なのかわからないが、公式では、コンパイラツールチェーン(?)・arduino-cli・プラットフォームサポートのためにやるようだ。  
Arduinoを導入するためなのだろう・・・別でインストールさせればいいように思うが、なぜキーマップ変更作業の一部に組み込んでいるのだろう。  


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
-rw-r--r--  1 asakunotomohiro  staff  21414  8  9 23:38 Preonic.ino	←☆これがキーマップファイル(これを変更する)。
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
Using Kaleidoscope from /Users/study勉強用Githubリポジトリ/kaleidoscope/
Building in quiet mode. For a lot more information, add 'VERBOSE=1' to the beginning of your call to /Library/Developer/CommandLineTools/usr/bin/make
/Users/study勉強用Githubリポジトリ/kaleidoscope/.arduino/data/packages/keyboardio/hardware/nrf52/2025.8.7232800/tools/uf2conv/uf2conv.py:177: SyntaxWarning: invalid escape sequence '\s'
  words = re.split('\s+', line)
Firmware build at /var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T//kaleidoscope-asakunotomohiro/output/858009756-Preonic.ino/Preonic-v1.99.9-238-g1f8a9a-dirty.hex
If your keyboard needs you to do something to put it in flashing mode, do that now.

When you're ready to proceed, press 'Enter'.


Upgrading target on /dev/cu.usbmodem1101 with DFU package /private/var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/kaleidoscope-asakunotomohiro/output/858009756-Preonic.ino/Preonic.ino.zip. Flow control is disabled, Single bank, Touch disabled
########################################
########################################
########################################
########################################
########################################
########################################
########################################
########################################
########################################
########################################
########################################
########################################
###########################
Activating new firmware
Device programmed.
New upload port: /dev/cu.usbmodem1101 (serial)
$ echo $?
0
$ tarview /private/var/folders/c3/0s8xw01169qc2x42yn7_7v000000gn/T/kaleidoscope-asakunotomohiro/output/2636821494-Preonic.ino/Preonic.ino.zip
-rw-r--r--  0 0      0          14  8 14 19:27 Preonic.ino.dat
-rw-r--r--  0 0      0      259312  8 14 19:27 Preonic.ino.bin
-rw-r--r--  0 0      0         470  8 14 19:27 manifest.json
$
```
~~いつまでたっても書き込めない~~。  
~~キーマップ変更用ファイルを間違えたと思ったが、そんなこともなかった~~。  
~~<https://chrysalis.keyboard.io/>で**Preonic.ino.zip**ファイルを読み込ませたが焼き付けなかった~~。  
~~書き込みに成功しているのだが、なぜか書き込めていない~~。  
~~なぜだ!?~~  

~~書き込み先のポートは合っているんだよ(<https://chrysalis.keyboard.io/>で表示されるポート番号と一致しているため)~~。  

~~キーマップ変更に、zipファイルを使っている~~。  
~~そして、この中身にhexファイルはないが、問題ないのか？~~  
~~それでも、[chrysalis](https://chrysalis.keyboard.io/)サイトでファームウェア更新に使うファイルはzipファイルだから問題なさそうだけど・・・~~。  

Nabi Yangさんに、手助けしてもらい、何とかファームウェア更新ができた。  
<https://discord.com/channels/492408953041321984/1214287365967978646/1405573011611844638>  
やったね。  

それでもちょっとした妥協はあった。  
それは、上記の`make flash`コマンドで生成した**zipファイル**を手動で[chrysalisサイト](https://chrysalis.keyboard.io/)でファームウェア更新をすること。  
そのとき、工場出荷状態用の**Erase everything on your keyboard, restoring it to factory defaults.**を有効にしておくことを忘れないようにして、ファームウェア更新する。  



以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
