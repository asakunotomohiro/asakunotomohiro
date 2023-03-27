package sample;

import java.time.LocalDate;

public class ExecGetter {
	/* ゲッターの使い方。	*/
	public static void main(String[] args) {
		Product p3 = new Product (
					3,
					9784877834906L,
					"Java GUIプログラミング",
					3200,
					LocalDate.of(2020, 7, 10),
					true
				);
		System.out.println(p3.getNumber());	// 3
		System.out.println(p3.getPrice());	// 3200
		System.out.println(p3.toString());	// Product [number=3, isbn=9784877834906, book=Java GUIプログラミング, price=3200, date=2020-07-10, stock=true]
		System.out.println(p3);				// Product [number=3, isbn=9784877834906, book=Java GUIプログラミング, price=3200, date=2020-07-10, stock=true]
	}
}
