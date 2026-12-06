//// Phoenix channel wire protocol helpers for Gleam.
////
//// This module is the public protocol facade. It forwards to `roost/frame`
//// for text and binary frame encoding, decoding, heartbeat construction,
//// reply handling, and reserved system-event checks, and re-exports the
//// reserved event constants and protocol types.
////
//// Gleam cannot re-export constructors: import `roost/frame` to build or
//// pattern match frames, payloads, wire data, directions, statuses, and
//// errors, for example `frame.Push(..)` or `frame.ClientToServer`.

import gleam/dynamic.{type Dynamic}
import gleam/json
import roost/frame

/// A normalised Phoenix channel frame. See `roost/frame.Frame`.
pub type Frame(json) =
  frame.Frame(json)

/// A frame payload. See `roost/frame.Payload`.
pub type Payload(json) =
  frame.Payload(json)

/// Encoded text or binary wire data. See `roost/frame.WireData`.
pub type WireData =
  frame.WireData

/// The direction a frame travels over the socket. See
/// `roost/frame.Direction`.
pub type Direction =
  frame.Direction

/// Errors emitted when encoding a frame. See `roost/frame.EncodeError`.
pub type EncodeError =
  frame.EncodeError

/// Errors emitted when decoding wire data. See `roost/frame.DecodeError`.
pub type DecodeError =
  frame.DecodeError

/// Phoenix reply status. See `roost/frame.ReplyStatus`.
pub type ReplyStatus =
  frame.ReplyStatus

/// Phoenix channel join event.
pub const join_event = frame.join_event

/// Phoenix channel leave event.
pub const leave_event = frame.leave_event

/// Phoenix reply event.
pub const reply_event = frame.reply_event

/// Phoenix channel error event.
pub const error_event = frame.error_event

/// Phoenix channel close event.
pub const close_event = frame.close_event

/// Phoenix heartbeat event.
pub const heartbeat_event = frame.heartbeat_event

/// Phoenix heartbeat topic.
pub const heartbeat_topic = frame.heartbeat_topic

/// Encode a Phoenix text or binary frame.
pub fn encode(
  frame frame: Frame(json.Json),
  direction direction: Direction,
) -> Result(WireData, EncodeError) {
  frame.encode(frame, direction:)
}

/// Decode Phoenix text or binary wire data.
pub fn decode(
  data data: WireData,
  direction direction: Direction,
) -> Result(Frame(Dynamic), DecodeError) {
  frame.decode(data, direction:)
}

/// Build a Phoenix heartbeat frame.
pub fn heartbeat(ref: String) -> Frame(json.Json) {
  frame.heartbeat(ref)
}

/// Check whether an event name is a Phoenix-reserved system event.
pub fn is_system_event(event: String) -> Bool {
  frame.is_system_event(event)
}

/// Check whether a frame is the `phx_reply` for the given join.
pub fn matches_join_reply(
  incoming: Frame(a),
  topic topic: String,
  join_ref join_ref: String,
) -> Bool {
  frame.matches_join_reply(incoming, topic:, join_ref:)
}

/// Interpret a Phoenix reply frame's status.
pub fn reply_status(incoming: Frame(Dynamic)) -> Result(Nil, String) {
  frame.reply_status(incoming)
}
