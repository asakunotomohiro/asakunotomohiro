package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;
use Tie::Array;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "配列のタイ変数";

package perlStudyTiefuncProgramming::sample;
our @ISA = 'Tie::StdArray';
sub STORE() {
	my $pkg = shift;
	my $self = shift;
	my $value = shift;
	chomp $value;
	if( $value =~ /[a-zA-Z]+/ ) {
		$pkg->[ $self ] = "\U$value";	# 大文字化
	}
	else{
		$pkg->[ $self ] = "$value";	# アルファベット以外の場合は、そのまま代入。
	}
}

sub FETCH() {
	my $pkg = shift;
	my $self = shift;
	$pkg->[ $self ];
}

sub FETCHSIZE() {
	# タイ配列の要素数を返却するメソッド。
	my $pkg = shift;
	my $count = scalar @{$pkg};

	$count;
}

sub EXISTS() {
	# 指定添え字の場所に要素があるかを確認するメソッド。
	my $pkg = shift;
	my $count = shift;

	if( exists $pkg->[ $count ] ){
		say "指定添え字の場所に値あり($pkg->[$count])";
	}
}

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my @asakuno, "perlStudyTiefuncProgramming::sample";
	@asakuno = qw( asakuno tomohiro 朝来野 智博 asakunotomohiro 朝来野智博 );
	say "@asakuno";	# ASAKUNO TOMOHIRO 朝来野 智博 ASAKUNOTOMOHIRO 朝来野智博

	exists $asakuno[0];	# 指定添え字の場所に値あり(ASAKUNO)
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
