puts 10+3	# 13	←☆数値同士なので計算された。
puts '10'+'3'	# 103	←☆文字扱いなので連結された。
#puts 10+'3'	# 算術演算子.rb:3:in `+': String can't be coerced into Integer (TypeError)
#puts '10'+3	# 算術演算子.rb:4:in `+': no implicit conversion of Integer into String (TypeError)
puts 10+'3'.to_i	# 13	←☆文字を数値に変換。
puts 10.to_s+'3'	# 103	←☆数字を文字に変換。

puts 4+3	# 7
puts 7-2	# 5
puts 2*3	# 6
puts 2**3	# 8
puts 9/4	# 2
puts 9%4	# 1

puts 3/4	# 0	←☆整数同士の除算は整数の結果が出てくる。
puts 3.0/4	# 0.75
puts 3.div(4)	# 0
puts 3.fdiv(4)	# 0.75	←☆メソッドを用いることで、整数同士の除算結果を小数点を含んだ状態にできる。

#puts 3/0	# 算術演算子.rb:20:in `/': divided by 0 (ZeroDivisionError)
puts 3.0/0	# Infinity

puts 7% -3	# -2
puts (-7)%3	# 2
puts 7.remainder(-3)	# 1
puts (-7).remainder(3)	# -1
puts '------------------'
print 7.divmod(3)	# [2, 1]
print 7.divmod(-3)	# [-3, -2]
puts '------------------'
puts 0.2*3	# 0.6000000000000001	←☆誤差が発生する。
puts 0.2r*3	# 3/5
puts (0.2r*3).to_f	# 0.6

puts Rational('0.3')	# 3/10
puts Rational('1/3')	# 1/3
puts Rational(1,3)	# 1/3

puts 2.5.rationalize	# 5/2

# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=ruby noexpandtab:
