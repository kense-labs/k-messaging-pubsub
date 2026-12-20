import std;
import messaging_pubsub from "..";

fn main() {
    // 01: publish 3 messages sequentially advancing seq
    var t = messaging_pubsub::new_topic(3, 64);
    let r1 = messaging_pubsub::publish(t, "orders.created", 32);
    let r2 = messaging_pubsub::publish(t, "orders.created", 64);
    let r3 = messaging_pubsub::publish(t, "orders.created", 0);
    assert(r1.ok && r1.seq == 1 && r1.fanout == 3);
    assert(r2.ok && r2.seq == 2 && r3.ok && r3.seq == 3);

    // 02: diagnostics for oversized payload, bad topic name, closed topic
    let e1 = messaging_pubsub::publish(t, "orders.created", 65);
    assert(!e1.ok && e1.rc == 3 && messaging_pubsub::pubsub_diagnostic(e1.rc) == "payload_exceeds_topic_limit");
    let e2 = messaging_pubsub::publish(t, "bad topic!", 10);
    assert(!e2.ok && e2.rc == 1 && messaging_pubsub::pubsub_diagnostic(e2.rc) == "invalid_topic_name");
    t.closed = true;
    let e3 = messaging_pubsub::publish(t, "orders.created", 10);
    assert(!e3.ok && e3.rc == 2 && messaging_pubsub::pubsub_diagnostic(e3.rc) == "topic_closed_cannot_publish");
    assert(t.next_seq == 4);

    // 03: zero-subscriber topic still accepts publish with fanout=0
    var t0 = messaging_pubsub::new_topic(0, 64);
    let r0 = messaging_pubsub::publish(t0, "audit.log", 8);
    assert(r0.ok && r0.fanout == 0 && r0.seq == 1);
    // diagnostic coverage
    assert(messaging_pubsub::pubsub_diagnostic(0) == "ok");
    assert(messaging_pubsub::pubsub_diagnostic(1) == "invalid_topic_name");
    assert(messaging_pubsub::pubsub_diagnostic(2) == "topic_closed_cannot_publish");
    assert(messaging_pubsub::pubsub_diagnostic(3) == "payload_exceeds_topic_limit");
    assert(messaging_pubsub::pubsub_diagnostic(99) == "unknown_pubsub_error");
    assert(messaging_pubsub::pubsub_diagnostic(-1) == "unknown_pubsub_error");
    print("E2E OK");
}
