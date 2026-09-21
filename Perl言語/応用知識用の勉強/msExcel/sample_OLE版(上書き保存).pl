package perlStudyMicrosoftExcel;
use v5.24;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
use File::Spec::Functions;
use Cwd;
use Encode;
use utf8;	# これは、無条件にutf8でdecode済みにすると言う意味？
use strict;
#use Win32::Unicode::File;
our $VERSION = "0.001";

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

#use encoding 'cp932';	役に立たない。
#use encoding 'UTF-8';	この指定方法がそもそもの間違いのようだ。
binmode STDOUT, ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';
#binmode STDIN, ':encoding(Shift-JIS)';
#binmode STDOUT, ':encoding(Shift-JIS)';
#binmode STDERR, ':encoding(Shift-JIS)';
#binmode STDIN, ':encoding(cp932)';
#binmode STDOUT, ':encoding(cp932)';
#binmode STDERR, ':encoding(cp932)';

say "外部モジュールを用いたマイクロソフト製品のエクセル操作。";

sub asakunoExcel() {
	my $workBook;
	my $currentDir = Cwd::getcwd();
	say "CP->" . Win32::OLE->Option('CP');	# 空文字列(undef)	←☆そんなわけあるかい。

	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die "cannot get active excel!";
	Win32::OLE->Option(CP=>CP_UTF8, Warn=>3 );	#	←☆これが必須になったが、これは何をしている？
	say "CP->" . Win32::OLE->Option('CP');	# CP->65001
	my $fileName = 'メモYYYYMMDD.xlsx';
	my $dirFilename = File::Spec->rel2abs( $fileName );
	#my $dirFilename = decode('cp932', File::Spec->rel2abs( $fileName ));
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');
	#Encode::from_to($dirFilename, 'UTF-8', 'Shift-JIS');	なぜか失敗する。
	$dirFilename = $shiftJIS->encode($dirFilename);
	#$dirFilename = $utf8->decode($dirFilename);
	#$dirFilename = $utf8->encode($dirFilename);#	大幅に間違う。
	#$dirFilename = $shiftJIS->decode($dirFilename);	大幅に間違う。
	#$dirFilename = $shiftJIS->encode($dirFilename);

	#$dirFilename = $utf8->decode("$dirFilename");
	#say $shiftJIS->encode("$dirFilename");	失敗
	#say $utf8->encode("$dirFilename");	失敗
	#say $utf8->decode("$dirFilename");	失敗
	say "$dirFilename";	# 失敗("メモ"が出力されない)。
	say $shiftJIS->decode("$dirFilename");	# 成功。
	say "-" x 30;
	#if( -f $fileName ){
	if( -f $dirFilename ){
	#say utf8::is_utf8($dirFilename);
	#if( -f $shiftJIS->encode($dirFilename) ){
	#if( -f $shiftJIS->decode($dirFilename) ){
	#if( -f $utf8->decode($dirFilename) ){
	#if( -f $utf8->encode($dirFilename) ){
		$workBook = $excel->Workbooks->Open( $dirFilename );
	}
	else{
		print "ファイルを見つけられない";	# 文字コードを混在させることになるため、分ける必要がある。
		say "($dirFilename)";
		#say encode('UTF-8', "($dirFilename)");
		return 0;
	}
	my $sheet = $workBook->Worksheets("用語集");
	#say $sheet->Cells(1, 2)->{Value};	# 単語
	my $ii;
	for( $ii = 1; 12 > $ii; $ii++ ) {	# 1行目のA列からK列のセルを順に読む。
		my $hashTmp = $sheet->Cells(1, $ii);	# 1行で値の中身を見ることができない(不便)。
		say $hashTmp->{Value};
	}
	my $newFilename = "new_$fileName";
	$sheet->Range("B1")->{Value} = "$asakuno";
	while (my ($key, $value) = each  @asakuno ) {
		$sheet->Cells(3, $key+1)->{Value} = $value;
	}
	for( $ii = 1; 12 > $ii; $ii++ ) {
		my $hashTmp = $sheet->Cells(1, $ii);
		print $hashTmp->{Value} . "--->文字数：";
		say length($hashTmp->{Value});
		if( "$hashTmp->{Value}" eq "重複" ) {
			say "Excelのセル内容との比較演算成功($hashTmp->{Value})。";	# 動いた。
		}
		if( "$hashTmp->{Value}" =~ "重" ) {
			say "Excelのセル内容との正規表現成功($hashTmp->{Value})。";	# 動いた。
		}
	}
	#my $newWorkbook = $excel->Workbooks->Open();
	#$newWorkbook->SaveAs($newFilename);
	#$workBook->SaveAs($newFilename);	# 名前を付けて保存。
	if( $dirFilename =~ "メモ" ) {
		say '正規表現で検索可能(Shift-JISのまま)。';
	}
	else{
		say '正規表現失敗';	# こっちが動いた。
	}
	if( $dirFilename eq "D:\game\メモYYYYMMDD.xlsx" ) {
		say '通常の比較演算も可能(Shift-JISのまま)。';
	}
	else{
		say '比較演算失敗';	# こっちが動いた。
	}
	$workBook->Save();	# 上書き保存。
	$workBook->Close();
	#$newWorkbook->Close();
	$excel->Quit();
}
&asakunoExcel(@ARGV);


#say encode('utf-8', "以上。")
say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
