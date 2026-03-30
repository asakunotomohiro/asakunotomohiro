package perlStudyguiPrimaDetailedOutline;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::DetailedOutline;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発での詳細概要";

sub asakunoGUIdetailedOutline() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		size   => [650, 350,],	# 横, 縦
		font => {	# 効果をなさず、日本語が文字化けする(デコードが必須だった)。
#			name => 'Arial Unicode MS',
			name => 'Fixed',
			size => 14,
		},
	);

	my $detailedOutline = $window->insert( DetailedOutline =>
#	my $l = Prima::DetailedOutline->new(
									columns => 2,
									headers => [ 'Column 1', 'Column 2' ],
									size    => [500, 200],
									items => [
											[
												['Item 1, Col 1', 'Item 1, Col 2'],
												[
													[
														['Item 1-1, Col 1', 'Item 1-1, Col 2'],
													],
												[
													['Item 1-2, Col 1', 'Item 1-2, Col 2'],
													[
														[
															['Item 1-2-1, Col 1', 'Item 1-2-1, Col 2'],
														],
													],
												],
												]
											],
											[
												['Item 2, Col 1', 'Item 2, Col 2'],
												[
													[
														['Item 2-1, Col 1', 'Item 2-1, Col 2'],
													],
												],
											],
										],
	);
	$detailedOutline -> sort(1);


	Prima->run;
	say "終了。";
}
&asakunoGUIdetailedOutline(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
