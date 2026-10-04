package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "スカラーのタイ変数の自動カウント";

package perlStudyTiefuncProgramming::sample;
sub TIESCALAR() {
	# コンストラクタ
	my $pkg = shift;
	my $self = shift;

	$self = 0 unless defined $self;

	#bless \$self, $pkg;
	#bless \$self=>$pkg, $pkg;	Too many arguments for bless at スカラーのタイ変数の自動カウント.pl line 21, near "$pkg;"
	bless \$self=>$pkg;
}

sub STORE() {
	# 格納関数。
	${ $_[0] } = $_[1];	# 何も変更せずに代入する。
}

sub FETCH() {
	# 取り出し関数。
	${ $_[0] } ++;
}

package perlStudyTiefuncProgramming::main;
sub main() {
	my $tietomohiro = tie my $tomohiro , "perlStudyTiefuncProgramming::sample";
	foreach my $value ( @asakuno ) {
		say "$tomohiro $value";
	}
#			0 朝来野
#			1 智博
#			2 朝来野智博

	my $tieasakuno = tie my $asakuno , "perlStudyTiefuncProgramming::sample", 20220131;
	foreach my $value ( @asakuno ) {
		say "$asakuno $value";
	}
#			20220131 朝来野
#			20220132 智博
#			20220133 朝来野智博
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
