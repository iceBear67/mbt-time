///|
/// DateTimeFormatter provides formatting and parsing capabilities for dates and times
struct DateTimeFormatter {
  pattern : String
} derive(Show,Eq,Hash)

///|
/// Create a new DateTimeFormatter
pub fn DateTimeFormatter::new(pattern : String) -> DateTimeFormatter {
  { pattern, }
}

///|
/// Common format patterns

///|
/// ISO_LOCAL_DATE pattern (YYYY-MM-DD)
pub fn DateTimeFormatter::iso_local_date() -> DateTimeFormatter {
  { pattern: "yyyy-MM-dd" }
}

///|
/// ISO_LOCAL_TIME pattern (HH:MM:SS)
pub fn DateTimeFormatter::iso_local_time() -> DateTimeFormatter {
  { pattern: "HH:mm:ss" }
}

///|
/// ISO_LOCAL_DATE_TIME pattern (YYYY-MM-DDTHH:MM:SS)
pub fn DateTimeFormatter::iso_local_date_time() -> DateTimeFormatter {
  { pattern: "yyyy-MM-ddTHH:mm:ss" }
}

///|
/// ISO_INSTANT pattern (YYYY-MM-DDTHH:MM:SSZ)
pub fn DateTimeFormatter::iso_instant() -> DateTimeFormatter {
  { pattern: "yyyy-MM-dd'T'HH:mm:ss'Z'" }
}

///|
/// ISO_ZONED_DATE_TIME pattern (YYYY-MM-DDTHH:MM:SS±HH:MM)
pub fn DateTimeFormatter::iso_zoned_date_time() -> DateTimeFormatter {
  { pattern: "yyyy-MM-dd'T'HH:mm:ssXXX" }
}

///|
/// BASIC_ISO_DATE pattern (YYYYMMDD)
pub fn DateTimeFormatter::basic_iso_date() -> DateTimeFormatter {
  { pattern: "yyyyMMdd" }
}

///|
/// RFC_1123_DATE_TIME pattern (EEE, dd MMM yyyy HH:mm:ss z)
pub fn DateTimeFormatter::rfc_1123_date_time() -> DateTimeFormatter {
  { pattern: "EEE, dd MMM yyyy HH:mm:ss z" }
}

///|
/// Format a LocalDate using the pattern
pub fn DateTimeFormatter::format_local_date(
  self : DateTimeFormatter,
  date : LocalDate,
) -> String {
  let pattern = self.pattern
  let mut result = pattern

  // Replace year patterns
  result = result.replace(old="yyyy", new=date.year().to_string())
  result = result.replace(old="yy", new=(date.year() % 100).to_string())

  // Replace month patterns - order matters! Longer patterns first
  let month = date.month()

  // Replace month name patterns first (longer patterns)
  let month_names = [
    "January", "February", "March", "April", "May", "June", "July", "August", "September",
    "October", "November", "December",
  ]
  let month_abbr = [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov",
    "Dec",
  ]
  if month >= 1 && month <= 12 {
    result = result.replace(old="MMMM", new=month_names[month - 1])
    result = result.replace(old="MMM", new=month_abbr[month - 1])
  }

  // Replace numeric month patterns (shorter patterns)
  result = result.replace(
    old="MM",
    new=if month < 10 { "0" + month.to_string() } else { month.to_string() },
  )
  result = result.replace(old="M", new=month.to_string())

  // Replace day patterns
  let day = date.day()
  result = result.replace(
    old="dd",
    new=if day < 10 { "0" + day.to_string() } else { day.to_string() },
  )
  result = result.replace(old="d", new=day.to_string())
  result
}

///|
/// Format a LocalTime using the pattern
pub fn DateTimeFormatter::format_local_time(
  self : DateTimeFormatter,
  time : LocalTime,
) -> String {
  let pattern = self.pattern
  let mut result = pattern

  // Replace hour patterns (24-hour format)
  let hour = time.hour()
  result = result.replace(
    old="HH",
    new=if hour < 10 { "0" + hour.to_string() } else { hour.to_string() },
  )
  result = result.replace(old="H", new=hour.to_string())

  // Replace hour patterns (12-hour format)
  let hour_12 = if hour == 0 {
    12
  } else if hour > 12 {
    hour - 12
  } else {
    hour
  }
  result = result.replace(
    old="hh",
    new=if hour_12 < 10 {
      "0" + hour_12.to_string()
    } else {
      hour_12.to_string()
    },
  )
  result = result.replace(old="h", new=hour_12.to_string())

  // Replace AM/PM
  let am_pm = if hour < 12 { "AM" } else { "PM" }
  result = result.replace(old="a", new=am_pm)

  // Replace minute patterns
  let minute = time.minute()
  result = result.replace(
    old="mm",
    new=if minute < 10 { "0" + minute.to_string() } else { minute.to_string() },
  )
  result = result.replace(old="m", new=minute.to_string())

  // Replace second patterns
  let second = time.second()
  result = result.replace(
    old="ss",
    new=if second < 10 { "0" + second.to_string() } else { second.to_string() },
  )
  result = result.replace(old="s", new=second.to_string())

  // Replace nanosecond patterns
  let nano = time.nano()
  let nano_str = nano.to_string()
  let padded_nano = "0".repeat(9 - nano_str.length()) + nano_str
  result = result.replace(old="nnnnnnnnn", new=padded_nano)
  result = result.replace(old="nnn", new=(nano / 1_000_000).to_string())
  result
}

