# Advanced functions, attributes, pipelines, splatting, scriptblocks and here-strings.
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Low')]
param(
    [Parameter(Position = 0)]
    [ValidateSet('Nightfall', 'Custom')]
    [string] $ThemeName = 'Nightfall',

    [switch] $AsJson
)

enum ColorKind {
    Surface
    Text
    Accent
}

class ThemeToken {
    [string] $Name
    [string] $Value
    [ColorKind] $Kind

    ThemeToken([string] $name, [string] $value, [ColorKind] $kind) {
        $this.Name = $name
        $this.Value = $value
        $this.Kind = $kind
    }
}

$tokens = @(
    [ThemeToken]::new('background', '#11131B', [ColorKind]::Surface)
    [ThemeToken]::new('foreground', '#F8F8F2', [ColorKind]::Text)
    [ThemeToken]::new('accent', '#7DD3FC', [ColorKind]::Accent)
)

$format = @{
    Name = 'Nightfall'
    TokenCount = $tokens.Count

    Tokens = @($tokens | ForEach-Object {
        [PSCustomObject]@{
            key = $_.Name
            value = $_.Value
            kind = $_.Kind.ToString()
        }
    })
}

$tokens |
    Where-Object Value -Match '^#[\da-fA-F]{6}$' |
    Sort-Object Kind, Name |
    ForEach-Object { '{0,-12} {1}' -f $_.Name, $_.Value }

switch -Regex ($ThemeName) {
    '^Night' { Write-Verbose 'Tema escuro selecionado' }
    default { Write-Warning "Tema personalizado: $ThemeName" }
}

$json = @"
{
    "theme": "$ThemeName",
    "enabled": $($true.ToString().ToLowerInvariant())
}
"@

if ($AsJson) {
    $format | ConvertTo-Json -Depth 4
} else {
    Write-Output $json
}
