package sample;

public final class Member {
	private final IdNumber id;	// イミュータブルではないクラスのインスタンス。
	private final String name;
	
	public Member(IdNumber id, String name) {
		//	変数名が同名になっているため、フィールド変数に"this"をつける。
		this.id = new IdNumber(id.getNumber());	// オブジェクト型はコピーすること。
		this.name = name;
	}

	public IdNumber getId() {
		return new IdNumber(id.getNumber());	// コピー品を返す必要がある。
	}

	public String getName() {
		return name;
	}

	@Override	/* アノテーション。	*/
	public String toString() {
		/*	このメソッドは、Eclipseの自動生成を使う。	*/
		return "Member [id=" + id + ", name=" + name + "]";
	}
}
