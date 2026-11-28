# LLM(大規模言語モデル)
大規模言語モデルとして・・・。  



<a id=""></a>
## ローカルLLM動作提案ツール(llmfit)
<https://www.llmfit.org>  
ローカルLLMを動かすには自端末の性能を把握しておく必要がある。  
しかし、面倒くさいためllmfitというツールを使うことにする。  
詳細は、[llmfit_作業メモなど何でも詰め込む](llmfit_作業メモなど何でも詰め込む.md)を参照すること。  


<a id=""></a>
## ローカルLLM(mlx)を既存ブラウザで動かす。
`mlx_lm.server --model mlx-community/Qwen3.5-35B-A3B-4bit --host 127.0.0.1 --port 8080 --max-tokens 4096`  
詳細は、[ローカルQwen_作業メモなど何でも詰め込む](./ローカルQwen_作業メモなど何でも詰め込む.md#llm_cmd_local_serverapi)を参照すること。  


<a id=""></a>
## Claude Codeをインストール後に動かす。
`curl -fsSL https://claude.ai/install.sh | bash`  
詳細は、[ClaudeCode_作業メモなど何でも詰め込む](./ClaudeCode_作業メモなど何でも詰め込む.md)を参照すること。  



以上。
<!-- vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=markdown expandtab: -->
