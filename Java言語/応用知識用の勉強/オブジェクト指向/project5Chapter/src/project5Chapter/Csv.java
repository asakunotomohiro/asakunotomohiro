package project5Chapter;

public class Csv {
	private String csvString;	// CSVデータ

	public Csv(String csvString) {
		// コンストラクタ
		this.csvString=csvString;
	}

	public String get(int index) {
		// CSVファイルの1行から指定された項目番目から指定内容を返却する。
		return "";
	}

	public static void main(String[] args) {
		String str = "1,978-4-79806-500-7,新わかりやすいJava オブジェクト指向徹底解説 第2版,1485,2022/01/28,有り";
		Csv csv = new Csv(str);
	}
}
