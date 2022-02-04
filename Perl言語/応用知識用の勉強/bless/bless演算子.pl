package perlStudyBless;
$VERSION = "0.001";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Bless演算子利用";

sub asakuno() {
	#my $breath = \"asakuno";	←☆Modification of a read-only value attempted at bless演算子.pl line 16.
					# 無名変数リファレンスは使えないようだ。
	my $breath = ['asakuno', '朝来野', '朝来野智博', '智博', ];	# 無名配列リファレンス
	bless $breath, "perlStudyBless";	# この宣言方法であれば、第2引数は不要だろう。
	#bless $breath;	# 上の処理と同じ(この関数の呼び出し方が間違っているため、同じ結果になっている)。

	return $breath;
}

sub tomohiro() {
	my $pkg = shift;
	my @values = @_;

	bless \@values, $pkg;
}

package perlStudyBless::main;
my $scalar = perlStudyBless->asakuno();
say $scalar->[0];
say $scalar->[1];
say $scalar->[2];
say $scalar->[3];
# 以下、出力結果(blessされるのはリファレンスが指しているデータである)。
#			asakuno
#			朝来野
#			朝来野智博
#			智博

say $scalar;		# perlStudyBless=ARRAY(0x7f9a4a8037a8)
say ref $scalar;	# perlStudyBless	←☆ref演算子により、パッケージ名が返ってくる。

say "以下、bless結果をコピー";
my $copy = $scalar;
say $copy->[0];	# asakuno
say $copy;		# perlStudyBless=ARRAY(0x7f9a4a8037a8)
say ref $copy;	# perlStudyBless


say "以下、tomohiro関数呼び出し(ただしいBlessの使い方)。";
my $scalar = tomohiro perlStudyBless('就職活動', '衣食住求む', );
say $scalar->[0];	# 就職活動
say $scalar->[1];	# 衣食住求む
say $scalar->[2];	# 空文字列(undef)


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
