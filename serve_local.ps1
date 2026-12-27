param(
  [string]$Root = $PSScriptRoot
)

$Root = [System.IO.Path]::GetFullPath($Root)
$port = 8765
$listener = $null
for ($try = 8765; $try -le 8785; $try++) {
  $cand = New-Object System.Net.HttpListener
  $cand.Prefixes.Add("http://127.0.0.1:$try/")
  try {
    $cand.Start()
    $listener = $cand
    $port = $try
    break
  } catch {
    $cand.Close()
  }
}

if (-not $listener) {
  Write-Host "Could not start local server (ports 8765-8785 busy)." -ForegroundColor Red
  Read-Host "Press Enter to exit"
  exit 1
}

$url = "http://127.0.0.1:$port/huff_n_puff_cabinet.html"
Write-Host ""
Write-Host "  Huff N' Puff Cabinet is running!" -ForegroundColor Yellow
Write-Host "  URL: $url" -ForegroundColor Cyan
Write-Host "  Keep this window open while playing. Close it when you're done." -ForegroundColor Gray
Write-Host ""
Start-Process $url

$mimes = @{
  ".html" = "text/html; charset=utf-8"
  ".htm"  = "text/html; charset=utf-8"
  ".css"  = "text/css; charset=utf-8"
  ".js"   = "application/javascript; charset=utf-8"
  ".json" = "application/json; charset=utf-8"
  ".webp" = "image/webp"
  ".png"  = "image/png"
  ".jpg"  = "image/jpeg"
  ".jpeg" = "image/jpeg"
  ".svg"  = "image/svg+xml"
  ".ico"  = "image/x-icon"
}

try {
  while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $reqPath = $ctx.Request.Url.AbsolutePath.TrimStart('/')
    if ([string]::IsNullOrEmpty($reqPath)) { $reqPath = "huff_n_puff_cabinet.html" }
    $reqPath = [System.Uri]::UnescapeDataString($reqPath).Replace('/', '\')
    $full = [System.IO.Path]::GetFullPath((Join-Path $Root $reqPath))
    $res = $ctx.Response
    if (-not $full.StartsWith($Root, [System.StringComparison]::OrdinalIgnoreCase)) {
      $res.StatusCode = 403
      $res.Close()
      continue
    }
    if (Test-Path $full -PathType Leaf) {
      $ext = [System.IO.Path]::GetExtension($full).ToLowerInvariant()
      $res.ContentType = if ($mimes.ContainsKey($ext)) { $mimes[$ext] } else { "application/octet-stream" }
      $res.Headers.Add("Cache-Control", "no-store")
      $bytes = [System.IO.File]::ReadAllBytes($full)
      $res.ContentLength64 = $bytes.Length
      $res.OutputStream.Write($bytes, 0, $bytes.Length)
      $res.StatusCode = 200
    } else {
      $res.StatusCode = 404
    }
    $res.Close()
  }
} finally {
  $listener.Stop()
}
