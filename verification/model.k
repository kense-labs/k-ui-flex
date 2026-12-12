import std;
import ui_flex from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for n in 12 { for grow in 4 { for pos in 12 {
        let w = n - 1;
        let items = [ui_flex::Item { basis: 2, grow: grow - 1, .. }, ui_flex::Item { basis: 4, grow: 1, .. }];
        var out = ui_flex::Layout { focus: 9, .. };
        let rc = ui_flex::place_flex(ui_flex::Box { w: w, h: 1, .. }, items[..], 1, false, pos, 0, out);
        let want = w >= 0 && grow > 0; var ok = out.focus == 9;
        if want {
            var first = 0;
            for j in w { if (w < 6 && (j + 1) * 3 <= w) || (w >= 6 && (j - 1) * grow <= (w - 6) * (grow - 1)) { first += 1; } }
            let hit = if pos >= w { -1 } else { if pos < first { 0 } else { 1 } };
            ok = out.cells[0].w == first && out.cells[1].x == first && out.cells[1].w == w - first && out.focus == hit;
        }
        law(k, want, rc == 0, ok); k += 1;
    } } }
}
