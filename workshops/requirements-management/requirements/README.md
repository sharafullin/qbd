# Which version should an employee use?

Northbank Services is replacing shared folders with a document management system (DMS). Staff at two distribution centres use work instructions at their desks and on the warehouse floor. A printed QR code at each workstation opens the relevant instruction.

The product owner wants to agree on the rules for the first release. Six groups have described what they need. The 24 requests below have equal standing and are awaiting review. Their numbers identify them and do not indicate priority.

## The case for Friday’s review

Mila works in Returns at the Utrecht site. She has the Reader role and belongs to the Returns training group. **WI-042, Registering a return** applies to Utrecht and is assigned to that group. Mila has acknowledged version 2.0.

| Date and time in the Netherlands | Event |
|---|---|
| 1 March 2027 | Version 2.0 is current. The procedure tells Mila to put returned goods in bay A. |
| 8 March 2027, 10:00 | Quality approves version 3.0. It directs staff to bay B, which opens on 15 March. |
| 10 March 2027, 09:00 | Mila receives a return. She can scan the workstation QR code, search for WI-042 or follow a training email about version 3.0. |
| 15 March 2027, 00:00 | Version 3.0 is scheduled to take effect. |

**On 10 March, which version should Mila see through each route, and which bay should she use?** What changes on 15 March?

For each conclusion, cite the requirement IDs that support it. Where two accounts disagree or a rule is missing, identify the decision the product owner needs to make. Keep proposed changes separate from the original requests.

## Requirements register

| ID | Requested behaviour | Source |
|---|---|---|
| [DMS-001](01-authoring.md#dms-001) | Keep a permanent document code | Document authors |
| [DMS-002](01-authoring.md#dms-002) | Check required information before review | Document authors |
| [DMS-003](01-authoring.md#dms-003) | Accept supported files up to the size limit | Document authors |
| [DMS-004](01-authoring.md#dms-004) | Keep the current instruction accessible during revision | Document authors |
| [DMS-005](02-approval.md#dms-005) | Require an independent approver | Quality |
| [DMS-006](02-approval.md#dms-006) | Return a version for correction with a reason | Quality |
| [DMS-007](02-approval.md#dms-007) | Switch versions on the effective date | Quality |
| [DMS-008](02-approval.md#dms-008) | Preserve the approved version | Quality |
| [DMS-009](03-site-operations.md#dms-009) | Reuse the printed QR code across revisions | Site operations |
| [DMS-010](03-site-operations.md#dms-010) | Show staff the latest approval at the workstation | Site operations |
| [DMS-011](03-site-operations.md#dms-011) | Show the version and dates before the first step | Site operations |
| [DMS-012](03-site-operations.md#dms-012) | Help staff find an instruction in a hurry | Site operations |
| [DMS-013](04-search-and-access.md#dms-013) | Restrict what a Reader can open | Service desk |
| [DMS-014](04-search-and-access.md#dms-014) | Preserve saved links across revisions | Service desk |
| [DMS-015](04-search-and-access.md#dms-015) | Search by exact code or words in the title | Service desk |
| [DMS-016](04-search-and-access.md#dms-016) | Return search results within a measurable time | Service desk |
| [DMS-017](05-training.md#dms-017) | Let assigned staff read a version in advance | Learning and development |
| [DMS-018](05-training.md#dms-018) | Record an explicit acknowledgement | Learning and development |
| [DMS-019](05-training.md#dms-019) | Collect fresh acknowledgements for every revision | Learning and development |
| [DMS-020](05-training.md#dms-020) | Remind staff about outstanding reading | Learning and development |
| [DMS-021](06-records.md#dms-021) | Trace changes to each version | Records management |
| [DMS-022](06-records.md#dms-022) | Export the history of one instruction | Records management |
| [DMS-023](06-records.md#dms-023) | Withdraw an unsafe instruction | Records management |
| [DMS-024](06-records.md#dms-024) | Report who has acknowledged a version | Records management |

## Terms used by the teams

- **Instruction** means the document identified by a code such as WI-042. A revision creates another version of that instruction.
- **Approved** means Quality has signed off a version. The **effective date** is the day the procedure is scheduled to enter use.
- **Reader** is the role given to site employees. Training assignments are made to groups of Readers.
- A **document link** identifies an instruction. A **version link** identifies one specific revision.

All organisations, people and records in this exercise are fictional. The requests describe a proposed system.
