package sample;

import java.time.LocalDate;

/*
 * このファイルは、1章から3章で作ったプログラムをそのまま4章以降でも用いている。
 * それを4章以降で変更しているため、プログラム内容は変わる。
 */

public final class Product {
	private final	int		number;	// 連番
	private final	long	isbn;	// 管理番号
	private final	String	book;	// 書籍名
	private final	int		price;	// 価格
	private final	LocalDate	date;	// 発売日
	private final	boolean	stock;	// 在庫有無
	// 上記フィールド変数は、適切なコンストラクタで値を代入されておく必要がある(適切なコンストラクタがない場合、コンパイルエラーになる)。

//	public Product() {	//The blank final field stock may not have been initialized
//		// オーバーロードのコンストラクタ(引数のないコンストラクタでもある)。
//		//	値を設定しない場合、規定の初期値が代入される。
//		//this.number = 999;
//		//this.isbn = 999;
//		//this.book = "名称未設定";
//		//this.price = 999;
//		//this.date = LocalDate.now();
//		//this.stock = false;
//	}

//	public Product(String fileName) {
//		// オーバーロードのコンストラクタ。
//		//	引数のファイルから値を設定する(15章参照)。
//	}

    public Product(int number, long isbn, String book, int price, LocalDate date, boolean stock) {
		// 規定のメソッド(フィールド変数にfinalが付いているため、ここで代入しなければ、他で値を設定できない)。
		// 以下、左辺がフィールド変数。右辺が引数。
		//	変数名が同名になっているため、フィールド変数に"this"をつける。
		this.number = number;
		this.isbn = isbn;
		this.book = book;
		this.price = price;
		this.date = date;
		this.stock = stock;
	}

	public Product(int number, long isbn, LocalDate date) {
		// オーバーロードのコンストラクタ。
		this(number, isbn, "名称未設定", 0, date, false);
	}

	public int getNumber() {
		return number;	// フィールド変数を返却。
	}

	public long getIsbn() {
		return isbn;	// フィールド変数を返却。
	}

	public String getBook() {
		return book;	// フィールド変数を返却。
	}

	public int getPrice() {
		return price;	// フィールド変数を返却。
	}

	public LocalDate getDate() {
		return date;	// フィールド変数を返却。
	}

	public boolean isStock() {
		return stock;	// フィールド変数を返却。
	}

	// セッターは作ってはならない。
//	public void setNumber(int number) {
//		this.number = number;
//	}
//
//	public void setIsbn(long isbn) {
//		this.isbn = isbn;
//	}
//
//	public void setBook(String book) {
//		this.book = book;
//	}
//
//	public void setPrice(int price) {
//		this.price = price;
//	}
//
//	public void setDate(LocalDate date) {
//		this.date = date;
//	}
//
//	public void setStock(boolean stock) {
//		this.stock = stock;
//	}

	@Override	/* ←これはアノテーションという(9章で説明するそうだ)。	*/
	public String toString() {
		/*	このメソッドは、Eclipseの自動生成を使う。	*/
		return "Product [number=" + number + ", isbn=" + isbn + ", book=" + book + ", price=" + price + ", date=" + date
				+ ", stock=" + stock + "]";
	}
	
	// 数量に応じた商品の総額を返す。
	public int totalPrice(int  quantity ) {
		int total = price * quantity;	// 価格x個数
		return total;	// 結果を返す。
	}

	/**
     * @param args the command line arguments
     */
    public static void main(String args[]) {
    	/* 原則：最初に実行される処理はmainメソッドである。 */
    	/*		そのため、どのような処理でもmainメソッドに記述する。
    	 *		インスタンス生成処理は、専用のクラスを用意することで、他のクラスからも呼び出せるようにしておくのが吉。
    	 *		※結局は別のクラスにインスタンス生成処理を記述する場合もmainメソッドに記述することになる。
    	 **/
        // TODO code application logic here
    }
}

//vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab: