namespace messaging_pubsub;
import std;
import .internal.messaging_pubsub_core;

struct PubSubTopic {
    subscribers: i64  = 0,
    max_payload: i64  = 1024,
    next_seq:    i64  = 1,
    closed:      bool = false,
}

struct PublishReceipt {
    ok:     bool = false,
    rc:     i64  = 0,
    seq:    i64  = 0,
    fanout: i64  = 0,
}

inline fn new_topic(subscribers: i64, max_payload: i64) -> PubSubTopic {
    var s = if subscribers < 0 { 0 } else { subscribers };
    var mp = if max_payload < 1 { 1 } else { max_payload };
    return PubSubTopic { subscribers: s, max_payload: mp, next_seq: 1, closed: false };
}

inline fn pubsub_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_topic_name"; }
    if rc == 2 { return "topic_closed_cannot_publish"; }
    if rc == 3 { return "payload_exceeds_topic_limit"; }
    return "unknown_pubsub_error";
}

inline fn publish(topic: PubSubTopic&, topic_name: const u8[:], payload_len: i64) -> PublishReceipt {
    if !messaging_pubsub_core::valid_topic(topic_name) {
        return PublishReceipt { ok: false, rc: 1, .. };
    }
    if topic.closed {
        return PublishReceipt { ok: false, rc: 2, .. };
    }
    if payload_len < 0 || payload_len > topic.max_payload {
        return PublishReceipt { ok: false, rc: 3, .. };
    }
    let seq = topic.next_seq;
    topic.next_seq += 1;
    return PublishReceipt { ok: true, rc: 0, seq: seq, fanout: topic.subscribers };
}
