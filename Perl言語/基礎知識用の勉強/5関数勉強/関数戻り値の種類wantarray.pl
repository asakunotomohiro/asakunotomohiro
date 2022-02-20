use v5.24;
use Carp;

# 以下、サブルーチン
sub func
{
	my $asakuno = "朝来野智博";
	my @asakuno = ("asakuno", "tomohiro",);

#	return @asakuno if wantarray();
#	return $asakuno  if defined(wantarray());

	#if( defined wantarray ) {	←☆これを使った場合、スカラーを期待しているのに、配列で返すように判定してしまう。
	if( wantarray ) {
		say '配列で返す必要がある。';
		@asakuno
	}
	else{
		say 'スカラーで返す必要がある。';
		$asakuno
	}
}
&func();								# スカラーで返す必要がある。
my $tomohiro = &func();					# スカラーで返す必要がある。	←☆変数で受け取っているため、問題ない。
my @tomohiro = &func();					# 配列で返す必要がある。	←☆配列で受け取っているため、問題ない。
my ($tomohiro1, $tomohiro2) = &func();	# 配列で返す必要がある。	←☆リストで受け取っているため、問題ない。
my %tomohiro = &func();					# 配列で返す必要がある。	←☆ハッシュで受け取っている。

say "変数：$tomohiro";					# 朝来野智博
say "配列：@tomohiro";					# asakuno tomohiro
say "リスト：$tomohiro1,$tomohiro2";	# asakuno,tomohiro
say "ハッシュ：" . %tomohiro;			# 1
say "ハッシュ：" . keys %tomohiro;		# 1
say "ハッシュ：" . values %tomohiro;	# 1

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
