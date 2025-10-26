///|
/// Instant represents a point in time (timestamp)
struct Instant {
  seconds : Int64
  nanos : Int
} derive(Show,Eq,Hash)

///|
/// Create a new Instant
pub fn Instant::new(seconds : Int64, nanos : Int) -> Instant {
  { seconds, nanos }
}

///|
/// Get the seconds component
pub fn Instant::seconds(self : Instant) -> Int64 {
  self.seconds
}

///|
/// Get the nanoseconds component (0-999,999,999)
pub fn Instant::nanos(self : Instant) -> Int {
  self.nanos
}

///|
/// Get current instant
pub fn Instant::now() -> Instant {
  {
    seconds: @ffi.epoch_seconds(),
    nanos: @ffi.epoch_nanos().mod(1_000_000_000L).to_int()
  }
}

///|
/// Create an instant from epoch seconds
pub fn Instant::of_epoch_second(seconds : Int64) -> Instant {
  { seconds, nanos: 0 }
}

///|
/// Create an instant from epoch milliseconds
pub fn Instant::of_epoch_milli(millis : Int64) -> Instant {
  let seconds = millis / 1000L
  let nanos = (millis % 1000L) * 1_000_000L
  { seconds, nanos: nanos.to_int() }
}

///|
/// Create an instant from epoch nanoseconds
pub fn Instant::of_epoch_nano(nanos : Int64) -> Instant {
  let seconds = nanos / 1_000_000_000L
  let remaining_nanos = nanos % 1_000_000_000L
  { seconds, nanos: remaining_nanos.to_int() }
}

///|
/// Add seconds to instant
pub fn Instant::plus_seconds(self : Instant, seconds : Int64) -> Instant {
  { seconds: self.seconds + seconds, nanos: self.nanos }
}

///|
/// Add milliseconds to instant
pub fn Instant::plus_millis(self : Instant, millis : Int64) -> Instant {
  let total_millis = self.to_epoch_milli() + millis
  Instant::of_epoch_milli(total_millis)
}

///|
/// Add nanoseconds to instant
pub fn Instant::plus_nanos(self : Instant, nanos : Int64) -> Instant {
  let total_nanos = self.to_epoch_nano() + nanos
  Instant::of_epoch_nano(total_nanos)
}

///|
/// Subtract seconds from instant
pub fn Instant::minus_seconds(self : Instant, seconds : Int64) -> Instant {
  self.plus_seconds(-seconds)
}

///|
/// Subtract milliseconds from instant
pub fn Instant::minus_millis(self : Instant, millis : Int64) -> Instant {
  self.plus_millis(-millis)
}

///|
/// Subtract nanoseconds from instant
pub fn Instant::minus_nanos(self : Instant, nanos : Int64) -> Instant {
  self.plus_nanos(-nanos)
}

///|
/// Convert to epoch seconds
pub fn Instant::to_epoch_second(self : Instant) -> Int64 {
  self.seconds
}

///|
/// Convert to epoch milliseconds
pub fn Instant::to_epoch_milli(self : Instant) -> Int64 {
  self.seconds * 1000L + (self.nanos / 1_000_000).to_int64()
}

///|
/// Convert to epoch nanoseconds
pub fn Instant::to_epoch_nano(self : Instant) -> Int64 {
  self.seconds * 1_000_000_000L + self.nanos.to_int64()
}

///|
/// Calculate duration between two instants
pub fn Instant::until(self : Instant, other : Instant) -> Duration {
  let seconds_diff = other.seconds - self.seconds
  let nanos_diff = other.nanos - self.nanos
  
  let total_seconds = seconds_diff
  let total_nanos = nanos_diff
  
  if total_nanos < 0 {
    Duration::of_seconds_nanos(total_seconds - 1, total_nanos + 1_000_000_000)
  } else {
    Duration::of_seconds_nanos(total_seconds, total_nanos)
  }
}

///|
/// Check if this instant is before another instant
pub fn Instant::is_before(self : Instant, other : Instant) -> Bool {
  if self.seconds != other.seconds {
    self.seconds < other.seconds
  } else {
    self.nanos < other.nanos
  }
}

///|
/// Check if this instant is after another instant
pub fn Instant::is_after(self : Instant, other : Instant) -> Bool {
  if self.seconds != other.seconds {
    self.seconds > other.seconds
  } else {
    self.nanos > other.nanos
  }
}

///|
/// Check if this instant equals another instant
pub fn Instant::equals(self : Instant, other : Instant) -> Bool {
  self.seconds == other.seconds && self.nanos == other.nanos
}

///|
/// Compare two instants
pub fn Instant::compare(self : Instant, other : Instant) -> Int {
  if self.is_before(other) {
    -1
  } else if self.is_after(other) {
    1
  } else {
    0
  }
}

///|
/// Format instant as string (seconds.nanos)
pub fn Instant::to_string(self : Instant) -> String {
  if self.nanos == 0 {
    self.seconds.to_string()
  } else {
    let nano_str = self.nanos.to_string()
    let padded_nano = "0".repeat(9 - nano_str.length()) + nano_str
    self.seconds.to_string() + "." + padded_nano
  }
}