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
