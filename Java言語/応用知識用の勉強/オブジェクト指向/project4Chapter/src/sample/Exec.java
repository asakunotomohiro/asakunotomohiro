package sample;

import java.time.LocalDate;

public class Exec {
	public static void main(String[] args) {
		Product p1 = new Product(
				999,				// number
				9999999999999L,		// isbn
				"名称未設定",			// book
				12345,				// price
				LocalDate.now(),	// date
				false				// stock
				);
		System.out.println(p1);		// Product [number=999, isbn=9999999999999, book=名称未設定, price=12345, date=2023-04-03, stock=false]
		Product p2 = p1;	// これは、値のコピーではなく参照値をコピーしている。
		System.out.println(p2);		// Product [number=999, isbn=9999999999999, book=名称未設定, price=12345, date=2023-04-03, stock=false]
//		p2.setPrice(999);	// 値の変更。
		System.out.println(p1);		// Product [number=999, isbn=9999999999999, book=名称未設定, price=999, date=2023-04-03, stock=false]
		System.out.println(p2);		// Product [number=999, isbn=9999999999999, book=名称未設定, price=999, date=2023-04-03, stock=false]
	}
}
