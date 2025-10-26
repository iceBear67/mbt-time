///|
/// LocalTime represents a time without date or timezone information
struct LocalTime {
  hour : Int
  minute : Int
  second : Int
  nano : Int
} derive(Show,Eq,Hash)

///|
/// Create a new LocalTime
pub fn LocalTime::new(hour : Int, minute : Int, second : Int) -> LocalTime {
  { hour, minute, second, nano: 0 }
}

///|
/// Create a new LocalTime with nanoseconds
pub fn LocalTime::new_with_nano(hour : Int, minute : Int, second : Int, nano : Int) -> LocalTime {
  { hour, minute, second, nano }
}

///|
/// Get the hour (0-23)
pub fn LocalTime::hour(self : LocalTime) -> Int {
  self.hour
}

///|
/// Get the minute (0-59)
pub fn LocalTime::minute(self : LocalTime) -> Int {
  self.minute
}

///|
/// Get the second (0-59)
pub fn LocalTime::second(self : LocalTime) -> Int {
  self.second
}

///|
/// Get the nanosecond (0-999,999,999)
pub fn LocalTime::nano(self : LocalTime) -> Int {
  self.nano
}

///|
/// Validate time components
fn is_valid_time(hour : Int, minute : Int, second : Int, nano : Int) -> Bool {
  hour >= 0 && hour < 24 &&
  minute >= 0 && minute < 60 &&
  second >= 0 && second < 60 &&
  nano >= 0 && nano < 1_000_000_000
}

///|
/// Create a validated LocalTime, return None if invalid
pub fn LocalTime::of(hour : Int, minute : Int, second : Int) -> Option[LocalTime] {
  if is_valid_time(hour, minute, second, 0) {
    Some({ hour, minute, second, nano: 0 })
  } else {
    None
  }
}

///|
/// Create a validated LocalTime with nanoseconds, return None if invalid
pub fn LocalTime::of_with_nano(hour : Int, minute : Int, second : Int, nano : Int) -> Option[LocalTime] {
  if is_valid_time(hour, minute, second, nano) {
    Some({ hour, minute, second, nano })
  } else {
    None
  }
}

///|
/// Get current time
pub fn LocalTime::now() -> LocalTime {
  let nanos = @ffi.epoch_nanos()
  let (hour, minute, second ) = @ffi.current_time()
  { hour, minute, second, nano: nanos.mod(1000000000).to_int() }
}

///|
/// Add hours to time
pub fn LocalTime::plus_hours(self : LocalTime, hours : Int) -> LocalTime {
  let total_hours = self.hour + hours
  let new_hour = total_hours % 24
  // let days = total_hours / 24
  
  if new_hour < 0 {
    { hour: new_hour + 24, minute: self.minute, second: self.second, nano: self.nano }
  } else {
    { hour: new_hour, minute: self.minute, second: self.second, nano: self.nano }
  }
}

///|
/// Add minutes to time
pub fn LocalTime::plus_minutes(self : LocalTime, minutes : Int) -> LocalTime {
  let total_minutes = self.hour * 60 + self.minute + minutes
  let new_hour = (total_minutes / 60) % 24
  let new_minute = total_minutes % 60
  
  if new_hour < 0 {
    { hour: new_hour + 24, minute: new_minute, second: self.second, nano: self.nano }
  } else {
    { hour: new_hour, minute: new_minute, second: self.second, nano: self.nano }
  }
}

///|
/// Add seconds to time
pub fn LocalTime::plus_seconds(self : LocalTime, seconds : Int) -> LocalTime {
  let total_seconds = self.hour * 3600 + self.minute * 60 + self.second + seconds
  let mut days = total_seconds / 86400
  let mut secs_in_day = total_seconds % 86400
  if secs_in_day < 0 {
    secs_in_day += 86400
    days -= 1
  }
  let new_hour = secs_in_day / 3600
  let remaining_seconds = secs_in_day % 3600
  let new_minute = remaining_seconds / 60
  let new_second = remaining_seconds % 60
  { hour: new_hour, minute: new_minute, second: new_second, nano: self.nano }
}

