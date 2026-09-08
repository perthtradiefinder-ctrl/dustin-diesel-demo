param(
    [switch]$SkipStart
)

$ErrorActionPreference = 'Stop'

$ExpectedRepo = 'dustin-diesel-demo'
$ExpectedProjectRef = 'qalqydxztrmujbzixulr'
$EvidenceDir = 'docs/stage-1-3-verification'
$TestFile = 'supabase/tests/database/stage_1_3_acceptance.test.sql'
$ExpectationsFile = 'supabase/seed/seed_expectations.json'

function Assert-ExitCode([string]$Step) {
    if ($LASTEXITCODE -ne 0) {
        throw "$Step failed with exit code $LASTEXITCODE"
    }
}

Write-Host 'Dustin & Diesel Stage 1-3 LOCAL verification'
Write-Host 'This command does not push migrations, reset a linked remote database, or change production.'

if (-not (Test-Path 'AGENTS.md')) {
    throw 'AGENTS.md not found. Run from the Dustin & Diesel repository root.'
}

$remote = (& git remote get-url origin 2>$null | Out-String).Trim()
Assert-ExitCode 'Read git origin'
if ($remote -notmatch $ExpectedRepo) {
    throw "Safety stop: expected a Dustin & Diesel repository origin; found '$remote'."
}
if ($remote -match 'trade-quote-bot|trainer-paperwork') {
    throw "Safety stop: unrelated repository detected in origin: $remote"
}

if (-not (Test-Path $TestFile)) {
    throw "Acceptance test missing: $TestFile"
}
if (-not (Test-Path $ExpectationsFile)) {
    throw "Seed expectations missing: $ExpectationsFile"
}

if (-not (Get-Command supabase -ErrorAction SilentlyContinue)) {
    throw 'Supabase CLI is not installed or not on PATH.'
}
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    throw 'Docker is required for isolated local rebuild verification.'
}

& docker info *> $null
if ($LASTEXITCODE -ne 0) {
    throw 'Docker is installed but not running.'
}

# If local Supabase state records a linked project, refuse any unrelated project ref.
$projectRefFiles = @(
    'supabase/.temp/project-ref',
    '.supabase/project-ref'
)
foreach ($projectRefFile in $projectRefFiles) {
    if (Test-Path $projectRefFile) {
        $linkedRef = (Get-Content $projectRefFile -Raw).Trim()
        if ($linkedRef -and $linkedRef -ne $ExpectedProjectRef) {
            throw "Safety stop: local Supabase state references unrelated project '$linkedRef'. Expected '$ExpectedProjectRef' or no linked project."
        }
    }
}

New-Item -ItemType Directory -Force -Path $EvidenceDir | Out-Null
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$runDir = Join-Path $EvidenceDir $stamp
New-Item -ItemType Directory -Force -Path $runDir | Out-Null

$versionOutput = (& supabase --version 2>&1 | Out-String)
Assert-ExitCode 'Supabase CLI version check'
$versionOutput | Set-Content -Encoding UTF8 (Join-Path $runDir 'supabase-version.txt')

if (-not (Test-Path 'supabase/config.toml')) {
    Write-Host 'Initializing local Supabase configuration only...'
    & supabase init
    Assert-ExitCode 'supabase init'
}

if (-not $SkipStart) {
    Write-Host 'Starting isolated local Supabase services...'
    & supabase start
    Assert-ExitCode 'supabase start'
}

Write-Host 'Rebuilding local database from committed migrations and deterministic seed...'
$resetOutput = (& supabase db reset 2>&1 | Out-String)
$resetExit = $LASTEXITCODE
$resetOutput | Set-Content -Encoding UTF8 (Join-Path $runDir 'db-reset.txt')
if ($resetExit -ne 0) {
    throw "Local rebuild failed. Review $(Join-Path $runDir 'db-reset.txt')"
}

Write-Host 'Running Stage 1-3 pgTAP acceptance suite...'
$testOutput = (& supabase test db 2>&1 | Out-String)
$testExit = $LASTEXITCODE
$testOutput | Set-Content -Encoding UTF8 (Join-Path $runDir 'stage-1-3-tests.txt')
if ($testExit -ne 0) {
    throw "Stage 1-3 tests failed. Review $(Join-Path $runDir 'stage-1-3-tests.txt')"
}

Write-Host 'Running local ERROR-level database lint...'
$lintOutput = (& supabase db lint --local --schema public,private --level error 2>&1 | Out-String)
$lintExit = $LASTEXITCODE
$lintOutput | Set-Content -Encoding UTF8 (Join-Path $runDir 'db-lint.txt')
if ($lintExit -ne 0) {
    throw "Local database lint failed. Review $(Join-Path $runDir 'db-lint.txt')"
}

$expectations = Get-Content $ExpectationsFile -Raw | ConvertFrom-Json
$summary = @"
# Dustin & Diesel Stage 1-3 Local Verification

Run: $stamp
Repository origin: $remote
Verification mode: isolated local Supabase only
Remote database changed: NO
Remote migration push: NO
Linked remote reset: NO

## Results

- Clean local rebuild from committed migrations + seed: PASS
- Stage 1-3 pgTAP acceptance suite: PASS
- Local ERROR-level database lint: PASS
- Synthetic-only expectation flag: $($expectations.synthetic_only)
- Expected people: $($expectations.expected_counts.people)
- Expected work items: $($expectations.expected_counts.work_items)
- Expected Ready Checks: $($expectations.expected_counts.ready_checks)
- Expected demo users: $($expectations.expected_counts.app_users)

## Remaining final gate

Before Stage 1 is marked final PASS, compare this local rebuild against the controlled Dustin & Diesel live baseline and run the Supabase security advisor on the correct Dustin-Diesel-Demo project. Do not use an unrelated Supabase project.
"@
$summaryPath = Join-Path $runDir 'VERIFICATION_SUMMARY.md'
$summary | Set-Content -Encoding UTF8 $summaryPath

Write-Host ''
Write-Host 'Stage 1-3 local verification PASS.'
Write-Host "Evidence: $summaryPath"
