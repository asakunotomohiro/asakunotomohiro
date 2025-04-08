package perlStudyguiPrimaMenuitem;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Prima qw(Application MsgBox);
#use Encode;
use Encode qw(decode);

#use utf8;
#binmode STDOUT, ':utf8';	# 標準出力をUTF-8に設定


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのメニューバー作成";

sub asakunoGUImenuItem() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
		font => {	# 効果をなさず、日本語が文字化けする。
			name => 'Arial Unicode MS',
			size => 14,
		},
	);

	my $menu = Prima::Menu->new(
		owner => $window,
#		menuItems => [
#		],
	);

	$menu->items([
		[ '~File' => [
			['~O開く', 'Ctrl+O', '^O', sub { message('open!') }],
			['~Save as...', sub { message('save as!') }],
			[],
			['~Exit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
		]],
	]);

#botu	$window->new(	←☆自身で自身を生成していることになるため、失敗する(エラーになる)。
#		menuItems => [
#			[ '~File' => [
#				['~O開く', 'Ctrl+O', '^O', sub { message('open!') }],
#				['~Save as...', sub { message('save as!') }],
#				[],
#				['~Exit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
#			]],
##			['dell_separator'],
#			[ '~Two' => [
#				[ '~subTwomenu' => [
#					['~TwoOpen', 'Ctrl+O', '^O', sub { message('open!') }],
#					['~TwoSave as...', sub { message('save as!') }],
#					[],
#					['~TwoExit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
#				]],
#			]],
#			[ '~ThreeFile' => [
#				['~ThreeOpen', 'Ctrl+O', '^O', sub { message('open!') }],
#				['~ThreeSave as...', sub { message('save as!') }],
#				[],
#				['~ThreeExit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
#			]],
#		],
#	);
##	$window->menu->remove('dell_separator');	# 不要になったセパレータを消せるが、画面描写がおかしくなる。
#	$window->menu($menu);
	Prima->run;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUImenuItem(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
