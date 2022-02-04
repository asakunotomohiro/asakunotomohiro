package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;
no Underscore;
	# Can't locate Underscore.pm in @INC (you may need to install the Underscore module) (@INC contains: darwin-2level 5.34.0) at スカラーのタイ変数のデフォルト変数消去.pl line 4.


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say 'スカラーのタイ変数のデフォルト変数($_)消去';

sub main() {
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
