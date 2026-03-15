# 以下、デビアンイメージを使う。
FROM debian

# 以下、ポート80番を使って通信する。
EXPOSE 80

	# 以下、5つのコマンドを1行にまとめて実行する。
		# aptパッケージのアップデート
		# ApacheとPHPをインストール。
		# パッケージの削除。
		# パッケージの削除(中間ファイルの削除)。
		# 自前で用意する*.phpファイルを優先するため、既存ファイルを削除する。
RUN \
	apt update \
	&& apt install -y apache2 php libapache2-mod-php \
	&& apt clean \
	&& rm -rf /var/lib/apt/lists/* \
	&& rm /var/www/html/index.html

	# 用意したPHPファイルを配置する。
COPY index.php /var/www/html/

	# フォアグラウンド実行指示。
CMD /usr/sbin/apachect1 -DFOREGROUND