///|
/// Add nanoseconds to time
pub fn LocalTime::plus_nanos(self : LocalTime, nanos : Int) -> LocalTime {
  let total_nanos = self.nano + nanos
  let extra_seconds = total_nanos / 1_000_000_000
  let new_nano = total_nanos % 1_000_000_000
  
  if total_nanos < 0 {
    let extra_seconds = (total_nanos / 1_000_000_000) - 1
    let new_nano = total_nanos % 1_000_000_000 + 1_000_000_000
    self.plus_seconds(extra_seconds).with_nano(new_nano)
  } else {
    self.plus_seconds(extra_seconds).with_nano(new_nano)
  }
}

///|
/// Create a copy with different hour
pub fn LocalTime::with_hour(self : LocalTime, hour : Int) -> LocalTime {
  { hour, minute: self.minute, second: self.second, nano: self.nano }
}

///|
/// Create a copy with different minute
pub fn LocalTime::with_minute(self : LocalTime, minute : Int) -> LocalTime {
  { hour: self.hour, minute, second: self.second, nano: self.nano }
}

///|
/// Create a copy with different second
pub fn LocalTime::with_second(self : LocalTime, second : Int) -> LocalTime {
  { hour: self.hour, minute: self.minute, second, nano: self.nano }
}

///|
/// Create a copy with different nanosecond
pub fn LocalTime::with_nano(self : LocalTime, nano : Int) -> LocalTime {
  { hour: self.hour, minute: self.minute, second: self.second, nano }
}

///|
/// Convert to total seconds since midnight
pub fn LocalTime::to_second_of_day(self : LocalTime) -> Int {
  self.hour * 3600 + self.minute * 60 + self.second
}

///|
/// Convert to total nanoseconds since midnight
pub fn LocalTime::to_nano_of_day(self : LocalTime) -> Int64 {
  let seconds = self.to_second_of_day()
  seconds.to_int64() * 1_000_000_000L + self.nano.to_int64()
}

///|
/// Check if this time is before another time
pub fn LocalTime::is_before(self : LocalTime, other : LocalTime) -> Bool {
  if self.hour != other.hour {
    self.hour < other.hour
  } else if self.minute != other.minute {
    self.minute < other.minute
  } else if self.second != other.second {
    self.second < other.second
  } else {
    self.nano < other.nano
  }
}

///|
/// Check if this time is after another time
pub fn LocalTime::is_after(self : LocalTime, other : LocalTime) -> Bool {
  if self.hour != other.hour {
    self.hour > other.hour
  } else if self.minute != other.minute {
    self.minute > other.minute
  } else if self.second != other.second {
    self.second > other.second
  } else {
    self.nano > other.nano
  }
}

///|
/// Format time as string (HH:MM:SS)
pub fn LocalTime::to_string(self : LocalTime) -> String {
  let hour_str = if self.hour < 10 { "0" + self.hour.to_string() } else { self.hour.to_string() }
  let minute_str = if self.minute < 10 { "0" + self.minute.to_string() } else { self.minute.to_string() }
  let second_str = if self.second < 10 { "0" + self.second.to_string() } else { self.second.to_string() }
  hour_str + ":" + minute_str + ":" + second_str
}

///|
/// Format time as string with nanoseconds (HH:MM:SS.nnnnnnnnn)
pub fn LocalTime::to_string_with_nano(self : LocalTime) -> String {
  let base = self.to_string()
  if self.nano == 0 {
    base
  } else {
    let nano_str = self.nano.to_string()
    let padding = "000000000"
    let pad_length = 9 - nano_str.length()
    let padded_nano = (try? padding[:pad_length]).unwrap() + nano_str
    base + "." + padded_nano.to_string()
  }
}