package sample;
import java.time.LocalDate;	// このインポートは自動入力？

public class Product {
	private String	number;	// 連番
	private String	isbn;	// 管理番号
	private String	book;	// 書籍名
	private int		price;	// 価格
	private LocalDate	date;	// 発売日
	private boolean	stock;	// 在庫有無
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
