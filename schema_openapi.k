namespace schema_openapi;

import std;
import json;

struct Spec { version: u8[..32] = "", title: u8[..255] = "", paths: i64 = 0 }
inline fn read_spec(s: const u8[:], out: Spec&) -> bool {
    var d: json::Node[>..] = []; var b: u8[>..] = []; let root, error = json::parse(s, d, b);
    let version, ok = json::as_string(json::member(root, "openapi"));
    if !ok || version.len < 5 || version.len > 32 || !(version[..4] == "3.0." || version[..4] == "3.1.") { return false; }
    for c in version[4..] { if c < '0' || c > '9' { return false; } }
    let title, good = json::as_string(json::member(json::member(root, "info"), "title"));
    if !good || title.len == 0 || title.len > 255 { return false; }
    let paths = json::member(root, "paths"); guard paths else { return false; }
    match paths.val { Obj o => { out = Spec { version, title, o.count }; return true; }, _ => { return false; } }
}
