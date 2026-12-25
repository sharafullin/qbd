function runChecks(check) {
  check("Yesterday", statusFor("2026-05-31", asOf), "Expired")
  check("December", statusFor("2026-12-01", asOf), "Current")
}
