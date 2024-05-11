#package main;
#$VERSION = "0.003";

#use utf8;
#use v5.24;
#use strict;
#use warnings;
#err	use Text::Balanced;
#binmode STDOUT, ':encoding(UTF-8)';

# モジュールが導入されているか確認する。
my $module_name = "Text::Balanced";
#my $module_name = "Term::ReadLine::Perl";

# 指定されたモジュールをロードしてエラーが発生した場合には、モジュールが存在しないと判断します
#eval "use $module_name";
eval "use $module_name qw(extract_bracketed)";
if ($@) {
	print "モジュール('$module_name')未導入。\n";
	exit;
} else {
	print "モジュール('$module_name')導入済み。\n";
}

my $text = "<This is> {an example (of nested) parentheses}.";	# <>で囲まれているのは取り出せる(丸括弧で囲まれているのは取り出せず)。
# 以下、公式サイトからの引用。
	# The substring to be extracted must appear at the current pos location of the string's variable (or at index zero, if no pos position is defined).
# で、結局どうやって位置を指定すればいいのだろうか・・・。
#my $text = "This is () text.";
#my $text = "This is (an example) (of nested) parentheses.";
#my $text = "This is (an example) of nested parentheses.";
#my $text = "{ an '[irregularly :-(] {} parenthesized >:-)' string }";
#my $text = "This is (an example (of nested) parentheses).";

# テキスト内の括弧付きの部分を抽出する
#my ($extracted, $remainder) = extract_bracketed($text, '()');
#my ($extracted, $remainder) = Text::Balanced::extract_bracketed($text, '()');
#my ($extracted, $remainder) = Text::Balanced::extract_bracketed($text, '{}');
my ($extracted, $remainder) = Text::Balanced::extract_bracketed($text, '<>');	# 文字列の先頭のみに指定記号があれば取り出すようだ。
#my ($extracted, $remainder) = Text::Balanced::extract_bracketed($text, '{(');
#my ($extracted, $remainder) = Text::Balanced::extract_delimited($text, '()');
#my ($extracted, $remainder) = Text::Balanced::extract_quotelike($text);

if ($extracted) {
    print "Extracted: $extracted\n";	# Extracted: <This is>
} else {
    print "No balanced brackets found($remainder).\n";
}

'以上。';
