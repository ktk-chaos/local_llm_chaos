# Building a local AI launcher with PowerShell 7

Windows | Practical guide | Project reference: HAR-05

[Harness](../platforms/deepseek-harness.md) · [Hermes](../platforms/hermes.md) · [Inference examples](../../examples/inference/README.md)

A launcher coordinates an inference backend and an agent frontend, checks readiness, prevents conflicting launches and tracks processes it owns. It should not reinstall dependencies or rewrite configuration on every startup.

The snippets below are illustrative building blocks, not a complete tested launcher. Adapt them to your installed versions. Local LLM Chaos implementation notes describe recorded project decisions, not verbatim launcher source.

## 1. Discover your environment

Run in PowerShell 7:

```powershell
$PSVersionTable.PSVersion
Get-Command node,npm,python,pwsh -ErrorAction SilentlyContinue | Select-Object Name,Source,Version
Get-Command llama-server,hermes,dsh -ErrorAction SilentlyContinue | Select-Object Name,Source
```

Missing commands may be installed outside PATH. Locate their actual executables using your installation records, then use Get-Item -LiteralPath to verify each path. Check the installed executable's documented --help or equivalent before selecting arguments. npm command shims may require a different invocation from native executables.

## 2. Separate configuration from startup logic

```powershell
param(
    [ValidateSet('hermes','harness','api')]
    [string]$Frontend = 'api',
    [ValidateSet('polystrata','llama')]
    [string]$Engine = 'llama',
    [switch]$SkipWarmup
)
$Config = @{
    EnginePort = 8082
    FrontendPort = 3082
    EngineExe = 'C:\YourAI\bin\llama-server.exe'
    Workspace = 'C:\YourAI\workspace'
}
if (-not (Test-Path -LiteralPath $Config.EngineExe -PathType Leaf)) {
    throw 'Configure the actual engine executable first.'
}
```

Replace the example paths and ports. Use separate configuration entries for each backend and frontend; the example does not implement the selection dispatch. Keep model IDs, model files, working directories and profile locations configurable. Never embed API keys in committed scripts or pass secrets through logged command lines.

**Project note (historical v2.6):** the recorded launcher retained Frontend hermes/harness/api, Engine polystrata/llama and SkipWarmup options. PolyStrata is the active backend; llama.cpp is a reserve, not a concurrent inference service.

## 3. Inspect ports before starting anything

```powershell
Get-NetTCPConnection -LocalPort 8082 -State Listen -ErrorAction SilentlyContinue |
    Select-Object LocalAddress,LocalPort,OwningProcess
```

For a returned PID, inspect the process locally:

```powershell
Get-CimInstance Win32_Process -Filter 'ProcessId = 1234' |
    Select-Object ProcessId,ExecutablePath,CreationDate
```

Replace 1234 with the observed PID. If necessary inspect CommandLine locally, but do not publish it: it may contain credentials. An occupied port is not permission to terminate its owner. Reject unknown processes; reuse an existing service only after verifying its identity, configuration and readiness.

**Project note:** v2.6 uses an owner matcher and a legacy-port guard. The older Harness profile used 3081; the isolated new profile uses 3082. Do not start both launchers against shared resources.

## 4. Coordinate launches with a mutex

```powershell
$mutex = [System.Threading.Mutex]::new($false, 'LocalAI.Launcher')
$held = $false
try {
    try {
        $held = $mutex.WaitOne(0)
    } catch [System.Threading.AbandonedMutexException] {
        $held = $true
        # Recheck existing processes and ports before proceeding.
    }
    if (-not $held) { throw 'Another launcher owns the mutex.' }
    # Preflight, start services, check readiness and supervise them here.
    # Keep this scope alive while exclusive ownership is required.
} finally {
    if ($held) { $mutex.ReleaseMutex() }
    $mutex.Dispose()
}
```

Use the same mutex name across cooperating launcher variants. This example coordinates processes in the same Windows session; it does not prevent independent applications from launching or enforce a system-wide inference lock. An abandoned mutex does not prove that child processes have stopped.

**Project note:** a shared mutex was added to coordinate legacy and new launchers. Full lifecycle acceptance is incomplete.

## 5. Start the selected inference backend

For an illustrative llama.cpp installation, first check supported options:

```powershell
& $Config.EngineExe --help
```

For versions supporting these options, an example foreground command is:

```powershell
& $Config.EngineExe -m 'C:\YourAI\models\model.gguf' --host 127.0.0.1 --port 8082
```

Replace the model path and port. Select context size, GPU offload and cache settings according to your model, engine version and available memory. Do not copy another model's flags blindly.

For supervised background startup, a simple example with arguments containing no spaces is:

```powershell
$engineProcess = Start-Process -FilePath $Config.EngineExe -ArgumentList @('-m','C:\AI\model.gguf','--host','127.0.0.1','--port','8082') -PassThru
```

Start-Process joins argument strings; paths with spaces require correct quoting. For complex native argument lists consider System.Diagnostics.ProcessStartInfo.ArgumentList. Capture logs in a private location and avoid printing credentials.

If you use PolyStrata, Ollama or another backend, substitute its documented launch command and readiness endpoint. The project uses a native PolyStrata model catalog rather than assuming llama.cpp command-line compatibility.

## 6. Wait for readiness, not a fixed startup delay

