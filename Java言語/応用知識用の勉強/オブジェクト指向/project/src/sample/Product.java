package sample;

import java.time.LocalDate;

public class Product {
	private String	number;	// 連番
	private String	isbn;	// 管理番号
	private String	book;	// 書籍名
	private int		price;	// 価格
	private LocalDate	date;	// 発売日
	private boolean	stock;	// 在庫有無

    /**
     * @param args the command line arguments
     */
    public static void main(String args[]) {
        // TODO code application logic here
    }

	public String getNumber() {
		return number;
	}

	public String getIsbn() {
		return isbn;
	}

	public String getBook() {
		return book;
	}

	public int getPrice() {
		return price;
	}

	public LocalDate getDate() {
		return date;
	}

	public boolean isStock() {
		return stock;
	}

	public void setNumber(String number) {
		this.number = number;
	}

	public void setIsbn(String isbn) {
		this.isbn = isbn;
	}

	public void setBook(String book) {
		this.book = book;
	}

	public void setPrice(int price) {
		this.price = price;
	}

	public void setDate(LocalDate date) {
		this.date = date;
	}

	public void setStock(boolean stock) {
		this.stock = stock;
	}
}

//vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab: