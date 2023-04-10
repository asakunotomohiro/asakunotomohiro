package project5Chapter;

import java.time.LocalDate;

public class Csv {
	private String csvString;	// CSVデータ
	private String[] items;		// CSVデータの1件を項目データごとに区切る(配列格納)。

	public Csv(String csvString) {
		// コンストラクタ
		this.csvString=csvString;	// 不要になった？
		this.items = csvString.split(",");	// カンマ区切りで分割後、配列に格納。
	}

	public String get(int index) {
		// CSVファイルの1行から指定された項目番目から指定内容を返却する。
		return "";
	}

	public int getNumber(int index) {
		// CSVファイルの連番(0番目)を取得するメソッド。
		return 0;
	}

	public String getIsbn(int index) {
		// CSVファイルのISBN(1番目)を取得するメソッド。
		return "";
	}

	public String getBook(int index) {
		// CSVファイルの書籍名(2番目)を取得するメソッド。
		return "";
	}

	public int getPrice(int index) {
		// CSVファイルの価格(3番目)を取得するメソッド。
		return 0;
	}

	public LocalDate getDate(int index) {
		// CSVファイルの日付(4番目)を取得するメソッド。
		//LocalDate date = LocalDate.now();
		//return date;
		return LocalDate.now();
	}

	public boolean getStock(int index) {
		// CSVファイルの在庫有無(5番目)を取得するメソッド。
		return false;
	}

	public int size() {
		// CSVファイルの各項目個数を返却する。
		return 0;
	}

	public static void main(String[] args) {
		String str = "1,978-4-79806-500-7,新わかりやすいJava オブジェクト指向徹底解説 第2版,1485,2022/01/28,有り";
		Csv csv = new Csv(str);
	}
}

/*	vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab: */
