package perlStudyguiPrimaButton;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::Buttons;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのボタン作成";

sub asakunoGUImenuItem() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
		font => {	# 効果をなさず、日本語が文字化けする。
			name => 'Arial Unicode MS',
			size => 14,
		},
	);
#
#	my $menu = Prima::Menu->new(
#		owner => $window,
##		menuItems => [
##		],
#	);
#
#	$menu->items([
#		[ '~File' => [
#			['~O開く', 'Ctrl+O', '^O', sub { message('open!') }],
#			['~Save as...', sub { message('save as!') }],
#			[],
#			['~Exit', 'Alt+X', km::Alt | ord('x'), sub { shift-> close } ],
#		]],
#	]);
#

	my $button = $window->insert( 'Prima::Button',
		text => 'Push button',
		left    => 300,
		bottom  => 20,
#		pack => {},
#err		growMode => 'gmGrowLoX',
		onClick => sub { print "hey!\n" },
	);
	$button-> flat(1);
	my $group = $window->insert( 'Prima::GroupBox',
		width   => 300,
		height  => 200,
		left    => 200,
		bottom  => 180,
#		pack => {},
#err		growMode => 'gmGrowLoX',
		onRadioClick => sub { print $_[1]-> text, "\n"; }
	);
	$group-> insert( 'Prima::Radio',
				text => 'Selection 1',
				left    => 100,
#botu				index    => 2,
#				bottom  => 20,
#				pressed => 0,
				growMode => 'gmCenter',
			);
	$group-> insert( 'Prima::Radio',
				text => 'Selection 2',
				left    => 120,
#botu				index    => 1,
				bottom  => 40,
				pressed => 1,	# 選択しているはずだが、実際にウィンドウを起動したら"Selection 1"が選択されている。
#botu				value => 1,
				growMode => 'gmCenter',
			);
	$group-> index(0);


	Prima->run;
	say "終了。";
}
&asakunoGUImenuItem(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
