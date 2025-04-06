package perlStudyguiPrimaMenuitem;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Prima qw(Application MsgBox);
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのメニューバー作成";

sub asakunoGUImenuItem() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
		menuItems => [
			[ '~File' => [
				['~O開く', 'Ctrl+O', '^O', sub { message('open!') }],
				['~Save as...', sub { message('save as!') }],
				[],
				['~Exit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
			]],
		],
	);
	Prima->run;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUImenuItem(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
