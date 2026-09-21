use v5.24;
use Tie::Hash;
use utf8;
use strict;
no warnings 'experimental::smartmatch';	# switch用警告抑止。

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN,  ':encoding(UTF-8)';

BEGIN { push @INC, "."; };
our $VERSION = "0.002";


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "タイハッシュ";

package Excel::hash;
use File::Basename;
use Cwd;
use Encode;
use Carp;
our @ISA = ('Tie::StdHash');
#use Excel::const;

my $localtoday = sub {
	my %dayweek = (
			0=>'日曜日',	# Sunday
			1=>'月曜日',	# Monday
			2=>'火曜日',	# Tuesday
			3=>'水曜日',	# Wednesday
			4=>'木曜日',	# Thursday
			5=>'金曜日',	# Friday
			6=>'土曜日',	# Saturday
		);
	my ($sec, $min, $hour, $mday, $mon, $year, $wday, $yday, $isdst) = localtime(time);
	$year += 1900;	# 年は1900年を加算する必要がある。
	$mon += 1;	# 月は0始まりなので、1加算が必要。
	my $wwday = $dayweek{$wday};	# 日曜日から0始まりになる。
	$yday += 1;	# 1月1日が0始まりなので、1加算が必要。
$sec = sprintf "%02d", $sec;	# 秒
$min = sprintf "%02d", $min;	# 分
$hour = sprintf "%02d", $hour;	# 時
$mday = sprintf "%02d", $mday;	# 月の日付
$mon = sprintf "%02d", $mon;	# 月
$year = sprintf "%04d", $year;	# 1900年からの年数(ゆえに、上記で加算した)
$yday = sprintf "%02d", $yday;	# 年の日付(0始まり)
$isdst = sprintf "%02d", $isdst;	# 夏時間有効の場合に真になり、そうでなければ偽。
	say "現在：$year/$mon/$mday($wwday) $hour:$min:$sec";	# YYYY/MM/DD(w) HH:MM:SS
	my @today = ($year, $mon, $mday, $hour, $min, $sec, $wday, $yday, $isdst);	# 年,月,日,時,分,秒,曜日,年間通算,夏時間有無。
	return @today
};

my @parentHashkey = (
	'excel',
	'word',
	'access',
	'powerpoint',
	'outlook',
	'onenote',
	'publisher',
	'project',
	'visio',
);

my @childHashkey = (
	'childexcel',
	'childword',
	'childaccess',
	'childpowerpoint',
	'childoutlook',
	'childonenote',
	'childpublisher',
	'childproject',
	'childvisio',
);

my @othersHashkey = (
	'switchOffice',	# ユーザが選んだOffice名が格納される。
	'activeWindow',	# ユーザが選んだOfficeオブジェクトが格納される。
	'activePage',	# 操作対象ページ(シート)が格納される。
);

sub TIEHASH() {
	# コンストラクタ。
	my $pkg = shift;
	my $self = shift;

	bless {
		# 以下、親オブジェクトを格納する組み合わせ(値は本当にOfficeオブジェクト)。
		excel => undef,
		word => undef,
		access => undef,
		powerpoint => undef,
		outlook => undef,
		onenote => undef,
		publisher => undef,
		project => undef,
		visio => undef,
		SeparatioN1 => '-' x 30,	 # ただの区切り。
		# 以下、上記親オブジェクトから生成された子オブジェクトを格納する組み合わせ(値は配列)。
		childexcel => undef,
		childword => undef,
		childaccess => undef,
		childpowerpoint => undef,
		childoutlook => undef,
		childonenote => undef,
		childpublisher => undef,
		childproject => undef,
		childvisio => undef,
		SeparatioN2 => '-' x 30,	 # ただの区切り。
		# 以下、上記子オブジェクトから生成されたアクティブウィンドウなどを格納する組み合わせ(値は配列)。
		activeWindow => undef,
		activePage => undef,	# Officeによって扱いが変わる(Wordの場合はページ・Excelの場合はシート)。
		}, $pkg;
}

sub STORE() {
	# 値の格納。
	my $pkg = shift;
	my $key = shift;
	my $value = shift;

	#my $utf8 = find_encoding('UTF-8');
	#my $shiftJIS = find_encoding('Shift-JIS');

	if( "$key" ~~ @childHashkey ) {
		push @{$pkg->{$key}}, $value;
		$pkg->{activeWindow} = ${$pkg->{$key}}[-1];
#say "子シートの格納。" . $pkg->{switchOffice};
		given ( "\L$pkg->{switchOffice}" ) {
		#given ( $shiftJIS->encode("\L$pkg->{switchOffice}") ) {
			# todo: 下記の正規表現が正しいかを確認する必要がある。
			when ( /excel/o )	{
			#when ( 'excel' )	{
					$pkg->{activePage} = $pkg->{activeWindow}->ActiveSheet;
#say "子シートの格納。" . $pkg->{activePage}->{Name};
				}
			when ( /word/o )	{
				}
			default	{
			};
		};
	}
	elsif( "$key" ~~ @othersHashkey){
		$pkg->{$key} = $value;
		#if( $key eq 'activeWindow' ) {
		#	# Excelブックが格納された場合、アクティブシートを更新する。
		#	#$pkg->{activePage} = $pkg->{$key}->ActiveSheet;
		#	$pkg->{activePage} = $pkg->{activeWindow}->ActiveSheet;
		#}
	}
	elsif( "$key" ~~ @parentHashkey){
		$pkg->{$key} = $value;
	}
	else{
		# 問答無用で格納。
		$pkg->{$key} = $value;
	}
}

sub FETCH() {
	# 値の取り出し。
	my $pkg = shift;
	my $key = shift;

	my $hashvalue;
	if( "$key" ~~ @childHashkey ) {
		# 子供の場合は、配列で格納しているため、取り出し方も配列として取り出す必要がある。
		$hashvalue = $pkg->{$key};
	}
	elsif( "$key" ~~ @parentHashkey){
		$hashvalue = $pkg->{$key};
	}
	elsif( "$key" ~~ @othersHashkey){
		#if( $key eq 'activeWindow' ) {
		#	return ( $pkg->{$key}->ActiveSheet, $pkg->{$key} )
		#}
		$hashvalue = $pkg->{$key};
	}
	else{
		# 問答無用で取り出す。
		$hashvalue = $pkg->{$key};
	}
	$hashvalue;
}

"以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
