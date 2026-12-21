import std;
import schema_openapi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let versions = ["3.0.3", "3.1.0", "3.2.0", "2.0"]; let tails = ["{}", "[]", "null", "false"];
    for i in 16 {
        var s = schema_openapi::Spec { .. };
        let text = str("{\"openapi\":\"", versions[i / 4], "\",\"info\":{\"title\":\"A\"},\"paths\":", tails[i % 4], "}");
        let ok = schema_openapi::read_spec(text, s);
        law(i, i < 8 && i % 4 == 0, ok, if ok { s.title[..] == "A" && s.version[..] == versions[i / 4] } else { s.title.len == 0 });
    }
    let doc = "{\"openapi\":\"3.1.0\",\"info\":{\"title\":\"API\",\"version\":\"1.2.0\"},\"paths\":{\"/x\":{\"get\":{}}},\"components\":{\"schemas\":{\"A\":{},\"B\":{}}}}";
    var ver: u8[..64] = "";
    let vok = schema_openapi::info_version(doc, ver);
    law(16, true, vok, ver[..] == "1.2.0");
    law(17, true, schema_openapi::has_path(doc, "/x"), !schema_openapi::has_path(doc, "/y"));
    law(18, true, schema_openapi::has_operation(doc, "/x", "get"), !schema_openapi::has_operation(doc, "/x", "post"));
    law(19, true, schema_openapi::schema_count(doc) == 2, schema_openapi::schema_count("{}") == 0);
}
