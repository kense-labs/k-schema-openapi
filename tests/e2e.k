import std;
import schema_openapi from "..";

fn main() {
    var s = schema_openapi::Spec { .. }; assert(schema_openapi::read_spec("{\"openapi\":\"3.1.0\",\"info\":{\"title\":\"API\",\"version\":\"1\"},\"paths\":{\"/x\":{}}}", s) && s.paths == 1);
    assert(!schema_openapi::read_spec("{}", s) && s.title[..] == "API");
    print("E2E OK");
}
