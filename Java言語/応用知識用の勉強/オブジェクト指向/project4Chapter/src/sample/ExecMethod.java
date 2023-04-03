package sample;

import java.time.LocalDate;

public class ExecMethod {

	public static void main(String[] args) {
		Product p2 = new Product(
				2,
				9784866515434L,
				"もし世界が１つのクラスだったら",
				499,
				LocalDate.of(2022,9,8),
				true
			);
		sub(p2);
		System.out.println(p2);	// Product [number=2, isbn=9784866515434, book=もし世界が１つのクラスだったら, price=1848, date=2022-09-08, stock=true]
	}

	public static void sub(Product arg) {
		arg.setPrice(1848);
		System.out.println(arg);	// Product [number=2, isbn=9784866515434, book=もし世界が１つのクラスだったら, price=1848, date=2022-09-08, stock=true]
	}
}
