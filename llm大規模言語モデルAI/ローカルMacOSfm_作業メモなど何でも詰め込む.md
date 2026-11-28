# ローカルLLM　fm作業で得た知見全てをここに記録する。
　　MacOSのGolden Gate 27以上バージョンにて、ローカルLLMを使える。

<a name="llmReferenceURL"></a>
## 参考URL

ローカルLLMのfmを使うつもりだったが、一般ユーザアカウントでは使えないため、管理者アカウントで利用可能にするための承認が必須になる。  
とはいえ、最初だけでいいはず。  


* 目次  
  * [ローカルLLM構築](#localLLMconstruction)  
  * [ローカルLLM利用](#localLLMuse)  
    * [ローカルLLMのサーバ利用作業](#llm_cmd_local_server)  
    * [ローカルLLMのサーバ利用作業(API取得)](#llm_cmd_local_serverapi)  
    * [ローカルLLMのチャット利用作業](#llm_cmd_local_chat)  


---
<a name="localLLMconstruction"></a>
## ローカルLLM構築
MacOSのバージョンを上げることで環境構築になる。  
あとは、管理者権限で利用可能にするための承認をする。  
コマンド：`fm`  

<a name="localllminstall_cmdinstall"></a>
<details><summary>承認作業。</summary>

以下、作業実施。
```terminal
$ fm	←☆未承認起動結果。
YOU HAVE NOT AGREED TO THE FOUNDATION MODELS CLI LEGAL NOTICE & TERMS.
Agreeing to the Foundation Models CLI Legal Notice & Terms applies to every user on the machine, so it must be run as a privileged user (e.g. 'sudo fm license').
$ sudo fm license	←☆承認作業。
YOU HAVE NOT AGREED TO THE FOUNDATION MODELS CLI LEGAL NOTICE & TERMS.
YOU MUST AGREE TO THE TERMS BELOW IN ORDER TO USE FOUNDATION MODELS CLI.

LEGAL NOTICE & TERMS

PLEASE READ THESE TERMS CAREFULLY BEFORE USING THE FOUNDATION MODELS CLI. BY
USING THE FOUNDATION MODELS CLI, YOU ARE AGREEING TO BE BOUND BY THE TERMS OF
THE APPLICABLE SOFTWARE LICENSE AGREEMENT FOR macOS AT
https://www.apple.com/legal/sla/. YOU ARE ALSO AGREEING TO NOT PROGRAMMATICALLY
ACCESS OR USE APPLE MODELS THROUGH APPLE SOFTWARE OR SERVICES EXCEPT AS EXPRESSLY
PERMITTED. IF YOU DO NOT AGREE TO THESE TERMS, DO NOT USE THE FOUNDATION
MODELS CLI.

DO YOU AGREE TO THESE TERMS? ANY RESPONSE OTHER THAN 'yes' OR 'y' WILL DISAGREE AND EXIT. [yes, no]
y
You have agreed to these terms.
$ echo $?
0
$ fm	←☆ローカルLLM環境完備。

  Foundation Models CLI

  USAGE
    % fm <command> [options]

  COMMANDS
    chat          Start an interactive chat session
    config        View and edit the CLI configuration                    ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠞⠛⠳⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
    count-tokens  Count tokens in a prompt or instructions               ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣿⡀⠀⢀⣽⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
    license       Show and agree to the Legal Notice & Terms             ⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⠴⠚⠋⢁⡼⠛⠛⠛⢧⡈⠙⠓⠦⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀
    models        Show available models                                  ⢠⡶⠒⠲⣦⣠⡴⠞⠋⠉⠀⠀⠀⣴⠟⠀⠀⠀⠀⠀⠹⣆⠀⠀⠀⠈⠙⠲⠦⣄⣠⠖⠒⢦⡀
    quota-usage   Check model quota usage                                ⢿⡀⠀⠀⣸⣇⠀⠀⠀⠀⠀⣠⡾⠁⠀⠀⠀⠀⠀⠀⠀⠈⢳⡄⠀⠀⠀⠀⠀⣨⣇⠀⠀⢀⡿
    respond       Generate a response to a prompt                        ⠈⠛⠲⠚⢿⡍⠙⠳⢦⣤⣴⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⣦⣠⠴⠖⠋⢁⡽⠓⠒⠋⠁
    schema        Generate a structured output generation schema         ⠀⠀⠀⠀⠀⠹⣦⡀⣠⠟⠉⠛⠲⢦⣄⣠⡴⠶⢦⣄⣠⡤⠖⠛⠉⠳⣄⠀⣴⠋⠀⠀⠀⠀⠀
    serve         Start a Chat Completions API server                    ⠀⠀⠀⠀⠀⠀⢈⣿⣏⠀⠀⠀⠀⠀⢈⣿⠀⠀⠀⣿⡁⠀⠀⠀⠀⠀⣸⣿⡁⠀⠀⠀⠀⠀⠀
                                                                         ⠀⠀⠀⠀⠀⣴⠟⠀⠙⣧⣀⣤⠶⠚⠋⠙⠳⠶⠞⠋⠙⠓⠦⣤⣀⡴⠋⠀⠹⣄⠀⠀⠀⠀⠀
  MODELS                                                                 ⢀⣤⠶⢦⣾⣃⣤⡴⠞⠋⠻⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠟⠙⠒⠦⣄⡈⣳⡤⠤⢤⡀
    system        On-device Apple Foundation Model (default)             ⣿⠁⠀⠀⢹⡏⠀⠀⠀⠀⠀⠙⢷⡀⠀⠀⠀⠀⠀⠀⠀⢀⡾⠃⠀⠀⠀⠀⠀⢉⡏⠀⠀⠀⡷
    pcc           Apple Foundation Model on Private Cloud Compute        ⠘⠷⠦⠶⠟⠙⠳⢦⣤⣀⠀⠀⠀⠻⣦⠀⠀⠀⠀⠀⣴⠏⠀⠀⠀⣀⣠⠴⠒⠋⠙⠦⠤⠞⠁
    <model>       Model from a custom model provider                     ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠲⢦⣄⡈⢳⣤⠤⣤⡞⢁⣠⡤⠖⠋⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀
                                                                         ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⣿⠁⠀⠈⣻⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
  EXAMPLES                                                               ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢦⣤⠴⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
    % fm respond 'What is Swift?'
    % fm chat --instructions 'You are a funny comedian'
    % fm count-tokens 'Hello world'
    % fm schema object --name Person --string name --int age

  Run 'fm <command> --help' for more information on a command.

$
```

</details>

<details><summary>未承認起動結果。</summary>

以下、作業実施。
```terminal
$ fm
YOU HAVE NOT AGREED TO THE FOUNDATION MODELS CLI LEGAL NOTICE & TERMS.
Agreeing to the Foundation Models CLI Legal Notice & Terms applies to every user on the machine, so it must be run as a privileged user (e.g. 'sudo fm license').
$
```

</details>

<a name="llm_cmd_local_prompt"></a>
<details><summary>ローカルLLMのプロンプト利用作業。</summary>

以下、プロンプト利用。
```terminal
```

</details>


<a name="localLLMuse"></a>
### ローカルLLM利用

<a name="llm_cmd_local_server"></a>
<details><summary>ローカルLLMのサーバ利用作業。</summary>

以下、サーバ起動実施。
```terminal
```

以下、別ターミナル画面でのAI問い合わせ実施作業。
```terminal
```

</details>

<a name="llm_cmd_local_serverapi"></a>
<details><summary>ローカルLLMのサーバ利用作業(API取得)。</summary>

以下、サーバ起動実施。
```terminal
```


</details>

<a name="llm_cmd_local_chat"></a>
<details><summary>ローカルLLMのチャット利用作業。</summary>

以下、チャット起動実施。
```terminal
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
