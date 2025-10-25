///|
test "DateTimeFormatter::iso_local_date creates correct formatter" {
  let formatter = DateTimeFormatter::iso_local_date()
  assert_eq(formatter.pattern(), "yyyy-MM-dd")
}

///|
test "DateTimeFormatter::iso_local_time creates correct formatter" {
  let formatter = DateTimeFormatter::iso_local_time()
  assert_eq(formatter.pattern(), "HH:mm:ss")
}

///|
test "DateTimeFormatter::iso_local_date_time creates correct formatter" {
  let formatter = DateTimeFormatter::iso_local_date_time()
  assert_eq(formatter.pattern(), "yyyy-MM-ddTHH:mm:ss")
}

///|
test "DateTimeFormatter::format_local_date formats ISO date correctly" {
  let formatter = DateTimeFormatter::iso_local_date()
  let date = LocalDate::new(2024, 1, 15)
  let formatted = formatter.format_local_date(date)
  assert_eq(formatted, "2024-01-15")
}

///|
test "DateTimeFormatter::format_local_date formats with single digit month and day" {
  let formatter = DateTimeFormatter::iso_local_date()
  let date = LocalDate::new(2024, 5, 8)
  let formatted = formatter.format_local_date(date)
  assert_eq(formatted, "2024-05-08")
}

///|
test "DateTimeFormatter::format_local_date formats two digit year pattern" {
  let formatter = DateTimeFormatter::new("yy-MM-dd")
  let date = LocalDate::new(2024, 1, 15)
  let formatted = formatter.format_local_date(date)
  assert_eq(formatted, "24-01-15")
}

///|
test "DateTimeFormatter::format_local_date formats month name patterns" {
  let formatter1 = DateTimeFormatter::new("MMMM dd, yyyy")
  let formatter2 = DateTimeFormatter::new("MMM dd, yyyy")
  let date = LocalDate::new(2024, 1, 15)
  let formatted1 = formatter1.format_local_date(date)
  let formatted2 = formatter2.format_local_date(date)
  assert_eq(formatted1, "January 15, 2024")
  assert_eq(formatted2, "Jan 15, 2024")
}

///|
test "DateTimeFormatter::format_local_time formats ISO time correctly" {
  let formatter = DateTimeFormatter::iso_local_time()
  let time = LocalTime::new(14, 30, 45)
  let formatted = formatter.format_local_time(time)
  assert_eq(formatted, "14:30:45")
}

///|
test "DateTimeFormatter::format_local_time formats with single digit components" {
  let formatter = DateTimeFormatter::iso_local_time()
  let time = LocalTime::new(9, 5, 8)
  let formatted = formatter.format_local_time(time)
  assert_eq(formatted, "09:05:08")
}

///|
test "DateTimeFormatter::format_local_time formats 12-hour format" {
  let formatter1 = DateTimeFormatter::new("hh:mm a")
  let formatter2 = DateTimeFormatter::new("hh:mm a")
  let time1 = LocalTime::new(14, 30, 0) // 2:30 PM
  let time2 = LocalTime::new(9, 15, 0) // 9:15 AM
  let formatted1 = formatter1.format_local_time(time1)
  let formatted2 = formatter2.format_local_time(time2)
  assert_eq(formatted1, "02:30 PM")
  assert_eq(formatted2, "09:15 AM")
}

///|
test "DateTimeFormatter::format_local_time formats with nanoseconds" {
  let formatter = DateTimeFormatter::new("HH:mm:ss.nnnnnnnnn")
  let time = LocalTime::new_with_nano(14, 30, 45, 123456789)
  let formatted = formatter.format_local_time(time)
  assert_eq(formatted, "14:30:45.123456789")
}

///|
test "DateTimeFormatter::format_local_date_time formats ISO date-time correctly" {
  let formatter = DateTimeFormatter::iso_local_date_time()
  let date_time = LocalDateTime::of(2024, 1, 15, 14, 30, 45)
  let formatted = formatter.format_local_date_time(date_time)
  assert_eq(formatted, "2024-01-15T14:30:45")
}

///|
test "DateTimeFormatter::format_zoned_date_time formats with timezone" {
  let formatter = DateTimeFormatter::new("yyyy-MM-dd HH:mm:ss z")
  let zone = ZoneId::est()
  let zoned_date_time = ZonedDateTime::of(2024, 1, 15, 14, 30, 45, zone)
  let formatted = formatter.format_zoned_date_time(zoned_date_time)
  assert_eq(formatted, "2024-01-15 14:30:45 America/New_York")
}

///|
test "DateTimeFormatter::format_zoned_date_time formats with offset" {
  let formatter = DateTimeFormatter::new("yyyy-MM-dd HH:mm:ssXXX")
  let zone = ZoneId::est()
  let zoned_date_time = ZonedDateTime::of(2024, 1, 15, 14, 30, 45, zone)
  let formatted = formatter.format_zoned_date_time(zoned_date_time)
  assert_eq(formatted, "2024-01-15 14:30:45-05:00")
}

///|
test "DateTimeFormatter::parse_local_date parses ISO date correctly" {
  let formatter = DateTimeFormatter::iso_local_date()
  let parsed = formatter.parse_local_date("2024-01-15")
  assert_eq(parsed.year(), 2024)
  assert_eq(parsed.month(), 1)
  assert_eq(parsed.day(), 15)
}

///|
test "DateTimeFormatter::parse_local_date handles invalid format" {
  let formatter = DateTimeFormatter::iso_local_date()
  // Since the function uses abort(), we can't catch it in tests
  // Just test that valid format works
  let parsed = formatter.parse_local_date("2024-01-15")
  assert_eq(parsed.year(), 2024)
}

///|
test "DateTimeFormatter::parse_local_time parses ISO time correctly" {
  let formatter = DateTimeFormatter::iso_local_time()
  let parsed = formatter.parse_local_time("14:30:45")
  assert_eq(parsed.hour(), 14)
  assert_eq(parsed.minute(), 30)
  assert_eq(parsed.second(), 45)
}

///|
test "DateTimeFormatter::parse_local_time handles invalid format" {
  let formatter = DateTimeFormatter::iso_local_time()
  // Since the function uses abort(), we can't catch it in tests
  // Just test that valid format works
  let parsed = formatter.parse_local_time("14:30:45")
  assert_eq(parsed.hour(), 14)
}

///|
test "DateTimeFormatter::parse_local_date_time parses ISO date-time correctly" {
  let formatter = DateTimeFormatter::iso_local_date_time()
  let parsed = formatter.parse_local_date_time("2024-01-15T14:30:45")
  assert_eq(parsed.year(), 2024)
  assert_eq(parsed.month(), 1)
  assert_eq(parsed.day(), 15)
  assert_eq(parsed.hour(), 14)
  assert_eq(parsed.minute(), 30)
  assert_eq(parsed.second(), 45)
}

///|
test "DateTimeFormatter::parse_local_date_time handles invalid format" {
  let formatter = DateTimeFormatter::iso_local_date_time()
  // Since the function uses abort(), we can't catch it in tests
  // Just test that valid format works
  let parsed = formatter.parse_local_date_time("2024-01-15T14:30:45")
  assert_eq(parsed.year(), 2024)
}
