package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "スカラーのタイ変数のコピー方法";

package perlStudyTiefuncProgramming::sample;
sub TIESCALAR() {
	bless \my $self, shift;
}

sub asakuno() {
	return 'sample::asakuno関数';
}

sub STORE() {
	${ $_[0] } = $_[1];	# 何も変更せずに代入する。
}

sub FETCH() {
	sprintf "[%s]", ${ my $self = shift}
}

package perlStudyTiefuncProgramming::main;
sub main() {
	my $asakunoCopy = tie my $asakuno , "perlStudyTiefuncProgramming::sample";
	$asakuno = 'asakuno';
	$asakuno .= 'tomohiro';
	say $asakuno;	# [[asakuno]tomohiro]

	my $tomohiro = $asakuno;
	say $tomohiro;	# [[asakuno]tomohiro]	←☆オブジェクトとしてコピーされるのではなく、中身が渡される。
					# その理由は、変数から取り出すときに、FETCH関数が呼ばれるためである。
					# そのため、tie時に発生したオブジェクトを使うことで、FETCH関数だけでなく、STORE関数を呼ばずに使えるようになる。
	my $tomohiro = $asakunoCopy;	# オブジェクトからコピーすることで、オブジェクトそのものがコピーされる。
	say $tomohiro;	# perlStudyTiefuncProgramming::sample=SCALAR(0x7f812d006400)
	say $tomohiro->FETCH();	# [[asakuno]tomohiro]
	say $tomohiro->asakuno();	# sample::asakuno関数	←☆$asakunoからはどうやって呼び出す？
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
