# What customers need in 2.4.0

The portal serves independent service providers who bill their clients in euros. Finance staff prepare invoices, supervisors review them and support staff investigate billing questions.

| ID | User need | Acceptance criteria |
|---|---|---|
| BR-01 | As a billing clerk I need to prepare accurate invoice lines. | Multiply quantity by unit price. Combine multiple lines. Reject zero quantities and negative prices. A draft can be reopened without data loss. |
| BR-02 | As a finance supervisor I need the correct amount due. | Apply a discount to the subtotal before calculating tax. Round the discount and then the tax to cents, half up. Add tax to the discounted subtotal. Show the final amount consistently in the preview and PDF. |
| BR-03 | As a clerk I need to issue an invoice once. | Require a customer and at least one line. Assign a unique invoice number. A double click must not duplicate an invoice. Issued amounts are locked. |
| BR-04 | As a support agent I need to find invoices. | Search by exact number or customer. Filter by status. Show a clear empty state. Clearing filters restores all accessible invoices. |
| BR-05 | As an account owner I need controlled access and an audit history. | Isolate accounts. A viewer can read but cannot edit or issue. Record the actor and time for each issue event. |

The sample tax rates are test inputs for this exercise. All monetary columns use EUR. Percentage columns use whole percentages, so 10 means 10%.
