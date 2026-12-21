namespace schema_openapi;

import std;
import json;

struct Spec { version: u8[..32] = "", title: u8[..255] = "", paths: i64 = 0 }

inline fn is_valid_openapi_version(version: const u8[:]) -> bool {
    if version.len < 5 || version.len > 32 { return false; }
    if !(version[..4] == "3.0." || version[..4] == "3.1.") { return false; }
    for c in version[4..] { if c < '0' || c > '9' { return false; } }
    return true;
}

inline fn read_spec(s: const u8[:], out: Spec&) -> bool {
    var d: json::Node[>..] = []; var b: u8[>..] = [];
    let root, error = json::parse(s, d, b);
    let version, ok = json::as_string(json::member(root, "openapi"));
    if !ok || !is_valid_openapi_version(version) { return false; }
    let title, good = json::as_string(json::member(json::member(root, "info"), "title"));
    if !good || title.len == 0 || title.len > 255 { return false; }
    let paths = json::member(root, "paths"); guard paths else { return false; }
    match paths.val { Obj o => { out = Spec { version, title, o.count }; return true; }, _ => { return false; } }
}

inline fn info_version(s: const u8[:], out: u8[..64]&) -> bool {
    var d: json::Node[>..] = []; var b: u8[>..] = [];
    let root, error = json::parse(s, d, b);
    let v, ok = json::as_string(json::member(json::member(root, "info"), "version"));
    if !ok || v.len == 0 || v.len > 64 { return false; }
    out = v;
    return true;
}

inline fn has_path(s: const u8[:], path: const u8[:]) -> bool {
    if path.len == 0 { return false; }
    var d: json::Node[>..] = []; var b: u8[>..] = [];
    let root, error = json::parse(s, d, b);
    let item = json::member(json::member(root, "paths"), path);
    guard item else { return false; }
    match item.val { Obj _ => { return true; }, _ => { return false; } }
}

inline fn has_operation(s: const u8[:], path: const u8[:], method: const u8[:]) -> bool {
    if path.len == 0 || method.len == 0 { return false; }
    var d: json::Node[>..] = []; var b: u8[>..] = [];
    let root, error = json::parse(s, d, b);
    let op = json::member(json::member(json::member(root, "paths"), path), method);
    guard op else { return false; }
    match op.val { Obj _ => { return true; }, _ => { return false; } }
}

inline fn schema_count(s: const u8[:]) -> i64 {
    var d: json::Node[>..] = []; var b: u8[>..] = [];
    let root, error = json::parse(s, d, b);
    guard root else { return -1; }
    let schemas = json::member(json::member(root, "components"), "schemas");
    guard schemas else { return 0; }
    match schemas.val { Obj o => { return o.count; }, _ => { return 0; } }
}
