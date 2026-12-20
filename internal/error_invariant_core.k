namespace error_invariant_core;
import std;

fn valid_severity(sev: i64) -> bool {
    return sev >= 0 && sev <= 2;
}
