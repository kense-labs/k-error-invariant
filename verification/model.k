import std;
import error_invariant from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for hold in 0..2 {
        for sev in -1..4 {
            for rid in -1..2 {
                var led = error_invariant::InvariantLedger { .. };
                let valid = rid >= 0 && sev >= 0 && sev <= 2;
                let want_ok = valid && (hold == 1 || sev == 0);
                let rc = error_invariant::check_invariant(led, rid, hold == 1, sev);
                var ok = true;
                if !valid {
                    if rc != 1 || led.checked != 0 { ok = false; }
                } else if hold == 1 {
                    if rc != 0 || led.violations != 0 || led.halted { ok = false; }
                } else {
                    if led.violations != 1 || led.first_failed_rule != rid { ok = false; }
                    if sev == 2 && (!led.halted || rc != 3) { ok = false; }
                    if sev == 1 && (led.halted || rc != 2) { ok = false; }
                    if sev == 0 && (led.halted || rc != 0) { ok = false; }
                }
                law(k, want_ok, rc == 0, ok);
                k += 1;
            }
        }
    }
}
