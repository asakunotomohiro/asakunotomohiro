use v5.24;
use Carp;

# 以下、サブルーチン
sub func
{
	my $asakuno = "朝来野智博";
	my @asakuno = ("asakuno", "tomohiro",);

#	return @asakuno if wantarray();
#	return $asakuno  if defined(wantarray());

	#if( defined wantarray ) {	←☆これを使った場合、スカラーを期待しているのに、配列で返すように判定してしまっている。
	if( wantarray ) {
		say '配列で返す必要がある。';
		@asakuno
	}
	else{
		say 'スカラーで返す必要がある。';
		$asakuno
	}
}
&func();	# スカラーで返す必要がある。
my @tomohiro = &func();	# 配列で返す必要がある。
my $tomohiro = &func();	# スカラーで返す必要がある。
my %tomohiro = &func();	# 配列で返す必要がある。
my ($tomohiro1, $tomohiro2) = &func();	# 配列で返す必要がある。

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
