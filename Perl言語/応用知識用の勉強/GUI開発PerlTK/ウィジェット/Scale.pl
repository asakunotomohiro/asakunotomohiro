package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "スケール(usePack)"));
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-textvariable => \$asakuno,
			-command => sub { exit },	# 終了ボタン。
		)->pack(
			);
	my $label = $mw->Label(
			-textvariable => \$asakuno[1],
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
				-expand => 1,		# 空き領域まで広げる。
			);
	my $scale = $mw->Scale(
				-variable => \$asakuno[1],
				-from => 10,
				-to => 80,
				-label => decode('utf8', $asakuno[2]),
				-bigincrement => 3,
				-orient => 'horizontal',
				-command => [ \&scalefunc, \$asakuno[1], \$asakuno[2], ],
		)->pack(
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub scalefunc() {
	# この関数関係なかった。
	my $scale = shift;
	my $label = shift;

	say "scale($$scale)。";	# リアルタイムで値を取得するため、使いどころを考えなければ予想外の挙動をするだろう。
}

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
