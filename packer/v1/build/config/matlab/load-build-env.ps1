# Copyright 2026 The MathWorks, Inc.
# Load the shared build configuration and report its declared values.

$BuildEnvPath = 'C:\Windows\Temp\config\matlab\.env'
foreach ($BuildEnvLine in Get-Content -LiteralPath $BuildEnvPath -ErrorAction Stop) {
    if ($BuildEnvLine -match '^\s*([A-Za-z_][A-Za-z0-9_]*)=(.*)$') {
        $BuildEnvKey = $Matches[1]
        $BuildEnvValue = $Matches[2].Trim()
        if ($BuildEnvValue.Length -ge 2 -and (
            ($BuildEnvValue.StartsWith('"') -and $BuildEnvValue.EndsWith('"')) -or
            ($BuildEnvValue.StartsWith("'") -and $BuildEnvValue.EndsWith("'"))
        )) {
            $BuildEnvValue = $BuildEnvValue.Substring(1, $BuildEnvValue.Length - 2)
        }
        [Environment]::SetEnvironmentVariable($BuildEnvKey, $BuildEnvValue, 'Process')
        Write-Output "$BuildEnvKey=$BuildEnvValue"
    }
}
