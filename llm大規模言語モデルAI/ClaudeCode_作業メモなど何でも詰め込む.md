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
