namespace messaging_pubsub_core;
import std;

inline fn valid_topic(name: const u8[:]) -> bool {
    if name.len == 0 || name.len > 64 { return false; }
    for i in name.len {
        let c = name[i];
        let ok = (c >= 97 && c <= 122) || (c >= 65 && c <= 90) || (c >= 48 && c <= 57) || c == 46 || c == 45 || c == 95;
        if !ok { return false; }
    }
    return true;
}
