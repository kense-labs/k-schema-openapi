import std;
import schema_openapi from "..";

fn main() {
    let doc = "{\"openapi\":\"3.1.0\",\"info\":{\"title\":\"API\",\"version\":\"1.2.0\"},\"paths\":{\"/x\":{\"get\":{},\"post\":{}}},\"components\":{\"schemas\":{\"User\":{},\"Order\":{}}}}";
    var s = schema_openapi::Spec { .. };
    assert(schema_openapi::read_spec(doc, s) && s.paths == 1);
    assert(!schema_openapi::read_spec("{}", s) && s.title[..] == "API");

    var ver: u8[..64] = "";
    assert(schema_openapi::info_version(doc, ver) && ver[..] == "1.2.0");
    assert(!schema_openapi::info_version("{\"info\":{}}", ver));

    assert(schema_openapi::has_path(doc, "/x"));
    assert(!schema_openapi::has_path(doc, "/y"));
    assert(schema_openapi::has_operation(doc, "/x", "get"));
    assert(schema_openapi::has_operation(doc, "/x", "post"));
    assert(!schema_openapi::has_operation(doc, "/x", "delete"));
    assert(schema_openapi::schema_count(doc) == 2);
    assert(schema_openapi::schema_count("{\"openapi\":\"3.1.0\"}") == 0);
    assert(schema_openapi::schema_count("{bad") == -1);
    print("E2E OK");
}