///|
/// Format a LocalDateTime using the pattern
pub fn DateTimeFormatter::format_local_date_time(
  self : DateTimeFormatter,
  date_time : LocalDateTime,
) -> String {
  let pattern = self.pattern
  let mut result = pattern

  // Format date part
  let date = date_time.date()
  result = result.replace(old="yyyy", new=date.year().to_string())
  result = result.replace(
    old="MM",
    new=if date.month() < 10 {
      "0" + date.month().to_string()
    } else {
      date.month().to_string()
    },
  )
  result = result.replace(
    old="dd",
    new=if date.day() < 10 {
      "0" + date.day().to_string()
    } else {
      date.day().to_string()
    },
  )

  // Format time part
  let time = date_time.time()
  result = result.replace(
    old="HH",
    new=if time.hour() < 10 {
      "0" + time.hour().to_string()
    } else {
      time.hour().to_string()
    },
  )
  result = result.replace(
    old="mm",
    new=if time.minute() < 10 {
      "0" + time.minute().to_string()
    } else {
      time.minute().to_string()
    },
  )
  result = result.replace(
    old="ss",
    new=if time.second() < 10 {
      "0" + time.second().to_string()
    } else {
      time.second().to_string()
    },
  )
  result
}

///|
/// Format a ZonedDateTime using the pattern
pub fn DateTimeFormatter::format_zoned_date_time(
  self : DateTimeFormatter,
  zoned_date_time : ZonedDateTime,
) -> String {
  let pattern = self.pattern
  let mut result = pattern

  // Format date-time part
  let date_time = zoned_date_time.date_time()
  result = self.format_local_date_time(date_time)

  // Replace timezone patterns
  let zone = zoned_date_time.zone()
  result = result.replace(old="z", new=zone.id())
  result = result.replace(old="Z", new="Z")
  result = result.replace(old="XXX", new=zone.offset_string())
  result = result.replace(old="X", new=zone.offset_string())
  result
}

///|
/// Parse a LocalDate from string using the pattern (simplified implementation)
pub fn DateTimeFormatter::parse_local_date(
  self : DateTimeFormatter,
  input : String,
) -> LocalDate raise {
  // Simplified parser - only handles ISO format for now
  guard self.pattern == "yyyy-MM-dd" else {
    raise fail("only yyyy-MM-dd is supported rn")
  }
  let parts = input.split("-")
  let parts_vec = parts.to_array()
  guard parts_vec.length() == 3 else {
    raise fail("only yyyy-MM-dd is supported right now")
  }
  let year_str = parts_vec[0].to_string()
  let month_str = parts_vec[1].to_string()
  let day_str = parts_vec[2].to_string()
  let year = @strconv.parse_int(year_str)
  let month = @strconv.parse_int(month_str)
  let day = @strconv.parse_int(day_str)
  LocalDate::new(year, month, day)
}

///|
/// Parse a LocalTime from string using the pattern (simplified implementation)
pub fn DateTimeFormatter::parse_local_time(
  self : DateTimeFormatter,
  input : String,
) -> LocalTime raise {
  // Simplified parser - only handles ISO format for now
  guard self.pattern == "HH:mm:ss"
  let parts = input.split(":")
  let parts_vec = parts.to_array()
  guard parts_vec.length() == 3
  let hour_str = parts_vec[0].to_string()
  let minute_str = parts_vec[1].to_string()
  let second_str = parts_vec[2].to_string()
  let hour = @strconv.parse_int(hour_str)
  let minute = @strconv.parse_int(minute_str)
  let second = @strconv.parse_int(second_str)
  LocalTime::new(hour, minute, second)
}

///|
/// Parse a LocalDateTime from string using the pattern (simplified implementation)
pub fn DateTimeFormatter::parse_local_date_time(
  self : DateTimeFormatter,
  input : String,
) -> LocalDateTime raise {
  // Simplified parser - only handles ISO format for now
  guard self.pattern == "yyyy-MM-ddTHH:mm:ss"
  let parts = input.split("T")
  let parts_vec = parts.to_array()
  guard parts_vec.length() == 2
  let date_part = parts_vec[0].to_string()
  let time_part = parts_vec[1].to_string()
  let date_formatter = DateTimeFormatter::iso_local_date()
  let time_formatter = DateTimeFormatter::iso_local_time()
  let date = date_formatter.parse_local_date(date_part)
  let time = time_formatter.parse_local_time(time_part)
  LocalDateTime::new(date, time)
}

///|
/// Get the pattern string
pub fn DateTimeFormatter::pattern(self : DateTimeFormatter) -> String {
  self.pattern
}

///|
/// Format Instant as string (simplified implementation)
pub fn DateTimeFormatter::format_instant(
  self : DateTimeFormatter,
  instant : Instant,
) -> String {
  // Create a UTC ZonedDateTime from instant
  let utc_zone = ZoneId::utc()
  let zoned_date_time = ZonedDateTime::of_instant(instant, utc_zone)
  self.format_zoned_date_time(zoned_date_time)
}
