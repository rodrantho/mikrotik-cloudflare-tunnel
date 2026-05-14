param (
    [Parameter(Mandatory=$true)] [string]$RouterIP,
    [Parameter(Mandatory=$true)] [string]$Token,
    [string]$User = "admin",
    [string]$Pass = ""
)

$TarFile = "nst-cloudflared-custom.tar"

Write-Host "--- Despliegue de Cloudflare Tunnel en MikroTik ($RouterIP) ---" -ForegroundColor Cyan

# 1. Subir archivo vía FTP
Write-Host "[1/3] Subiendo imagen $TarFile..."
$ftp = [System.Net.FtpWebRequest]::Create("ftp://$RouterIP/$TarFile")
$ftp.Method = [System.Net.WebRequestMethods+Ftp]::UploadFile
$ftp.Credentials = New-Object System.Net.NetworkCredential($User, $Pass)
$content = [System.IO.File]::ReadAllBytes((Join-Path $PSScriptRoot $TarFile))
$ftp.ContentLength = $content.Length
$rs = $ftp.GetRequestStream()
$rs.Write($content, 0, $content.Length)
$rs.Close()
Write-Host "Subida completada." -ForegroundColor Green

# 2. Agregar Contenedor (Asumiendo que veth1 ya existe)
Write-Host "[2/3] Agregando contenedor (esto iniciará la extracción)..."
# Nota: Aquí se debería usar la API de MikroTik o SSH para ejecutar el comando.
# Por simplicidad, se muestra el comando a ejecutar manualmente:
Write-Host "EJECUTAR EN MIKROTIK:" -ForegroundColor Yellow
Write-Host "/container/add file=$TarFile interface=veth1 root-dir=docker/cloudflared cmd=`"/bin/cloudflared tunnel --no-autoupdate run --token $Token`""

Write-Host "[3/3] Esperar 5 minutos y ejecutar /container/start" -ForegroundColor Cyan
