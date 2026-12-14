$folder = Join-Path $PSScriptRoot "Fondo"
$manifest = Join-Path $folder "manifest.json"
$extensions = @(".png", ".jpg", ".jpeg", ".webp", ".gif")

if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
  throw "No se encontró la carpeta de imágenes: $folder"
}

$photos = @(
  Get-ChildItem -LiteralPath $folder -File |
    Where-Object { $extensions -contains $_.Extension.ToLowerInvariant() } |
    Sort-Object Name |
    ForEach-Object { $_.Name }
)

if ($photos.Count -eq 0) {
  throw "No se encontraron imágenes en la carpeta: $folder"
}

$json = ConvertTo-Json -InputObject $photos -Compress
$utf8WithoutBom = New-Object -TypeName System.Text.UTF8Encoding -ArgumentList $false
[System.IO.File]::WriteAllText($manifest, $json, $utf8WithoutBom)

Write-Output "Índice actualizado: $($photos.Count) imágenes en $manifest"
