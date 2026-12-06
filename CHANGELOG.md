# Changelog

## 1.0.0 - 2026-12-06

### Breaking

#### matches_join_reply now takes the joined topic (topic:, join_ref:) and only matches replies on that topic, so refs that are unique per channel no longer mis-correlate replies.

### Added

#### The roost facade re-exports the reserved event constants and aliases Frame, Payload, WireData, Direction, EncodeError, DecodeError, and ReplyStatus.
