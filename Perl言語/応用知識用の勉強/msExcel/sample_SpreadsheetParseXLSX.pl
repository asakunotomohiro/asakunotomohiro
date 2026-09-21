#package perlStudyMicrosoftExcel;
use v5.24;
use Spreadsheet::ParseXLSX;
use Cwd;
use File::Spec::Functions;
#use utf8;
use Encode;
use strict;
our $VERSION = "0.001";

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

#binmode STDOUT, ':encoding(UTF-8)';
#binmode STDERR, ':encoding(UTF-8)';
#binmode STDOUT, ':encoding(Shift-JIS)';

say "外部モジュールを用いたマイクロソフト製品のエクセル操作(sample_SpreadsheetParseXLSX.pl)。";

sub asakunoExcel() {
	#my $currentDir = Cwd::getcwd();

	my $fileName = 'メモYYYYMMDD.xlsx';	# xlsxファイル名。
	my $dirFilename = File::Spec->rel2abs( $fileName );
	my $excelObj = Spreadsheet::ParseXLSX->new();	# ParseXLSX用のインスタンス生成
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');
	#my $dirFilename = "$currentDir/dotfiles/$fileName";
	#say decode('cp932', "@files");
	if( -f $dirFilename ) {
	#if( -f $shiftJIS->encode($dirFilename) ) {
	#if( -f $shiftJIS->decode($dirFilename) ) {
	#if( -f $utf8->encode($dirFilename) ) {
	#if( -f $utf8->decode($dirFilename) ) {
		say "ファイルあり($dirFilename)。";
	}
	else{
		print "ファイルが存在しない";
		say "($dirFilename)";
		return;
	}

	my $workBook = $excelObj->parse( $dirFilename );	# xlsxファイル読み込み
	#my $workBook = $excelObj->parse( $shiftJIS->encode($dirFilename) );	# xlsxファイル読み込み
	#print "ファイル名：";
	#say $workBook->get_filename;

	for my $sheet ( $workBook->worksheets() ) {			# worksheetオブジェクト取得
		#say "シート名：" . $sheet->get_name;
		#print "シート名：";
		#say $sheet->get_name;
		say "シート名：" . $shiftJIS->encode($sheet->get_name);
		#if( $sheet->get_name eq decode('utf-8', "5W1H") ) {
		if( $sheet->get_name eq $shiftJIS->decode("用語集") ) {
		#if( $sheet->get_name eq "用語集" ) {
			#&getExcelCellDATA($sheet);				# セル内のデータ表示。
			for( my $ii = 0; 12 > $ii; $ii++ ) {	# 1行目のA列からK列のセルを順に読む。
				my $cell = $sheet->get_cell(0, $ii);
				#say $shiftJIS->encode($cell->value);
				#say $cell->value;
				say $shiftJIS->encode($sheet->get_cell(0, $ii)->value);
			}
		}
		else{
			next;
		}
	}
}

sub getExcelCellDATA() {
	my $sheet = shift;

	#say "Sheet name : " . Encode::encode('utf-8', $sheet->get_name());	# Sheet name : 5W1H	←☆シート名

	my $cell = $sheet->get_cell(1, 2);
	say Encode::encode('utf-8', $cell->value());	# 意味イミ
	#say $cell->value();	# 意味イミ
}
&asakunoExcel(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=cp932 ft=perl noexpandtab:
