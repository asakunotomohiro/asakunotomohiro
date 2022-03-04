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

	say $object->showEditor();	# 空文字列(undef)
	$object->editor();
	say $object->showEditor();	# 空文字列(undef)
	$object->editor('秀丸エディタ');
	say $object->showEditor();	# 秀丸エディタ
}
&main();


say "以上(main)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
