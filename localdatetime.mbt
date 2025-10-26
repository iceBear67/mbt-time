///|
/// LocalDateTime represents a date-time without timezone information
struct LocalDateTime {
  date : LocalDate
  time : LocalTime
} derive(Show,Eq,Hash)

///|
/// Create a new LocalDateTime
pub fn LocalDateTime::new(date : LocalDate, time : LocalTime) -> LocalDateTime {
  { date, time }
}

///|
/// Create a new LocalDateTime from components
pub fn LocalDateTime::of(year : Int, month : Int, day : Int, hour : Int, minute : Int, second : Int) -> LocalDateTime {
  let date = LocalDate::new(year, month, day)
  let time = LocalTime::new(hour, minute, second)
  { date, time }
}

///|
/// Get the date part
pub fn LocalDateTime::date(self : LocalDateTime) -> LocalDate {
  self.date
}

///|
/// Get the time part
pub fn LocalDateTime::time(self : LocalDateTime) -> LocalTime {
  self.time
}

///|
/// Get year
pub fn LocalDateTime::year(self : LocalDateTime) -> Int {
  self.date.year()
}

///|
/// Get month
pub fn LocalDateTime::month(self : LocalDateTime) -> Int {
  self.date.month()
}

///|
/// Get day of month
pub fn LocalDateTime::day(self : LocalDateTime) -> Int {
  self.date.day()
}

///|
/// Get hour
pub fn LocalDateTime::hour(self : LocalDateTime) -> Int {
  self.time.hour()
}

///|
/// Get minute
pub fn LocalDateTime::minute(self : LocalDateTime) -> Int {
  self.time.minute()
}

///|
/// Get second
pub fn LocalDateTime::second(self : LocalDateTime) -> Int {
  self.time.second()
}

///|
/// Get nanosecond
pub fn LocalDateTime::nano(self : LocalDateTime) -> Int {
  self.time.nano()
}

///|
/// Get current date-time
pub fn LocalDateTime::now() -> LocalDateTime {
  let date = LocalDate::now()
  let time = LocalTime::now()
  { date, time }
}

///|
/// Add years
pub fn LocalDateTime::plus_years(self : LocalDateTime, years : Int) -> LocalDateTime {
  { date: self.date.plus_years(years), time: self.time }
}

///|
/// Add months
pub fn LocalDateTime::plus_months(self : LocalDateTime, months : Int) -> LocalDateTime {
  { date: self.date.plus_months(months), time: self.time }
}

///|
/// Add days
pub fn LocalDateTime::plus_days(self : LocalDateTime, days : Int) -> LocalDateTime {
  let total_seconds = days * 24 * 3600
  let hours = total_seconds / 3600
  let remaining_seconds = total_seconds % 3600
  let minutes = remaining_seconds / 60
  let seconds = remaining_seconds % 60
  
  let new_time = self.time.plus_hours(hours).plus_minutes(minutes).plus_seconds(seconds)
  let new_date = self.date.plus_days(days)
  
  // Handle time overflow/underflow
  if new_time.hour() < self.time.hour() && days > 0 {
    { date: new_date.plus_days(1), time: new_time }
  } else if new_time.hour() > self.time.hour() && days < 0 {
    { date: new_date.plus_days(-1), time: new_time }
  } else {
    { date: new_date, time: new_time }
  }
}

///|
/// Add hours
pub fn LocalDateTime::plus_hours(self : LocalDateTime, hours : Int) -> LocalDateTime {
  let days = hours / 24
  let remaining_hours = hours % 24
  let new_time = self.time.plus_hours(remaining_hours)
  let new_date = self.date.plus_days(days)
  
  // Handle hour overflow/underflow
  if new_time.hour() < self.time.hour() && hours > 0 {
    { date: new_date.plus_days(1), time: new_time }
  } else if new_time.hour() > self.time.hour() && hours < 0 {
    { date: new_date.plus_days(-1), time: new_time }
  } else {
    { date: new_date, time: new_time }
  }
}

///|
/// Add minutes
pub fn LocalDateTime::plus_minutes(self : LocalDateTime, minutes : Int) -> LocalDateTime {
  let hours = minutes / 60
  let remaining_minutes = minutes % 60
  let new_time = self.time.plus_minutes(remaining_minutes)
  let new_date_time = self.plus_hours(hours)
  
  // Handle minute overflow/underflow
  if new_time.minute() < self.time.minute() && minutes > 0 {
    { date: new_date_time.date, time: new_time.plus_hours(1) }
  } else if new_time.minute() > self.time.minute() && minutes < 0 {
    { date: new_date_time.date, time: new_time.plus_hours(-1) }
  } else {
    { date: new_date_time.date, time: new_time }
  }
}

