Set-PSReadLineOption -PredictionViewStyle ListView

# Cut whole line
Set-PSReadLineKeyHandler -Key Alt+x -ScriptBlock {
    $line = $null; $cursor = $null
    [Microsoft.PowerShell.PSConsoleReadLine]::GetBufferState([ref]$line, [ref]$cursor)
    if ($line) { Set-Clipboard -Value $line }
    [Microsoft.PowerShell.PSConsoleReadLine]::BeginningOfLine()
    [Microsoft.PowerShell.PSConsoleReadLine]::KillLine()
}

# Kill whole line
Set-PSReadLineKeyHandler -Key Ctrl+u -ScriptBlock {
    [Microsoft.PowerShell.PSConsoleReadLine]::BeginningOfLine()
    [Microsoft.PowerShell.PSConsoleReadLine]::KillLine()
}
