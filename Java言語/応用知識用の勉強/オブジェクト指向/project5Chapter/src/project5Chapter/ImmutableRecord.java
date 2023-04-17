package project5Chapter;

public record ImmutableRecord(IdNumber id, String name) {
	// イミュータブルなレコードになった。

	public ImmutableRecord(IdNumber id, String name) {
		// デフォルトのコンストラクタと全く同じ引数を作成し、idのコピーを代入することで、完全なイミュータブルが完成する。
		this.id=new IdNumber(id.getNumber());
		this.name=name;
	}
	
	public IdNumber id() {
		// recordでは、getは付かないが、ここはゲッター。
		//	外部でidの値変更に影響されないように、コピーを返す。
		return new IdNumber(id.getNumber());
	}

}
