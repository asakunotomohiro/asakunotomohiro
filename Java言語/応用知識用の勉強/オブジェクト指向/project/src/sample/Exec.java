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
	}

}
