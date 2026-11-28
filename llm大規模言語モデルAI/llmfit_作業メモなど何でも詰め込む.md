# llmfit作業で得た知見全てをここに記録する。

<a name="llmfitReferenceURL"></a>
## 参考URL
公式ページ：
[llmfit](https://www.llmfit.org)  
Githubページ：<https://github.com/AlexsJones/llmfit>  

* 目次  
  * [llmfitの概要](#llmfitsummary)  
  * [llmfitのインストール(Mac)](#llmfitinstall)  
  * [llmfitからLLMの取得？](#llmfitcmdcli)  
  * [llmfitから自端末の性能取得](#llmfitcmdsystem)  
  * [llmfitからLLM一覧取得](#llmfitcmdfit_n10)  
  * [llmfitからLLMを探す](#llmfitcmdsearch)  
  * [ローカルLLM構築](#localLLMconstruction)  
  * [ローカルLLM利用](#localLLMuse)  
    * [ローカルLLMのサーバ利用作業](#llm_cmd_local_server)  
    * [ローカルLLMのサーバ利用作業(API取得)](#llm_cmd_local_serverapi)  
    * [ローカルLLMのチャット利用作業](#llm_cmd_local_chat)  


---
<a name="llmfitsummary"></a>
## llmfitの概要



<a name="llmfitinstall"></a>
### llmfitのインストール
**ターミナル**からインストールする。  
コマンド：`brew install llmfit`  

<a name="llmfitinstall_cmdinstall"></a>
<details><summary>インストール作業。</summary>

以下、実施。
```terminal
$ brew install llmfit
==> Auto-updating Homebrew...
Adjust how often this is run with `$HOMEBREW_AUTO_UPDATE_SECS` or disable with
`$HOMEBREW_NO_AUTO_UPDATE=1`. Hide these hints with `$HOMEBREW_NO_ENV_HINTS=1` (see `man brew`).
==> Auto-updated Homebrew!
==> Updated Homebrew from 6.0.13 (f0315f66a7) to 6.0.18 (5df565fc5f).
Updated 2 taps (homebrew/core and homebrew/cask).
==> New Formulae
awww: Answer to your Wayland Wallpaper Woes
b4n: Terminal user interface (TUI) for Kubernetes API written in Rust
bluetuith: Cross-platform TUI bluetooth manager
cliphist: Wayland clipboard manager with support for multimedia
cuttlefish: Build compacted de Bruijn graphs from references or reads
delly: Structural variant discovery by paired-end and split-read analysis
dnsglobe: Global DNS propagation checker TUI
evnx: Comprehensive CLI tool for managing .env files
flite: Small fast and portable speech synthesis system
fluxcd: Open and extensible continuous delivery solution for Kubernetes
fusesoc: Package manager and build abstraction tool for HDL code
git-pkgs-brief: Tool that detects and reports a project's toolchain, configuration, and more
git-pkgs-forge: Go library and CLI for working with git forges
git-pkgs-proxy: Lightweight caching proxy for package registries
honker: SQLite message queue extension
httpx2: HTTP client library for Python
inshellisense: IDE style command-line auto complete
kata: Local-first, federated issue tracker for humans and coding agents
lazy-tmux: Save all your tmux sessions and lazy restore them
lazyrsync: Terminal UI for rsync, written in Rust
lfk: Terminal user interface for navigating and managing Kubernetes clusters
libyang: YANG data modeling language library
livebook-cli: Code notebooks for Elixir developers
lld@22: LLVM Project Linker
lldb: Next generation, high-performance debugger
llvm@22: Next-gen compiler infrastructure
modal: Client library and CLI for Modal
nats: Utility for NATS Server and JetStream administration
network-doctor: Network troubleshooting TUI
oh-my-reddit: Beautiful Reddit threads, live in your terminal
open-code-review: AI-powered code review tool with deterministic pipelines and an LLM agent
opencrabs: Autonomous, self-improving AI agent in a single Rust binary
openkermit: Scriptable network and serial communication for UNIX and VMS
openlore: Persistent architectural memory and structural cognition for AI coding agents
oxvg: Fastest SVG toolchain for optimisation, minification, linting, and actions
pear: Peer-to-peer application runtime
podcast-dl: CLI for downloading and archiving podcasts
rammap: Extensible and performant aligner and read mapper
seqwish: Alignment to variation graph inducer
svlang: SystemVerilog compiler and language services
systemd-lsp: Language server for systemd unit files
tracy-genomics: Basecalling, alignment, assembly and deconvolution of Sanger chromatograms
tuicr: Code review TUI with vim keybindings
tytanic: Test runner for Typst projects
usbtree: Live USB device tree in your terminal
vapoursynth-vszip: VapourSynth Zig Image Process
vi-sql: Terminal UI for SQL databases
worm-scraper: Scrape Worm, Ward, and Glow-worm web serials into EPUB ebooks
xmedcon: Medical image conversion toolkit
==> New Casks
android-cli: Command-line interface for Android app development with AI agents
bb: IDE for running and orchestrating coding agents
bettercmdtab@beta: Replacement for the built-in Cmd+Tab app switcher
canario: Terminal emulator
caskhub: Native GUI for Homebrew casks
cmtrace-open: Log viewer for ConfigMgr, Intune, and Windows diagnostic logs
degr: Temperature and clock screensaver
diversion: Cloud-native version control CLI and agent
diversion-app: Desktop app for Diversion version control
ds4-control: Menu bar pane for DeepSeek V4 via DwarfStar
easydmg: One click DMG installs
esphome-device-builder: Desktop app to create, edit and install your ESPHome device configurations
font-annotationmono-nerd-font
font-googlesanscode-nerd-font
font-jetendard
font-luciole
font-nexon-bazzi
font-nexon-football-gothic
font-nexon-kart-gothic
font-nexon-lv1-gothic
font-nexon-lv2-gothic
font-nexon-maplestory
font-suite
gamemaker@lts: Complete development tool for making 2D games
glean: Workplace search and AI assistant
grok-bot: AI teammates that work across your apps and tools
headroom: Reduce token usage for Claude Code and Codex
kirocrew: Persistent AI development workspace with multi-agent support
koreader: Document viewer for e-ink devices
lemonade-server: Local LLM server with GPU and NPU acceleration
lm-studio-bionic: AI agent for working with open models
luna-display: Use your iPad as a wireless second display
luna-secondary: Turn a computer or tablet into a second display
meetingrecorder: Recorder for meetings capturing mic and system audio
mend: Application security scanning CLI
mongrel: Database workbench with terminals, containers, Kubernetes, and API client
muse-code: Interactive terminal coding agent
orbit: Multiple Google accounts in isolated sessions in one window
owlocr: On-device OCR for screenshots, images, and PDFs
petdex: Desktop pet that reflects coding agent activity
phosphene: Custom video wallpapers for the desktop and lock screen
redot: Multi-platform 2D and 3D game engine
sentry-cli: Command-line utility to interact with Sentry
sina-finance: Stock market data and financial news platform
space-rabbit: Removes animations when switching between Spaces
spacejump: Menu bar utility to name and switch desktop Spaces
subtitle-edit: Subtitle editor
switchy: Switch Magic Keyboard, Trackpad and Mouse between Macs
tauritavern: SillyTavern-compatible native client
textream: Teleprompter that highlights scripts in real time as you speak
tickernotch: Tickers, news, weather and social counters beside the notch or in the menu bar
tight-studio: Screen recorder and video editor
unity-cli: Command-line interface for Unity
unity-hub@beta: Management tool for Unity
warp-agent-cli: Agentic development environment for command-line workflows
work-louder-input: Keyboard configurator for Work Louder devices
zcode: AI-assisted development environment

You have 47 outdated formulae and 1 outdated cask installed.


The 6.0.18 changelog can be found at:
  https://github.com/Homebrew/brew/releases/tag/6.0.18
Warning: The following taps are not trusted:
  osx-cross/arm
  osx-cross/avr
  qmk/qmk

Homebrew is currently ignoring formulae, casks and commands from these taps because tap trust is required.

Prefer trusting only the specific formulae, casks or commands you need.
Trust installed formulae from these taps with:
  brew trust --formula osx-cross/arm/arm-gcc-bin@8 osx-cross/arm/arm-none-eabi-binutils osx-cross/arm/arm-none-eabi-gcc@9
  brew trust --formula osx-cross/avr/avr-binutils osx-cross/avr/avr-gcc@8 osx-cross/avr/avr-gcc@9
  brew trust --formula qmk/qmk/hid_bootloader_cli qmk/qmk/mdloader qmk/qmk/qmk
Trust other specific casks and commands with:
  brew trust --cask <user>/<tap>/<cask>
  brew trust --command <user>/<tap>/<command>
Whole-tap trust is broader and includes all current and future formulae,
casks and commands from the listed taps. Trust whole taps with:
  brew trust osx-cross/arm osx-cross/avr qmk/qmk
Untap them with:
  brew untap osx-cross/arm osx-cross/avr qmk/qmk
To disable trust checks:
  export HOMEBREW_NO_REQUIRE_TAP_TRUST=1
This is not recommended and will be removed in a later release.
For more information, see:
  https://docs.brew.sh/Tap-Trust
==> Downloading bottle manifests
✔︎ Bottle Manifest llmfit (1.1.10)                                Downloaded   14.7KB/ 14.7KB
==> Would install 1 formula:
llmfit
==> Fetching downloads for: llmfit
✔︎ Bottle llmfit (1.1.10)                                         Downloaded    5.7MB/  5.7MB
==> Pouring llmfit--1.1.10.arm64_tahoe.bottle.tar.gz
🍺  /opt/homebrew/Cellar/llmfit/1.1.10: 7 files, 27.4MB
==> Cleanup
==> llmfit
Disable this behaviour by setting `HOMEBREW_NO_INSTALL_CLEANUP=1`.
Hide these hints with `HOMEBREW_NO_ENV_HINTS=1` (see `man brew`).
==> `brew cleanup` has not been run in the last 30 days, running now...
Disable this behaviour by setting `HOMEBREW_NO_INSTALL_CLEANUP=1`.
Hide these hints with `HOMEBREW_NO_ENV_HINTS=1` (see `man brew`).
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/direnv--2.37.1... (6.4MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/direnv_bottle_manifest--2.37.1... (14.9KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/libraqm--0.10.5... (17.0KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/lua--5.5.0... (341.6KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/portable-ruby-4.0.5_1.arm64_big_sur.bottle.tar.gz... (12.7MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/clang-format--22.1.7... (1.4MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/pillow--12.2.0... (1.3MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/libvmaf--3.1.0... (1.1MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/unbound--1.25.1... (3MB)
Warning: Skipping avr-binutils: tap formula is not trusted
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/api-source/Homebrew/homebrew-cask/f7a7af2ead7ff78dba5dbce7badfb96c8a2fc237/Cask/goneovim.rb... (1.2KB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/Cask/Mac_Arm?type=snapshots--latest... (162.4MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/bootsnap/d1c26bd52b6caf07d5d6d9181eec8ba7e0e2905add7461d906cd2fbbf1e855c4... (1,051 files, 9.4MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/bootsnap/2233d6a0f396c1be812df8979fd02780c644f9d7eff8d545cb5f7a51a20ed57d... (1,061 files, 9.6MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/bootsnap/0ea8e32e2d5779b2ee6b057296a62d6739c9c2dd1ff3a16117c0befbac9d2c64... (1,064 files, 9.7MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/bootsnap/870722a565f75a2b7c5379250baeb6ee20ec734a0b92bab0dfe223f7699cd3df... (1,046 files, 9.3MB)
Removing: /Users/asakunotomohiro/Library/Caches/Homebrew/bootsnap/148d3a0082c45793313d4cfa2955969a9805ea8fb6e34e5cf51ee0d39c52a728... (1,040 files, 9.3MB)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/fontconfig... (2KB)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/ca-certificates... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/node... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/gnupg... (64B)
Removing: /Users/asakunotomohiro/Library/Logs/Homebrew/ruby... (64B)
Removing: /opt/homebrew/lib/python3.12/site-packages/cffi/__pycache__/__init__.cpython-312.pyc... (525B)
Removing: /opt/homebrew/lib/python3.12/site-packages/cffi/__pycache__/api.cpython-312.pyc... (50.1KB)
Removing: /opt/homebrew/lib/python3.12/site-packages/cffi/__pycache__/error.cpython-312.pyc... (1.9KB)
Removing: /opt/homebrew/lib/python3.12/site-packages/cffi/__pycache__/lock.cpython-312.pyc... (496B)
Removing: /opt/homebrew/lib/python3.12/site-packages/cffi/__pycache__/model.cpython-312.pyc... (30KB)
Pruned 0 symbolic links and 4 directories from /opt/homebrew
$
```

以下、バージョン確認。
```terminal
$ llmfit --version
llmfit 1.1.10
$
```

</details>



<a name="llmfitcmdcli"></a>
### llmfitからLLMの取得？
コマンド：`llmfit --cli`  
大量に画面出力する。  
これが何かわからない。  
自端末の性能にあったLLMが提示される？  

<a name="llmfitcli_cmd"></a>
<details><summary>自端末の性能にあったLLM一覧取得(?)作業。</summary>

以下、一部のみ表示。
```terminal
$ llmfit --cli | grep -i "nowdoor/gemma4-inspect-12b-v1"
(1681 models hidden — incompatible backend)
(standard input):96:│ 🟢 Perfect   │ nowdoor/gemma4-inspect-12b-v1                                                                                 │ nowdoor                         │ 12.0B   │ 89    │ 18.4       │ mlx-8bit  │ MLX     │ GPU  │ 24.2%   │ 262k→140k     │ 2026-08-12  │
$
```

</details>


<a name="llmfitcmdsystem"></a>
### llmfitから自端末の性能取得。
コマンド：`llmfit system --json`  
自端末の性能が取得できる。  

<a name="llmfitsystem_cmd"></a>
<details><summary>自端末の性能取得作業。</summary>

以下、一部のみ表示。
```terminal
$ llmfit system

=== System Specifications ===
CPU: Apple M1 Max (10 cores)
Total RAM: 64.00 GB
Available RAM: 57.41 GB
RAM Bandwidth: ~244 GB/s (measured)
Backend: Metal
GPU: Apple M1 Max (unified memory, 51.84 GB GPU-available of 64.00 GB shared, Metal)

$
```

</details>


<a name="llmfitcmdfit_n10"></a>
### llmfitからLLM一覧取得。
コマンド：`llmfit fit`  
自端末の性能にあった上位10位のLLMが提示される？  

<a name="llmfitfit_cmd"></a>
<details><summary>自端末にあった上位10位LLM名取得作業。</summary>

以下、上位10位を取得。
```terminal
$ llmfit fit --perfect -n 10

=== System Specifications ===
CPU: Apple M1 Max (10 cores)
Total RAM: 64.00 GB
Available RAM: 57.65 GB
RAM Bandwidth: ~243 GB/s (measured)
Backend: Metal
GPU: Apple M1 Max (unified memory, 51.84 GB GPU-available of 64.00 GB shared, Metal)

(1681 models hidden — incompatible backend)

=== Model Compatibility Analysis ===
Found 10 compatible model(s)

╭────────────┬─────────────────────────────────────────────────────────────────────┬────────────────────┬──────┬───────┬────────────┬──────────┬─────────┬──────┬───────┬───────────┬─────────────╮
│ Status     │ Model                                                               │ Provider           │ Size │ Score │ tok/s est. │ Quant    │ Runtime │ Mode │ Mem % │ Context   │ Added to HF │
├────────────┼─────────────────────────────────────────────────────────────────────┼────────────────────┼──────┼───────┼────────────┼──────────┼─────────┼──────┼───────┼───────────┼─────────────┤
│ 🟢 Perfect │ lmstudio-community/DeepSeek-R1-0528-Qwen3-8B-MLX-4bit               │ lmstudio-community │ 8.2B │ 95    │ 26.9       │ mlx-8bit │ MLX     │ GPU  │ 15.3% │ 524k→402k │ 2025-05-29  │
│ 🟢 Perfect │ lmstudio-community/DeepSeek-R1-0528-Qwen3-8B-MLX-8bit               │ lmstudio-community │ 8.2B │ 95    │ 26.9       │ mlx-8bit │ MLX     │ GPU  │ 15.3% │ 524k→402k │ 2025-05-29  │
│ 🟢 Perfect │ unsloth/DeepSeek-R1-0528-Qwen3-8B-unsloth-bnb-4bit                  │ unsloth            │ 8.4B │ 95    │ 26.3       │ mlx-8bit │ MLX     │ GPU  │ 15.6% │ 524k→401k │ —           │
│ 🟢 Perfect │ deepseek-ai/DeepSeek-R1-0528-Qwen3-8B                               │ DeepSeek           │ 8.2B │ 95    │ 26.9       │ mlx-8bit │ MLX     │ GPU  │ 15.3% │ 524k→402k │ 2025-05-29  │
│ 🟢 Perfect │ AlSamCur123/gemma-4-E4B-it-uncensored-continued                     │ alsamcur123        │ 8.0B │ 94    │ 27.5       │ mlx-8bit │ MLX     │ GPU  │ 14.3% │ 131k      │ 2026-07-29  │
│ 🟢 Perfect │ Jackrong/MLX-Qwen3.5-9B-Claude-4.6-Opus-Reasoning-Distilled-4bit    │ jackrong           │ 8.2B │ 94    │ 26.8       │ mlx-8bit │ MLX     │ GPU  │ 15.2% │ 262k      │ —           │
│ 🟢 Perfect │ Jackrong/MLX-Qwen3.5-9B-Claude-4.6-Opus-Reasoning-Distilled-v2-4bit │ jackrong           │ 8.2B │ 94    │ 26.8       │ mlx-8bit │ MLX     │ GPU  │ 15.2% │ 262k      │ —           │
│ 🟢 Perfect │ unsloth/DeepSeek-R1-Distill-Qwen-7B-unsloth-bnb-4bit                │ unsloth            │ 7.8B │ 94    │ 28.4       │ mlx-8bit │ MLX     │ GPU  │ 13.6% │ 131k      │ —           │
│ 🟢 Perfect │ unsloth/DeepSeek-R1-Distill-Qwen-7B-bnb-4bit                        │ unsloth            │ 7.8B │ 94    │ 28.1       │ mlx-8bit │ MLX     │ GPU  │ 13.7% │ 131k      │ —           │
│ 🟢 Perfect │ deepseek-ai/DeepSeek-R1-Distill-Qwen-7B                             │ DeepSeek           │ 7.6B │ 94    │ 28.9       │ mlx-8bit │ MLX     │ GPU  │ 13.4% │ 131k      │ 2025-01-20  │
╰────────────┴─────────────────────────────────────────────────────────────────────┴────────────────────┴──────┴───────┴────────────┴──────────┴─────────┴──────┴───────┴───────────┴─────────────╯
  Note: tok/s values are baseline estimates; real runtime depends on engine/runtime.
$
```

</details>


<a name="llmfitcmdsearch"></a>
### llmfitからLLMを探す。
コマンド：`llmfit search "Qwen/Qwen3.5-35B-A3B"`  
自端末の性能でギリギリまで粘れば動くだろうLLMを含んだ検索コマンド。  

<a name="llmfitsearch_cmd"></a>
<details><summary>LLM一覧からの検索作業。</summary>

以下、一部のみ表示。
```terminal
$ llmfit search "Qwen/Qwen3.5-35B-A3B"

=== Search Results for 'Qwen/Qwen3.5-35B-A3B' ===
Found 4 model(s)

╭────────┬────────────────────────────────┬──────────┬───────┬───────┬────────────┬───────────┬─────────┬──────┬───────┬─────────┬─────────────╮
│ Status │ Model                          │ Provider │ Size  │ Score │ tok/s est. │ Quant     │ Runtime │ Mode │ Mem % │ Context │ Added to HF │
├────────┼────────────────────────────────┼──────────┼───────┼───────┼────────────┼───────────┼─────────┼──────┼───────┼─────────┼─────────────┤
│ --     │ Qwen/Qwen3.5-35B-A3B-Base      │ Alibaba  │ 36.0B │ -     │ -          │ Q4_K_M    │ -       │ -    │ -     │ 262k    │ —           │
│ --     │ Qwen/Qwen3.5-35B-A3B-GPTQ-Int4 │ Alibaba  │ 36.0B │ -     │ -          │ GPTQ-Int4 │ -       │ -    │ -     │ 262k    │ —           │
│ --     │ Qwen/Qwen3.5-35B-A3B           │ Alibaba  │ 36.0B │ -     │ -          │ Q4_K_M    │ -       │ -    │ -     │ 262k    │ 2026-02-24  │
│ --     │ Qwen/Qwen3.5-35B-A3B-FP8       │ Alibaba  │ 36.0B │ -     │ -          │ Q4_K_M    │ -       │ -    │ -     │ 262k    │ —           │
╰────────┴────────────────────────────────┴──────────┴───────┴───────┴────────────┴───────────┴─────────┴──────┴───────┴─────────┴─────────────╯
$
```

</details>


---
<a name="localLLMconstruction"></a>
## ローカルLLM構築
**ターミナル**からPythonを使ってインストールする。  
コマンド：`python -m pip install -U mlx-lm`  

<a name="localllminstall_cmdinstall"></a>
<details><summary>インストール作業。</summary>

以下、作業実施。
```terminal
$ mkdir -p ~/local-llm	←☆ディレクトリ作成。
$ cd ~/local-llm	←☆ディレクトリ移動。
$ python3 -m venv .venv	←☆Pythonの仮想環境構築。
$ source .venv/bin/activate	←☆Pythonの仮想環境読み込み。
$ python -m pip install -U pip	←☆Pythonアドオンインストール。
Requirement already satisfied: pip in ./.venv/lib/python3.14/site-packages (26.2.1)
$ python -m pip install -U mlx-lm	←☆LLMインストール(コレ)。
Collecting mlx-lm
  Downloading mlx_lm-0.31.3-py3-none-any.whl.metadata (9.5 kB)
Collecting mlx>=0.31.2 (from mlx-lm)
  Downloading mlx-0.32.2-cp314-cp314-macosx_26_0_arm64.whl.metadata (5.9 kB)
Collecting numpy (from mlx-lm)
  Downloading numpy-2.5.2-cp314-cp314-macosx_14_0_arm64.whl.metadata (6.6 kB)
Collecting transformers>=5.0.0 (from mlx-lm)
  Downloading transformers-5.15.1-py3-none-any.whl.metadata (32 kB)
Collecting sentencepiece (from mlx-lm)
  Downloading sentencepiece-0.2.2-cp314-cp314-macosx_11_0_arm64.whl.metadata (33 kB)
Collecting protobuf (from mlx-lm)
  Downloading protobuf-7.36.0-cp310-abi3-macosx_10_9_universal2.whl.metadata (595 bytes)
Collecting pyyaml (from mlx-lm)
  Downloading pyyaml-6.0.3-cp314-cp314-macosx_11_0_arm64.whl.metadata (2.4 kB)
Collecting jinja2 (from mlx-lm)
  Using cached jinja2-3.1.6-py3-none-any.whl.metadata (2.9 kB)
Collecting mlx-metal==0.32.2 (from mlx>=0.31.2->mlx-lm)
  Downloading mlx_metal-0.32.2-py3-none-macosx_26_0_arm64.whl.metadata (5.1 kB)
Collecting huggingface-hub<2.0,>=1.5.0 (from transformers>=5.0.0->mlx-lm)
  Downloading huggingface_hub-1.28.0-py3-none-any.whl.metadata (16 kB)
Collecting packaging>=20.0 (from transformers>=5.0.0->mlx-lm)
  Downloading packaging-26.3-py3-none-any.whl.metadata (3.5 kB)
Collecting regex>=2025.10.22 (from transformers>=5.0.0->mlx-lm)
  Downloading regex-2026.7.19-cp314-cp314-macosx_11_0_arm64.whl.metadata (40 kB)
Collecting tokenizers<=0.23.0,>=0.22.0 (from transformers>=5.0.0->mlx-lm)
  Downloading tokenizers-0.22.2-cp39-abi3-macosx_11_0_arm64.whl.metadata (7.3 kB)
Collecting typer (from transformers>=5.0.0->mlx-lm)
  Downloading typer-0.27.1-py3-none-any.whl.metadata (16 kB)
Collecting safetensors>=0.8.0 (from transformers>=5.0.0->mlx-lm)
  Downloading safetensors-0.8.0-cp310-abi3-macosx_11_0_arm64.whl.metadata (4.2 kB)
Collecting tqdm>=4.60 (from transformers>=5.0.0->mlx-lm)
  Downloading tqdm-4.70.0-py3-none-any.whl.metadata (57 kB)
Collecting click<9.0.0,>=8.4.2 (from huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading click-8.4.2-py3-none-any.whl.metadata (2.6 kB)
Collecting filelock>=3.10.0 (from huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading filelock-3.32.4-py3-none-any.whl.metadata (2.0 kB)
Collecting fsspec>=2023.5.0 (from huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading fsspec-2026.7.0-py3-none-any.whl.metadata (10 kB)
Collecting hf-xet<2.0.0,>=1.5.2 (from huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading hf_xet-1.6.0-cp38-abi3-macosx_11_0_arm64.whl.metadata (4.9 kB)
Collecting httpx<1,>=0.23.0 (from huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading httpx-0.28.1-py3-none-any.whl.metadata (7.1 kB)
Collecting typing-extensions>=4.1.0 (from huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading typing_extensions-4.16.0-py3-none-any.whl.metadata (3.3 kB)
Collecting anyio (from httpx<1,>=0.23.0->huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading anyio-4.14.2-py3-none-any.whl.metadata (4.6 kB)
Collecting certifi (from httpx<1,>=0.23.0->huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading certifi-2026.7.22-py3-none-any.whl.metadata (2.5 kB)
Collecting httpcore==1.* (from httpx<1,>=0.23.0->huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading httpcore-1.0.9-py3-none-any.whl.metadata (21 kB)
Collecting idna (from httpx<1,>=0.23.0->huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading idna-3.19-py3-none-any.whl.metadata (9.2 kB)
Collecting h11>=0.16 (from httpcore==1.*->httpx<1,>=0.23.0->huggingface-hub<2.0,>=1.5.0->transformers>=5.0.0->mlx-lm)
  Downloading h11-0.16.0-py3-none-any.whl.metadata (8.3 kB)
Collecting MarkupSafe>=2.0 (from jinja2->mlx-lm)
  Downloading markupsafe-3.0.3-cp314-cp314-macosx_11_0_arm64.whl.metadata (2.7 kB)
Collecting shellingham>=1.3.0 (from typer->transformers>=5.0.0->mlx-lm)
  Downloading shellingham-1.5.4-py2.py3-none-any.whl.metadata (3.5 kB)
Collecting rich>=13.8.0 (from typer->transformers>=5.0.0->mlx-lm)
  Downloading rich-15.0.0-py3-none-any.whl.metadata (18 kB)
Collecting annotated-doc>=0.0.2 (from typer->transformers>=5.0.0->mlx-lm)
  Downloading annotated_doc-0.0.5-py3-none-any.whl.metadata (6.5 kB)
Collecting markdown-it-py>=2.2.0 (from rich>=13.8.0->typer->transformers>=5.0.0->mlx-lm)
  Downloading markdown_it_py-4.2.0-py3-none-any.whl.metadata (7.4 kB)
Collecting pygments<3.0.0,>=2.13.0 (from rich>=13.8.0->typer->transformers>=5.0.0->mlx-lm)
  Downloading pygments-2.21.0-py3-none-any.whl.metadata (2.5 kB)
Collecting mdurl~=0.1 (from markdown-it-py>=2.2.0->rich>=13.8.0->typer->transformers>=5.0.0->mlx-lm)
  Using cached mdurl-0.1.2-py3-none-any.whl.metadata (1.6 kB)
Downloading mlx_lm-0.31.3-py3-none-any.whl (408 kB)
Downloading mlx-0.32.2-cp314-cp314-macosx_26_0_arm64.whl (621 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 622.0/622.0 kB 2.2 MB/s  0:00:00
Downloading mlx_metal-0.32.2-py3-none-macosx_26_0_arm64.whl (64.4 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 64.4/64.4 MB 19.4 MB/s  0:00:03
Downloading transformers-5.15.1-py3-none-any.whl (11.7 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 11.7/11.7 MB 39.8 MB/s  0:00:00
Downloading huggingface_hub-1.28.0-py3-none-any.whl (793 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 793.2/793.2 kB 11.0 MB/s  0:00:00
Downloading click-8.4.2-py3-none-any.whl (119 kB)
Downloading hf_xet-1.6.0-cp38-abi3-macosx_11_0_arm64.whl (3.9 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 3.9/3.9 MB 9.7 MB/s  0:00:00
Downloading httpx-0.28.1-py3-none-any.whl (73 kB)
Downloading httpcore-1.0.9-py3-none-any.whl (78 kB)
Downloading tokenizers-0.22.2-cp39-abi3-macosx_11_0_arm64.whl (3.0 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 3.0/3.0 MB 2.9 MB/s  0:00:01
Downloading filelock-3.32.4-py3-none-any.whl (99 kB)
Downloading fsspec-2026.7.0-py3-none-any.whl (206 kB)
Downloading h11-0.16.0-py3-none-any.whl (37 kB)
Downloading numpy-2.5.2-cp314-cp314-macosx_14_0_arm64.whl (5.4 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 5.4/5.4 MB 7.5 MB/s  0:00:00
Downloading packaging-26.3-py3-none-any.whl (129 kB)
Downloading pyyaml-6.0.3-cp314-cp314-macosx_11_0_arm64.whl (173 kB)
Downloading regex-2026.7.19-cp314-cp314-macosx_11_0_arm64.whl (292 kB)
Downloading safetensors-0.8.0-cp310-abi3-macosx_11_0_arm64.whl (484 kB)
Downloading tqdm-4.70.0-py3-none-any.whl (80 kB)
Downloading typing_extensions-4.16.0-py3-none-any.whl (45 kB)
Downloading anyio-4.14.2-py3-none-any.whl (125 kB)
Downloading idna-3.19-py3-none-any.whl (68 kB)
Downloading certifi-2026.7.22-py3-none-any.whl (136 kB)
Using cached jinja2-3.1.6-py3-none-any.whl (134 kB)
Downloading markupsafe-3.0.3-cp314-cp314-macosx_11_0_arm64.whl (12 kB)
Downloading protobuf-7.36.0-cp310-abi3-macosx_10_9_universal2.whl (453 kB)
Downloading sentencepiece-0.2.2-cp314-cp314-macosx_11_0_arm64.whl (1.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.3/1.3 MB 8.8 MB/s  0:00:00
Downloading typer-0.27.1-py3-none-any.whl (122 kB)
Downloading annotated_doc-0.0.5-py3-none-any.whl (5.3 kB)
Downloading rich-15.0.0-py3-none-any.whl (310 kB)
Downloading pygments-2.21.0-py3-none-any.whl (1.3 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.3/1.3 MB 9.3 MB/s  0:00:00
Downloading markdown_it_py-4.2.0-py3-none-any.whl (91 kB)
Using cached mdurl-0.1.2-py3-none-any.whl (10.0 kB)
Downloading shellingham-1.5.4-py2.py3-none-any.whl (9.8 kB)
Installing collected packages: typing-extensions, tqdm, shellingham, sentencepiece, safetensors, regex, pyyaml, pygments, protobuf, packaging, numpy, mlx-metal, mdurl, MarkupSafe, idna, hf-xet, h11, fsspec, filelock, click, certifi, annotated-doc, mlx, markdown-it-py, jinja2, httpcore, anyio, rich, httpx, typer, huggingface-hub, tokenizers, transformers, mlx-lm
Successfully installed MarkupSafe-3.0.3 annotated-doc-0.0.5 anyio-4.14.2 certifi-2026.7.22 click-8.4.2 filelock-3.32.4 fsspec-2026.7.0 h11-0.16.0 hf-xet-1.6.0 httpcore-1.0.9 httpx-0.28.1 huggingface-hub-1.28.0 idna-3.19 jinja2-3.1.6 markdown-it-py-4.2.0 mdurl-0.1.2 mlx-0.32.2 mlx-lm-0.31.3 mlx-metal-0.32.2 numpy-2.5.2 packaging-26.3 protobuf-7.36.0 pygments-2.21.0 pyyaml-6.0.3 regex-2026.7.19 rich-15.0.0 safetensors-0.8.0 sentencepiece-0.2.2 shellingham-1.5.4 tokenizers-0.22.2 tqdm-4.70.0 transformers-5.15.1 typer-0.27.1 typing-extensions-4.16.0
$ python -c "import mlx; import mlx_lm; print('MLX-LM OK')"	←☆インストール確認。
MLX-LM OK
$
```

</details>

<a name="llm_cmd_local_prompt"></a>
<details><summary>ローカルLLMのプロンプト利用作業。</summary>

以下、プロンプト利用。
```terminal
$ mlx_lm.generate --model mlx-community/Qwen3.5-35B-A3B-4bit --prompt "次のPythonコードの問題点を説明してください。

def add_user(users, user):
    users.append(user)
    return users
"
Downloading bytes:                                                                                                                      |  0.00B            Warning: You are sending unauthenticated requests to the HF Hub. Please set a HF_TOKEN to enable higher rate limits and faster downloads./  0.00B
Fetching 14 files: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████| 14/14 [08:09<00:00, 34.95s/it]
Download complete: : ███████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 19.8GB, 31.0MB/s  ==========ction complete: 100%|█████████████████████████████████████████████████████████████████████████████████████████████████| 20.4GB / 20.4GB,  135MB/s
Download complete: : ███████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 19.8GB, 31.0MB/s  このPythonコードの問題点を説明する必要があります。コードは非常にシンプルですが、いくつかの問題点があります。███████████████████| 20.4GB / 20.4GB,  135MB/s

1. **デフォルト引数の問題** - 実際にはこのコードにはデフォルト引数はありませんが、一般的にこのパターンでよくある問題です。

2. **副作用（Side Effect）** - 関数が引数として渡されたリストを直接変更しています。これは予期せぬ副作用を引き起こす可能性があります。

3. **戻り値の設計**
==========
Prompt: 36 tokens, 11.650 tokens-per-sec
Generation: 100 tokens, 73.553 tokens-per-sec
Peak memory: 19.659 GB
Download complete: : ███████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 19.8GB, 31.0MB/s
Reconstruction complete: 100%|█████████████████████████████████████████████████████████████████████████████████████████████████| 20.4GB / 20.4GB,  135MB/s
$ echo $?
0
$
```

</details>


<a name="localLLMuse"></a>
### ローカルLLM利用

<a name="llm_cmd_local_server"></a>
<details><summary>ローカルLLMのサーバ利用作業。</summary>

以下、サーバ起動実施。
```terminal
$ mlx_lm.server --model mlx-community/Qwen3.5-35B-A3B-4bit --max-tokens 4096
/Users/asakunotomohiro/local-llm/.venv/lib/python3.14/site-packages/mlx_lm/server.py:1723: UserWarning: mlx_lm.server is not recommended for production as it only implements basic security checks.
  warnings.warn(
2026-08-26 17:58:25,346 - INFO - Starting httpd at 127.0.0.1 on port 8080...
2026-08-26 17:58:25,688 - INFO - HTTP Request: GET https://huggingface.co/api/models/mlx-community/Qwen3.5-35B-A3B-4bit/revision/main "HTTP/1.1 200 OK"
Fetching 14 files: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████| 14/14 [00:00<00:00, 3287.07it/s]
Download complete: :                                                                                                                    |  0.00B
Reconstruction complete: |                                                                                                     |  0.00B /  0.00B
127.0.0.1 - - [26/Aug/2026 17:58:29] "GET / HTTP/1.1" 404 -
2026-08-26 17:58:41,925 - INFO - Prompt Cache: 0 sequences, 0.00 GB
2026-08-26 17:58:41,925 - INFO - - assistant: 0 sequences, 0.00 GB
2026-08-26 17:58:41,925 - INFO - - user: 0 sequences, 0.00 GB
2026-08-26 17:58:41,925 - INFO - - system: 0 sequences, 0.00 GB
127.0.0.1 - - [26/Aug/2026 18:03:24] "POST /v1/chat/completions HTTP/1.1" 200 -
2026-08-26 18:03:24,989 - INFO - Prompt processing progress: 23/25
2026-08-26 18:03:25,016 - INFO - Prompt processing progress: 24/25
2026-08-26 18:03:25,039 - INFO - Prompt processing progress: 25/25
```

以下、別ターミナル画面でのAI問い合わせ実施作業。
```terminal
$ curl http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{
    "model": "mlx-community/Qwen3.5-35B-A3B-4bit",
    "messages": [
      {
        "role": "user",
        "content": "KotlinでHTTPサーバーを作る場合の基本的な構成を説明してください。"
      }
    ],
    "max_tokens": 4096
  }' | jq -r '.choices[0].message."reasoning"'	←☆jqコマンドは、日本語表記するために必須オプション。
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 10674  100 10417  100   257    332      8  0:00:32  0:00:31  0:00:01  3270
ユーザーはKotlinでHTTPサーバーを作る場合の基本的な構成について知りたいようです。KotlinでHTTPサーバーを作成する方法はいくつかありますが、代表的なフレームワークやライブラリを説明する必要があります。

主な選択肢：
1. Ktor - Kotlin公式の非同期Webフレームワーク
2. Spring Boot - Java/Kotlinの標準的なWebフレームワーク
3. Exposed + Jetty - より低レベルなアプローチ
4. Netty - 非常に低レベルなアプローチ

最も一般的でKotlinに特化しているのはKtorとSpring Bootです。Kotlinの特性を活かすならKtorがおすすめです。

基本的な構成要素として説明すべきこと：
1. 必要なライブラリの選択
2. サーバーのセットアップ
3. ルートの定義
4. ミドルウェアの追加
5. 非同期処理
6. 設定ファイル
7. デプロイ

具体的なコード例も示すと理解しやすいでしょう。

$
```

</details>

<a name="llm_cmd_local_serverapi"></a>
<details><summary>ローカルLLMのサーバ利用作業(API取得)。</summary>

以下、サーバ起動実施。
```terminal
$ cd ~/local-llm
$ ll -a
total 0
drwxr-x---+ 91 asakunotomohiro  staff   2.8K  8月 26 22:03 ../
drwxr-xr-x   7 asakunotomohiro  staff   224B  8月 26 09:50 .venv/
drwxr-xr-x   3 asakunotomohiro  staff    96B  8月 26 09:50 ./
$ ll .venv/bin/activate
-rw-r--r--  1 asakunotomohiro  staff   2.1K  8月 26 09:50 .venv/bin/activate
$ source .venv/bin/activate
$ mlx_lm.server --model mlx-community/Qwen3.5-35B-A3B-4bit --host 127.0.0.1 --port 8080 --max-tokens 4096	←☆サーバとして起動。
/Users/asakunotomohiro/local-llm/.venv/lib/python3.14/site-packages/mlx_lm/server.py:1723: UserWarning: mlx_lm.server is not recommended for production as it only implements basic security checks.
  warnings.warn(
2026-08-26 22:04:23,866 - INFO - Starting httpd at 127.0.0.1 on port 8080...
127.0.0.1 - - [26/Aug/2026 22:14:37] "GET /v1/models HTTP/1.1" 200 -
127.0.0.1 - - [26/Aug/2026 22:14:37] "GET /v1/models HTTP/1.1" 200 -
127.0.0.1 - - [26/Aug/2026 22:14:37] "GET /v1/models HTTP/1.1" 200 -
127.0.0.1 - - [26/Aug/2026 22:23:00] "GET /v1/models HTTP/1.1" 200 -
127.0.0.1 - - [26/Aug/2026 22:26:39] "POST /v1/chat/completions HTTP/1.1" 200 -
2026-08-26 22:26:40,857 - INFO - Prompt processing progress: 737/739
2026-08-26 22:26:40,889 - INFO - Prompt processing progress: 738/739
2026-08-26 22:26:40,916 - INFO - Prompt processing progress: 739/739
```
API取得というか、利用だな。  

以下、ブラウザの[拡張機能-ChatHub - ChatGPT、Gemini、Claudeが並んで](https://chromewebstore.google.com/detail/chathub-chatgpt-gemini-cl/iaakpnchhognanibcahlpcplchdfmgma)での操作。
```terminal
設定画面のCustom Chatbotsを設定する。
API Host：Open AI
　　　　：http://127.0.0.1:8080/v1
API Key：xxx	←☆空にしなければ何を入力しても問題ない。
Model：mlx-community/Qwen3.5-35B-A3B-4bit
---
私の質問：今年の年月日及び時間を教えてくれ。
AIの返答：現在のシステム情報によると、**2026 年 8 月 26 日**です。ただし、**正確な時刻（時・分・秒）は提供されていません**。AI としての私はリアルタイムの時刻情報を取得できないため、日付のみをお伝えできます。
もし特定の用途（例：スケジュール管理、記録の保存など）で正確な時刻が必要であれば、端末のシステム時刻を確認いただくか、外部の時刻サービスを利用することをお勧めします。
```

</details>

<a name="llm_cmd_local_chat"></a>
<details><summary>ローカルLLMのチャット利用作業。</summary>

以下、チャット起動実施。
```terminal
$ mlx_lm.chat --model mlx-community/Qwen3.5-35B-A3B-4bit
Fetching 14 files: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████| 14/14 [00:00<00:00, 2071.26it/s]
Download complete: :                                                                                                                    |  0.00B
Reconstruction complete: |                                                                                                     |  0.00B /  0.00B
[INFO] Starting chat session with mlx-community/Qwen3.5-35B-A3B-4bit.
The command list:
- 'q' to exit
- 'r' to reset the chat
- 'h' to display these commands
>> 今日の年月日及び時間を提示してくれ。
Thinking Process:

1.  **Analyze the Request:**
    *   User asks for "Today's date and time" (今日の年月日及び時間を提示してくれ).
    *   Language: Japanese.
    *   Intent: Get the current date and time.

2.  **Determine Capabilities & Limitations:**
    *   I am an AI language model.
    *   I do not have real-time access to the current date and time unless provided by the system context or tools.
    *   However, as a standard AI model, I usually don't have direct access to the live clock unless the system provides it in the context.
    *   *Self-Correction/Check:* In this specific environment, I need to check if I have access to the current date/time. Usually, for privacy and security reasons, I don't have real-time access unless explicitly provided by the system prompt.
    *   *Wait, actually:* Most modern AI interfaces *do* provide the current date/time in the system prompt or context. If I don't see it, I should state that I don't have access to real-time data.
    *   *However*, as a standard AI assistant,
>> ここのチャットでは何が利用可能なのか。また日本語の返答が可能ならば言語を英語から切り替えてくれ。
Thinking Process:

1.  **Analyze the Request:**
    *   User asks for "Today's date and time" (今日の年月日及び時間を提示してくれ).	←☆おーい。私の質問が更新されていない。
    *   Language: Japanese.
    *   Intent: Get the current date and time.
    *   Constraint: I am an AI model. I need to check if I have access to real-time information.

2.  **Determine Capabilities:**
    *   I am a large language model.
    *   I do not have direct access to the current real-time clock unless the system provides it in the context.
    *   However, typically, the system prompt *does* include the current date/time information for the model to use.
    *   *Wait, looking at the actual system context:* I don't see a specific timestamp provided in the *visible* system instructions for this specific turn.
    *   *Standard Procedure:* If I don't have access to real-time data, I should inform the user that I cannot provide the exact current time. However, many AI interfaces *do* inject the current date/time into the context.
    *   *Hypothesis:* Since I am an AI model running in
>> hi,
Thinking Process:

1.  **Analyze the Request:**	←☆私の質問が更新されているというか、英語だから更新されたと言うことか!?
    *   User input: "hi," (plus some garbled characters " which might be a backspace or control character, but effectively it's "hi").
    *   Intent: Greeting.
    *   Language: English (based on "hi").
    *   Previous context: The user previously asked for today's date and time in Japanese ("今日の年月日及び時間を提示してくれ。").
    *   Current task: Respond to the greeting "hi," appropriately.

2.  **Determine Capabilities & Limitations:**
    *   I am an AI assistant.
    *   I need to respond politely.
    *   I should acknowledge the greeting.
    *   I should be ready to assist with further requests.
    *   Note: The previous request was about date/time. I need to be careful about whether I can actually provide real-time date/time. As an AI, I don't have a live clock unless provided by the system. However, standard practice for this model is to acknowledge the limitation if I don't have access, or if I do have access via system context, use it. Since I don
>> q
$
```

</details>


---
<a id="memo1999"></a>
## 個人メモ




---
## 書籍：1冊目

<a id=""></a>
### 目次

<a id="memo2999"></a>
### 個人メモ


---
ーーー 最終行 ーーー
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
