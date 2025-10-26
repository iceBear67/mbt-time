///|
/// Duration represents a time-based amount of time
struct Duration {
  seconds : Int64
  nanos : Int
} derive(Show,Eq,Hash)

///|
/// Create a new Duration
pub fn Duration::new(seconds : Int64, nanos : Int) -> Duration {
  { seconds, nanos }
}

///|
/// Create a zero duration
pub fn Duration::zero() -> Duration {
  { seconds: 0L, nanos: 0 }
}

///|
/// Create a duration from days
pub fn Duration::of_days(days : Int64) -> Duration {
  { seconds: days * 86400L, nanos: 0 }
}

///|
/// Create a duration from hours
pub fn Duration::of_hours(hours : Int64) -> Duration {
  { seconds: hours * 3600L, nanos: 0 }
}

///|
/// Create a duration from minutes
pub fn Duration::of_minutes(minutes : Int64) -> Duration {
  { seconds: minutes * 60L, nanos: 0 }
}

///|
/// Create a duration from seconds
pub fn Duration::of_seconds(seconds : Int64) -> Duration {
  { seconds, nanos: 0 }
}

///|
/// Create a duration from seconds and nanoseconds
pub fn Duration::of_seconds_nanos(seconds : Int64, nanos : Int) -> Duration {
  { seconds, nanos }
}

///|
/// Create a duration from milliseconds
pub fn Duration::of_millis(millis : Int64) -> Duration {
  let seconds = millis / 1000L
  let nanos = (millis % 1000L) * 1_000_000L
  { seconds, nanos: nanos.to_int() }
}

///|
/// Create a duration from nanoseconds
pub fn Duration::of_nanos(nanos : Int64) -> Duration {
  let seconds = nanos / 1_000_000_000L
  let remaining_nanos = nanos % 1_000_000_000L
  { seconds, nanos: remaining_nanos.to_int() }
}

///|
/// Get the seconds component
pub fn Duration::seconds(self : Duration) -> Int64 {
  self.seconds
}

///|
/// Get the nanoseconds component (0-999,999,999)
pub fn Duration::nanos(self : Duration) -> Int {
  self.nanos
}

///|
/// Convert to total days
pub fn Duration::to_days(self : Duration) -> Int64 {
  self.seconds / 86400L
}

///|
/// Convert to total hours
pub fn Duration::to_hours(self : Duration) -> Int64 {
  self.seconds / 3600L
}

///|
/// Convert to total minutes
pub fn Duration::to_minutes(self : Duration) -> Int64 {
  self.seconds / 60L
}

///|
/// Convert to total seconds
pub fn Duration::to_seconds(self : Duration) -> Int64 {
  self.seconds
}

///|
/// Convert to total milliseconds
pub fn Duration::to_millis(self : Duration) -> Int64 {
  self.seconds * 1000L + (self.nanos / 1_000_000).to_int64()
}

///|
/// Convert to total nanoseconds
pub fn Duration::to_nanos(self : Duration) -> Int64 {
  self.seconds * 1_000_000_000L + self.nanos.to_int64()
}

///|
/// Add two durations
pub fn Duration::plus(self : Duration, other : Duration) -> Duration {
  let total_seconds = self.seconds + other.seconds
  let total_nanos = self.nanos + other.nanos
  
  if total_nanos >= 1_000_000_000 {
    Duration::of_seconds_nanos(total_seconds + 1, total_nanos - 1_000_000_000)
  } else {
    Duration::of_seconds_nanos(total_seconds, total_nanos)
  }
}

///|
/// Subtract another duration
pub fn Duration::minus(self : Duration, other : Duration) -> Duration {
  let total_seconds = self.seconds - other.seconds
  let total_nanos = self.nanos - other.nanos
  
  if total_nanos < 0 {
    Duration::of_seconds_nanos(total_seconds - 1, total_nanos + 1_000_000_000)
  } else {
    Duration::of_seconds_nanos(total_seconds, total_nanos)
  }
}

