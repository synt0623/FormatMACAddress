param(
    $columnName = ""
    ,$columnNo = 0 # カラム列番号。1から数える
    ,$delimiter = "" 
    ,$in_filename =""
    ,$Upper = $false
    ,$out_filename
)
Set-StrictMode -Version Latest


# MACアドレスの区切り文字を消す。小文字表記にする。
function ToSimpleMACaddress($mac){
    $mac = $mac.replace(":","").replace("-","")

    if($mac -notmatch "[a-fA-F0-9]+"){ 
        throw("MACアドレスの形式エラー")
    }

    return $mac.tolower()
    
}

function FormatMACaddress($mac,$delimiter,$bool){
    
    $res =  $mac[0]+$mac[1]+$delimiter
    $res += $mac[2]+$mac[3]+$delimiter
    $res += $mac[4]+$mac[5]+$delimiter
    $res += $mac[6]+$mac[7]+$delimiter
    $res += $mac[8]+$mac[9]+$delimiter
    $res += $mac[10]+$mac[11]

    if($bool -eq $true){
        $res = $res.ToUpper()
    }
    return $res
}



# CSV読み込む
try{
    $csv = import-csv $in_filename
}
catch{
    write-host "CSVファイルが見つかりません"
    exit
}

# 引数不足チェック
if( ($columnName -eq "") -and ($columnNo -eq 0)){
    Write-host "MACアドレスのカラムを指定してください"
}

# カラム番号指定の場合、カラム名に変換
if($columnName -eq ""){
    $columnName = $csv[0].PSObject.Properties.Name[$columnNo - 1]
}



#$mac = ToSimpleMACaddress("AA:12:cc:dd-ee:ff")
#FormatMACaddress -mac $mac -delimiter $delimiter -bool $true

$output = @()

foreach($line in $csv){
    
    $MACaddress = $line.$columnName
    $newMac = FormatMACaddress -mac (ToSimpleMACaddress -mac $MACaddress) -delimiter $delimiter -bool $true
    $line.$columnName = $newMac
    $output += $line
}

$output | export-csv -path $out_filename 



