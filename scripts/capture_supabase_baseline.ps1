param(
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

$ExpectedRepo = 'dustin-diesel-demo'
$ExpectedProjectRef = 'qalqydxztrmujbzixulr'
$ExpectedProjectName = 'Dustin-Diesel-Demo'
$BaselineVersion = '20260826034200'
$BaselineName = 'stages_1_3_core'
$BaselineFile = "supabase/migrations/${BaselineVersion}_${BaselineName}.sql"
$CaptureDir = 'docs/baseline-capture'

$RemoteMigrations = @(
    @('20260826034200','stages_1_3_core'),
    @('20260826034226','stages_1_3_security'),
    @('20260826034348','stages_1_3_demo_reset'),
    @('20260826034422','seed_demo_baseline'),
    @('20260826034520','stages_1_3_acceptance_run'),
    @('20260826034623','stages_1_3_security_hardening'),
    @('20260826034750','stages_1_3_acceptance_post_hardening'),
    @('20260826034820','stages_1_3_foreign_key_indexes'),
    @('20260826034928','stages_1_3_sites_org_index'),
    @('20260826040207','stages_4_6_workflow_controls'),
    @('20260826040447','stages_4_6_acceptance_database'),
    @('20260826045013','stages_4_6_final_baseline_reset'),
    @('20260826050032','stages_7_10_pathway_core'),
    @('20260826050249','stages_7_10_pathway_services'),
    @('20260826050314','stages_7_10_operational_services'),
    @('20260826050525','stages_7_10_deterministic_seed'),
    @('20260826050614','stages_7_10_transition_guard_extension'),
    @('20260826050724','stages_7_10_reset_compatibility'),
    @('20260826050756','stages_7_10_acceptance_run'),
    @('20260826050849','stages_7_10_profile_views'),
    @('20260826051506','stages_7_10_pathway_ui_reconciliation'),
    @('20260826065903','stages_7_10_final_reset'),
    @('20260826094858','temporary_http_header_diagnostic'),
    @('20260826141051','stages_7_10_evidence_control_api'),
    @('20260826141400','stages_7_10_full_acceptance_and_reset'),
    @('20260829172037','stage_1_3_role_enum_and_site_scope'),
    @('20260829172127','stage_1_3_role_security_reconciliation'),
    @('20260829172144','stage_1_3_demo_role_seed_persistence'),
    @('20260829172225','stage_1_3_state_and_readiness_guards'),
    @('20260829172328','stage_1_3_reconciliation_acceptance_1'),
    @('20260829172447','stage_1_3_identity_actor_hardening'),
    @('20260829172502','stage_1_3_reconciliation_acceptance_2_v3'),
    @('20260829172524','stage_1_3_reconciliation_reset_verify'),
    @('20260829172616','stage_1_3_audit_acceptance_and_final_reset'),
    @('20260829172807','stage_1_3_security_definer_lint_hardening'),
    @('20260829172822','stage_1_3_post_lint_acceptance')
)

function Assert-ExitCode([string]$Step) {
    if ($LASTEXITCODE -ne 0) {
        throw "$Step failed with exit code $LASTEXITCODE"
    }
}

Write-Host 'Dustin & Diesel controlled Supabase baseline capture'
Write-Host 'This script is read-only against the linked remote database.'
Write-Host 'It never runs db reset --linked, db push, or remote seed operations.'

if (-not (Test-Path 'AGENTS.md')) {
    throw 'AGENTS.md not found. Run this from the root of the Dustin & Diesel repository.'
}

$remote = (& git remote get-url origin 2>$null | Out-String).Trim()
Assert-ExitCode 'Read git origin'
if ($remote -notmatch $ExpectedRepo) {
    throw "Wrong repository. Expected origin containing '$ExpectedRepo'; found '$remote'."
}
if ($remote -match 'trade-quote-bot|trainer-paperwork') {
    throw "Safety stop: unrelated repository detected in origin: $remote"
}

if (-not (Get-Command supabase -ErrorAction SilentlyContinue)) {
    throw 'Supabase CLI is not installed or not on PATH. Install it, then rerun this script.'
}

& supabase --version
Assert-ExitCode 'Supabase CLI version check'

New-Item -ItemType Directory -Force -Path 'supabase/migrations' | Out-Null
New-Item -ItemType Directory -Force -Path $CaptureDir | Out-Null

if (-not (Test-Path 'supabase/config.toml')) {
    Write-Host 'Initializing local Supabase configuration...'
    & supabase init
    Assert-ExitCode 'supabase init'
}

Write-Host "Linking ONLY to $ExpectedProjectName ($ExpectedProjectRef)."
Write-Host 'If prompted for a database password, enter it directly in the terminal. Do not paste it into a Codex/ChatGPT prompt or commit it.'
& supabase link --project-ref $ExpectedProjectRef
Assert-ExitCode 'supabase link'

$projectList = (& supabase projects list 2>&1 | Out-String)
Assert-ExitCode 'supabase projects list'
$projectList | Set-Content -Encoding UTF8 "$CaptureDir/projects-list.txt"
if ($projectList -notmatch $ExpectedProjectRef -or $projectList -notmatch $ExpectedProjectName) {
    throw 'Safety stop: linked Dustin & Diesel project was not confirmed in Supabase project listing.'
}

$existingSql = @(Get-ChildItem 'supabase/migrations' -Filter '*.sql' -ErrorAction SilentlyContinue)
if ($existingSql.Count -gt 0 -and -not $Force) {
    throw 'SQL migration files already exist. Review them first or rerun with -Force only if they are known capture artifacts.'
}

Write-Host 'Capturing live custom schema (public + private) using Supabase CLI / pg_dump filtering...'
if (Test-Path $BaselineFile) { Remove-Item $BaselineFile -Force }
& supabase db dump --linked --schema public,private -f $BaselineFile
Assert-ExitCode 'supabase db dump'

$dump = Get-Content $BaselineFile -Raw
$header = @"
-- Dustin & Diesel reconstructed live-schema baseline.
-- Captured from Supabase project $ExpectedProjectName ($ExpectedProjectRef).
-- This file intentionally represents the CURRENT custom schema at the first known
-- migration version. Historical migration SQL was unavailable in the dedicated repo.
-- Later historical versions are retained as documented no-op placeholders so local
-- migration version history aligns with the existing remote history.
-- Do not apply this baseline as a new migration to the existing live project.

"@
Set-Content -Encoding UTF8 $BaselineFile ($header + $dump)

Write-Host 'Creating migration-history placeholders for already-applied remote versions...'
foreach ($entry in $RemoteMigrations) {
    $version = $entry[0]
    $name = $entry[1]
    if ($version -eq $BaselineVersion) { continue }
    $path = "supabase/migrations/${version}_${name}.sql"
    $body = @"
-- HISTORICAL VERSION PLACEHOLDER — NO-OP.
-- Remote migration version: $version
-- Remote migration name: $name
-- Original SQL was applied before the dedicated Dustin & Diesel repository existed.
-- The complete current schema is reconstructed by ${BaselineVersion}_${BaselineName}.sql.
-- Keep this file so fresh local rebuild ordering and remote migration-version history align.

select 1;
"@
    Set-Content -Encoding UTF8 $path $body
}

@"
-- Deterministic synthetic Dustin & Diesel seed/reset.
-- No remote data dump is used. No real operational identities are permitted.
select public.dd_reset_demo();
"@ | Set-Content -Encoding UTF8 'supabase/seed.sql'

Write-Host 'Recording migration comparison...'
$migrationList = (& supabase migration list --linked 2>&1 | Out-String)
Assert-ExitCode 'supabase migration list --linked'
$migrationList | Set-Content -Encoding UTF8 "$CaptureDir/migration-list.txt"

Write-Host 'Running linked database lint at ERROR level (read-only)...'
$lintLinked = (& supabase db lint --linked --schema public,private --level error 2>&1 | Out-String)
$lintExit = $LASTEXITCODE
$lintLinked | Set-Content -Encoding UTF8 "$CaptureDir/linked-db-lint.txt"
if ($lintExit -ne 0) {
    throw "Linked database lint failed. Review $CaptureDir/linked-db-lint.txt"
}

$localRebuild = 'NOT RUN - Docker unavailable'
$localAcceptance = 'NOT RUN - Docker unavailable'
$dockerReady = $false
if (Get-Command docker -ErrorAction SilentlyContinue) {
    & docker info *> $null
    if ($LASTEXITCODE -eq 0) { $dockerReady = $true }
}

if ($dockerReady) {
    Write-Host 'Docker is available. Proving a clean LOCAL rebuild only...'
    & supabase start
    Assert-ExitCode 'supabase start'

    & supabase db reset
    Assert-ExitCode 'supabase db reset (LOCAL)'

    $lintLocal = (& supabase db lint --local --schema public,private --level error 2>&1 | Out-String)
    $localLintExit = $LASTEXITCODE
    $lintLocal | Set-Content -Encoding UTF8 "$CaptureDir/local-db-lint.txt"
    if ($localLintExit -ne 0) {
        throw "Local database lint failed. Review $CaptureDir/local-db-lint.txt"
    }
    $localRebuild = 'PASS - supabase db reset completed locally and local ERROR-level lint passed'

    Write-Host 'Running local Stage 1-3 pgTAP acceptance tests...'
    $testOutput = (& supabase test db 2>&1 | Out-String)
    $testExit = $LASTEXITCODE
    $testOutput | Set-Content -Encoding UTF8 "$CaptureDir/local-stage-1-3-tests.txt"
    if ($testExit -ne 0) {
        throw "Local Stage 1-3 pgTAP acceptance tests failed. Review $CaptureDir/local-stage-1-3-tests.txt"
    }
    $localAcceptance = 'PASS - local Stage 1-3 pgTAP suite passed'
} else {
    Write-Warning 'Docker is not available/running. Baseline capture is complete, but clean local rebuild proof remains pending.'
}

$capturedAt = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ssK')
$status = @"
# Dustin & Diesel Baseline Capture Status

Captured at: $capturedAt
Repository origin: $remote
Supabase project: $ExpectedProjectName
Project ref: $ExpectedProjectRef
Schemas captured: public, private
Remote data dump: NOT USED
Deterministic seed: supabase/seed.sql -> public.dd_reset_demo()
Remote destructive reset: NOT RUN
Remote migration push: NOT RUN

## Migration strategy

The live schema was captured into the earliest known migration version:
`$BaselineFile`

Every later already-applied remote migration version is represented by a documented no-op placeholder because the original SQL files pre-date the dedicated Dustin & Diesel repository. This preserves the known version sequence while allowing a fresh local database to reconstruct the current schema from the consolidated baseline.

## Verification

Linked ERROR-level DB lint: PASS
Local rebuild: $localRebuild
Local Stage 1-3 acceptance: $localAcceptance

Review `migration-list.txt`, `linked-db-lint.txt`, `local-db-lint.txt`, and `local-stage-1-3-tests.txt` when present before committing capture output.
"@
$status | Set-Content -Encoding UTF8 "$CaptureDir/BASELINE_CAPTURE_STATUS.md"

Write-Host ''
Write-Host 'Baseline capture complete.'
Write-Host "Review: $CaptureDir/BASELINE_CAPTURE_STATUS.md"
Write-Host 'Do NOT run supabase db reset --linked.'