///|
/// Add seconds
pub fn LocalDateTime::plus_seconds(self : LocalDateTime, seconds : Int) -> LocalDateTime {
  let total_seconds = self.time.hour() * 3600 + self.time.minute() * 60 + self.time.second() + seconds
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
  let new_time = LocalTime::new(new_hour, new_minute, new_second)
  let new_date = self.date.plus_days(days)
  { date: new_date, time: new_time }
}

///|
/// Add nanoseconds
pub fn LocalDateTime::plus_nanos(self : LocalDateTime, nanos : Int) -> LocalDateTime {
  let seconds = nanos / 1_000_000_000
  let remaining_nanos = nanos % 1_000_000_000
  let new_time = self.time.plus_nanos(remaining_nanos)
  let new_date_time = self.plus_seconds(seconds)
  
  // Handle nanosecond overflow/underflow
  if new_time.nano() < self.time.nano() && nanos > 0 {
    { date: new_date_time.date, time: new_time.plus_seconds(1) }
  } else if new_time.nano() > self.time.nano() && nanos < 0 {
    { date: new_date_time.date, time: new_time.plus_seconds(-1) }
  } else {
    { date: new_date_time.date, time: new_time }
  }
}

///|
/// Create a copy with different year
pub fn LocalDateTime::with_year(self : LocalDateTime, year : Int) -> LocalDateTime {
  { date: self.date.with_year(year), time: self.time }
}

///|
/// Create a copy with different month
pub fn LocalDateTime::with_month(self : LocalDateTime, month : Int) -> LocalDateTime {
  { date: self.date.with_month(month), time: self.time }
}

///|
/// Create a copy with different day
pub fn LocalDateTime::with_day(self : LocalDateTime, day : Int) -> LocalDateTime {
  { date: self.date.with_day(day), time: self.time }
}

///|
/// Create a copy with different hour
pub fn LocalDateTime::with_hour(self : LocalDateTime, hour : Int) -> LocalDateTime {
  { date: self.date, time: self.time.with_hour(hour) }
}

///|
/// Create a copy with different minute
pub fn LocalDateTime::with_minute(self : LocalDateTime, minute : Int) -> LocalDateTime {
  { date: self.date, time: self.time.with_minute(minute) }
}

///|
/// Create a copy with different second
pub fn LocalDateTime::with_second(self : LocalDateTime, second : Int) -> LocalDateTime {
  { date: self.date, time: self.time.with_second(second) }
}

///|
/// Create a copy with different nanosecond
pub fn LocalDateTime::with_nano(self : LocalDateTime, nano : Int) -> LocalDateTime {
  { date: self.date, time: self.time.with_nano(nano) }
}

///|
/// Convert to LocalDate
pub fn LocalDateTime::to_local_date(self : LocalDateTime) -> LocalDate {
  self.date
}

///|
/// Convert to LocalTime
pub fn LocalDateTime::to_local_time(self : LocalDateTime) -> LocalTime {
  self.time
}

///|
/// Check if this date-time is before another date-time
pub fn LocalDateTime::is_before(self : LocalDateTime, other : LocalDateTime) -> Bool {
  if self.date.year() != other.date.year() || self.date.month() != other.date.month() || self.date.day() != other.date.day() {
    self.date.is_before(other.date)
  } else {
    self.time.is_before(other.time)
  }
}

///|
/// Check if this date-time is after another date-time
pub fn LocalDateTime::is_after(self : LocalDateTime, other : LocalDateTime) -> Bool {
  if self.date.year() != other.date.year() || self.date.month() != other.date.month() || self.date.day() != other.date.day() {
    self.date.is_after(other.date)
  } else {
    self.time.is_after(other.time)
  }
}

///|
/// Convert to epoch seconds
pub fn LocalDateTime::to_epoch_second(self : LocalDateTime) -> Int64 {
  let epoch_day = self.date.to_epoch_day()
  let seconds_in_day = self.time.to_second_of_day()
  epoch_day.to_int64() * 86400L + seconds_in_day.to_int64()
}

///|
/// Format date-time as string (YYYY-MM-DDTHH:MM:SS)
pub fn LocalDateTime::to_string(self : LocalDateTime) -> String {
  self.date.to_string() + "T" + self.time.to_string()
}

///|
/// Format date-time as string with nanoseconds (YYYY-MM-DDTHH:MM:SS.nnnnnnnnn)
pub fn LocalDateTime::to_string_with_nano(self : LocalDateTime) -> String {
  self.date.to_string() + "T" + self.time.to_string_with_nano()
}