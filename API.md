# API Reference (`schema_openapi`)

Namespace: `schema_openapi`

## Types

- `struct Spec { version: u8[..32] = "", title: u8[..255] = "", paths: i64 = 0 }`

## Functions

- `read_spec(s: const u8[:], out: Spec&) -> bool` — Parses an OpenAPI 3.0 / 3.1 JSON document and extracts `openapi` version, `info.title`, and `paths` count.
- `info_version(s: const u8[:], out: u8[..64]&) -> bool` — Extracts `info.version` into `out`.
- `has_path(s: const u8[:], path: const u8[:]) -> bool` — Returns `true` if `paths[path]` is a JSON object.
- `has_operation(s: const u8[:], path: const u8[:], method: const u8[:]) -> bool` — Returns `true` if `paths[path][method]` is a JSON object.
- `schema_count(s: const u8[:]) -> i64` — Returns the number of entries in `components.schemas` (`0` if absent, `-1` on invalid JSON).
