$ErrorActionPreference = 'Continue'

function New-Result {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Name,
    [Parameter(Mandatory = $true)]
    [string]$Command,
    [Parameter(Mandatory = $true)]
    [int]$ExitCode,
    [Parameter(Mandatory = $true)]
    [AllowEmptyString()]
    [string]$Output
  )

  [pscustomobject]@{
    Name = $Name
    Command = $Command
    ExitCode = $ExitCode
    Output = $Output.Trim()
  }
}

function Invoke-QualityCommand {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Name,
    [Parameter(Mandatory = $true)]
    [string]$Command
  )

  $output = & powershell -NoProfile -Command $Command 2>&1 | Out-String
  New-Result -Name $Name -Command $Command -ExitCode $LASTEXITCODE -Output $output
}

function Get-StatusText {
  param(
    [Parameter(Mandatory = $true)]
    [object]$Result
  )

  if ($Result.ExitCode -eq 0) {
    return "$($Result.Name): OK"
  }

  return "$($Result.Name): FAIL ($($Result.ExitCode))"
}

$hookInput = [Console]::In.ReadToEnd()
$payload = $null
try {
  if ($hookInput.Trim()) {
    $payload = $hookInput | ConvertFrom-Json
  }
} catch {
  $payload = $null
}

try {
  $repoRoot = (git rev-parse --show-toplevel 2>$null).Trim()
} catch {
  $repoRoot = ''
}

if (-not $repoRoot) {
  $repoRoot = if ($payload -and $payload.cwd) { $payload.cwd } else { Get-Location }
}

$appRoot = Join-Path $repoRoot 'ice-task-manager'
if (-not (Test-Path -LiteralPath $appRoot)) {
  $message = "Codex Stop quality hook: no se encontro ice-task-manager en $repoRoot."
  @{ continue = $true; systemMessage = $message } | ConvertTo-Json -Compress
  exit 0
}

Push-Location $appRoot
try {
  $results = @()
  $results += Invoke-QualityCommand -Name 'Prettier write' -Command 'npx --no-install prettier . --write'
  $results += Invoke-QualityCommand -Name 'ESLint fix' -Command 'npx --no-install eslint . --fix'
  $results += Invoke-QualityCommand -Name 'Prettier check' -Command 'npx --no-install prettier . --check'
  $results += Invoke-QualityCommand -Name 'Lint check' -Command 'npm run lint'
} finally {
  Pop-Location
}

$statusLines = $results | ForEach-Object { Get-StatusText -Result $_ }
$failed = $results | Where-Object { $_.ExitCode -ne 0 }
$summary = if ($failed.Count -eq 0) {
  "Codex Stop quality hook: Prettier y ESLint pasaron despues de aplicar fixes."
} else {
  "Codex Stop quality hook: quedaron problemas tras intentar fixes."
}

$message = @($summary) + $statusLines
if ($failed.Count -gt 0) {
  $message += 'Detalles:'
  $message += ($failed | ForEach-Object {
    $snippet = if ($_.Output.Length -gt 800) { $_.Output.Substring(0, 800) + '...' } else { $_.Output }
    "$($_.Name): $snippet"
  })
}

@{
  continue = $true
  systemMessage = ($message -join "`n")
} | ConvertTo-Json -Compress
