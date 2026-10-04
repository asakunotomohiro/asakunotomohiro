package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;
use Tie::Hash;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "ハッシュのタイ変数";

package perlStudyTiefuncProgramming::sample;
our @ISA = ('Tie::StdHash');	# 必須メソッドを定義を省略する場合に必要な呼び出し。

sub TIEHASH() {
	# コンストラクタ。
	my $pkg = shift;
	my $self = shift;

	my $value = "<$self>";

	bless {
			KEY => $value,
		}, $pkg;
}

sub FETCH() {
	# 値の取り出し。
	my $pkg = shift;
	my $key = shift;

	my $hashvalue = $pkg->{$key};
	'[' . $hashvalue . ']';
}

sub STORE() {
	# 値の格納。
	my $pkg = shift;
	my $key = shift;
	my $value = shift;

	$pkg->{$key} = '{' . $value . '}';
}

sub DELETE() {
	# 値の削除。
	my $pkg = shift;
	my $key = shift;

	delete $pkg->{$key};
}

sub CLEAR() {
	# ハッシュ内容全削除。
	my $pkg = shift;

	%$pkg = ();
	$pkg->{asakuno} = "全クリア";
}

sub EXISTS() {
	# ハッシュ内容存在確認。
	my $pkg = shift;
	my $key = shift;

	say "調査対象($pkg->{$key})あり。" if exists $pkg->{$key};
}

#sub FIRSTKEY() {
#	# 繰り返し時に呼び出されるメソッド。
#	my $pkg = shift;
#
#	say "FIRSTKEY関数呼び出し。";
#
#	foreach my $key (sort keys %$pkg){
#		$pkg->{$key};	←☆main側で出力させた場合、順不同(無駄な空文字列も出てくる)。
#				並び替え含む。
#				[]
#				[{智博}]
#				[{20220204}]
#				[{朝来野}]
#		say $pkg->{$key};	←☆並び変わっている(しかし、使い物にならないだろう)。
#				並び替え含む。
#				{朝来野}
#				{20220204}
#				{智博}
#	}
#	#each $pkg->NEXTKEY();	err
#	#each $pkg->NEXTKEY();
#	each %$pkg;
#}

sub NEXTKEY() {
	# 反復子(このメソッド単体では意味が無いだろう)。
	#	使い方が全く分からない。
	my $pkg = shift;
	my $prevkey = shift;

	say "NEXTKEY関数呼び出し。";

	scalar $pkg->{$prevkey};
	# 実行時に、以下、どれか1つだけがランダムで出てくる。
#			[{智博}]
#			[{20220204}]
#			[{朝来野}]
}

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my %asakuno, "perlStudyTiefuncProgramming::sample";
	say $asakuno{KEY};	# [<>]

	%asakuno = (
			asakuno => '朝来野',
			tomohiro => '智博',
			today => 20220204,
		);
	foreach my $key ( keys(%asakuno)) {
		say "$asakuno{$key}";
	}

	say "-" x 30;

	my %tomohiro = (
			asakuno => 'asakuno',
			tomohiro => 'tomohiro',
			today   => '2022年2月4日',
			time => '午後5時21分',
		);
	foreach my $key ( keys(%tomohiro)) {
		say "$tomohiro{$key}";	# 以下の出力結果は、順不同。
	}
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
