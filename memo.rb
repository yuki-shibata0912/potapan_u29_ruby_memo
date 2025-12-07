require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

memo_type = gets.to_i # ユーザーの入力値を取得し、数字へ変換しています

# if文を使用して続きを作成していきましょう。
# 「memo_type」の値（1 or 2）によって処理を分岐させていきましょう。

if memo_type == 1
    puts "拡張子を除いたファイル名を入力してください"
    file_name = gets.chomp

    puts "メモしたい内容を入力してください"
    puts "完了したら Ctrl + D を押してください"

    # 複数行の入力をまとめて受け取る
    memo_lines = readlines(chomp: true)

    CSV.open("#{file_name}.csv", "w") do |csv|
      memo_lines.each do |line|
        csv << [line]
      end
    end
    
    puts "新規メモを保存しました！"

elsif memo_type == 2
    puts "編集するファイル名を入力してください（拡張子を除く）"
    file_name = gets.chomp

    puts "追記したい内容を入力してください"
    puts "完了したら Ctrl + D を押してください"

    memo_lines = readlines(chomp: true)

    CSV.open("#{file_name}.csv", "a") do |csv|
      memo_lines.each do |line|
        csv << [line]
      end
    end
    
    "メモを追記しました！"

else
    puts "1か2を入力してください"
end
