import std;
import messaging_pubsub from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let names = ["events.v1", ""];
    let szs = [-1, 0, 64, 65];
    for ni in 2 {
        for si in 4 {
            for cl in 2 {
                var t = messaging_pubsub::new_topic(2, 64);
                t.closed = cl == 1;
                let r = messaging_pubsub::publish(t, names[ni], szs[si]);
                let exp = ni == 0 && cl == 0 && szs[si] >= 0 && szs[si] <= 64;
                let post = if exp {
                    r.rc == 0 && r.seq == 1 && r.fanout == 2 && t.next_seq == 2
                } else {
                    r.rc != 0 && r.seq == 0 && t.next_seq == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
