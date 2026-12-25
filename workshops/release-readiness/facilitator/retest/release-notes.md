# LedgerLane 2.4.0 · RC2

**Candidate** 2.4.0-rc2 · **QA run** RUN-242 · **Review** 12 March 2027, 15:00 CET

## Scope

This update adds invoice discounts, printable totals and status filters. Existing account permissions and invoice numbering must continue to work.

The invoice team corrected the tax calculation for discounted lines. QA repeated the full suite and checked both the preview and PDF for INV-302.

## Known limitations

CSV exports above 5,000 invoices can time out. Split exports by month. The monthly digest may arrive twice if delivery is retried. Disable automatic retries and use manual resend. Check the tracker for active defects and the latest exception decisions.

## Rollback

The operations lead pauses issuance, restores portal version 2.3.2 and compares the last issued number with the audit log before resuming. No schema migration is required.

## Review record

- QA lead approved the RC2 test evidence for board review at 14:30 CET.
- Product Owner approved the RC2 scope and release notes at 14:45 CET.

These approvals confirm review of the evidence. The board decides whether to release.
