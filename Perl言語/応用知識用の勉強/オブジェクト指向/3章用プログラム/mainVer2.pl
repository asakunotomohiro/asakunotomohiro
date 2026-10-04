package objectOrientedProgramming::main;
$VERSION = "0.003";
use v5.24;
BEGIN { push @INC, "."; };


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-3章用(main)";

package main;
#use child::tomohiro;
use tomohiroChild;
#use 'tomohiroChild.pl';
#use 'tomohiroChild.pm';	syntax error
#require 'tomohiroChild.pm';
#require "tomohiroChild.pl";

sub main() {
	my $object = child::tomohiro->new();

#	say $object->showEditor();	# vi
#	$object->set_editor();			# 引数値が無いため、既存の設定値は変わらない。
#	say $object->showEditor();	# vi
#	$object->set_editor('秀丸エディタ');	# 引数に変更値を与える。
#	say $object->showEditor();	# 秀丸エディタ
#	#say $object->showEditor('arg');	読み取り専用-引数不要(arg) at main.pl line 26.	←☆呼び出し元を提示する。

	say $object->{_editor};	# vi	←☆データを直接触れるのはオブジェクト指向プログラミングに反している？
	#say get_count();	Undefined subroutine &main::get_count called at XXXX.pl line 29.
	#say main->get_count;	Can't locate object method "get_count" via package "main" at XXXX.pl line 30.
	say child::tomohiro->get_count;	# 1
	say parent::asakuno->get_count;	# 1
	#say $object->_count;	 Can't locate object method "_count" via package "child::tomohiro" at XXXX.pl line 30.

	say '-' x 30;
	say $object->get_editor();	# read/write	←☆存在しないメソッド。
	say $object->get_name();	# read
	# 上記2行の処理では、以下のエラーが発生する。
	#	Can't use string ("child::tomohiro::get_editor") as a symbol ref while "strict refs" in use at asakunoParent.pm line 39.
	# どのような意味か全く分からない。
	#	以下の処理が原因のようだ。
	#		*{$AUTOLOAD} = sub { return $_[0]->{$attr_name} };
	#	具体的には、*{$AUTOLOAD}の部分なのだが、これ以外の記述方法が見当たらず、途方に暮れている。

	say '-' x 30;
	#say $object->set_name('asakuno');	# 不明メソッド：child::tomohiro::set_name at XXXX.pl line 47.	←☆どういうこと？使い物にならないぞ。
	say $object->get_name();	# read	←☆こんなものが得たいのではない。
#?	say $object->set_editor('vi');	# vi	←☆こんなメソッドは存在しない(AUTOLOADメソッドで自動生成されている)。
#	say $object->set_editor('vi');	# vi	←☆このメソッドを作成した(しかし、Getterは未作成)。
	my $object2 = child::tomohiro->new();
	say child::tomohiro->get_count;	# 2
	say parent::asakuno->get_count;	# 2
	say $object2->get_count;	# 2
	say $object->get_count;	# 2
	$object->set_editor('vi');	# vi	←☆このメソッドを作成した(しかし、Getterは未作成)。
#err	say $object->get_editor();	# 	←☆不明メソッド：child::tomohiro::get_editor at XXXX.pl line 50.	←☆どういうこと？使い物にならないぞ(セットせずに呼び出せば成功する)。
	say $object->get_editor();	# 	←☆不明メソッド：child::tomohiro::get_editor at XXXX.pl line 50.	←☆どういうこと？使い物にならないぞ(セットせずに呼び出せば成功する)。
	#say $object->_accessible();	# 空文字列(undef)
#	say $object->get_hoge();	# 属性発見できず(_hoge)。 at main.pl line 42.
#	say $object->_read_count();	# メソッドが存在しない：child::tomohiro::_read_count at main.pl line 43.
	#say $object->get_read_count();	# 不明メソッド：child::tomohiro::get_read_count at XXXX.pl line 44.
#err	say parent::asakuno::$_count;
#err	say parent::asakuno->$_count;
#err	say parent::asakuno->{$_count};
#err	say $object->{$_count};
#err	say $object->$_count;
#err	say $object->$_test_;
#err	say $object->{$_test_};
#err	say child::tomohiro->{$_test_};
#err	say child::tomohiro->$_test_;
}
&main();


say "以上(main)。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
