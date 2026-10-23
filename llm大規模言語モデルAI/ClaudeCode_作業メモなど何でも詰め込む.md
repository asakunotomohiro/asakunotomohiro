# Claude Code作業で得た知見全てをここに記録する。

<a name="llmReferenceURL"></a>
* [Claude Code](#claudeCodeWhole)  


---
<a name="claudeCodeWhole"></a>
## Claude Code利用作業。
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

```terminal
$ docker compose ps -a	←☆起動しなければ意味が無かった。
NAME      IMAGE     COMMAND   SERVICE   CREATED   STATUS    PORTS
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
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

</details>

<details><summary>Claude Code利用作業。</summary>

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
