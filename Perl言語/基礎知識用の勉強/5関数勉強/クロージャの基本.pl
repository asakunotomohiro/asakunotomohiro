use v5.24;

my $asakuno = "朝来野智博";
my @asakuno = ("朝来野", "智博");

say "クロージャ";

use v5.24;

{
	my $hoge = "borhogebar";
	sub sample(){
		my $arg = shift;
		$hoge = $arg if $arg;
		say "$hoge";
	}
}
#say "$hoge";
#	出力結果：Global symbol "$hoge" requires explicit package name (did you forget to declare "my $hoge"?) at クロージャの基本.pl line 13.
#			Execution of クロージャの基本.pl aborted due to compilation errors.

&sample();			# borhogebar
&sample('hogeArg');	# hogeArg
&sample();			# hogeArg	←☆前回の引き数値を保持しているのが分かる。


"以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
