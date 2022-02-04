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

package perlStudyTiefuncProgramming::main;
sub main() {
	tie my %asakuno, "perlStudyTiefuncProgramming::sample";
	say $asakuno{KEY};	# [<>]

#	$asakuno{asakuno} = 'tomohiro';
#	say $asakuno{asakuno};	# [{tomohiro}]

	%asakuno = (
			asakuno => '朝来野',
			tomohiro => '智博',
			today => 20220204,
		);
	say $asakuno{asakuno};	# [{朝来野}]
	%asakuno = ();	# 全削除するはずだが？
	say $asakuno{asakuno};	# [全クリア]

	say "-" x 30;
	%asakuno = {};
	say $asakuno{asakuno};	# [全クリア]

	say "-" x 30;
	%asakuno = '';
	say $asakuno{asakuno};	# [全クリア]

	say "-" x 30;
	my %asakuno = ();	# tie変数全く無意味な削除を取ってしまった。
	say $asakuno{asakuno};	# 空文字列(undef)

#	foreach my $key ( keys(%asakuno)) {
#		say "\t$asakuno{$key}";
##								[{asakuno}]
##								[{智博}]
##								[{20220204}]
#	}
#	say "削除実施" if delete $asakuno{tomohiro};
#	foreach my $key ( keys(%asakuno)) {
#		say "\t$asakuno{$key}";
##								[{asakuno}]
##								[{20220204}]
#	}
#
#	say $asakuno{asakunotomohiro};	# []
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
