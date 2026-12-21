namespace source_rename_core;

import std;

inline fn valid_new_ident(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 32 { return false; }
    if s == "fn" || s == "let" || s == "var" || s == "return" || s == "if" { return false; }
    let b0 = s[0];
    if !((b0 >= 97 && b0 <= 122) || (b0 >= 65 && b0 <= 90) || b0 == 95) { return false; }
    for i in 1..s.len {
        let b = s[i];
        let ok = (b >= 97 && b <= 122) || (b >= 65 && b <= 90) || (b >= 48 && b <= 57) || b == 95;
        if !ok { return false; }
    }
    return true;
}
