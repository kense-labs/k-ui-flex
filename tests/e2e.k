import std;
import ui_flex from "..";
fn main() {
    var row = ui_flex::Layout { .. }; var col = ui_flex::Layout { .. };
    var items = [ui_flex::Item { basis: 3, grow: 1, .. }, ui_flex::Item { basis: 2, grow: 3, .. }];
    let area = ui_flex::Box { x: 2, y: 1, w: 7, h: 18 };
    assert(ui_flex::place_flex(area, items[..], 2, false, 6, 2, row) == 0 && row.cells[0].w == 4 && row.cells[1].w == 3 && row.focus == 1 && row.dirty.w == 7);
    assert(ui_flex::place_flex(row.cells[1], items[..], 2, true, 6, 9, col) == 0 && col.cells[0].h == 8 && col.cells[1].h == 10 && col.focus == 1);
    items[1].enabled = false;
    assert(ui_flex::place_flex(row.cells[1], items[..], 2, true, 6, 9, col) == 0 && col.focus == -1 && col.dirty.y == 9 && col.dirty.h == 10);
    items[0].grow = -1;
    assert(ui_flex::flex_diagnostic(ui_flex::place_flex(area, items[..], 2, false, 6, 2, row)) == "invalid item" && row.focus == 1);
    items[0].grow = 1;
    assert(ui_flex::place_flex(ui_flex::Box { .. }, items[..], 2, true, 0, 0, col) == 0 && col.focus == -1 && col.cells[1].h == 0 && row.cells[0].w == 4);
    print("E2E OK");
}
