# to        -> interactive
# to dir    -> interactive + query 'dir' + return if 1 match
# to dir -1 -> query 'dir' + return even if there are multiple matches

param(
    [Parameter(Position = 0)]
    [string]$Query,

    [Parameter(Position = 1)]
    [string]$Flag
)

if ($Flag -eq '-1') {
    tt | fzf -f $Query | select -First 1
    exit
}

$opts = @()
if ($PSBoundParameters.ContainsKey('Query')) {
    $opts = @('-1', '-q', $Query)
}

tt | fzf @opts
