package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
require Tk::Dialog;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );	# なぜにデコードが必要ない？

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ダイアログボックス(usePack)"));
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$asakuno,
				-command => sub { exit },
			)->pack(
				);
	my $buttonDialog = $mw->Button(
				-textvariable => \$textButton,
				-command => [\&asakuno, $mw, ],	# 外部関数に、ダイアログボックスウィジェット処理を埋め込んでいる。
			)->pack(
				);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub asakuno() {
	my $mw = shift;
	@asakuno = (
			decode('utf8', '朝来野智博'),
			decode('utf8', '朝来野'),
			decode('utf8', '智博'),
			'asakuno',
		);
	say "-" x 30;
	my $dialogbox = $mw->DialogBox(	# ダイアログボックスウィジェット呼び出し。
			-title => decode('utf8', 'ダイアログボックス'),
			-buttons => \@asakuno,
			-default_button => decode('utf8', '朝来野'),
		);
	my $addbox = $dialogbox->add('Frame',
		)->pack(
			);
	$addbox->Label(
				-bitmap => 'error',
				-foreground => 'red',
				-cursor => 'target',
			)->pack(
					-side => 'left',
					-fill => 'both',
				);
	$addbox->Button(
				-text => decode('utf8', '特に意味は無いボタン'),
				-foreground => 'yellow',
			)->pack(
					-side => 'left',
					-fill => 'both',
				);
	$addbox->Label(
				-bitmap => 'question',
				-foreground => 'blue',
				-cursor => 'question_arrow',
			)->pack(
					-side => 'left',
					-fill => 'both',
				);
	my $ret = $dialogbox->Show();
	say "-" x 30 . "[$ret]";
	return $ret;
}

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
