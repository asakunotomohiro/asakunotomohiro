package swingTest;

import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class SwingSumSumSum extends JFrame {
	private static final long serialVersionUID = 1L;

	private JTextField[] inputFields;	// 入力ボックス用のテキストフィールド
	private JLabel label = new JLabel("合算結果");	// 出力ボックス用のラベル

	public SwingSumSumSum(String stitle) {
		super(stitle);
		JPanel pane =(JPanel)getContentPane();
		pane.setLayout(new GridLayout(4,3));	// 縦4*横3のグリッドレイアウト

		// 入力ボックス用のテキストフィールドを生成
		inputFields = new JTextField[10];
		for (int i = 0; i < 10; i++) {
			inputFields[i] = new JTextField(10);
			pane.add(inputFields[i]);
		}

		// ボタンの設定
		JButton sumButton = new JButton("合算ボタン");
		pane.add(sumButton);

		// 出力ラベルの設定
		pane.add(label);

		// ボタン押下時の処理
		sumButton.addActionListener(new ActionListener() {
			@Override
			public void actionPerformed(ActionEvent e) {
				// 入力ボックスの値を合計
				double sum = 0;
				for (int i = 0; i < 10; i++) {
					String inputText = inputFields[i].getText();	// 入力ボックスから値を取り出す。
					try {
						double inputValue = Double.parseDouble(inputText);	// 浮動小数点演算
						sum += inputValue;	// 合算
					} catch (NumberFormatException ex) {
							// 数値変換に失敗した場合は無視
					}
				}

				double result = sum * 1.1;	// 合計に10%を掛ける
				label.setText(Double.toString(result));	// 出力ボックスに結果を表示
			}
		});
	}

	public static void main(String[] args) {
		SwingSumSumSum window = new SwingSumSumSum("合算アプリケーション");
		window.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);	// 即終了。
		window.setVisible(true);	// 可視化
		window.setSize(320, 280);	// 横・縦
	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab: