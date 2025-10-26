///|
/// ZonedDateTime represents a date-time with timezone information
struct ZonedDateTime {
  date_time : LocalDateTime
  zone : ZoneId
} derive(Show,Eq,Hash)

///|
/// Create a new ZonedDateTime
pub fn ZonedDateTime::new(date_time : LocalDateTime, zone : ZoneId) -> ZonedDateTime {
  { date_time, zone }
}

///|
/// Create a ZonedDateTime from components
pub fn ZonedDateTime::of(
  year : Int, 
  month : Int, 
  day : Int, 
  hour : Int, 
  minute : Int, 
  second : Int, 
  zone : ZoneId
) -> ZonedDateTime {
  let date_time = LocalDateTime::of(year, month, day, hour, minute, second)
  { date_time, zone }
}

///|
/// Get the local date-time
pub fn ZonedDateTime::date_time(self : ZonedDateTime) -> LocalDateTime {
  self.date_time
}

///|
/// Get the timezone
pub fn ZonedDateTime::zone(self : ZonedDateTime) -> ZoneId {
  self.zone
}

///|
/// Get the date part
pub fn ZonedDateTime::date(self : ZonedDateTime) -> LocalDate {
  self.date_time.date()
}

///|
/// Get the time part
pub fn ZonedDateTime::time(self : ZonedDateTime) -> LocalTime {
  self.date_time.time()
}

///|
/// Get year
pub fn ZonedDateTime::year(self : ZonedDateTime) -> Int {
  self.date_time.year()
}

///|
/// Get month
pub fn ZonedDateTime::month(self : ZonedDateTime) -> Int {
  self.date_time.month()
}

///|
/// Get day of month
pub fn ZonedDateTime::day(self : ZonedDateTime) -> Int {
  self.date_time.day()
}

///|
/// Get hour
pub fn ZonedDateTime::hour(self : ZonedDateTime) -> Int {
  self.date_time.hour()
}

///|
/// Get minute
pub fn ZonedDateTime::minute(self : ZonedDateTime) -> Int {
  self.date_time.minute()
}

///|
/// Get second
pub fn ZonedDateTime::second(self : ZonedDateTime) -> Int {
  self.date_time.second()
}

///|
/// Get nanosecond
pub fn ZonedDateTime::nano(self : ZonedDateTime) -> Int {
  self.date_time.nano()
}

///|
/// Get current zoned date-time
pub fn ZonedDateTime::now(zone : ZoneId) -> ZonedDateTime {
  let date_time = LocalDateTime::now()
  { date_time, zone }
}

///|
/// Create ZonedDateTime from Instant
pub fn ZonedDateTime::of_instant(instant : Instant, zone : ZoneId) -> ZonedDateTime {
  // Convert instant to UTC LocalDateTime
  let epoch_seconds = instant.to_epoch_second()
  let base_date = LocalDate::new(1970, 1, 1)
  let days = epoch_seconds / 86400L
  let seconds_in_day = epoch_seconds % 86400L
  let hours = seconds_in_day / 3600L
  let remaining_seconds = seconds_in_day % 3600L
  let minutes = remaining_seconds / 60L
  let seconds = remaining_seconds % 60L
  let date = base_date.plus_days(days.to_int())
  let time = LocalTime::new(hours.to_int(), minutes.to_int(), seconds.to_int())
  let utc_date_time = LocalDateTime::new(date, time)
  // Convert UTC LocalDateTime to local time using zone offset
  let local_date_time = zone.utc_to_local(utc_date_time)
  { date_time: local_date_time, zone }
}

///|
/// Convert to Instant
pub fn ZonedDateTime::to_instant(self : ZonedDateTime) -> Instant {
  // Convert local date-time to UTC using zone offset
  let utc_date_time = self.zone.local_to_utc(self.date_time)
  let epoch_seconds = utc_date_time.to_epoch_second()
  Instant::of_epoch_second(epoch_seconds)
}

///|
/// Convert to LocalDateTime in UTC
pub fn ZonedDateTime::to_utc_date_time(self : ZonedDateTime) -> LocalDateTime {
  self.zone.local_to_utc(self.date_time)
}

///|
/// Convert to another timezone
pub fn ZonedDateTime::with_zone_same_instant(self : ZonedDateTime, new_zone : ZoneId) -> ZonedDateTime {
  let instant = self.to_instant()
  ZonedDateTime::of_instant(instant, new_zone)
}

///|
/// Convert to another timezone, keeping same local time
pub fn ZonedDateTime::with_zone_same_local(self : ZonedDateTime, new_zone : ZoneId) -> ZonedDateTime {
  { date_time: self.date_time, zone: new_zone }
}

///|
/// Add years
pub fn ZonedDateTime::plus_years(self : ZonedDateTime, years : Int) -> ZonedDateTime {
  { date_time: self.date_time.plus_years(years), zone: self.zone }
}

