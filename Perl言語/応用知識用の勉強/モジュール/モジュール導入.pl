#package main;
#$VERSION = "0.003";

#use utf8;
#use v5.24;
#use strict;
#use warnings;
#err	use Text::Balanced;
#binmode STDOUT, ':encoding(UTF-8)';

# モジュールが導入されているか確認する。
#my $module_name = "Text::Balanced";
my $module_name = "Term::ReadLine::Perl";

# 指定されたモジュールをロードしてエラーが発生した場合には、モジュールが存在しないと判断します
eval "use $module_name";
if ($@) {
	print "モジュール('$module_name')未導入。\n";
} else {
	print "モジュール('$module_name')導入済み。\n";
}

#'以上。';
