import std;
import vcs_merge from "..";

fn main() {
    assert(vcs_merge::merge_text(1, 1, 2).merged == 2);
    assert(vcs_merge::merge_text(1, 3, 1).merged == 3);
    assert(vcs_merge::merge_text(1, 2, 2).merged == 2);

    let c = vcs_merge::merge_text(1, 2, 3);
    assert(!c.ok && c.rc == 1 && c.conflict);
    assert(vcs_merge::merge_diagnostic(c.rc) == "three_way_merge_conflict");
    assert(vcs_merge::merge_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
