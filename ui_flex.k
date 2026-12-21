namespace ui_flex;
import std;
struct Item { basis: i64 = 0, grow: i64 = 0, enabled: bool = true, }
struct Box { x: i64 = 0, y: i64 = 0, w: i64 = 0, h: i64 = 0, }
struct Layout { cells: Box[64] = [Box { .. }; 64], count: i64 = 0, focus: i64 = -1, dirty: Box = Box { .. }, }
inline fn flex_diagnostic(rc: i64) -> const u8[:] {
    if rc == 1 { return "invalid container"; } if rc == 2 { return "invalid item"; } return "ok";
}
inline fn merge(a: Box, b: Box) -> Box {
    if b.w == 0 || b.h == 0 { return a; } if a.w == 0 || a.h == 0 { return b; }
    let x = min(a.x, b.x); let y = min(a.y, b.y);
    return Box { x: x, y: y, w: max(a.x + a.w, b.x + b.w) - x, h: max(a.y + a.h, b.y + b.h) - y };
}
fn place_flex(area: Box, items: const Item[:], scale: i64, column: bool, mx: i64, my: i64, out: Layout&) -> i64 {
    if area.x < 0 || area.y < 0 || area.w < 0 || area.h < 0 || area.w > 1000000 || area.h > 1000000 || area.x > 1000000 - area.w || area.y > 1000000 - area.h || items.len > 64 || scale < 1 || scale > 8 || out.count < 0 || out.count > 64 { return 1; }
    let span = if column { area.h } else { area.w };
    var total = 0; var weight = 0;
    for i in items.len {
        if items[i].basis < 0 || items[i].basis > 1000000 || items[i].grow < 0 || items[i].grow > 1000000 { return 2; }
        total += items[i].basis * scale; weight += items[i].grow;
    }
    var result = Layout { count: items.len, .. };
    var base = 0; var grow = 0; var start = 0;
    for i in items.len {
        base += items[i].basis * scale; grow += items[i].grow;
        var end = base;
        if total > span { end = span * base / total; } else if weight > 0 { end += (span - total) * grow / weight; }
        var r = area;
        if column { r.y += start; r.h = end - start; } else { r.x += start; r.w = end - start; }
        if items[i].enabled && mx >= r.x && mx < r.x + r.w && my >= r.y && my < r.y + r.h { result.focus = i; }
        result.cells[i] = r; start = end;
    }
    for i in max(result.count, out.count) {
        let a = out.cells[i]; let b = result.cells[i];
        if a.x != b.x || a.y != b.y || a.w != b.w || a.h != b.h || ((out.focus == i) != (result.focus == i)) { result.dirty = merge(merge(result.dirty, a), b); }
    }
    out = result; return 0;
}
