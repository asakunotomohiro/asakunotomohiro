package chapterThreeProgram;
$VERSION = "0.003";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング(子)-オブジェクト(インスタンス)ver3.plから参照される。";

use Carp;
BEGIN { push @INC, "."; };
use asakunoParent;
our @ISA = qw( chapterThreeProgram );	# 継承作業。

sub DESTROY() {
	'プログラム終了。';
}

say "以上(子)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
