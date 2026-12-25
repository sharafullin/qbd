# Release board policy · LedgerLane 2.4.0

Evaluate the candidate named in the release notes using its latest complete run. Report every gate separately.

| Gate | Pass condition |
|---|---|
| Regression | At least 95% of the 25 planned cases pass. Divide PASS by all 25. Each case must appear once with a PASS or FAIL result. |
| Critical defects | Zero open Critical defects assigned to 2.4.0. No exceptions. |
| High defects | At most two open High defects assigned to 2.4.0. Each requires explicit release board acceptance for this version, an owner, a workaround and a target fix version. |
| Coverage | All five requirements have at least one executed case. A failed case counts as executed. Report coverage separately from success. |
| Documentation | Release notes identify the candidate, scope, known limitations, rollback steps and both QA and product approvals for that candidate. |

Use the issue's current tracker state, severity and affected release. A closed issue or a different affected release does not count. Medium and Low defects are advisory. A test failure alone is not an extra gate. Explain its impact and link it to a tracked defect. Flag an untriaged failure for investigation.

**NO-GO** if a gate fails. **HOLD** if no gate has failed but evidence is missing, inconsistent or untriaged. **GO** only when all gates pass with complete evidence. Always call out outstanding risks, including accepted ones. Never infer defect state from a test result. Only the release board can authorize deployment.
