package perlStudyguiPrimaButton;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::Calendar;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのカレンダ作成";

sub asakunoGUIcalendar() {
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

	my $cal = Prima::Calendar-> new(
			useLocale => 1,	# 日本語フォントのインストール必須(fonts-vlgothic)。
			size      => [ 150, 150 ],
			onChange  => sub {
					print $_[0] -> date_as_string, "\n";
				},
		);
	$cal->set( font => { name => 'Fixed', size => 12 } );
	$cal-> date_from_time( localtime );
	$cal-> month(5);



	Prima->run;
	say "終了。";
}
&asakunoGUIcalendar(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
