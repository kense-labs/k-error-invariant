import std;
import error_invariant from "..";

fn main() {
    var led = error_invariant::InvariantLedger { .. };
    // 01: holding invariant passes; advisory violation logs without error
    assert(error_invariant::check_invariant(led, 1, true, 1) == 0 && led.violations == 0);
    assert(error_invariant::check_invariant(led, 2, false, 0) == 0 && led.violations == 1 && led.first_failed_rule == 2);

    // 02: enforced and fatal violations return distinct error codes
    let rc_enf = error_invariant::check_invariant(led, 3, false, 1);
    assert(rc_enf == 2 && error_invariant::invariant_diagnostic(rc_enf) == "invariant violated");
    let rc_fat = error_invariant::check_invariant(led, 4, false, 2);
    assert(rc_fat == 3 && led.halted && error_invariant::invariant_diagnostic(rc_fat) == "fatal invariant violation");

    // 03: first_failed_rule preserved
    assert(led.first_failed_rule == 2 && led.checked == 4 && led.violations == 3);
    print("E2E OK");
}
