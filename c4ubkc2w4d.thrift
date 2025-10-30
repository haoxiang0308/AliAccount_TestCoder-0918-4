namespace py chat

struct ChatMessage {
  1: required string sender,
  2: required string content,
  3: required i64 timestamp,
  4: optional string recipient,
  5: optional bool is_read = false
}