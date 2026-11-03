package perlStudyguiPrimaFONT;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application Label);
#use Encode;
use Encode qw(decode);

use Font::FreeType;
use File::Find;


#use utf8;
#binmode STDOUT, ':utf8';	# 標準出力をUTF-8に設定


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発での利用可能なフォント確認";

sub asakunoGUIfont() {
	my $freetype = Font::FreeType->new;

	my @ttfs;
	find(sub {
		return unless -f && /\.ttf$/i;
		push @ttfs, $File::Find::name;
	}, '/System/Library/Fonts', '/Library/Fonts', "$ENV{HOME}/Library/Fonts");

	for my $file (@ttfs) {
		my $face = eval { $freetype->face($file) };
		next unless $face;
		printf("%-40s  =>  %s\n", $face->family_name, $file);
	}

}
&asakunoGUIfont(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
