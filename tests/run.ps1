param(
    [Parameter(Mandatory)][string]$Factorio,
    [switch]$Quality
)
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$run = Join-Path ([IO.Path]::GetTempPath()) ("FilterHelperPlus-" + [guid]::NewGuid().ToString("N"))
$mods = Join-Path $run "mods"
$target = Join-Path $mods "FilterHelperPlus"
New-Item -ItemType Directory -Path $target | Out-Null
Write-Output "Test profile $run"
foreach ($path in "*.lua", "info.json", "locale", "migrations", "changelog.txt", "thumbnail.png") {
    Copy-Item -Path (Join-Path $root $path) -Destination $target -Recurse
}

# Run assertions in the copied mod so the test can inspect its GUI and storage.
$utf8 = [Text.UTF8Encoding]::new($false)
$test = [IO.File]::ReadAllText("$PSScriptRoot/smoke.lua")
[IO.File]::AppendAllText("$target/control.lua", [Environment]::NewLine + $test, $utf8)
[IO.File]::WriteAllLines("$run/config.ini", @("[path]", "read-data=__PATH__executable__/../../data", "write-data=$run"), $utf8)
$enabled = @("base", "FilterHelperPlus")
if ($Quality) { $enabled += "quality", "recycler" }
$list = @{ mods = foreach ($name in "base", "quality", "recycler", "space-age", "elevated-rails", "FilterHelperPlus") {
    @{ name = $name; enabled = $name -in $enabled }
} }
[IO.File]::WriteAllText("$mods/mod-list.json", ($list | ConvertTo-Json -Depth 4), $utf8)
& $Factorio --config "$run/config.ini" --mod-directory $mods --test-scenario base/freeplay --test-ticks 120 |
    ForEach-Object { Write-Output $_ }
if ($LASTEXITCODE -ne 0 -or !(Select-String -LiteralPath "$run/factorio-current.log" -Pattern "FHP PASS" -Quiet)) {
    throw "Filter Helper Plus test failed. See $run/factorio-current.log"
}
