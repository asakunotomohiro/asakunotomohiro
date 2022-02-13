package perlStudyObjectOrientedProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-ゲッターセッター";

package instancePackage::asakuno;
sub asakuno() {
	my $self = shift;

	# インスタンス生成。
	bless {asakuno=>'朝来野', tomohiro=>$self->defaultTomohiro, }, $self;
}

sub defaultTomohiro() {
	'智博'
}

sub setget_tomohiro() {
	my $pkg = shift;
	my $tomohiro = shift;

#	$$pkg{tomohiro} = $tomohiro;	この使い方が間違い。
	#$pkg->{$name} = $data;	失敗。
	if( defined wantarray ) {
		if( @_ ) {
			# セッター。
			my $old = $pkg->{tomohiro};	# 書き換え前の値を保存。
			$pkg->{tomohiro} = $tomohiro;	# 本当にこのやり方で合っているのか？
											# あっているようだ。
			$old;	# 書き換え前を返却する。
		}
		else{
			# ゲッター。
			$pkg->{tomohiro};
		}
	}
	else{
		# ここでもゲッター処理を追加する必要があるのだろうが・・・う〜ん・・・処理が複雑化すると言うのも納得だな。
		$pkg->{tomohiro} = $tomohiro;	# 受取手がいない場合、ここの処理が走る。
	}
}

package perlStudyObjectOrientedProgramming::main;
sub main() {
	my $objectAsakuno = asakuno instancePackage::asakuno;

	say "getter：" . $objectAsakuno->setget_tomohiro();	# ゲッターによる値の取得。
	# 出力結果：getter：智博

	$objectAsakuno->setget_tomohiro('来週から就活再開。');	# オブジェクト指向プログラミングとしての値の書き換え。

	say "getter：" . $objectAsakuno->setget_tomohiro();	# ゲッターによる値の取得。
	# 出力結果：getter：本日3連休最終日。
}
main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
