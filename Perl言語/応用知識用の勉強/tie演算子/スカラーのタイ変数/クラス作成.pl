package perlStudyTiefuncProgramming;
$VERSION = "0.002";
use v5.24;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "スカラーのタイ変数からのクラス作成";

package perlStudyTiefuncProgramming::sample;
use Carp;				# エラーメッセージ整形
use strict;				# 規律適用
use warnings;			# レキシカルスコープ警告On
use warnings::register;	# ユーザによるクラス警告を許可する(どういう意味？)。
my $count =0;

sub TIESCALAR() {
	# コンストラクタ
	my $pkg = shift;
	my $self = shift;
	$count++;

	bless \$self, $pkg;
}

sub STORE() {
	# 格納関数。
	${ $_[0] } = $_[1];	# 何も変更せずに代入する。
}

sub count() {
	return $count;
}

sub FETCH() {
	# 取り出し関数。
	my $self = shift;
	confess 'クラス名取得失敗。' unless ref $self;
	sprintf "[%s]", ${$self};
}

sub DESTROY() {
	my $self = shift;
	confess 'クラス名取得失敗。' unless ref $self;
	$count--;
	say 'デストラクタ実施';
}

package perlStudyTiefuncProgramming::main;
sub main() {
	say "cout：" . perlStudyTiefuncProgramming::sample->count;	# cout：0
	my $tieasakuno = tie my $asakuno , "perlStudyTiefuncProgramming::sample";
	$asakuno = 'asakuno';
	$asakuno .= 'tomohiro';
	say $asakuno;	# [[asakuno]tomohiro]
	say $tieasakuno->count();	# 1
	my $tietomohiro = tie my $tomohiro , "perlStudyTiefuncProgramming::sample";
	say $tietomohiro->count();	# 2
	#say $tomohiro;
	#	Use of uninitialized value in sprintf at スカラーのタイ変数からのクラス作成.pl line 40.

	say "cout：" . perlStudyTiefuncProgramming::sample->count;	# cout：2
}

main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
