import std;
import vcs_merge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for b in 0..3 {
        for o in 0..3 {
            for t in 0..3 {
                let conflict = o != t && o != b && t != b;
                let exp = !conflict;
                let want_m = if o == t { o } else if o == b { t } else if t == b { o } else { b };
                let r = vcs_merge::merge_text(b, o, t);
                let post = r.conflict == conflict && r.merged == want_m && (if exp { r.rc == 0 } else { r.rc == 1 });
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
