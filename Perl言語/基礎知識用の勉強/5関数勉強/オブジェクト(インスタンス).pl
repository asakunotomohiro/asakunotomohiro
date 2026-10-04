package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;	# 現時点で端末に最新版のv5.42.0がある。


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-オブジェクト(インスタンス)";

package Package::hash::object;
sub new() {
	# インスタンスメソッドの第1引数は、$pkgではなく、$selfを使うのが伝統とのこと。
	my ($self, @args) = @_;
	$self = ref($self) || $self;	# 既存オブジェクトからインスタンス生成可能にする処理。

	# ハッシュリファレンス
	my $hash = {
			instance=>'インスタンス',
			@args,
		};

	# インスタンス生成。
	bless $hash, $self;
	return $hash;
}

sub output() {
	my $pkg = shift;
	my $key = shift;
	return $pkg->{$key};
}

package main;
sub main() {
	my $object = Package::hash::object->new(data=>"\t文字列	", value=>'	2つ目\t' );
	say $object->output('instance');	# インスタンス
	say $object->output('data');		# 	文字列	
	say $object->output('value');		# 	2つ目\t

    # 以下、上記の呼び出しを内部では以下のように置き換えて呼び出している。
	my $object = &Package::hash::object::new( 'Package::hash::object', new=>'新規追加', );
	#            &Package::hash::object::new( qw(Package::hash::object new 新規追加) );	←☆同じ結果の別記法。
	say $object->output('instance');	# インスタンス
	say $object->output('new');	# 新規追加	←☆無事に呼び出せた。
}
main();

say;
say '以上。'
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
