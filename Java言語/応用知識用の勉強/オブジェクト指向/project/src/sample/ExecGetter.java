package sample;

import java.time.LocalDate;

public class ExecGetter {
	/* ゲッターの使い方。	*/
	public static void main(String[] args) {
		Product pl = new Product (
					3,
					9784877834906L,
					"Java GUIプログラミング",
					3200,
					LocalDate.of(2020, 7, 10),
					true
				);
		System.out.println(pl.getNumber());	// 現段階では何も設定してないため、0が出力される。
		System.out.println(pl.getPrice());	// 	同上。
	}
}
