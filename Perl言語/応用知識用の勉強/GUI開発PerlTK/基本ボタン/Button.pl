package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発での基本ボタン作成(Pack利用)";

sub asakunoGUIButton() {
	my $mw = MainWindow->new;
	#$mw->title("基本ボタン(usePack)");
	$mw->title(decode('utf8', "基本ボタン(usePack)"));
#	$asakuno = 'asakuno';
	#my $font = ['Hiragino Sans W0', 10, 'normal'];
	#my $font = ['ヒラギノ角ゴシック W0', 10, 'normal'];

#	my @image = glob '~/Desktop/*.gif';	# 画像ファイル一覧抜き出し。
#	my $image = $image[0];	# 画像ファイルを1枚だけ取り出す。
#	if( -f $image ) {
#		$image = $mw->Photo(-file => $image);	# ポインタ変数変換
#	}
#	else{
#		warn "GIF画像をデスクトップ上に配置しておくこと。";
#	}

#	my @bitmap = glob '~/Desktop/*.bmp';	# 画像ファイル一覧抜き出し。
#	my $bitmap = $bitmap[0];	# 画像ファイルを1枚だけ取り出す。
#	if( -f $bitmap ) {
#		$bitmap = "\@$bitmap";
#	}
#	else{
#		warn "ビットマップ画像をデスクトップ上に配置しておくこと。";
#	}

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
				-activebackground => 'red',	# マウスオーバ用背景色設定。
				-activeforeground => 'blue',	# マウスオーバー用文字色設定
				-background => 'yellow',	# ボタンの背景色設定
				-foreground => 'green',	# 表示テキストの色設定
				-disabledforeground => 'maroon1',	# ボタン無効時の表示テキスト色設定
#				-state => 'disabled',	# 現在ボタン無効。
				-highlightcolor => 'chocolate1',	# 強調表示用枠の背景となる領域の色設定
				-highlightthickness => 10,	# 強調表示用枠の太さ設定
				-highlightbackground => 'purple',	# 強調表示用枠の非フォーカス時の色設定
				#-text => $asakuno,	# 通常のテキスト表示設定(再描画不可)
				#-text => decode('utf8', $asakuno),	# フォントの文字コード設定
				#-text => decode('utf8', '朝来野智博'),	# フォントの文字コード設定(これで表示できた)
				-text => decode('utf8', $asakuno),	# フォントの文字コード設定(これで表示できた)
				#-text => decode('sjis', $asakuno),	# フォントの文字コード設定
				#-textvariable => \$asakuno,	# 再描画用テキスト表示設定
				#-font => '{ヒラギノ角ゴシック} 10 {normal}',	# ボタン表示の文字列フォント設定
				#-font => '{ヒラギノ角ゴシック W0} 10 {normal}',	# ボタン表示の文字列フォント設定
				#-font => '{ヒラギノ角ゴシック} 10 ',	# ボタン表示の文字列フォント設定
				#-font => '{ヒラギノ角ゴシック W0} 10 ',	# ボタン表示の文字列フォント設定
				#-font => '{ヒラギノ角ゴシック W0} 10 {}',	# ボタン表示の文字列フォント設定
				#-font => '{Hiragino Maru Gothic ProN W4} 10 {normal}',	# ボタン表示の文字列フォント設定
				#-font => $font,	# ボタン表示の文字列フォント設定
				-font => 'ヒラギノ角ゴシック 14 normal',
				-underline => 1,	# キーボードマップ設定
				-justify => 'left',	# 文字列の複数行整列方向設定
				-wraplength => 50,	# 1文に収める画面距離を設定
				-anchor => 'sw',	# 文章表示位置設定(今回左下)
				-relief => 'sunken',	# ボタン周りの枠の種類設定
				-borderwidth => 10,	# ボタン周りの枠の太さ設定
#文字列を出したいため、コメントアウト。				-image => $image,	# GIF形式画像の表示設定
#文字列を出したいため、コメントアウト。				-bitmap => 'error',	# ビットマップ表示設定
				#-bitmap => $bitmap,	# ビットマップ表示設定
				#-bitmap => '@~/Desktop/abc.bmp',	# ビットマップ表示設定
				#	format error in bitmap dataerror reading bitmap file "~/Desktop/abc.bmp" at perlbrew/perls/perl-5.34.0/lib/site_perl/5.34.0/darwin-2level/Tk/Widget.pm line 205.
				-state => 'active',	# ボタン押下可能可否状態の設定
				-cursor => 'watch',	# マウスオーバ時のマウスカーソル形状変更設定
				-takefocus => 1,	# フォーカス所持可否設定
				-height => 15,	# 文字列の場合は文字単位そして画像の場合は画面上の距離単位での高さ設定
				-width => 20,	# 文字列の場合は文字単位そして画像の場合は画面上の距離単位での幅設定
				-padx => 30,	# ボタン内の左右に余白を設ける設定(ボタンを大きくする設定をしていた場合、区別が付かない)
				-pady => 30,	# ボタン内の上下に余白を設ける設定(ボタンを大きくする設定をしていた場合、区別が付かない)
				-command => sub { exit },	# 左クリック時に呼び出す関数ポインタ設定(無名関数)
			)->pack(
				);	# 終了ボタン。
	#$button->configure(-text => $asakuno);	# 通常のテキスト表示設定(再描画可能)
	#my @configFont = $button->configure(-text => $asakuno);	# 通常のテキスト表示設定(再描画可能)
	#say "@configFont";
	#my $buttonFont = $button->fontCreate('Hiragino Sans W0');
	#my $buttonFont = $button->fontCreate('ヒラギノ角ゴシック W0');
	$button->flash();	# ボタンの明滅
	#$button->invoke();	# ボタンの作動	←☆これを有効化した場合、ウィンドウが起動しない。
	MainLoop;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUIButton(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
