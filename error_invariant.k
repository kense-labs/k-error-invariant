namespace error_invariant;
import std;
import .internal.error_invariant_core;

struct InvariantLedger {
    checked:           i64  = 0,
    violations:        i64  = 0,
    first_failed_rule: i64  = -1,
    halted:            bool = false,
}

inline fn invariant_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid rule_id or severity"; }
    if rc == 2 { return "invariant violated"; }
    return "fatal invariant violation";
}

inline fn reset_ledger(led: InvariantLedger&) {
    led.checked = 0;
    led.violations = 0;
    led.first_failed_rule = -1;
    led.halted = false;
}

inline fn is_clean(led: const InvariantLedger&) -> bool {
    return led.violations == 0 && !led.halted;
}

inline fn violation_rate_bps(led: const InvariantLedger&) -> i64 {
    if led.checked <= 0 { return 0; }
    return (led.violations * 10000) / led.checked;
}

inline fn check_invariant(led: InvariantLedger&, rule_id: i64, holding: bool, severity: i64) -> i64 {
    if rule_id < 0 || !error_invariant_core::valid_severity(severity) {
        return 1;
    }
    led.checked += 1;
    if !holding {
        led.violations += 1;
        if led.first_failed_rule < 0 {
            led.first_failed_rule = rule_id;
        }
        if severity == 2 {
            led.halted = true;
            return 3;
        }
        if severity == 1 {
            return 2;
        }
    }
    return 0;
}

inline fn check_range(led: InvariantLedger&, rule_id: i64, val: i64, lo: i64, hi: i64, severity: i64) -> i64 {
    return check_invariant(led, rule_id, val >= lo && val <= hi, severity);
}

inline fn check_non_null(led: InvariantLedger&, rule_id: i64, val: i64, severity: i64) -> i64 {
    return check_invariant(led, rule_id, val != 0, severity);
}
