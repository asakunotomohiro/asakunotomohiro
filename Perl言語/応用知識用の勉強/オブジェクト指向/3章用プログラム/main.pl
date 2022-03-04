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

#	say $object->showEditor();	# vi
#	$object->set_editor();			# 引数値が無いため、既存の設定値は変わらない。
#	say $object->showEditor();	# vi
#	$object->set_editor('秀丸エディタ');	# 引数に変更値を与える。
#	say $object->showEditor();	# 秀丸エディタ
#	#say $object->showEditor('arg');	読み取り専用-引数不要(arg) at main.pl line 26.	←☆呼び出し元を提示する。

	say $object->{_editor};	# vi	←☆データを直接触れるのはオブジェクト指向プログラミングに反している。
}
&main();


say "以上(main)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
