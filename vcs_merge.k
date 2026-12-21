namespace vcs_merge;

import std;
import .internal.vcs_merge_core;

struct MergeResult {
    ok:       bool = false,
    rc:       i64  = 0,
    conflict: bool = false,
    merged:   i64  = 0,
}

inline fn merge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "three_way_merge_conflict"; }
    return "unknown_error";
}

inline fn merge_text(base: i64, ours: i64, theirs: i64) -> MergeResult {
    if ours == theirs { return MergeResult { ok: true, rc: 0, conflict: false, merged: ours }; }
    if vcs_merge_core::unchanged_from(ours, base) {
        return MergeResult { ok: true, rc: 0, conflict: false, merged: theirs };
    }
    if vcs_merge_core::unchanged_from(theirs, base) {
        return MergeResult { ok: true, rc: 0, conflict: false, merged: ours };
    }
    return MergeResult { ok: false, rc: 1, conflict: true, merged: base };
}
