package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Encode qw(decode);
require Tk::Adjuster;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";
say '利用断念。';

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "アジャスタ(usePack)"));
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-textvariable => \$asakuno,
			-command => sub { exit },	# 終了ボタン。
		)->pack(
			);
	my $adjuster = $mw->Adjuster(
		)->packAfter(
				$button,
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
