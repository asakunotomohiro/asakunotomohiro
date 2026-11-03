package perlStudyguiPrima;
$VERSION = "0.001";
use v5.24;
use Prima qw(Application Buttons MsgBox);

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのハローワールド";


sub asakunoGUI() {
	# 以下、メインウィジェット(メインウィンドウ？)
	my $window = Prima::MainWindow-> new(
		text     => 'Hello world!',
		size     => [ 200, 200],
	);

	# 以下、メインウィンドウにボタン追加。
	$window-> insert( Button =>
		text     => 'Click me',
		growMode => gm::Center,
		onClick  => sub {
			message("Hello!")
		}
	);

	Prima->run;
	say "終了。";	# 一応は、ウィンドウが閉じた後に文字を出力する(しかし、意図した挙動なのかわからない)。
}
&asakunoGUI(@ARGV);
#	Perl/Prima開発でのハローワールド

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
