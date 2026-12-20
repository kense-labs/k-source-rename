import std;
import source_rename from "..";

fn main() {
    let ok = source_rename::plan_rename("foo", "bar", 4, false);
    assert(ok.ok && ok.edit_count == 4 && !ok.noop);

    let col = source_rename::plan_rename("foo", "bar", 4, true);
    assert(!col.ok && col.rc == 2);
    assert(source_rename::rename_diagnostic(col.rc) == "rename_symbol_collision");

    let kw = source_rename::plan_rename("foo", "fn", 2, false);
    assert(!kw.ok && kw.rc == 1);
    print("E2E OK");
}
