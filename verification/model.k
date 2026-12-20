import std;
import source_rename from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ni in 0..4 {
        for refs in 0..2 {
            for col_i in 0..2 {
                let nn = if ni == 0 { "bar" } else if ni == 1 { "foo" } else if ni == 2 { "fn" } else { "9x" };
                let col = col_i == 1;
                let valid_n = ni <= 1;
                let noop = ni == 1;
                let exp = valid_n && refs > 0 && (noop || !col);
                let r = source_rename::plan_rename("foo", nn, refs * 3, col);
                let post = if exp {
                    r.rc == 0 && r.noop == noop && r.edit_count == (if noop { 0 } else { 3 })
                } else {
                    r.rc > 0 && r.edit_count == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
