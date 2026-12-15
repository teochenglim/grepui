# grepui release log and summary

The single place to see where grepui stands: what is shipped, what is planned, what each release proves, and how a release is cut. Per-release detail (scope, acceptance criteria, named tests, checklist) lives in [`RELEASE/vX.Y.Z.md`](RELEASE/README.md); this file is the readable roll-up and the changelog.

> **Current state:** v0.1.0 to v0.19.0 are **ready** (code, tests and docs done; check `git log` for which are committed; tags and releases are the owner's step). v0.3.0's GitHub run failed in the `GreptimeDB integration` job (a test assumed flushed data); the fix ships in v0.4.0. v0.12.0 onward are planned and unstarted. Statuses below are updated when a release changes state, in the same change as the code.

## 1. Summary

grepui is a multi-tenant observability UI for GreptimeDB: one Rust binary (axum) with an embedded no-build frontend (plain HTML, CSS, ES modules). The goal is **parity with the reference all-in-one platform** (logs, metrics, traces, dashboards, alerts, pipelines, functions, streams, RUM view, reports, IAM) **plus its enterprise tier** (RBAC, SSO, audit trail, query management and work groups, federated search, extended retention, anomaly alerts), under Apache-2.0 with no edition split. Where it can be better: correlation across signals, typed API with caps, automatic rollup planner, "Show SQL" on every panel, and a single dependency (GreptimeDB holds data and state). Design choices D1–D9 are in [`ARCH/06_positioning.md`](ARCH/06_positioning.md); the feature-by-feature comparison, with gaps stated, is [`ARCH/07_parity_matrix.md`](ARCH/07_parity_matrix.md).

| Fact | Value |
|---|---|
| Language / runtime | Rust (edition 2024), axum 0.8, sqlx (MySQL protocol to GreptimeDB), no Node anywhere |
| Pinned GreptimeDB | `v1.3.0` (`GREPTIME_VERSION` in the Makefile, the compose file, CI); v1.2.x is unsupported |
| Tenancy | Multi-tenant from v0.1.0: org-scoped routes; orgs map to GreptimeDB databases |
| Releases planned | 19 (v0.1.0 to v0.19.0), then v1.0.0 (vision only) |
| Requirements | 80 (`ARCH/00_requirements_traceability.md`) |
| Acceptance criteria | 83, each governed by at least two named tests (`make ac-map`) |
| Licence | Apache-2.0 |
| Artifacts per tag | tarballs for linux and macOS on amd64 and arm64 (with `.sha256`), multi-arch image on GHCR, GitHub Release with the notes from `RELEASE/<tag>.md` |

## 2. Release status

Latest built: **v0.19.0: Supply chain patch** (ready). Newest first.

| Release | Theme | Status | ACs | Requirements covered |
|---|---|---|---|---|
| [v1.0.0](RELEASE/v1.0.0.md) | Better than the reference platform, shown by evidence (vision only) | planned | 0 | none yet |
| [v0.19.0](RELEASE/v0.19.0.md) | Supply chain patch (Debian 13 base, Trivy 0.77.0) | ready | 1 | R-D3 |
| [v0.18.0](RELEASE/v0.18.0.md) | Documentation (User Guide, Technical Guide in AsciiDoc; README with screenshots) | ready | 3 | R-D4 |
| [v0.17.0](RELEASE/v0.17.0.md) | Hardening (golden API shapes, supported version, security review, security headers) | ready | 4 | R-C2 R-F4 R-Q1 R-O3 R-O4 |
| [v0.16.0](RELEASE/v0.16.0.md) | LLM traces, metric-level views (analytics, sessions, alerts) | ready | 3 | R-AI5 R-AI6 R-AI10 |
| [v0.15.0](RELEASE/v0.15.0.md) | LLM traces, trace-level views (span views, evaluations, agent graph, content protection) | ready | 5 | R-AI3 R-AI4 R-AI7 R-AI8 R-AI9 |
| [v0.14.0](RELEASE/v0.14.0.md) | LLM traces, step L1 (trace layouts and Connect) | ready | 2 | R-AI1 R-AI2 |
| [v0.13.0](RELEASE/v0.13.0.md) | Reports, RUM view and operate | ready | 5 | R-E1 R-O1 R-O2 R-O3 R-U1 |
| [v0.12.0](RELEASE/v0.12.0.md) | Query management, work groups and federation | ready | 5 | R-W1 R-W2 R-W3 R-Y1 R-Y2 |
| [v0.11.0](RELEASE/v0.11.0.md) | Access control, multi-tenancy, SSO and audit | ready | 7 | R-C1 R-C2 R-C3 R-C4 R-C5 R-C6 |
| [v0.10.0](RELEASE/v0.10.0.md) | Pipelines, functions, enrichment, redaction | ready | 4 | R-F4 R-N1 R-N2 R-N3 R-N4 |
| [v0.9.0](RELEASE/v0.9.0.md) | Alerts and incidents | ready | 8 | R-A1 R-A2 R-A3 R-A4 R-A5 R-A6 R-A7 R-A8 |
| [v0.8.0](RELEASE/v0.8.0.md) | Dashboards | ready | 6 | R-B1 R-B2 R-B3 R-B4 R-B5 R-B6 |
| [v0.7.0](RELEASE/v0.7.0.md) | Rollups and extended retention | ready | 4 | R-F4 R-P1 R-P2 R-P3 R-X1 |
| [v0.6.0](RELEASE/v0.6.0.md) | Metrics | ready | 2 | R-M1 R-M2 |
| [v0.5.0](RELEASE/v0.5.0.md) | Services and service map | ready | 4 | R-V1 R-V2 R-V3 R-V4 |
| [v0.4.0](RELEASE/v0.4.0.md) | Traces and the v0.3.0 CI fix | ready | 6 | R-R1 R-R2 R-R3 R-R4 R-R5 R-R6 |
| [v0.3.0](RELEASE/v0.3.0.md) | State, saved views, stream health and the SQL-mode fix | ready | 7 | R-F4 R-I2 R-L5 R-Q1 R-S1 R-S2 R-S3 R-S4 R-S5 |
| [v0.2.0](RELEASE/v0.2.0.md) | Logs and playground | ready | 9 | R-G1 R-L1 R-L2 R-L3 R-L4 R-L5 R-L6 R-L7 R-Q1 |
| [v0.1.0](RELEASE/v0.1.0.md) | Foundation | ready | 13 | R-D1 R-D2 R-D3 R-F1 R-F2 R-F3 R-F4 R-F5 R-I1 R-Q1 R-Q2 R-Q3 R-Q4 R-T1 |

Status vocabulary: `planned` (ACs written, no code) → `in progress` (tests being written, gate counts them) → `ready` (`make check` green locally, tag run pending, user releases) → `shipped` (tag pushed, CI green, release published).

## 3. Roadmap in one page

1. **0.1 Foundation.** The risky part first: SQL safety, limits, errors, org-scoped routes, delivery pipeline, Streams and Connect pages.
2. **0.2 Logs, 0.3 State, 0.4 Traces, 0.5 Services, 0.6 Metrics.** The core investigation loop with correlation (D1). State (saved views, history, org-tagged metadata) arrives in 0.3 so everything after can store things.
3. **0.7 Rollups and extended retention.** Long windows and TTL tiers (first DDL writes).
4. **0.8 Dashboards, 0.9 Alerts and incidents, 0.10 Pipelines/functions/enrichment/redaction.** The parity modules.
5. **0.11 Access control, multi-tenancy, SSO, audit; 0.12 Query management, work groups, federation; 0.13 Reports, RUM view, operate.** The enterprise tier.
6. **0.17 Hardening.** API frozen by golden files, supported GreptimeDB version stated and checked at start-up (v1.3.0 only), security review, security headers. **1.0.0 is the evidence release** (vision only, `RELEASE/v1.0.0.md`): every comparison with the reference platform and other products backed by a test or measurement in the repo, the gap list closed, every ADR re-read. Its scope is written once the owner answers the open decisions in that file.

Not scheduled: Jaeger API as an alternative trace source, `greptime_trace_v2` (JSON2 attributes), anomaly ML beyond MAD, session replay, PDF reports. See [`ROADMAP.md`](ROADMAP.md) and the gaps in `ARCH/07`.

## 4. Changelog

Newest first. An entry is written when a release becomes `ready`; the same text becomes the GitHub Release notes (`RELEASE/<tag>.md`).

### Unreleased

- Requirements, architecture, positioning and parity matrix (ARCH 00–07), release plan with ACs for v0.1.0–v0.17.0, `scripts/seed.py` (demo traces and logs over OTLP/protobuf, `--db` per org).

### v0.19.0: Supply chain patch (ready)

Fixed: CVE-2026-136270 (HIGH, glibc) in the container image. The build stage moves to `rust:1-trixie` and the runtime to `distroless/base-nossl-debian13`; the Debian 12 distroless image still shipped the unfixed `libc6` on 2026-12-15. CI now runs Trivy 0.77.0 (the pinned `trivy-action` defaults to 0.70.0).

Also fixed: advisories in `serde_json` (three) and `url` (one), and yanked `serde` and `pin-project-lite` versions. Ignored with a reason: `libsqlite3-sys` (in the lockfile, never compiled) and the `chrono` unmaintained notice (no vulnerability).

No code, route, schema or flag change. The release tarballs are built on GitHub runners and are not affected by the base image.

### v0.18.0: Documentation (ready)

Added: a User Guide and a Technical Guide in AsciiDoc (`docs/guide/`), and a README rewritten for a first-time reader with 11 screenshots, a two-minute try-it, a tour, using your own data, a safety summary and links. The User Guide describes every page of the menu with 45 screenshots, the roles and the LLM views; the Technical Guide covers install (demo, image, binary, source), first start, every flag and environment variable, single sign-on, orgs, API tokens, TLS and replicas, `/metrics`, upgrade, limits, the security model, the API and troubleshooting. `tests/ac_docs.rs` fails when a named screenshot or link is missing, a menu page is not described, or a flag, variable, command or listed route is missing from or wrong in the guide.

No code, route, schema or flag change. Limits: not viewed on GitHub or in a browser (converted locally with Asciidoctor.js, 0 warnings); no PDF; screenshots are from the earlier releases' browser passes; prose cannot be tested, only the facts that can be checked.

### v0.17.0: Hardening (ready)

Added: the API is frozen by golden files (the structure of every route's response, and every route with its method and access level; a change fails a test until the golden file is regenerated on purpose); one supported GreptimeDB, v1.3.0 and newer, logged at start with a warning when older (a run on v1.2.1 failed 11 of 44 live tests); browser security headers on every response (Content-Security-Policy with no inline script, `nosniff`, no framing, no referrer, permissions and opener policies); a written security review (`docs/security-review-0.17.0.md`) with two findings fixed: SQL mode could read grepui's own `grepui_*` tables when an org's database was the metadata database, and the app sent no security headers (ADR 0018). New requirement R-O4.

No schema change, no new dependency, no new flag. Behaviour change: SQL mode, dashboard SQL panels and alert rules refuse any table named `grepui_*`. Limits: the CSP keeps `'unsafe-inline'` for styles; redaction is by name; heavy SQL-mode statements are bounded by timeouts and work groups, not prevented; a 10 M-row load test was started and set aside (not part of this release).

### v0.16.0: LLM traces, metric-level views (ready)

Added: an LLM page (calls, tokens, cost, error rate and p50/p95/p99 latency over time and by model, provider, span kind and tool; sessions that open turn by turn; users), a model filter and the Traces page's filter bar on every view; cost is what spans reported plus the price table for calls that reported none, shown apart; alerts on LLM metrics (cost, tokens, calls, error rate, p95 latency, in total or per model, optionally for one model) through the existing engine, lease, dedup, history and preview, also creatable in the alert editor (ADR 0017). Routes `/llm/overview`, `/llm/breakdown`, `/llm/sessions`, `/llm/sessions/{id}`, `/llm/users`.

No schema change, no new dependency, no new flag. Limits: see RELEASE/v0.16.0.md (raw spans, no rollup; trace v2 tables only; anomaly rules cannot use an LLM metric). The sidebar's "Coming" list is gone.

### v0.15.0: LLM traces, trace-level views (ready)

Added: one normalised LLM view of every span (OpenInference first, `gen_ai.*` filling gaps; indexed messages rebuilt in order, tool calls, retrieved documents with scores, embeddings without vectors, tokens, cost, session, user); trace detail carries it with a summary (model calls, tokens, cost, models, tools); a per-org price table that fills a missing cost and marks it `≈`; evaluations read from `annotation.*`, `evaluation.*` and `gen_ai.evaluation.result`; human feedback (thumbs, score, label, note) stored per org; an agent graph of each trace from `graph.node.*`, agents, tools and model calls; content protection: prompts, completions, tool arguments and document text are masked (default), hidden or visible for everyone below admin, public links never more than masked, through the redaction layer with no per-route code (ADR 0016). UI: kind badges and kind chips, LLM span panel with transcript, LLM steps and Agent graph tabs, feedback, Administration > LLM (prices, content mode).

New kinds `price`, `feedback`, `llmconf` in `grepui_alert_items`; no schema change, no new dependency, no new flag. Behaviour change: viewers and editors no longer see prompt text unless an admin sets the content mode to visible. Limits: see RELEASE/v0.15.0.md.

### v0.14.0: LLM traces, step L1 (ready)

Added: the traces table layout is detected (flat `greptime_trace_v1` or JSON2 `greptime_trace_v2`, GreptimeDB v1.3.0+) and filters, trace detail, histogram, scatter and the span panel work on both; on a JSON table any attribute name can be filtered (`llm.model_name=gpt-4o`, `openinference.span.kind=TOOL`, `resource.openinference.project.name=...`), the key travelling as a bound JSON path; attribute values over 32 KiB are cut in the detail view; the Connect page gets an LLM section (v2 headers, Python with the OpenInference OpenAI instrumentor, environment and collector snippets, notes on a separate table, privacy and size); `playground --llm-data` seeds OpenInference-shaped traces into a v2 table; the Traces page shows a JSON-attributes badge (ADR 0015).

No schema change, no new dependency, no new flag except the playground's `--llm-data`. Limits: not tested with `arize-phoenix-otel` itself (the OpenTelemetry exporter and the OpenInference OpenAI instrumentor were); an org reads one traces table from its own database, so LLM traces need their own org and database (or `--traces-table`); the Services page counts server and consumer spans for RED, and OpenInference spans are internal, so rates read 0 (step L3); LLM-aware views are step L2.

### v0.13.0: Reports, RUM view and operate (ready)

Added: scheduled reports (a dashboard or saved logs view as an HTML page or CSV, emailed on a cron schedule, sent once per slot across replicas, every run recorded, masked by the redaction rules as a viewer); a RUM view over GrepRUM's `events` table (page views, INP percentiles and ratings, JavaScript errors with stacks, sessions; a clear "not installed" state); a short-lived result cache with single-flight keyed by source, org, role, statement and binds, bounded in entries and bytes; `/metrics` in Prometheus text (requests by route, database latency histogram, cache and alert counters); graceful shutdown on SIGTERM with a grace period; `--pool-max-connections`; and an opt-in `--read-only-user` startup check (ADR 0014). UI: Reports (admins) and RUM pages. Fixed on the way: HTML mail bodies are base64-encoded so no SMTP line passes 998 characters.

No schema change (new kinds `report` and `reportstate` in `grepui_alert_items`). New flags `--cache-ttl-secs` (5), `--cache-max-entries`, `--cache-max-mb`, `--pool-max-connections`, `--shutdown-grace-secs`, `--read-only-user`, `--metrics-token`; no new dependencies. Limits: PDF reports and session replay are not supported; delivery is at most once per slot; a report HTML shows 200 rows per section (CSV carries all); the cache is per process with no per-request bypass; `/metrics` does not count unmatched paths; RUM reads INP only (all GrepRUM collects).

### v0.12.0: Query management, work groups and federation (ready)

Added: running queries with the GreptimeDB process each matches, cancel (own queries for editors, any for admins; the request stops at once and the database is asked to `KILL` the process); work groups per org and role (running at once, timeout, rows, window) enforced before or while a query runs, with errors that name the limit; query statistics (slowest and most frequent per user and tag); extra GreptimeDB sources (`--source name=mysql://...`) with `sources=all|a,b` on logs search and the trace list, merged by time, per-source outcome reported, per-source minimum role and an on/off switch without a restart (ADR 0013). UI: Queries and Work groups tabs under Administration, Sources under Platform, a source picker on Logs. Also: a password change or reset now ends the user's other sessions (security review finding on v0.11.0).

No schema change (two new kinds in `grepui_alert_items`: `workgroup`, `source`). New flag `--source`; no new dependencies. Limits: statistics are per process and reset on restart; process attribution is by statement text; quotas are per org and role (no per-user or per-stream); federation covers logs search and the trace list only; source credentials are flags.

### v0.11.0: Access control, multi-tenancy, SSO and audit (ready)

Added: sign-in (first-run setup, argon2id passwords, hashed session cookies with expiry), roles per org (viewer, editor, admin) and platform admins, deny by default through one route table proven against every route; API tokens (shown once, hashed, scoped, revocable, rate-limited); OpenID Connect with PKCE and ID-token verification, claim-to-role mapping and a TLS client; orgs in the state store that platform admins create and delete (cascade over state rows, telemetry untouched); org administration (members, tokens, branding, audit search) and platform administration; an append-only audit trail of every data read, mutation and sign-in. `--no-auth` keeps the old open mode on loopback only. The playground signs in as `admin` / `grepui-demo-admin` (ADR 0012).

State schema is now version 5: run `grepui migrate`. New flags `--no-auth`, `--session-hours`, `--token-rate-per-min`, `--oidc-*`; new dependencies argon2, ring, rustls, tokio-rustls, webpki-roots, base64 (`deny.toml` allows the CDLA-Permissive-2.0 licence of the root-certificate data). Limits: no stream or folder permissions and no quotas yet; older features still record `local` as owner; OIDC endpoints are flags (no discovery); verified against a local stand-in provider, not a real one.

### v0.10.0: Pipelines, functions, enrichment, redaction (ready)

Added: a pipelines manager over GreptimeDB's pipeline API (list, versions, save, delete, dry-run with stored or inline YAML; per-org names `<org>.<name>`; writes need `--admin-writes` and are logged); saved SQL functions called as `@name(1, 'x')` in SQL mode and dashboard SQL panels with bound arguments and no recursion; enrichment tables from CSV (`enrich_<name>`, inferred types, optional key, replace) with a join helper for SQL mode; redaction rules per field (`full`, `partial`, `hash`) applied by one layer to every response and export, including JSON attributes (ADR 0011). Four new UI pages. Schema stays version 4; new flag `--pipeline-http`; no new dependency.

Limits: no roles until v0.11.0 (`admin` = started with `--admin-writes`; public links are always viewers); redaction does not see renamed columns or free text; rule changes reach other replicas in about 5 s. Verified live on v1.3.0 (pipeline lifecycle against the real API, enrichment join with exact per-tier counts, function with a bound argument against the same count as the inline query, redaction of a real log response) and in a browser (pipelines with dry-run and save, enrichment with the join helper); not exercised in a browser: delete buttons, the file chooser, the function and redaction forms.

### v0.9.0: Alerts and incidents (ready)

Added: alert rules (scheduled, real-time, composite, anomaly) over SQL, PromQL or a field builder, with interval or cron schedules, look-back, cooldown, compare-with-past, dedup by fingerprint, downtimes, history, JSON import and export and a preview that runs a rule once without writing or notifying; webhook and SMTP destinations with templates and test-send; incidents (open from a firing rule or by hand, acknowledge, resolve, timeline); a scheduler in every replica with a lease per rule in the state store (ADR 0010); an Alerts section and editor in the UI; one demo rule in the playground. The anomaly rule flags the newest point outside the rolling median ± k·MAD and stays quiet until enough history exists.

State schema is now version 4 (`grepui_alert_items`, `grepui_alert_history`): run `grepui migrate`. New flags `--no-alerts`, `--smtp`, `--smtp-from`; no new dependency (cron, SMTP and the webhook POST are in the crate). Limits: webhooks are `http://` only and SMTP has no TLS or login (use a relay); the lease is write-then-read, not compare-and-set. Verified live on a fresh v1.3.0 (exact per-service counts, builder count, lease handover between two replicas) and in a browser (list, editor with preview and history, destinations with a failing test-send, incident acknowledge); not exercised in a browser: creating a rule through the form, the builder and composite forms, downtimes, import, delete.

### v0.8.0: Dashboards (ready)

Added: folders, dashboards with tabs, and playlists; 16 panel types (line, area, stacked area, bars vertical and horizontal plain and stacked, scatter, pie, donut, heatmap, stat, gauge, table with pivot and totals, geo map, sankey, markdown, sanitised HTML; Custom Charts excluded on purpose); variables (query-backed or custom, multi-select, bound as parameters); time range, auto refresh (floor 5 s), manual refresh and compare-with-past; JSON import and export (single or bundle, errors name the path), bulk move; public read-only links that expire and can be revoked, TV mode and playlists that rotate by the clock; an in-page editor; a Demo overview dashboard in the playground.

Panels run their stored query on the server, so the browser never sends SQL and a public link shows no query text (ADR 0009). Text panels are rendered and sanitised on the server and shown in a script-less sandboxed frame. State schema is now version 3: run `grepui migrate`. New dependency row: `sha2` (already in the tree). Verified live on a fresh v1.3.0 and in a browser; not exercised in a browser: folder and bulk-move controls, the import box, TV mode through the link. No drag-and-resize layout and no Grafana import yet.

### v0.7.0: Rollups and extended retention (ready)

Added: a rollup planner (windows over 24 hours are answered from a per-minute RED rollup when one exists, `meta.source = rollup_1m`, no p95; otherwise raw spans with a warning); a Rollups page (create the sink table and Flow from a vetted template, chunked backfill, drop); a Retention page (TTL per stream, exact preview of rows older than the cutoff, set TTL, tiering hint). First release with DDL writes: they need `--admin-writes` (stand-in for the admin role until v0.11.0), come only from templates and pass an exact-match gate (ADR 0008); each is logged as an `audit` line. Playground and compose runs enable the flag.

Verified live on a fresh v1.3.0: the sink equals the generator's numbers exactly, the batching flow keeps it current, a backfill is idempotent, TTL preview is exact. Metrics downsampling is not built. Not exercised in a browser: Drop, Apply TTL.

### v0.6.0: Metrics (ready)

Added: PromQL range and instant queries through `TQL EVAL` with a step floor and window and sample caps; a Metrics page (metric list with counter/gauge kind, label names, PromQL or SQL, line, bar or table chart, Copy link); a shareable page spec in the URL (chart, kind, stream, query, range) that saved views can store (kind `metrics`); SQL on metric tables through SQL mode; demo metrics in the playground.

PromQL text is embedded in the TQL statement (no bind parameters exist for it), so it is checked first, and matchers named `__schema__` or `__database__` are refused in every spelling because they select another database (verified live). TQL is still refused in SQL mode. Verified live on a fresh v1.3.0: exact counter and gauge values, `rate` within 5%, SQL on the metric table, names and labels; and in a browser. Not exercised in a browser: bar and table charts, Copy link, sample-limit truncation.

### v0.5.0: Services and service map (ready)

Added: Services list with RED (requests, rate, error %, average, p95 over server and consumer spans); service page with requests, error rate and p95 over time and an operations table; dependency graph and service map (caller to callee from parent and child spans, call volume and error rate per edge, cycle-safe layered layout); service catalog with first and last seen, RED summary and notes (description, owner, tier, runbook link) stored in a new `grepui_services` table.

State schema is now version 2: run `grepui migrate` on an existing store (the playground does it; `serve` warns until then). Dependencies use a self-join, which was wrong on GreptimeDB v1.2.1 and is correct on the pinned v1.3.0; the live test compares every edge with the generator's own answer and repeats the query. p95 is an approximate sketch (live test tolerance 10%); counts, errors and the average are exact. Verified live on a fresh v1.3.0 (CI-parity run) and in a browser. Not exercised in a browser: cycle and self-loop drawings.

### v0.4.0: Traces and the v0.3.0 CI fix (ready)

Added: Trace list (one row per trace), traces over time, latency scatter, service filter, minimum duration, errors only, attribute filters on the flat `span_attributes.*` columns; Trace page: waterfall (depth, offsets), flame graph (identical call paths merged), span panel (attributes, resource, events, links); Trace to logs and back: logs of a trace or one span, trace links from log records; Fix for the v0.3.0 CI failure (a live test that assumed flushed data); Pinned GreptimeDB moved from v1.2.1 to v1.3.0 (Makefile, compose, README).

Live tests build their own throwaway database from the deterministic generator and assert exact numbers (spans, errors, durations, offsets, depths, log counts) instead of relying on shared data. **GreptimeDB v1.2.1 returns wrong, nondeterministic results for `IN (subquery)`, `EXISTS` and self-joins on the trace table** (found by the live test: 4, 6, 5, 0 for a true 33); the trace filters use conditional aggregation in one `GROUP BY` instead, and a trace matches when one span satisfies all filters (ADR 0007). The planner also rejects a repeated aggregate expression, so each aggregate is computed once in a derived table. Waterfall math uses nanosecond strings (JS cannot hold them) and microsecond output. Traces opened from the list carry `?at=<start_ms>` so the page searches a window around the trace; a bare link searches the last 7 days. Reproduced CI locally (`make db-down db-up`, seed, `make test-db`) and found the join bug that way. Not exercised in a browser: error-heavy traces and truncated (5000+ span) traces (covered by tests only).

### v0.3.0: State, saved views, stream health and the SQL-mode fix (ready)

Added: `grepui migrate` and the `grepui_*` metadata database and tables (schema version, saved views, history), with one guarded writer (the write allowlist is now exactly those tables); Saved views (create, rename, delete, share by link) and recent-search history in the Logs toolbar; Stream details (size, TTL, indexes, partitions, keys) and a Data health page (freshness, rate, last seen per service, quiet-stream warning); Security fix carried from v0.2.0: SQL mode checks every SHOW/DESC variant against the org's database and refuses TQL; Playground also creates the state store; `make migrate`.

First release that writes: only to the `grepui` metadata database, through `AppState::write`, which admits nothing but `INSERT INTO` the allowlisted tables (ADR 0006). Updates are upserts on (primary key, time index) and deletes are soft deletes: both verified live. Until access control (v0.11.0) the owner and history user are the implicit user `local`. Evaluated and not adopted: GreptimeDB's official Rust ingester crate (gRPC, ingestion-focused, about 106 extra crates); `sqlx` over the MySQL protocol is the recommended client for reads and for these small writes (ARCH 05). Found by live tests and fixed: `name` is a reserved word in GreptimeDB (quoted everywhere); `TIMESTAMP(3)` casts to milliseconds, not nanoseconds (an earlier divisor made history look 20 000 days old); the relation visitor misreads `SHOW TABLES FROM greptime.public`, so SHOW/DESC are checked by their own fields. Data size reads 0 B until GreptimeDB flushes a table to storage. Not yet exercised in a browser: the quiet-stream banner (covered by tests only). **Known issue in v0.3.0 as tagged (fixed in v0.4.0, test-only):** the live test `ac_0_3_5_stream_details_live` asserted `data_bytes > 0`, which is false on a freshly seeded GreptimeDB (data is unflushed), so the GitHub `GreptimeDB integration` job failed on the tag; the product code was correct.

### v0.2.0: Logs and playground (ready)

Added: Logs page: filter bar, histogram, fields sidebar with types and quick mode, top values, expandable rows, paging; Source details and Search Around; SQL mode (parser-validated, window macros, row cap), CSV/NDJSON export; Playground mode (`grepui playground --demo-data`, `make demo`) with deterministic demo data and a live traffic trickle; Security workflow (Semgrep, Trivy filesystem and image scans) and a base image without OpenSSL.

Verified live on GreptimeDB v1.2.1 (found and fixed): `INTERVAL '10 minutes'` parses over HTTP but not in MySQL prepared statements (the histogram uses integer arithmetic); `SHOW CREATE TABLE` backticks identifiers over the MySQL protocol and double-quotes them over HTTP; dotted attribute keys need the JSON path form `["http.method"]`; `LIKE` supports only the backslash escape; `DESC TABLE x` needs normalising for the SQL parser. Export is fetched then written (capped at 10 000 rows), not streamed from the database. SQL mode is confined to the org's database by parsing table references; `information_schema` is refused until access control (v0.11.0). **Known issue in v0.2.0 as tagged (fixed in v0.3.0, AC0.3.7):** SQL mode did not apply the database check to `SHOW TABLES FROM <db>` and `SHOW CREATE TABLE <db>.t`, and accepted TQL, whose `__schema__`/`__database__` matchers select another database. On a server with several databases, v0.2.0 SQL mode can read another database's table names and DDL. Upgrade to v0.3.0; until then run grepui with a database account that can read only the intended database.

### v0.1.0: Foundation (ready)

Added: Crate `grepui` (axum 0.8, sqlx MySQL protocol, clap): `serve`, `healthcheck`; `query/`: `Q`, `Bind`, `Reader`, `SqlxReader`, pure builders; `api/` health, info, streams, connect; `ui/`: shell, router, time range, "Show SQL" drawer, Streams page, Connect page; Pipeline: Makefile, workflows, `deny.toml`, Dockerfile, compose, scripts.

Verified so far: GreptimeDB OTLP is protobuf-only; table columns of the two OTLP tables (see RELEASE.md section 5).

**Planned, not built yet (newest first):**

### v0.11.0: Access control, multi-tenancy, SSO and audit (planned)

Will add: Local users, organizations (tenants), roles, sessions; multi-tenant UI with org switcher, branding and org admins; RBAC enforced in the query layer for every endpoint; API tokens and service accounts; OpenID Connect SSO; Audit trail with search.

Replaces the earlier plan for a single `--basic-auth` flag. `--no-auth` exists for local use and is refused when listening on a non-loopback address.

### v0.10.0: Pipelines, functions, enrichment, redaction (ready)

Built: Pipelines manager over GreptimeDB's pipeline API with dry-run; saved SQL functions; enrichment tables from CSV; redaction rules per field and role.

GreptimeDB pipelines are YAML-configured, not VRL scripts; this is a documented difference. Cipher-key field encryption is not implemented (redaction only).

### v0.9.0: Alerts and incidents (ready)

Built: Rule engine: builder/SQL/PromQL, interval or cron, look-back, cooldown; Real-time (short interval) and composite alerts; anomaly alerts; Destinations, templates, test-send; dedup, compare-with-past, downtimes, history; Incidents; leader lease for HA.

Real-time here means short-interval polling of GreptimeDB (default 10 s), not an ingest hook; ARCH 07 states the difference.

## 5. Verified and unverified

Honest ledger of what has actually been run. Updated as releases land.

| Item | State |
|---|---|
| The reference platform's feature inventory (modules, enterprise labels) | read from its public docs on 2026-10-31; pages actually read are listed in ARCH 07; many sub-pages were navigation titles only |
| GreptimeDB OTLP accepts only protobuf (`application/x-protobuf`) | verified live on v1.2.1 (JSON returns 400) |
| `scripts/seed.py` writes traces and logs; `opentelemetry_traces`, `opentelemetry_logs` and the `_services` / `_operations` tables appear | verified live on v1.2.1 |
| Column names, types and roles of the two OTLP tables (span attributes are flat `span_attributes.*` columns) | verified live on v1.2.1 |
| Bound parameters over the MySQL protocol for `approx_percentile_cont`, `TQL EVAL`, process list, `ALTER TABLE ... SET ttl`, pipeline API, Flow DDL | **not yet run**: first exercised in the release that needs each |
| v0.1.0 to v0.4.0 code | `make check` green (offline tests + `ac-map`); `make test-db` green on GreptimeDB v1.2.1 (live tests for streams, search, histogram, search around, fulltext, playground); `cargo deny` and `cargo audit` clean; UI checked in a real browser (screenshots in `images/`) |
| Bound timestamp parameters, `TIMESTAMP(9)` and `JSON` decoding, `information_schema` | verified live (v0.1.0): sqlx needs `DateTime<Utc>` for `TIMESTAMP` and its `json` feature for `JSON` |
| `matches_term` with a bound term, `json_get_string` with dotted keys (path form `["k.x"]`), bound `LIKE` with backslash escapes, `CAST(CAST(ts AS BIGINT) AS VARCHAR)` nanosecond keys, `UNION ALL` of ordered limited selects, `SHOW CREATE TABLE`, `DESC TABLE`, SQL-mode window macros | verified live (v0.2.0); details in ARCH/03 |
| **Pin moved from GreptimeDB v1.2.1 to v1.3.0** (v0.4.0) | full live suite (15 tests) green on a fresh v1.3.0 through `make db-up`; grepui v0.1 to v0.4 run unchanged; the join bug is fixed upstream, the duplicate-aggregate planner limit remains (ADR 0007, ARCH/03) |
| OpenInference spans on trace v2 (JSON2) | spike on v1.3.0: stored with 19 fixed columns (300 indexed messages and a 200 KB prompt in one span), queried with `json_get_*(col, '["key"]')`; grepui's trace list/waterfall/logs work on a v2 table, its span panel and attribute filters do not yet (roadmap LLM track L1) |
| CI-parity run (fresh `make db-down db-up`, seed, `make test-db`) | green for every live test after the v0.4.0 fixes; it reproduced the v0.3.0 CI failure and found the join bug below |
| **GreptimeDB v1.2.1: `IN (subquery)`, `EXISTS` and self-joins on a telemetry table return wrong, nondeterministic rows** | verified live (4 / 6 / 5 / 0 for a true 33); no such query is used (ADR 0007); the v0.5.0 dependency self-join is verified correct on v1.3.0 (`ac_0_5_3_dependencies_live`) |
| Hardening (v0.17.0): golden response shapes for 148 routes and the route table, SQL-mode probe, state-table refusal, security headers | verified in tests (golden gates shown to fail on a tampered shape and a tampered permission), SQL mode probed with 56 hand-written bypass attempts, headers checked on a live server, and a browser pass over ten pages, a trace page and a dashboard with markdown and HTML text panels under the policy with no violations. Not exercised: a second GreptimeDB version (decision: v1.3.0 only), load at 10 M rows |
| LLM analytics, sessions, users and alerts (v0.16.0) | verified live on GreptimeDB v1.3.0 (every breakdown, total, series, session, turn order, user and both alert rules against numbers computed from a generated OpenInference batch) and in a browser as admin. Not exercised: a real SDK's session ids, the page as a viewer |
| LLM span views, prices, evaluations, feedback, agent graph, content protection (v0.15.0) | verified live on GreptimeDB v1.3.0 (agent graph of three traces from a generated OpenInference batch equals the graph computed from the spans, edges and call counts) and in 22 offline tests; browser pass as admin. Not exercised: viewer-masked content in a browser, `gen_ai.evaluation.result` from a real SDK |
| Trace layouts and LLM Connect (v0.14.0): flat and JSON2 trace tables, attribute filters, span panel, Connect headers | verified live on GreptimeDB v1.3.0 (a generated OpenInference batch sent to a v2 table and filtered by model, span kind, a numeric attribute, a substring and the project, each against counts taken from the batch; the Connect headers accepted and a v1 header refused on the same table); the real OpenTelemetry SDK with the OpenInference OpenAI instrumentor sent to a v2 table by hand; in a browser. Not exercised: `arize-phoenix-otel`, a v1 and a v2 table in one organisation's workflow beyond the tests |
| Reports, RUM, cache, metrics, shutdown, read-only check (v0.13.0): report render and mail, once per slot between two schedulers, failures recorded, six identical concurrent reads hit the database once, TTL and bounds, metrics counters move, in-flight request survives shutdown | verified live for RUM (exact counts of page views, sessions, visitors, INP ratings, error groups against known rows in a throwaway database); the rest offline with fakes; in a browser: RUM tabs on real data, Reports page, and a real 200 KB HTML email through a local SMTP sink (found and fixed the 998-character line limit). Not exercised: a real mail provider, two real processes sharing a store for the once-per-slot claim, SIGTERM on a container, `--read-only-user` against a genuinely read-only GreptimeDB account |
| Query management and federation (v0.12.0): work-group quotas, running list and cancel, statistics, fan-out merge, source RBAC and disable | verified live (a cross join of a seeded log table shows in `information_schema.process_list` and matches grepui's statement text; a real `KILL` removes the process and ends the read; grepui-side cancel is prompt; a twin source over the same data returns exactly twice the rows, newest first); browser pass on Queries, Work groups, Sources and the Logs source picker. Not exercised: two genuinely separate clusters, more than one replica sharing a source switch |
| Access control (v0.11.0): sessions, deny by default over every route, isolation matrix across two orgs, tokens, audit, org create/delete cascade | verified live (first admin once, cross-org blocking, a real `CREATE DATABASE`, the cascade, audit search) and in a browser (sign-in, administration, tokens, audit, platform orgs); OIDC verified against a local stand-in provider with generated keys, not a real one; the TLS client verified against example.com and a wrong-host certificate; the SSO redirect in a browser not exercised |
| Pipelines, functions, enrichment, redaction (v0.10.0) | pipeline create/version/dry-run/delete verified live against GreptimeDB v1.3.0 (`ac_0_10_1_pipeline_live`); enrichment upload and the join helper verified live with exact per-tier counts (`ac_0_10_3_enrichment_join_live`); bound function arguments verified live; redaction verified on a live response; pipelines also tested against a local stand-in for the HTTP API; the role model is a stand-in (admin = `--admin-writes`) |
| Alerts: rule evaluation, dedup, cooldown, downtimes, incidents, history, lease between two replicas, webhook delivery, SMTP (v0.9.0) | verified live (exact counts per service and builder count against the generator, lease handover on v1.3.0, the demo rule fires, dedups and opens an incident) and in a browser; webhook and SMTP are tested against local fake servers only, never a real mail relay or an https endpoint; the lease is not compare-and-set |
| Dashboards: save, reload, variables bound as parameters, panel shapes, compare, public links, cascade delete, import and export (v0.8.0) | verified live (exact panel numbers against the generator, hostile variable values as plain values, real state store) and in a browser; the HTML sanitiser is hand written and covered by an attack-string test |
| Rollup planner, rollup create/backfill/drop, retention preview and TTL set (v0.7.0) | verified live (exact sink contents, flow keeps up, idempotent backfill, exact preview) and in a browser; flow type on v1.3.0 is batching |
| PromQL through TQL EVAL, metric and label lists, SQL on metric tables (v0.6.0) | verified live against generated metrics (exact counter and gauge values, rate within 5%) and in a browser; `TQL EVAL` works over the MySQL prepared-statement protocol |
| Services RED, series, operations, dependencies and catalog notes (v0.5.0) | verified live against generated traces (counts, errors, average, p95 within 10%, every dependency edge) and in a browser |
| Trace list, histogram, scatter, waterfall, flame graph, span panel, logs pivot (v0.4.0) | verified live against generated traces with exact numbers (`ac_0_4_*_live`) and in a browser (list, trace page, flame graph, logs tab, span panel) |
| State store on GreptimeDB (v0.3.0): upsert by key + time index, soft delete, org isolation, `TIMESTAMP(3)` casts to ms, reserved word `name`, migration idempotent, views read back from a second app instance | verified live (`ac_0_3_*_live`) and in a browser (save, share link, recent, data health, stream details) |
| Quiet-stream banner on the Data health page | logic covered by tests; the banner itself **not yet seen in a browser** (needs 5 minutes of silence) |
| SQL-mode tenant-isolation fix (SHOW/DESC variants, TQL) | reproduced against a live server, fixed, regression tests, re-verified live; **v0.2.0 as committed still has the gap** (see its release notes) |
| `date_bin(INTERVAL '..')` in prepared statements | **fails** over the MySQL protocol (works over HTTP): the histogram uses integer arithmetic instead (found by the live test) |
| Playground: seed through OTLP, exactly-once on restart, refusal outside `demo`/`demo_*` | verified live (`ac_0_2_9_playground_seeds_once_live`) and in a browser (live traffic trickle visible in counts) |
| Security workflow tools | Semgrep (Rust, JS, Python, secrets, GitHub Actions, Dockerfile packs) clean on the tree; Trivy filesystem clean; Trivy image found a HIGH `libssl3` CVE in the `distroless/cc` base, **fixed** by switching to `base-nossl` + `libgcc_s` (rescanned clean, container runs); the workflow itself has not run on GitHub |
| CI, release and docker workflows | written for cargo; **not yet run on GitHub** (needs a pushed tag); the Docker build and container health were run locally |
| Quickwit UI details (React, TypeScript, Vite, MUI, Monaco) | from a documentation summary; UI source was not read ([ARCH 02](ARCH/02_reference_uis.md)) |

## 6. How a release is cut

**Only the human runs git commit, push, tag and release. The agent never does** ([`AGENTS.md`](AGENTS.md)).

1. ACs for the release are written or refreshed in `RELEASE/vX.Y.Z.md` before any code; the gate counts tests only once the status leaves `planned`.
2. Implement until `make check` is green (`fmt-check`, `clippy`, `ac-map`, `test`, `version-check`, `no-banned-names`) and `make test-db` is green against the pinned GreptimeDB for the `_live` tests.
3. Tick the release checklist, set the status to `ready`, update this file (sections 2 and 4), `ROADMAP.md`, `ARCH/07_parity_matrix.md` and any `ARCH/` or `docs/adr/` file the change touches.
4. The agent hands over a one-line commit message.
5. The user commits, then runs `make release VERSION=x.y.z` (space, then `VERSION=`). It bumps `VERSION` and `Cargo.toml`, amends the bump into that commit, pushes `HEAD`, tags `vX.Y.Z` and pushes the tag. Run it once per commit; it needs at least one commit and an `origin` remote.
6. The tag triggers three workflows:
   - `ci.yml`: `make check` plus the dependency audit.
   - `release.yml`: gate (tag must equal `VERSION`, `make check`) → four native builds → GitHub Release with `RELEASE/<tag>.md` as the notes (generated notes if the file is missing).
   - `docker.yml`: native amd64 and arm64 builds pushed by digest, merged into a multi-arch tag set (`X.Y.Z`, `X.Y`, `latest`, short sha) on `ghcr.io/teochenglim/grepui`.
7. After CI is green, set the status to `shipped` in the next change.

**Patches** (`0.x.y`) are fixes with no AC change; they get a short `RELEASE/v0.x.y.md` and a changelog line here.

**Actions are pinned** to full commit SHAs. `make github-action-bump` re-pins them to the newest release of the same major (`MAJOR=1` moves majors); review the diff and run `make check` before committing.

## 7. Release checklist template

```
- [ ] ACs have >=2 passing tests (`make ac-map`, `scripts/release-check.sh X.Y.Z`)
- [ ] `make check` green
- [ ] `make test-db` green against GREPTIME_VERSION (tests ending _live)
- [ ] `cargo deny check` green
- [ ] Screenshots updated in `images/`; browser pass recorded (UI releases)
- [ ] Status -> ready; RELEASE.md sections 2 and 4, ROADMAP.md, ARCH/07, ARCH/ and docs/adr/ updated
- [ ] One-line commit message handed to the user
```

## 8. Where things live

| Need | File |
|---|---|
| Why the product looks like this | [`ARCH/06_positioning.md`](ARCH/06_positioning.md), [`ARCH/02_reference_uis.md`](ARCH/02_reference_uis.md) |
| Feature parity and gaps | [`ARCH/07_parity_matrix.md`](ARCH/07_parity_matrix.md) |
| Requirements and the AC→test gate | [`ARCH/00_requirements_traceability.md`](ARCH/00_requirements_traceability.md), [`ARCH/04_testing_and_ac_map.md`](ARCH/04_testing_and_ac_map.md) |
| GreptimeDB feature mapping and unverified SQL | [`ARCH/03_greptimedb_mapping.md`](ARCH/03_greptimedb_mapping.md) |
| Dependencies and pipeline | [`ARCH/05_tech_stack_and_release.md`](ARCH/05_tech_stack_and_release.md) |
| Per-release scope, ACs, tests | [`RELEASE/`](RELEASE/README.md) |
| Decisions | [`docs/adr/`](docs/adr/README.md) |
| Rules for agents and the human-only git policy | [`AGENTS.md`](AGENTS.md) |