///|
/// Multiply duration by a scalar
pub fn Duration::multiplied_by(self : Duration, multiplicand : Int64) -> Duration {
  let total_nanos = self.to_nanos() * multiplicand
  Duration::of_nanos(total_nanos)
}

///|
/// Divide duration by a scalar
pub fn Duration::divided_by(self : Duration, divisor : Int64) -> Duration {
  if divisor == 0L {
    Duration::zero()
  } else {
    let total_nanos = self.to_nanos() / divisor
    Duration::of_nanos(total_nanos)
  }
}

///|
/// Negate duration
pub fn Duration::negated(self : Duration) -> Duration {
  Duration::of_seconds_nanos(-self.seconds, -self.nanos)
}

///|
/// Check if duration is zero
pub fn Duration::is_zero(self : Duration) -> Bool {
  self.seconds == 0L && self.nanos == 0
}

///|
/// Check if duration is negative
pub fn Duration::is_negative(self : Duration) -> Bool {
  self.seconds < 0L || (self.seconds == 0L && self.nanos < 0)
}

///|
/// Check if duration is positive
pub fn Duration::is_positive(self : Duration) -> Bool {
  self.seconds > 0L || (self.seconds == 0L && self.nanos > 0)
}

///|
/// Get absolute value of duration
pub fn Duration::abs(self : Duration) -> Duration {
  if self.is_negative() {
    self.negated()
  } else {
    self
  }
}

///|
/// Compare two durations
pub fn Duration::compare(self : Duration, other : Duration) -> Int {
  if self.seconds < other.seconds {
    -1
  } else if self.seconds > other.seconds {
    1
  } else if self.nanos < other.nanos {
    -1
  } else if self.nanos > other.nanos {
    1
  } else {
    0
  }
}

///|
/// Check if this duration is less than another duration
pub fn Duration::is_less_than(self : Duration, other : Duration) -> Bool {
  self.compare(other) < 0
}

///|
/// Check if this duration is less than or equal to another duration
pub fn Duration::is_less_than_or_equal_to(self : Duration, other : Duration) -> Bool {
  self.compare(other) <= 0
}

///|
/// Check if this duration is greater than another duration
pub fn Duration::is_greater_than(self : Duration, other : Duration) -> Bool {
  self.compare(other) > 0
}

///|
/// Check if this duration is greater than or equal to another duration
pub fn Duration::is_greater_than_or_equal_to(self : Duration, other : Duration) -> Bool {
  self.compare(other) >= 0
}

///|
/// Check if this duration equals another duration
pub fn Duration::equals(self : Duration, other : Duration) -> Bool {
  self.seconds == other.seconds && self.nanos == other.nanos
}

///|
/// Format duration as string
pub fn Duration::to_string(self : Duration) -> String {
  if self.nanos == 0 {
    self.seconds.to_string() + "s"
  } else {
    let total_millis = self.to_millis()
    total_millis.to_string() + "ms"
  }
}

///|
/// Format duration as human-readable string
pub fn Duration::to_human_readable(self : Duration) -> String {
  let days = self.to_days()
  let hours = (self.to_hours() % 24L)
  let minutes = (self.to_minutes() % 60L)
  let seconds = (self.to_seconds() % 60L)
  let millis = (self.to_millis() % 1000L)
  
  let mut result = ""
  let mut first = true
  
  if days > 0L {
    result = result + days.to_string() + "d"
    first = false
  }
  
  if hours > 0L {
    if !first {
      result = result + " "
    }
    result = result + hours.to_string() + "h"
    first = false
  }
  
  if minutes > 0L {
    if !first {
      result = result + " "
    }
    result = result + minutes.to_string() + "m"
    first = false
  }
  
  if seconds > 0L {
    if !first {
      result = result + " "
    }
    result = result + seconds.to_string() + "s"
    first = false
  }
  
  if millis > 0L {
    if !first {
      result = result + " "
    }
    result = result + millis.to_string() + "ms"
  }
  
  if result == "" {
    "0s"
  } else {
    result
  }
}