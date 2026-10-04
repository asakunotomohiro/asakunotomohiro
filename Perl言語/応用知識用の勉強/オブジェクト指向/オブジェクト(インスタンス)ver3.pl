use utf8;

package perlStudyObjectOrientedProgramming;
$VERSION = "0.003";
use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト";

use lib './応用知識用の勉強/オブジェクト指向/chapterThreeProgram';	# asakunoParent.pmファイルがあるディレクトリごとファイルを読み込む。

print "カレントディレクトリ：", Encode::decode('UTF-8', `pwd`);	# ←☆ここを起点に、上記の相対Pathがつながる。
								# ここの文字コードをUTF8にするには、変換が必須。

#use asakunoParent;	←☆親クラス。
use tomohiroChild;	# 子クラス。


package perlStudyObjectOrientedProgramming::main;

sub main() {
#	my $object = instancePackage::tomohiro->asakuno;	# 好手のインスタンス生成方法。
#	say $object->get_tomohiro();	# [<>]
#	say $object->classname();	# [<>]

	my $object = tomohiroChild->new;
	say $object->showEditor();	# read/write
	$object->set_editor('vim');	#	←☆引数に名前を渡す。
	say $object->showEditor();	# vim
#	say $object->_count();	# 不明メソッド：tomohiroChild::_count at 〜
	say $object->_accessible();	# 1
	say $object->get_count();	# 1
	my $objec2 = tomohiroChild->new;
	say $objec2->get_count();	# 2
	say $object->get_count();	# 2
	my $objec3 = tomohiroChild->new;
	say $object->get_count();	# 3
	my $objecP = asakunoParent->new;
	$objecP->readOnly('オブジェクト親');
	undef $objec3;
	say $object->get_count();	# 3	←☆なぜ、減らない？	←☆本物の破棄は手動でできない(しかし、手動で破棄しておくことで、あとは待つだけになる)。
say '-' x 30;
	my $objec4 = tomohiroChild->new;
	say $objec4->get_count();	# 4	←☆出力されていない。
	$objec4->release();	# 解放したつもり。
	say $objec4->get_count();	# 3	←☆出力されていない。
say '-' x 30; #	←☆出力されていない。
	say $object->{_editor};	# vim	←☆直接値を触れるようになっているのは製造失敗(隠蔽ができていない)。
#	$object->set_test('2024/04/07(日)');	# 不明メソッド：tomohiroChild::set_test at 〜
#	say $object->get_test();	# 不明メソッド：tomohiroChild::get_test at 〜
	$object->readOnly('引数1', '引数2');
	undef $object;	# プログラム終了。
#	say $object->showEditor();	# Can't call method "showEditor" on an undefined value at 〜
}
main();

print "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
