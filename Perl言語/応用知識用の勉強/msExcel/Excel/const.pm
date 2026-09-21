use v5.24;
use utf8;
use strict;

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN,  ':encoding(UTF-8)';

BEGIN { push @INC, "."; };
our $VERSION = "0.002";


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "定数";

package Excel::const;
use Encode;
use Carp;

my %dayweek = (
		0=>'日',	# Sunday
		1=>'月',	# Monday
		2=>'火',	# Tuesday
		3=>'水',	# Wednesday
		4=>'木',	# Thursday
		5=>'金',	# Friday
		6=>'土',	# Saturday
	);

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


"以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
