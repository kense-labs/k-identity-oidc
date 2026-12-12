import std;
import identity_oidc from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { let text = str("{\"issuer\":\"https://h", i / 8, "\",\"jwks_uri\":\"https://k\"}"); let host = str("https://h", i % 8);
        var out: u8[>..] = []; let ok = identity_oidc::metadata(text, host, out); law(i, i / 8 == i % 8, ok, if ok { out[..] == "https://k" } else { out.len == 0 }); }
}
