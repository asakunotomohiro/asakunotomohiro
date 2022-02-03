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
	my $index = shift;

	if( exists $pkg->[ $index ] ){
		say "指定添え字の場所に値あり($pkg->[$index])";
	}
}

sub DELETE() {
	# 指定添え字の場所に要素を削除するメソッド。
	my $pkg = shift;
	my $index = shift;

	if( exists $pkg->[ $index ] ){
		say "指定添え字の要素を削除($pkg->[$index])";
	}

	delete $pkg->[$index];
}

sub CLEAR() {
	# 配列を空にするときに呼び出される必須のメソッド。
	my $pkg = shift;

	say "配列クリア(@$pkg)";
	@$pkg = ();
}

sub PUSH() {
	# 配列の末尾に要素を追加する。
	my $pkg = shift;

	say "配列末尾に追加(@_)。";
	push @$pkg, @_;
}

sub UNSHIFT() {
	# 配列の先頭に要素を追加する。
	my $pkg = shift;

	say "配列先頭に追加(@_)。";
	unshift @$pkg, @_;
}

sub POP() {
	# 配列の末尾から要素取り除き、返却する。
	my $pkg = shift;

	say "配列末尾から除去(@$pkg)。";
	pop @$pkg;
}

sub SHIFT() {
	# 配列の先頭から要素取り除き、返却する。
	my $pkg = shift;

	say "配列先頭から除去(@$pkg)。";
	shift @$pkg;
}

sub SPLICE() {
	# splice関数呼び出し時に呼び出されるメソッド。
	my $pkg = shift;
	my $offset = shift;
	my $length = shift;

	say "splice関数-配列要素(@$pkg)。";
	splice @$pkg, $offset, $length, @_;
}

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my @asakuno, "perlStudyTiefuncProgramming::sample";
	@asakuno = qw( asakuno tomohiro 朝来野 智博 asakunotomohiro 朝来野智博 );	# 配列クリア
	say "(@asakuno)";	# (ASAKUNO TOMOHIRO 朝来野 智博 ASAKUNOTOMOHIRO 朝来野智博)

	say "-" x 30;

	splice @asakuno, 1, 1;	# splice関数-配列要素(ASAKUNO TOMOHIRO 朝来野 智博 ASAKUNOTOMOHIRO 朝来野智博)。
	say "(@asakuno)";		# (ASAKUNO 朝来野 智博 ASAKUNOTOMOHIRO 朝来野智博)

	say "-" x 30;
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
