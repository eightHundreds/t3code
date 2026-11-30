# Product usage data and diagnostics

In this fork, product usage events and relay connection traces are off by default. They exclude prompts, responses, file contents, and credentials. Agent feedback can attach conversation text if you explicitly approve it.

## Product usage events

When enabled, the server sends usage events to `ingest.t3.codes` under a hashed random install ID (plus a hashed T3 Connect account ID when signed in, and random client device IDs). Events contain provider, catalog model name (non-catalog models report as custom), reasoning effort, permission mode, turn/request outcome, duration, release channel, and token counts.

## Server and desktop telemetry

Set `T3CODE_TELEMETRY_ENABLED=true` before starting the server to opt in to product usage events and relay traces. For the desktop app, set it in your shell profile on macOS or Linux, or in your user environment variables on Windows, and restart. `DO_NOT_TRACK=1` overrides the opt-in. Administrators can opt out for servers and desktop apps through [managed policy](./managed-policy.md#other-capabilities).

## Relay connection diagnostics

When enabled, T3 Connect sends connection timings, request paths, environment and thread IDs, and error types to Axiom. Traces omit machine addresses, query strings, logs, error messages, and stack frames. `T3CODE_OTEL_SDK_DISABLED` or `OTEL_SDK_DISABLED` disables relay tracing independently.

A browser opened from a T3 Code server sends relay traces only while connected and allowed by that server's policy. The hosted web app sends traces when configured and has no tracing toggle.

## Mobile diagnostics

Mobile crash reports and connection traces are off by default. Opt in separately under **Settings → About T3 Code → Diagnostics**. Crash reports can contain error messages and stack traces, app and OS versions, the device model, startup timings, and a random install ID. Server environment variables and managed policy do not control these switches.

## Agent feedback

Optional tool for agents to report T3 Code bugs or missing capabilities. Configure in **Settings → Labs → Agent feedback**:

- **Off** (default): Feedback tools and `t3 feedback` are disabled.
- **When I ask**: Agents submit a report only when you ask, shown as an interactive approval card before anything leaves your machine.
- **Automatic**: Also sends minimal automated reports (problem kind + tool/command name only—no text or conversation) when an agent hits a T3 tool failure; enables `t3 feedback` CLI reporting (up to 10/hour).

Approval cards show exact payloads (expected/actual/workaround, turn outline with no text, and optional **Include the conversation** up to 16 KB). File paths, usernames, hostnames, git remotes, and secret-like strings are scrubbed before saving, and reports use one-off random IDs. Inspect local reports with `t3 feedback list [--json]`.

## Agent activity for mobile notifications

**Settings → Sharing & access → Publish agent activity** sends project/thread titles, model names, and turn status to the T3 Connect relay for [mobile notifications and live activities](./mobile-notifications.md). This is independent of telemetry—turn it off directly on the host if you don't want it.

## Export diagnostics to your own OpenTelemetry receiver

Open **Settings → Maintenance → Diagnostics** (per environment) and enter OTLP HTTP endpoints (e.g. `http://localhost:4318/v1/traces`), save, and restart the server. Use **Test** to verify connectivity.

`T3CODE_OTLP_*_URL` and standard `OTEL_EXPORTER_OTLP_*` env vars override saved settings (use `T3CODE_OTLP_HEADERS` / `T3CODE_OTLP_PROTOCOL=http/protobuf` or the standard `OTEL_EXPORTER_OTLP_*` equivalents for auth and protobuf).
