package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Encode;
use Encode qw(decode);
require Tk::Balloon;
#use Tk::Balloon;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "バルーン(usePack)"));	# 正式にはバルーンヘルプというのか？
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
			-textvariable => \$asakuno,
			-command => sub { exit },
		)->pack(
			);
	my $label = $mw->Label(
			#-textvariable => \$asakuno,	←☆ボタンへの文字列表示と同じ値を設定していたよ。
			-text => decode('utf8', 'ラベル'),
		)->pack(
			);
	my $balloon = $mw->Balloon(
			-state => 'both',	# バルーンヘルプ及びメッセージ表示の両方を出力先にする。
			-statusbar => $label,	# メッセージの表示先。	←☆ボタンにまで表示するのだが、どうすればいい？
			-balloonposition => 'mouse',	# バルーンヘルプ表示先をマウスのポインタ位置に設定。
		);
	$balloon->attach(
			$button,
			#$label,
			-statusmsg => decode('utf8', 'ウィジェット表示'),
			-balloonmsg => decode('utf8', 'バルーン表示'),
			#-msg => decode('utf8', '共通表示'),
		);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
