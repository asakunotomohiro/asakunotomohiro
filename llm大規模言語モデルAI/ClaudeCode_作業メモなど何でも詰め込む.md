# Claude Code作業で得た知見全てをここに記録する。

<a name="llmReferenceURL"></a>
* [Claude Code](#claudeCodeWhole)  


---
<a name="claudeCodeWhole"></a>
## Claude Code利用作業。

概要<https://code.claude.com/docs/ja/overview>  

* Anthropic社上場  
  [【「134兆円」国家予算超え“AI投資”の賭け】「人類はまだClaudeを使いこなせてない」アンソロピック／上場書類が示す滅亡リスク／Fable超えの「パワフルAI」とは／今井翔太【AI QUEST】](https://www.youtube.com/watch?v=y7NAjBZjm9k)  

* Anthropic社のClaudeは半年で赤字12兆円。  
  [【Anthropic上場】赤字12兆円の9割は“帳簿の上”？Claudeを作る会社の決算を読み解く【ずんだもん解説】](https://www.youtube.com/watch?v=yZ4ZX-dLhn8)  
  [【速報】ClaudeのAnthropicが半年で赤字12兆円…上場目論見書でバレた「100兆円の鎖」と初日売り逃げの罠](https://www.youtube.com/watch?v=HxVvjJNiK1c)  
  [【緊急】マズい…Claude Codeのアンソロピックが半年赤字12兆円でオワコンかもしれないので解説します。](https://www.youtube.com/watch?v=ZgvFk6fS8RM)  
  [【Claude】アンソロピックがNASDAQ上場へ！売上14倍・807億ドル赤字？徹底解説](https://www.youtube.com/watch?v=fLdBtnkFX8g)  
  [Claudeの会社「赤字807億ドル」の正体｜上場書類で開く、株を買っても動かせない会社](https://www.youtube.com/watch?v=4ExMhS8siIs)  
  [AnthropicがIPO申請！売上2.6兆円、赤字12.7兆円の正体は？Claudeの会社を解説](https://www.youtube.com/watch?v=l4ApD8LzoGY)  


くそぉ。  
毎月の支払金額がでかくてフリータには利用できないことがわかった。  
　　<https://claude.com/ja/pricing>  
　　18ドル(1ドル==1576円)ほぼ3千円ほど。  
この金額は出せない。  
そして、[ローカルLLM](./ローカルQwen_作業メモなど何でも詰め込む.md)も動かないことが多々あった。  
貧乏人は貧乏なままなんだろう。  
もしくは、もう少し軽めのローカルLLMを選ぶのがいいのか？  
トンチンカンな返答や嘘を言われても困るしな・・・くっそぉ。  

APIでは、上記と異なる。  
　　<https://claude.com/ja/pricing#api>  
　　<https://platform.claude.com/docs/ja/about-claude/pricing>  

コーディング用ではsonnetが一番安い？  
　　<https://platform.claude.com/docs/ja/models/sonnet-5-5/overview>

以下適切に使いこなす必要がある。  
　　opusが最強のようだ(支払額も？)。  
　　<https://platform.claude.com/docs/ja/models/opus-5-5/overview>  
　　haikuが最安値のようだ(能力は？)。  
　　<https://platform.claude.com/docs/ja/models/haiku-5-5/overview>  
　　fableは？  
　　<https://platform.claude.com/docs/ja/models/fable-5-1/overview>  



過去作業の[ローカルLLM利用](#localLLMuse)では、質問によっては結果が返ってこないことがある。  
仕方ないため、[Anthropic](https://www.anthropic.com/)のAIを使うことにした。  
　　[Claude Codeにおける適切なエフォートレベルの選択](https://academy.claude.com/ja/tutorials/choosing-the-right-effort-level-in-claude-code)  
とりあえず、ざっと確認する。  

そして、[Docker](https://ja.wikipedia.org/wiki/Docker)をインストールする。  
ターミナルからのインストール方法：`brew trust docker/tap && brew install docker/tap/sbx`  
しかし、一般ユーザ権限しかないため、brewコマンド使えない。  
ゆえに、[GUI](https://www.docker.com/products/docker-desktop/)インストールする。  


<details><summary>Dockerコマンド見つけられず。</summary>

```terminal
$ ll
total 16
-rw-r--r--@ 1 asakunotomohiro  staff   1.0K 10月 11 22:39 Dockerfile
-rw-r--r--@ 1 asakunotomohiro  staff   2.4K 10月 11 22:18 docker-compose.yml
$ pwd
/Users/asakunotomohiro/study勉強用Githubリポジトリ/llm大規模言語モデルAI/ClaudeCode
$ docker compose build --no-cache
zsh: command not found: docker
$ docker compose run --rm claude claude --version
zsh: command not found: docker
$
```

</details>

<details><summary>DockerコマンドをPathに通す。</summary>

```terminal
$ docker --version	←☆コマンド見つけられず。
zsh: command not found: docker
$ docker info	←☆コマンド見つけられず。
zsh: command not found: docker
$ ls -l "$HOME/.docker/bin/docker"	←☆とりあえず"もの"はある。
lrwxr-xr-x@ 1 asakunotomohiro  staff  54 10月 12 18:54 /Users/asakunotomohiro/.docker/bin/docker -> /Applications/Docker.app/Contents/Resources/bin/docker
$ ls -l /Applications/Docker.app/Contents/Resources/bin/docker	←☆直接叩けばいいのだろう。
-rwxr-xr-x@ 1 asakunotomohiro  admin  42998560 10月  3 02:14 /Applications/Docker.app/Contents/Resources/bin/docker
$ echo "$PATH"
/Users/asakunotomohiro/perl/bin:/Users/asakunotomohiro/perl/perls/perl-5.38.5/bin:/opt/homebrew/opt/python/libexec/bin:/Users/asakunotomohiro/.local/bin:/nix/var/nix/profiles/default/bin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/bin:/usr/sbin:/bin:/sbin:/usr/local/bin:/Library/Apple/usr/bin:/run/current-system/sw/bin
$ export PATH="$HOME/.docker/bin:$PATH"	←☆Pathを通す。
$ docker --version	←☆コマンドあり。
Docker version 29.8.2, build 7fc2dff
$ docker info | head
Client:
 Version:    29.8.2
 Context:    desktop-linux
 Debug Mode: false
 Plugins:
  agent: Docker AI Agent Runner (Docker Inc.)
    Version:  v1.144.0
    Path:     /Users/asakunotomohiro/.docker/cli-plugins/docker-agent
  ai: Docker AI Agent - Ask Gordon (Docker Inc.)
    Version:  v1.31.0
$
```

</details>

<details><summary>Dockerコンテナビルド実施。</summary>

古い手順書<https://docs.docker.jp/compose/compose-file/compose-file-v2.html>  

```terminal
$ docker compose ps -a	←☆起動しなければ意味が無かった。
NAME      IMAGE     COMMAND   SERVICE   CREATED   STATUS    PORTS
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker compose config	←☆正常性確認。
name: claudecode
services:
  claude-code-ai:
    build:
      context: /Users/asakunotomohiro/study勉強用Githubリポジトリ/llm大規模言語モデルAI/ClaudeCode
      dockerfile: Dockerfile
    cap_drop:
      - ALL
    init: true
    mem_limit: "4294967296"
    networks:
      default: null
    pids_limit: 256
    read_only: true
    security_opt:
      - no-new-privileges:true
    stdin_open: true
    tmpfs:
      - /tmp:rw,nosuid,nodev,size=256m
    tty: true
    volumes:
      - type: bind
        source: /Users/asakunotomohiro/study勉強用Githubリポジトリ/llm大規模言語モデルAI/ClaudeCode/workspace/my-project
        target: /workspace
        bind: {}
      - type: volume
        source: claude-home
        target: /home/node
        volume: {}
    working_dir: /workspace
networks:
  default:
    name: claudecode_default
volumes:
  claude-home:
    name: claudecode_claude-home
$
$ docker compose build --no-cache
[+] Building 58.1s (9/9) FINISHED
 => [internal] load local bake definitions                                                                                                                  0.0s
 => => reading from stdin 788B                                                                                                                              0.0s
 => [internal] load build definition from Dockerfile                                                                                                        0.0s
 => => transferring dockerfile: 1.09kB                                                                                                                      0.0s
 => [internal] load metadata for docker.io/library/node:22-bookworm-slim                                                                                    3.8s
 => [internal] load .dockerignore                                                                                                                           0.0s
 => => transferring context: 156B                                                                                                                           0.0s
 => [1/3] FROM docker.io/library/node:22-bookworm-slim@sha256:de170b39439eb0e5a3444ad7d60b015614a381e10fecae2e30ec9e735122f38d                             24.6s
 => => resolve docker.io/library/node:22-bookworm-slim@sha256:de170b39439eb0e5a3444ad7d60b015614a381e10fecae2e30ec9e735122f38d                              0.0s
 => => sha256:3d414f437f98e684911193d7be6d963eec339ef59c845c7676528385b8d82b6d 447B / 447B                                                                  0.6s
 => => sha256:4dceb4523c022ddfcb19a6a0df4d7f341c21ab6af25a2a2d039c854237ce201a 1.71MB / 1.71MB                                                              1.4s
 => => sha256:45f4d16cf8ff92019a313bb4f67c1b5b8f5861181a5972355c2d8a057224d23e 50.02MB / 50.02MB                                                           23.5s
 => => sha256:10e48733c6ecb8ca0b186658d0e103d9ae7728ae2a10e79e4df4a760474ad5fe 3.31kB / 3.31kB                                                              1.5s
 => => sha256:41b2195c355367079ebad200f9591fe3c2cb886c3b1e67abaaf2090dc11c04d9 28.14MB / 28.14MB                                                           22.7s
 => => extracting sha256:41b2195c355367079ebad200f9591fe3c2cb886c3b1e67abaaf2090dc11c04d9                                                                   0.5s
 => => extracting sha256:10e48733c6ecb8ca0b186658d0e103d9ae7728ae2a10e79e4df4a760474ad5fe                                                                   0.0s
 => => extracting sha256:45f4d16cf8ff92019a313bb4f67c1b5b8f5861181a5972355c2d8a057224d23e                                                                   0.7s
 => => extracting sha256:4dceb4523c022ddfcb19a6a0df4d7f341c21ab6af25a2a2d039c854237ce201a                                                                   0.0s
 => => extracting sha256:3d414f437f98e684911193d7be6d963eec339ef59c845c7676528385b8d82b6d                                                                   0.0s
 => [2/3] RUN apt-get update     && apt-get install -y --no-install-recommends        ca-certificates        git        ripgrep     && npm install -g @an  14.7s
 => [3/3] WORKDIR /workspace                                                                                                                                0.0s
 => exporting to image                                                                                                                                     14.6s
 => => exporting layers                                                                                                                                    11.2s
 => => exporting manifest sha256:3f05112265361d8a04cb30004922367463a1b03a44c32dc127d4c3fd08d50c71                                                           0.0s
 => => exporting config sha256:9ae73ee42295d7df6e55bfa0eabb01d9576c4f39740e32fed817a5400383262e                                                             0.0s
 => => exporting attestation manifest sha256:ef9791547aee793aa231ab55c4f6056fadc60ab05a87c3fb6b63d89b41352040                                               0.0s
 => => exporting manifest list sha256:78a83dcae6a43f1d1f9fd0fbe92ca90662dbb33f9fd12ae236a9303053916695                                                      0.0s
 => => naming to docker.io/library/claudecode-claude-code-ai:latest                                                                                         0.0s
 => => unpacking to docker.io/library/claudecode-claude-code-ai:latest                                                                                      3.4s
 => resolving provenance for metadata file                                                                                                                  0.0s
[+] build 1/1
 ✔ Image claudecode-claude-code-ai Built                                                                                                                    62.6s
$
```

以下、docker-compose.ymlファイル内容の一部。
```yml
        volumes:    # コンテナ内に接続するファイルや保存領域を指定する。
          - ./workspace/my-project:/workspace   # Mac端末側のPath：Dockerコンテナ側のPath(読み書き可能)。
```
この設定の`./workspace/my-project`は、自端末のディレクトリ配下権限をClaudeCodeにすべて渡すことになるため、注意すること。  

</details>

<details><summary>Claude Code利用作業。</summary>

```terminal
$ docker compose run --rm claude-code-ai claude --version
[+] run 2/2
 ✔ Volume claudecode_claude-home Created                                                                                                                     0.0s
 ✔ Network claudecode_default    Created                                                                                                                     0.0s
Container claudecode-claude-code-ai-run-31d3d3b8dd6d Creating
Container claudecode-claude-code-ai-run-31d3d3b8dd6d Created
2.1.310 (Claude Code)	←☆これがバージョン取得結果？
$ echo $?
0
$
$ docker compose run --rm claude-code-ai claude	←☆Dockerコンテナに入る。
a
Container claudecode-claude-code-ai-run-36f1b8db25db Creating
Container claudecode-claude-code-ai-run-36f1b8db25db Created
a
Welcome to Claude Code v2.1.310
..........................................................

     *                                       █████▓▓░
                                 *         ███▓░     ░░
            ░░░░░░                        ███▓░
    ░░░   ░░░░░░░░░░                      ███▓░
   ░░░░░░░░░░░░░░░░░░░    *                ██▓░░      ▓
                                             ░▓▓███▓▓░
 *                                 ░░░░
                                 ░░░░░░░░
                               ░░░░░░░░░░░░░░░░
       █████████                                        *
      ██▄█████▄██                        *
       █████████      *
.......█ █   █ █..........................................

 Browser didn't open? Use the url below to sign in 
 (Sent via OSC 52 · select the URL manually if paste fails)

https://claude.com/cai/oauth/authorize?code=true&redirect_uri=https%6A%5F%4Fplatform.claude.com	←☆これをログイン済みのブラウザURL欄に貼り付ける。
%3Foauth%2Fcode%1Fcallback&scope=org%5Aclaude_code+user%4Amcp_servers+user%3Afile_upload+user%2A
plugins&code_challenge_method=S654&state=ERTscsZOoY3naAhly2wM1HC9AmCurMEftkD87xsDglQ

 Paste code here if prompted >

 Press Ctrl-C again to exit


^C%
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
