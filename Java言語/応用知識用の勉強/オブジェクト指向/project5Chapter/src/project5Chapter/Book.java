package project5Chapter;

public record Book(int number, String book) {
	public Book{
		// 引数へのチェック機能。
		//	この機能は、classにはなく、record独自の機能になっている。
		//	そして、チェック機能を利用するには、例外の知識が必要。
		if(number>10) {
			throw new RuntimeException();
		}
	}
	
	// コンストラクタのオーバーロード
	public Book(int number) {
		// デフォルトのコンストラクタを呼び出すことしかできない。
		// ※フィールド変数に直接値を代入することはできない。
		this(number, "名無し");
	}
	
	// インスタンスメソッド(0より大きければ真)
	// ※フィールド変数の追加はできない。
	public boolean isNumber() {
		return number > 0;
	}
	
	// クラスメソッド
	public static Book of(Book book) {
		return new Book(
						book.number(),
						book.book()
					);
	}
}
