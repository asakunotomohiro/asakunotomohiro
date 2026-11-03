package perlStudyguiPrimaButton;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::DetailedList;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発での詳細リスト";

sub asakunoGUIcalendar() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		size   => [530, 440,],
		font => {	# 効果をなさず、日本語が文字化けする。
#			name => 'Arial Unicode MS',
			name => 'Fixed',
			size => 14,
		},
	);

	my $row2col1 = decode('utf8', '行 2, 列 1');
	my $row2col2 = decode('utf8', '行 2, 列 2');
	my $detailedList = $window->insert( DetailedList =>
								columns => 2,
								size => [420, 140,],
#								headers => [ 'Column 1', '列 2', ],
								headers => [ 'Column 1', decode('utf8', '列 2'), ],
								items => [
										['Row 1, Col 1', 'Row 1, Col 2'],
										
#botu										[decode('utf8', '行 2'), decode('utf8', '列 1'), decode('utf8', '行 2'), decode('utf8', '列 2')],
#										['行 2, 列 1', '行 2, 列 2'],
										[$row2col1, $row2col2],
										['Row 3, Column 1', 'Row 3, Column 3'],
									],
#botu								font => {	# 効果をなさず、日本語が文字化けする。
#botu										name => 'Arial Unicode MS',
#botu										size => 14,
#botu									},
	);

#	$detailedList -> sort(1);



	Prima->run;
	say "終了。";
}
&asakunoGUIcalendar(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
