# TramTools Anonymous Telemetry Policy

Last updated: 2026-08-17

TramTools for pyRevit is free to use without an account, email address,
subscription, Free/Premium plan, or usage limit. Telemetry never controls
whether a tool can run. If telemetry is unavailable or disabled, every tool
continues to work normally.

## Purpose

Anonymous telemetry is used only to understand which Revit versions and
TramTools commands are used, whether commands complete successfully, and where
development and compatibility work should be prioritised.

## Data collected

- A randomly generated installation UUID.
- Event type: extension startup or tool run.
- TramTools tool identifier for a tool-run event.
- Revit major version.
- TramTools extension version.
- Whether the command reported successful completion.
- Server-generated event time.

The random UUID is generated on first use and stored locally at:

`%LOCALAPPDATA%\TramTools\anonymous-installation-id`

## Data not collected

TramTools telemetry does not collect:

- Name, email address, account, or Autodesk identity.
- Windows user name or computer name.
- IP address as a stored TramTools analytics field. Supabase or its hosting
  providers may process network metadata temporarily for security and service
  logs under their own infrastructure policies.
- Revit model, project, family, View, or Sheet names.
- File or folder paths.
- Element geometry, parameters, model contents, or exported documents.
- Licensing, payment, Free/Premium, or usage-limit information.

## Behaviour

Telemetry is sent in the background on a best-effort basis. Network errors,
server errors, rate limits, and disabled telemetry are ignored by the command
access path. TramTools does not show a first-run telemetry popup.

## Opt out

To disable telemetry without disabling TramTools, create this empty file:

`%LOCALAPPDATA%\TramTools\telemetry-disabled`

PowerShell example:

```powershell
New-Item -ItemType File -Path "$env:LOCALAPPDATA\TramTools\telemetry-disabled" -Force
```

Delete that file to enable anonymous telemetry again.

## Storage and retention

Telemetry is stored in a dedicated Supabase project used only for TramTools
pyRevit analytics. Raw tool events are intended to be retained for no longer
than 180 days; aggregate counts may be retained longer. The database does not
allow public reads or direct client writes. Desktop clients send validated
events to a rate-limited Edge Function, and no Supabase service-role key is
included in TramTools DLLs.

Questions about this policy can be submitted through the public TramTools
GitHub issue tracker.
