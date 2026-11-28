# Node.jsを含むDebianベースの環境を使用する。
FROM node:22-bookworm-slim

#ENV PATH="/home/node/.local/bin:${PATH}"

# バックグラウンドの自動更新確認を無効にする。
ENV DISABLE_AUTOUPDATER=1

# Claude Code自身による更新経路を無効にする。
ENV DISABLE_UPDATES=1


# ca-certificates: HTTPS通信で使用する証明書を提供する。
# curl: インストーラーを取得する。
# git: ソースコードのバージョン管理に使用する。
# ripgrep: 高速なテキスト検索に使用する。
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates \
#       curl \
       git \
       ripgrep \
    && npm install -g @anthropic-ai/claude-code \
    && rm -rf /var/lib/apt/lists/*

# 作業ディレクトリを設定する。
WORKDIR /workspace

# 一般ユーザーでインストール・実行する。
USER node

#RUN curl -fsSL https://claude.ai/install.sh | bash

CMD ["claude"]

# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 expandtab:
