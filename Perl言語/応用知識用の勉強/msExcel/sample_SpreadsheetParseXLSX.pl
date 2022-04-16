package perlStudyMicrosoftExcel;
$VERSION = "0.001";
use v5.24;
use Spreadsheet::ParseXLSX;
use Encode qw(encode decode);
use Cwd;
use strict;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "外部モジュールを用いたマイクロソフト製品のエクセル操作。";

sub asakunoExcel() {
	my $currentDir = Cwd::getcwd();

	my $fileName = 'メモYYYYMMDD.xlsx';				# xlsxファイル名。
	my $dirFilename = "$currentDir/dotfiles/$fileName";
	#my $dirFilename = "$currentDir\\$fileName";
	#my $dirFilename = "$currentDir/$fileName";
	#say "$dirFilename";
	#unless( -f $dirFilename ) {
	my @files = glob "*.xlsx";
	#say "@files";
	say decode('cp932', "@files");
	#say encode('cp932', "@files");
	#say decode('sjis', "@files");	Wide character in say at test3.pl line 17.
	#say decode('sjis', "@files");
	#say encode('sjis', "@files");
	#say encode('utf-8', "@files");
	#say decode('utf-8', "@files");
	#unless( -f $fileName ) {
	#unless( -f decode('utf-8', $fileName) ) {
	#unless( -f decode('sjis', $fileName) ) {
	#unless( -f decode('cp932', $fileName) ) {
	#unless( -f encode('cp932', $fileName) ) {
	unless( -f encode('cp932', $dirFilename) ) {
		#say "ファイルが存在しない(" . decode('utf-8', $dirFilename ) . ")。";
		say "ファイルが存在しない(" . decode('cp932', $dirFilename ) . ")。";
		return;
	}
	my $excelObj = Spreadsheet::ParseXLSX->new();	# ParseXLSX用のインスタンス生成

	#my $workBook = $excelObj->parse(decode('utf-8', $dirFilename));			# xlsxファイル読み込み
	#my $workBook = $excelObj->parse(encode('utf-8', $dirFilename));			# xlsxファイル読み込み
	#my $workBook = $excelObj->parse( $dirFilename );			# xlsxファイル読み込み
	my $workBook = $excelObj->parse(encode('cp932', $dirFilename));			# xlsxファイル読み込み
	say "ファイル名：" . decode('cp932', $workBook->get_filename() );

	for my $sheet ( $workBook->worksheets() ) {			# worksheetオブジェクト取得
		if( $sheet->get_name eq decode('utf-8', "5W1H") ) {
			# 指定シートに限り、そのシートから値を読み込む。
			&getExcelCellDATA($sheet);				# セル内のデータ表示。
		}
		else{
			next;
		}
	}
}

sub getExcelCellDATA() {
	# 指定のセルデータを読み込み、表示する。
	my $sheet = shift;

	say "Sheet name : " . Encode::encode('utf-8', $sheet->get_name());	# Sheet name : 5W1H	←☆シート名

	my $cell = $sheet->get_cell(1, 2);
	say Encode::encode('utf-8', $cell->value());	# 意味イミ
	#	my $cell = $sheet->get_cell(6, 4);
	#	say Encode::encode('utf-8', $cell->value());
}
&asakunoExcel(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
