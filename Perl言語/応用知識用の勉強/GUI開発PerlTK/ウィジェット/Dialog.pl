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
	$mw->title(decode('utf8', "通常のダイアログ(usePack)"));
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$asakuno,
				-command => sub { exit },
			)->pack();
	my $buttonDialog = $mw->Button(
				-textvariable => \$textButton,
				-command => [\&asakuno, $mw, ],	# 外部関数に、ダイアログウィジェット処理を埋め込んでいる。
			)->pack();

#	勘違いした。ダイアログの戻り値とばかり思っていたが、ボタンの戻り値だった。
#	say "ダイアログからの戻り値：$buttonDialog";
#	foreach my $key ( keys %$buttonDialog) {
#		say "$key->" . $buttonDialog->{$key};
#	}
#	foreach my $value ( values %$buttonDialog) {
#		say $value;
#	}
	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub asakuno() {
	my $mw = shift;
	#@asakuno = decode('utf8', @asakuno);
	@asakuno = (
			decode('utf8', '朝来野智博'),
			decode('utf8', '朝来野'),
			decode('utf8', '智博'),
			'asakuno',
		);
	say "-" x 30;
	my $dialog = $mw->Dialog(	# ダイアログウィジェット呼び出し。
			-title => decode('utf8', 'ダイアログ'),
			-bitmap => 'hourglass',
			-text => decode('utf8', 'メッセージ表示'),
			#-buttons => [ qw( 朝来野智博 朝来野 智博 ) ],	←☆文字化けする。
			#-buttons => [ @asakuno ],	←☆エラーになるのは当然のこと。
			#-buttons => \@asakuno,	←☆選ぶボタン全てボタン1になってしまう。
			#-buttons => [ qw( asakuno tomohiro ) ],
			#-default_button => decode('utf8', '朝来野'),
			#-default_button => 'tomohiro',
			-buttons => \@asakuno,
			-default_button => decode('utf8', '朝来野'),
		);
	my $ret = $dialog->Show();
	say "-" x 30 . "[$ret]";
	return $ret;	# てっきり、この変数を呼び出し側に返すとばかり思っていた。
}

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
