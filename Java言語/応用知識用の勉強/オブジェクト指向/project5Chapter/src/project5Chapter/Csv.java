package project5Chapter;
import java.text.ParseException;
import java.text.SimpleDateFormat;	// 日付変換。
import java.time.LocalDate;	// 日付変換。
import java.time.ZoneId;	// 日付変換。
import java.util.Date;	// 日付返却用。

public class Csv {
	//private String csvString;	// CSVデータ
	private String[] items;		// CSVデータの1件を項目データごとに区切る(配列格納)。

	public Csv(String csvString) {
		// コンストラクタ
		//this.csvString=csvString;	// 不要(保存しても使い道がないため)。
		this.items = csvString.split(",");	// カンマ区切りで分割後、配列に格納。
	}

	public String get(int index) {
		// CSVファイルの1行から指定された項目番目から指定内容を返却する。
		return items[index];
	}

	public int getNumber(int index) {
		// CSVファイルの連番(0番目)を取得するメソッド。
		return Integer.parseInt(items[index]);
	}

	public String getIsbn(int index) {
		// CSVファイルのISBN(1番目)を取得するメソッド。
		return items[index];
	}

	public String getBook(int index) {
		// CSVファイルの書籍名(2番目)を取得するメソッド。
		return items[index];
	}

	public int getPrice(int index) {
		// CSVファイルの価格(3番目)を取得するメソッド。
		return Integer.parseInt(items[index]);
	}

	public LocalDate getDate(int index) throws ParseException {
		// CSVファイルの日付(4番目)を取得するメソッド。
		SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd");
		//LocalDate date = dateFormat.parse(items[index]);
		Date date = dateFormat.parse(items[index]);
		// 以下、Date → Localdatetime の変換
		LocalDate localDate = LocalDate.ofInstant(date.toInstant(), ZoneId.systemDefault());
		return localDate;
	}

	public boolean getStock(int index) {
		// CSVファイルの在庫有無(5番目)を取得するメソッド。
		return false;
	}

	public int size() {
		// CSVファイルの各項目個数を返却する。
		return items.length;
	}

	public static void main(String[] args) {
		String str = "1,978-4-79806-500-7,新わかりやすいJava オブジェクト指向徹底解説 第2版,1485,2022/01/28,有り";
		Csv csv = new Csv(str);
		String book = csv.getBook(2);
		System.out.println("本の名前：" + book);	// 本の名前：新わかりやすいJava オブジェクト指向徹底解説 第2版
		System.out.println("出版日：" + csv.getBook(4));	// 出版日：2022/01/28
		
		Book recordBook = new Book(1, "オブジェクト指向徹底解説");
		System.out.println(recordBook);	// Book[number=1, book=オブジェクト指向徹底解説]
		
		Book records[] = {
						new Book(1, "本1"),
						new Book(2, "本2"),
						new Book(3, "本3"),
					};
		for(Book one:records) {
			System.out.printf("%d->%s\n", one.number(), one.book());
				// 1->本1
				// 2->本2
				// 3->本3
		}
		System.out.println(records);	// [Lproject5Chapter.Book;@2c7b84de
		System.out.println(records[0]);	// Book[number=1, book=本1]
		
		Book noerrbook = new Book(10, "テスト追加");
		System.out.println(noerrbook);
		//Book errbook = new Book(11, "テスト追加");
		//System.out.println(errbook);
		// Exception in thread "main" java.lang.RuntimeException
		//			at project5Chapter.Book.<init>(Book.java:6)
		//			at project5Chapter.Csv.main(Csv.java:89)
		
		System.out.println("以下、イミュータブル。");
		IdNumber id = new IdNumber(1);
		ImmutableRecord[] imrecord = {
								new  ImmutableRecord(id, "テスト1レコード目"),
								new  ImmutableRecord(id, "テスト2レコード目"),
								new  ImmutableRecord(id, "テスト3レコード目")
							};
		for(ImmutableRecord one : imrecord) {
//			System.out.printf("%d:%s\n", one.id(), one.name());
//			System.out.printf("%s\n", one.name());
//			System.out.printf("%d\n", one.id());	Exception in thread "main" java.util.IllegalFormatConversionException: d != project5Chapter.IdNumber
			System.out.printf("%s:%s\n", one.id(), one.name());
					// [1]:テスト1レコード目	←☆なぜか文字列として出力されている(個人的には数字で取り出したつもりだったのだが？)。
					// [1]:テスト2レコード目		toStringメソッドが自動で呼び出されているから？
					// [1]:テスト3レコード目
		}
	}
}

/*	vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab: */
