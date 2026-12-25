function runChecks(check) {
  check("Yesterday", statusFor("2026-05-31", asOf), "Expired")
  check("December", statusFor("2026-12-01", asOf), "Current")
  check("Today", statusFor(asOf, asOf), "Due soon")
  check("Day 30", statusFor("2026-07-01", asOf), "Due soon")
  check("Day 31", statusFor("2026-07-02", asOf), "Current")
  check("Missing date", statusFor("", asOf), "Needs review")
  check("Reminder order", visibleRecords(records, asOf, true).map(r => r.id).join(","),
    "T-107,T-104,T-102,T-106,T-105")
  check("Original register", visibleRecords(records, asOf, false).map(r => r.id).join(","),
    "T-101,T-102,T-103,T-104,T-105,T-106,T-107,T-108")
  check("Across New Year", statusFor("2027-01-15", "2026-12-16"), "Due soon")
}
