function New-RandomPassword {
<#
.SYNOPSIS
Génère un mot de passe aléatoire et le copie dans le presse-papiers.

.DESCRIPTION
Tirage cryptographique, caractères mélangés. Les minuscules complètent
jusqu'à la longueur demandée. Une valeur à 0 exclut le type de caractère.

.EXAMPLE
New-RandomPassword

.EXAMPLE
New-RandomPassword -Length 20 -Uppercase 4 -Digits 3 -SpecialCharacters 0
#>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateRange(1, 1024)][int]$Length = 16,
        [ValidateRange(0, 1024)][int]$Uppercase = 3,
        [ValidateRange(0, 1024)][int]$Digits = 3,
        [ValidateRange(0, 1024)][int]$SpecialCharacters = 2
    )

    $lowercase = $Length - $Uppercase - $Digits - $SpecialCharacters
    if ($lowercase -lt 0) {
        throw "Longueur $Length insuffisante pour $Uppercase majuscules, $Digits chiffres et $SpecialCharacters caractères spéciaux."
    }

    $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    $octet = New-Object byte[] 4
    # Entier uniforme dans [0, $max[ : les valeurs au-delà du dernier multiple
    # de $max sont rejetées, sinon les premiers caractères sortiraient plus souvent.
    function Get-Tirage([long]$max) {
        $limite = 4294967296 - (4294967296 % $max)
        do { $rng.GetBytes($octet); $n = [long][BitConverter]::ToUInt32($octet, 0) } while ($n -ge $limite)
        [int]($n % $max)
    }

    try {
        $chars = New-Object System.Collections.Generic.List[char]
        foreach ($lot in @(
                @('abcdefghijklmnopqrstuvwxyz', $lowercase),
                @('ABCDEFGHIJKLMNOPQRSTUVWXYZ', $Uppercase),
                @('0123456789', $Digits),
                @('_*$%?!-+/&()@,.', $SpecialCharacters))) {
            for ($i = 0; $i -lt $lot[1]; $i++) { $chars.Add($lot[0][(Get-Tirage $lot[0].Length)]) }
        }
        # Mélange de Fisher-Yates
        for ($i = $chars.Count - 1; $i -gt 0; $i--) {
            $j = Get-Tirage ($i + 1)
            $tmp = $chars[$i]; $chars[$i] = $chars[$j]; $chars[$j] = $tmp
        }
    }
    finally { $rng.Dispose() }

    $motDePasse = -join $chars
    try { Set-Clipboard -Value $motDePasse -ErrorAction Stop }
    catch { Write-Warning 'Copie dans le presse-papiers impossible.' }
    $motDePasse
}

Export-ModuleMember -Function New-RandomPassword
