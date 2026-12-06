---
layout: ../../layouts/ReferenceLayout.astro
title: "roost"
description: "Phoenix channel wire protocol helpers for Gleam."
referenceModules: [{"name":"roost","href":"/reference/roost/","description":"Phoenix channel wire protocol helpers for Gleam."},{"name":"roost/frame","href":"/reference/roost-frame/","description":"Phoenix channel wire frame encoding and decoding."}]
---

# `roost`

Phoenix channel wire protocol helpers for Gleam.

 This module is the public protocol facade. It forwards to `roost/frame`
 for text and binary frame encoding, decoding, heartbeat construction,
 reply handling, and reserved system-event checks, and re-exports the
 reserved event constants and protocol types.

 Gleam cannot re-export constructors: import `roost/frame` to build or
 pattern match frames, payloads, wire data, directions, statuses, and
 errors, for example `frame.Push(..)` or `frame.ClientToServer`.

## Type aliases

### `DecodeError`

Errors emitted when decoding wire data. See `roost/frame.DecodeError`.

```gleam
pub type DecodeError = frame.DecodeError
```

### `Direction`

The direction a frame travels over the socket. See
 `roost/frame.Direction`.

```gleam
pub type Direction = frame.Direction
```

### `EncodeError`

Errors emitted when encoding a frame. See `roost/frame.EncodeError`.

```gleam
pub type EncodeError = frame.EncodeError
```

### `Frame`

A normalised Phoenix channel frame. See `roost/frame.Frame`.

```gleam
pub type Frame(a) = frame.Frame(a)
```

### `Payload`

A frame payload. See `roost/frame.Payload`.

```gleam
pub type Payload(a) = frame.Payload(a)
```

### `ReplyStatus`

Phoenix reply status. See `roost/frame.ReplyStatus`.

```gleam
pub type ReplyStatus = frame.ReplyStatus
```

### `WireData`

Encoded text or binary wire data. See `roost/frame.WireData`.

```gleam
pub type WireData = frame.WireData
```

## Constants

### `close_event`

Phoenix channel close event.

```gleam
pub const close_event: String
```

### `error_event`

Phoenix channel error event.

```gleam
pub const error_event: String
```

### `heartbeat_event`

Phoenix heartbeat event.

```gleam
pub const heartbeat_event: String
```

### `heartbeat_topic`

Phoenix heartbeat topic.

```gleam
pub const heartbeat_topic: String
```

### `join_event`

Phoenix channel join event.

```gleam
pub const join_event: String
```

### `leave_event`

Phoenix channel leave event.

```gleam
pub const leave_event: String
```

### `reply_event`

Phoenix reply event.

```gleam
pub const reply_event: String
```

## Functions

### `decode`

Decode Phoenix text or binary wire data.

```gleam
pub fn decode(
  data: frame.WireData,
  direction: frame.Direction
) -> Result(frame.Frame(dynamic.Dynamic), frame.DecodeError)
```

### `encode`

Encode a Phoenix text or binary frame.

```gleam
pub fn encode(
  frame: frame.Frame(json.Json),
  direction: frame.Direction
) -> Result(frame.WireData, frame.EncodeError)
```

### `heartbeat`

Build a Phoenix heartbeat frame.

```gleam
pub fn heartbeat(String) -> frame.Frame(json.Json)
```

### `is_system_event`

Check whether an event name is a Phoenix-reserved system event.

```gleam
pub fn is_system_event(String) -> Bool
```

### `matches_join_reply`

Check whether a frame is the `phx_reply` for the given join.

```gleam
pub fn matches_join_reply(
  frame.Frame(a),
  topic: String,
  join_ref: String
) -> Bool
```

### `reply_status`

Interpret a Phoenix reply frame's status.

```gleam
pub fn reply_status(frame.Frame(dynamic.Dynamic)) -> Result(Nil, String)
```
