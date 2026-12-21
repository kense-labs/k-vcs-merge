namespace vcs_merge_core;

import std;

inline fn unchanged_from(side: i64, base: i64) -> bool {
    return side == base;
}