```powershell
function Wait-LocalApi {
    param([string]$Uri, [int]$TimeoutSeconds = 90)
    $clock = [Diagnostics.Stopwatch]::StartNew()
    while ($clock.Elapsed.TotalSeconds -lt $TimeoutSeconds) {
        try {
            $r = Invoke-WebRequest -Uri $Uri -TimeoutSec 3 -SkipHttpErrorCheck
            if ($r.StatusCode -eq 200) { return }
        } catch {
            # Service may still be starting.
        }
        Start-Sleep -Milliseconds 500
    }
    throw "Readiness check timed out: $Uri"
}
Wait-LocalApi -Uri 'http://127.0.0.1:8082/v1/models'
```

Choose the endpoint for your backend. This is a bounded polling example, not a strict wall-clock deadline; an individual request may extend the timeout. A protected endpoint requires its configured authentication. A successful model-list response does not prove generation or tool calling works.

```powershell
(Invoke-RestMethod -Uri 'http://127.0.0.1:8082/v1/models').data |
    Select-Object id
```

Use this only for compatible APIs. Confirm the expected model ID and optionally perform a small generation test using the backend's documented API.

**Project note:** Harness initially returned HTTP 401 at its root. The recorded launcher patch used Invoke-WebRequest -SkipHttpErrorCheck and treated 200/401 as evidence of HTTP responsiveness, with a warning for 401. Authentication and functional readiness must still be checked separately. Do not disable authentication to make a probe pass.

## 7. Start the frontend in its own environment

Inspect the actual installed CLI and profile documentation. Use its supported command, working directory, environment variables and port. Set environment variables before launching the child; avoid persistent machine-wide changes.

```powershell
$env:LOCAL_AI_API_BASE = 'http://127.0.0.1:8082/v1'
```

LOCAL_AI_API_BASE is an illustrative variable, not a supported Hermes or Harness setting. Replace it with the actual configuration contract. Keep separate profile homes and avoid sharing mutable application state unless explicitly supported.

**Project note:** Harness v2.6 startup uses an isolated Node/runtime/home, web CLI and port 3082. Hermes remains a separate environment. Shared Skills and workspace access do not imply shared session state.

**6 December update:** a correct provider configuration did not initially guarantee the running Hermes process used the intended home. Resolve and set the intended HERMES_HOME in the child launch environment, then inspect actual provider selection and request telemetry. Do not copy complete environment dumps to logs or change global machine settings unnecessarily. See [Failure Atlas](../failure-atlas.md#inf-f06--correct-configuration-wrong-runtime-home-recovered).

## 8. Track ownership and shut down safely

Retain the process object returned by Start-Process and distinguish newly started processes from reused services. Prefer each application's documented graceful shutdown mechanism. For a directly owned native process, an explicit emergency fallback can be:

```powershell
if ($null -ne $engineProcess -and -not $engineProcess.HasExited) {
    Stop-Process -InputObject $engineProcess -ErrorAction Stop
}
```

This is termination, not graceful shutdown. Do not apply it to a reused service or a process identified only by name. Across launcher restarts, verify PID, creation time, executable and expected configuration before acting. A wrapper may spawn child processes; stopping the wrapper alone does not establish that its descendants exited. Check ports and process state after shutdown. Preserve logs and user data.

## 9. Optional BAT entry point

Save beside your PowerShell script:

```bat
@echo off
pwsh.exe -NoLogo -NoProfile -File "%~dp0launcher.ps1" %*
exit /b %errorlevel%
```

This forwards arguments and the exit code. Ensure PowerShell 7 is installed and the script is trusted under your existing execution policy. Do not weaken machine-wide policy merely to run a launcher.

## 10. Acceptance checklist

- Verify executable versions, model paths and expected model IDs.
- Confirm unknown port owners are rejected without termination.
- Test duplicate launcher startup and recovery after an interrupted launcher.
- Confirm backend readiness, frontend authentication and a real small task.
- Check model switching and reserve backend selection without concurrent inference.
- Verify shutdown leaves reused services untouched and owned resources released.
- Test rollback to the previous configuration without deleting user data.

## 11. Optional sampling-profile intermediary

The recorded v2.9 setup adds a local API intermediary to apply global sampling defaults to subsequent inference requests. An explicit request temperature overrides the profile. A profile change should not require reloading model weights, and admission should be refused while a proxy request is active. Keep one selected inference backend and do not infer global mutual exclusion from the proxy request counter.

Validate normal responses, streaming, tool-call payloads, and effective settings. Use a fixed, authorized backend control route rather than exposing an arbitrary forwarding endpoint to browser requests. Keep existing authentication and origin checks. The local Hermes UI selector was accepted in recorded operation; direct Harness integration and a portable release are pending.

When rebuilding a browser frontend, verify the project's required Node and package-manager versions and use its supported build workspace. A standalone TypeScript check outside the installed dependency workspace can fail with TS2688 (missing Node type definitions); do not treat that as a source defect or silently modify dependencies. In the 6 December case the supported Webapp build succeeded, while a full independent typecheck remained unverified. A build does not replace runtime acceptance.

## Project status

HAR-05 / Launcher v2.6: **PARTIAL PASS**. Recorded syntax checks passed, the new Harness UI was operational and the legacy guard, owner matcher and shared mutex were added. A complete terminal acceptance receipt was not available. The launcher continues to evolve; this guide intentionally does not freeze its current implementation.

HAR-05 / Launcher v2.9 (6 December 2026): **PARTIAL PASS**. Seven models registered, local API profile defaults and observed Hermes integration verified. Harness through the proxy, complete lifecycle/concurrency acceptance and rollback remain pending. The local runtime plugin source and launcher distribution are not published here.

Project-specific notes derive from the recorded HAR-05 checkpoints and the 6 December local integration and recovery observations. Generic snippets are newly authored examples, not extracted or tested against the current local launcher. No private paths, credentials or original launcher source are included.
