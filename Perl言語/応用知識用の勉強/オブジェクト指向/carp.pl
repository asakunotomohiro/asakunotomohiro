package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;
use Carp;

sub asakunoCarp {
	croak 'メッセージ出力？';
}
&asakunoCarp();
#	出力結果
#		メッセージ出力？ at carp.pl line 7.
#			perlStudyObjectOrientedProgramming::asakunoCarp() called at carp.pl line 9

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
