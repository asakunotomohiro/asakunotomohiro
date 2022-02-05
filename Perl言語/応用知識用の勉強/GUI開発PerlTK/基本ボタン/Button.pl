package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
use Tk;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発での基本ボタン作成(Pack利用)";

sub asakunoGUIButton() {
	my $mw = MainWindow->new;
	$mw->title("基本ボタン(usePack)");
	$asakuno = 'asakuno';

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
				-activebackground => 'red',	# マウスオーバ用背景色設定。
				-activeforeground => 'blue',	# マウスオーバー用文字色設定
				-background => 'yellow',	# ボタンの背景色設定
				-foreground => 'green',	# 表示テキストの色設定
				-disabledforeground => 'maroon1',	# ボタン無効時の表示テキスト色設定
#				-state => 'disabled',	# 現在ボタン無効。
				-highlightcolor => 'chocolate1',	# 強調表示用枠の背景となる領域の色設定
				#-text => $asakuno,	# 通常のテキスト表示設定(再描画不可)
				-textvariable => \$asakuno,	# 再描画用テキスト表示設定
				-command => sub { exit }
			)->pack(
				);	# 終了ボタン。
	#$button->configure(-text => $asakuno);	# 通常のテキスト表示設定(再描画可能)
	MainLoop;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUIButton(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
