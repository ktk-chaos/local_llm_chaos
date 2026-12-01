# Security policy

Local LLM Chaos is an experimental research repository, not a production-ready agent distribution or security boundary. No release is currently designated as security-supported.

## Safe use

Keep local inference endpoints on loopback unless you have deliberately configured authentication and network protection. Review scripts and configuration fragments before execution. Use isolated test workspaces, least privilege and backups. Never commit credentials, private session exports, personal data or raw telemetry without review. Agent instructions and tool budgets are not OS-level isolation.

## Reporting

Do not post credentials, private data or actionable vulnerability details in public issues or discussions. Use GitHub private vulnerability reporting if enabled. If unavailable, request a private reporting channel without disclosing sensitive details publicly. No response-time commitment is currently established.

## Scope and limitations

Historical prototypes, illustrative scripts and research findings have different validation levels. Verifier Core is deferred architecture research; its historical same-user trust model is not a sandbox. The telemetry collector has no output-size cap and assumes a trusted output directory and unique run ID. Repository review is ongoing; this policy does not certify security or runtime acceptance.