///|
/// Add months
pub fn ZonedDateTime::plus_months(self : ZonedDateTime, months : Int) -> ZonedDateTime {
  { date_time: self.date_time.plus_months(months), zone: self.zone }
}

///|
/// Add days
pub fn ZonedDateTime::plus_days(self : ZonedDateTime, days : Int) -> ZonedDateTime {
  { date_time: self.date_time.plus_days(days), zone: self.zone }
}

///|
/// Add hours
pub fn ZonedDateTime::plus_hours(self : ZonedDateTime, hours : Int) -> ZonedDateTime {
  { date_time: self.date_time.plus_hours(hours), zone: self.zone }
}

///|
/// Add minutes
pub fn ZonedDateTime::plus_minutes(self : ZonedDateTime, minutes : Int) -> ZonedDateTime {
  { date_time: self.date_time.plus_minutes(minutes), zone: self.zone }
}

///|
/// Add seconds
pub fn ZonedDateTime::plus_seconds(self : ZonedDateTime, seconds : Int) -> ZonedDateTime {
  { date_time: self.date_time.plus_seconds(seconds), zone: self.zone }
}

///|
/// Add nanoseconds
pub fn ZonedDateTime::plus_nanos(self : ZonedDateTime, nanos : Int) -> ZonedDateTime {
  { date_time: self.date_time.plus_nanos(nanos), zone: self.zone }
}

///|
/// Create a copy with different year
pub fn ZonedDateTime::with_year(self : ZonedDateTime, year : Int) -> ZonedDateTime {
  { date_time: self.date_time.with_year(year), zone: self.zone }
}

///|
/// Create a copy with different month
pub fn ZonedDateTime::with_month(self : ZonedDateTime, month : Int) -> ZonedDateTime {
  { date_time: self.date_time.with_month(month), zone: self.zone }
}

///|
/// Create a copy with different day
pub fn ZonedDateTime::with_day(self : ZonedDateTime, day : Int) -> ZonedDateTime {
  { date_time: self.date_time.with_day(day), zone: self.zone }
}

///|
/// Create a copy with different hour
pub fn ZonedDateTime::with_hour(self : ZonedDateTime, hour : Int) -> ZonedDateTime {
  { date_time: self.date_time.with_hour(hour), zone: self.zone }
}

///|
/// Create a copy with different minute
pub fn ZonedDateTime::with_minute(self : ZonedDateTime, minute : Int) -> ZonedDateTime {
  { date_time: self.date_time.with_minute(minute), zone: self.zone }
}

///|
/// Create a copy with different second
pub fn ZonedDateTime::with_second(self : ZonedDateTime, second : Int) -> ZonedDateTime {
  { date_time: self.date_time.with_second(second), zone: self.zone }
}

///|
/// Create a copy with different nanosecond
pub fn ZonedDateTime::with_nano(self : ZonedDateTime, nano : Int) -> ZonedDateTime {
  { date_time: self.date_time.with_nano(nano), zone: self.zone }
}

///|
/// Check if this zoned date-time is before another zoned date-time
pub fn ZonedDateTime::is_before(self : ZonedDateTime, other : ZonedDateTime) -> Bool {
  let self_instant = self.to_instant()
  let other_instant = other.to_instant()
  self_instant.is_before(other_instant)
}

///|
/// Check if this zoned date-time is after another zoned date-time
pub fn ZonedDateTime::is_after(self : ZonedDateTime, other : ZonedDateTime) -> Bool {
  let self_instant = self.to_instant()
  let other_instant = other.to_instant()
  self_instant.is_after(other_instant)
}

///|
/// Check if this zoned date-time equals another zoned date-time
pub fn ZonedDateTime::equals(self : ZonedDateTime, other : ZonedDateTime) -> Bool {
  let self_instant = self.to_instant()
  let other_instant = other.to_instant()
  self_instant.equals(other_instant)
}

///|
/// Calculate duration between two zoned date-times
pub fn ZonedDateTime::until(self : ZonedDateTime, other : ZonedDateTime) -> Duration {
  let self_instant = self.to_instant()
  let other_instant = other.to_instant()
  self_instant.until(other_instant)
}

///|
/// Format zoned date-time as string (YYYY-MM-DDTHH:MM:SS ZoneID)
pub fn ZonedDateTime::to_string(self : ZonedDateTime) -> String {
  self.date_time.to_string() + " " + self.zone.id()
}

///|
/// Format zoned date-time as string with offset (YYYY-MM-DDTHH:MM:SS±HH:MM)
pub fn ZonedDateTime::to_string_with_offset(self : ZonedDateTime) -> String {
  self.date_time.to_string() + self.zone.offset_string() + "[" + self.zone.id() + "]"
}