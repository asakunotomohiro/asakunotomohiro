package objectOrientedProgramming::main;
$VERSION = "0.003";
use v5.24;
BEGIN { push @INC, "."; };


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-3章用(main)";

package main;
#use child::tomohiro;
#use 'tomohiroChild.pl';
require 'tomohiroChild.pl';
#require "tomohiroChild.pl";

sub main() {
	my $object = child::tomohiro->new();
}
&main();
#			オブジェクト指向プログラミング-3章用(main)
#			オブジェクト指向プログラミング-3章用(子)
#			オブジェクト指向プログラミング-3章用(親)
#			以上(親)。
#			以上(子)。
#			以上(main)。



say "以上(main)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
