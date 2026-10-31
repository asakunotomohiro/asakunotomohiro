package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Encode qw(decode);
#require Tk::LabFrame;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "枠フレーム(usePack)"));	# 正式にはLabFrameという。
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my $labelframe = $mw->LabFrame(
			#-label => decode('utf8', $asakuno),
			-label => $asakuno,
		)->pack(
			);
		# 終了ボタン。	←☆枠フレームにボタンを配置。
	$labelframe->Button(
			-textvariable => \$asakuno,
			-command => sub { exit },
		)->pack(
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
