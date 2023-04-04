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
		System.out.println(p2);	// Product [number=2, isbn=9784866515434, book=もし世界が１つのクラスだったら, price=499, date=2022-09-08, stock=true]
	}

	public static void sub(Product argP2) {
//		Exception in thread "main" java.lang.Error: Unresolved compilation problem: 
//			The method setPrice(int) is undefined for the type Product
//		
//			at sample.ExecMethod.sub(ExecMethod.java:21)
//			at sample.ExecMethod.main(ExecMethod.java:16)

//		argP2.setPrice(1848);	そもそものメソッドが存在しないのだからエラーになるのは当然だろう。
		System.out.println(argP2);	// Product [number=2, isbn=9784866515434, book=もし世界が１つのクラスだったら, price=499, date=2022-09-08, stock=true]
	}
}
