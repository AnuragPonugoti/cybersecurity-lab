# Defensive Cybersecurity Lab

**Status: Planned; not yet executed.**

## Goal
Investigate authentication events in an isolated test environment.

## Procedure
1. Enable appropriate Windows audit logging on a test VM.
2. Generate a small number of intentional failed sign-ins using a fictional test account.
3. Inspect Security event IDs 4624 and 4625 in Event Viewer.
4. Compare timestamps, account names and logon types; distinguish normal errors from suspicious patterns.
5. Write a short incident report including evidence, limitations and recommended mitigations.

## Acceptance criteria
Identify the generated events and explain why failed sign-ins alone do not establish compromise. Results and screenshots remain pending.

---

Part of the [Anurag Ponugoti technical portfolio](https://github.com/AnuragPonugoti). Learning materials are AI-assisted; practical results will be recorded only after execution.

## Diagnostic script
- [Read local authentication events](scripts/read-auth-events.ps1) — draft, untested.
