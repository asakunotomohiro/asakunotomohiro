package sample;

import java.time.LocalDate;

public class ExecSetter {
	/* セッターの使い方。	*/
	public static void main(String[] args) {
		Product p4 = new Product (
				4,
				9784873118246L,
				"初めてのPerl 第7版",
				3960,
				LocalDate.of(2018, 1, 1),
				true
			);
		System.out.println(p4.getNumber());	// 4		※変更前の値。
		System.out.println(p4.getPrice());	// 3960		※変更前の値。
		p4.setPrice(4071);	// 変更(セッターを使う)。
		System.out.println(p4.getNumber());	// 4		※変更前の値。
		System.out.println(p4.getPrice());	// 4071		※変更後の値。
		System.out.println(p4.toString());	// Product [number=4, isbn=9784873118246, book=初めてのPerl 第7版, price=4071, date=2018-01-01, stock=true]
		System.out.println(p4);				// Product [number=4, isbn=9784873118246, book=初めてのPerl 第7版, price=4071, date=2018-01-01, stock=true]
	}
}
