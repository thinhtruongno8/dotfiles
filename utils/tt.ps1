$csvPath = Join-Path $HOME 'utils\myproj.csv'

cat $csvPath |
    select -Skip 1 |
    ? { $_.Trim() -ne '' } |
    % {
        $depth, $dir = $_ -split ',', 2
        $dir
        fd -HI --type d -d $depth . $dir
    }
