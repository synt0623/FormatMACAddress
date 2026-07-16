# FormatMACAddress
CSVファイルのMACアドレスの表記を整形する
MACアドレス以外のカラムはそのまま出力する。

# CSV
カラム名の行を先頭に必須

## 引数
    $columnName :カラム名
    $columnNo : カラム列番号。1から数える
    columnName、columnNoのどちらかで、指定する。
    
    $delimiter：整形後の区切り文字。なしの場合は、""で指定。 
    $in_filename：読み込むCSV
    $out_filename：書き出すCSV
    $Upper：大文字表記にする場合は、$trueを指定する

# 実行方法
　pwsh MACアドレス汎用.ps1 -columnName "MACAddress" -delimiter "-" -in_filename input.csv -out_filename output.csv
