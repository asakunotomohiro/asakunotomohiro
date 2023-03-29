package sample;

import java.time.LocalDate;

public class Exec {
	public static void main( String[] args ) {
		Product p1 = new Product(
				1,
				9784798065007L,
				"新わかりやすいJava オブジェクト指向徹底解説 第2版",
				1485,
				LocalDate.of(2022, 1, 28),
				true
			);
		Product p2 = new Product(
				2,
				9784877831851L,
				"JavaGUIプログラミング JavaSE6対応 Vol.1",
				3800,
				LocalDate.of(2007, 10, 1),
				false
			);
		System.out.println(p1);
		System.out.println(p1.getPrice());	// 1485	←☆単価。
		System.out.println(p1.totalPrice(5));	// 7425	←☆単価*個数

		Product p888 = new Product();	// オーバーロードしたコンストラクタを利用。
		System.out.println(p888);	// Product [number=0, isbn=0, book=null, price=0, date=null, stock=false]
									//			値を代入していない変数の箇所は規定の初期値が代入されているのが確認できる。

		Product p999 = new Product(
				999,			// number
				9999999999999L,	// isbn
				LocalDate.now()	// date
				);	// オーバーロードしたコンストラクタを利用。
		System.out.println(p999);	// Product [number=999, isbn=9999999999999, book=名称未設定, price=0, date=2023-03-29, stock=false]
	}

}
