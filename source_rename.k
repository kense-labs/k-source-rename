namespace source_rename;

import std;
import .internal.source_rename_core;

struct RenamePlan {
    ok:         bool = false,
    rc:         i64  = 0,
    edit_count: i64  = 0,
    noop:       bool = false,
}

inline fn rename_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_target_identifier"; }
    if rc == 2 { return "rename_symbol_collision"; }
    if rc == 3 { return "no_references_to_rename"; }
    return "unknown_error";
}

inline fn plan_rename(old_name: const u8[:], new_name: const u8[:], refs: i64, conflict_exists: bool) -> RenamePlan {
    if !source_rename_core::valid_new_ident(old_name) || !source_rename_core::valid_new_ident(new_name) {
        return RenamePlan { ok: false, rc: 1, .. };
    }
    if refs <= 0 {
        return RenamePlan { ok: false, rc: 3, .. };
    }
    if old_name == new_name {
        return RenamePlan { ok: true, rc: 0, edit_count: 0, noop: true };
    }
    if conflict_exists {
        return RenamePlan { ok: false, rc: 2, .. };
    }
    return RenamePlan { ok: true, rc: 0, edit_count: refs, noop: false };
}
