test "LocalTime::new creates time correctly" {
  let time = LocalTime::new(14, 30, 45)
  assert_eq(time.hour(), 14)
  assert_eq(time.minute(), 30)
  assert_eq(time.second(), 45)
  assert_eq(time.nano(), 0)
}

test "LocalTime::new_with_nano creates time with nanoseconds" {
  let time = LocalTime::new_with_nano(14, 30, 45, 123456789)
  assert_eq(time.hour(), 14)
  assert_eq(time.minute(), 30)
  assert_eq(time.second(), 45)
  assert_eq(time.nano(), 123456789)
}

test "LocalTime::of validates time correctly" {
  // Valid time
  let valid_time = LocalTime::of(14, 30, 45)
  assert_true(valid_time.is_some())
  
  // Invalid times
  let invalid_hour = LocalTime::of(25, 30, 45)
  assert_true(invalid_hour.is_none())
  
  let invalid_minute = LocalTime::of(14, 60, 45)
  assert_true(invalid_minute.is_none())
  
  let invalid_second = LocalTime::of(14, 30, 60)
  assert_true(invalid_second.is_none())
}

test "LocalTime::of_with_nano validates nanoseconds" {
  // Valid time with nanoseconds
  let valid_time = LocalTime::of_with_nano(14, 30, 45, 123456789)
  assert_true(valid_time.is_some())
  
  // Invalid nanoseconds
  let invalid_nano = LocalTime::of_with_nano(14, 30, 45, 1000000000)
  assert_true(invalid_nano.is_none())
}

test "LocalTime::plus_hours handles normal addition" {
  let time = LocalTime::new(14, 30, 45)
  let new_time = time.plus_hours(3)
  assert_eq(new_time.hour(), 17)
  assert_eq(new_time.minute(), 30)
  assert_eq(new_time.second(), 45)
}

test "LocalTime::plus_hours handles day boundary" {
  let time = LocalTime::new(22, 30, 45)
  let new_time = time.plus_hours(3)
  assert_eq(new_time.hour(), 1)
  assert_eq(new_time.minute(), 30)
  assert_eq(new_time.second(), 45)
}

test "LocalTime::plus_hours handles negative hours" {
  let time = LocalTime::new(2, 30, 45)
  let new_time = time.plus_hours(-3)
  assert_eq(new_time.hour(), 23)
  assert_eq(new_time.minute(), 30)
  assert_eq(new_time.second(), 45)
}

test "LocalTime::plus_minutes handles normal addition" {
  let time = LocalTime::new(14, 30, 45)
  let new_time = time.plus_minutes(45)
  assert_eq(new_time.hour(), 15)
  assert_eq(new_time.minute(), 15)
  assert_eq(new_time.second(), 45)
}

test "LocalTime::plus_minutes handles hour boundary" {
  let time = LocalTime::new(14, 45, 30)
  let new_time = time.plus_minutes(30)
  assert_eq(new_time.hour(), 15)
  assert_eq(new_time.minute(), 15)
  assert_eq(new_time.second(), 30)
}

test "LocalTime::plus_seconds handles normal addition" {
  let time = LocalTime::new(14, 30, 30)
  let new_time = time.plus_seconds(45)
  assert_eq(new_time.hour(), 14)
  assert_eq(new_time.minute(), 31)
  assert_eq(new_time.second(), 15)
}

test "LocalTime::plus_seconds handles minute boundary" {
  let time = LocalTime::new(14, 30, 45)
  let new_time = time.plus_seconds(30)
  assert_eq(new_time.hour(), 14)
  assert_eq(new_time.minute(), 31)
  assert_eq(new_time.second(), 15)
}

test "LocalTime::plus_nanos handles nanosecond addition" {
  let time = LocalTime::new_with_nano(14, 30, 45, 500_000_000)
  let new_time = time.plus_nanos(600_000_000)
  assert_eq(new_time.hour(), 14)
  assert_eq(new_time.minute(), 30)
  assert_eq(new_time.second(), 46)
  assert_eq(new_time.nano(), 100_000_000)
}

test "LocalTime::with_xxx methods work correctly" {
  let time = LocalTime::new(14, 30, 45)
  
  let new_hour = time.with_hour(20)
  assert_eq(new_hour.hour(), 20)
  assert_eq(new_hour.minute(), 30)
  assert_eq(new_hour.second(), 45)
  
  let new_minute = time.with_minute(15)
  assert_eq(new_minute.hour(), 14)
  assert_eq(new_minute.minute(), 15)
  assert_eq(new_minute.second(), 45)
  
  let new_second = time.with_second(10)
  assert_eq(new_second.hour(), 14)
  assert_eq(new_second.minute(), 30)
  assert_eq(new_second.second(), 10)
}

test "LocalTime::to_second_of_day calculates correctly" {
  let time1 = LocalTime::new(0, 0, 0)
  let time2 = LocalTime::new(14, 30, 45)
  let time3 = LocalTime::new(23, 59, 59)
  
  assert_eq(time1.to_second_of_day(), 0)
  assert_eq(time2.to_second_of_day(), 14 * 3600 + 30 * 60 + 45)
  assert_eq(time3.to_second_of_day(), 23 * 3600 + 59 * 60 + 59)
}

test "LocalTime::is_before works correctly" {
  let time1 = LocalTime::new(14, 30, 45)
  let time2 = LocalTime::new(15, 30, 45)
  let time3 = LocalTime::new(14, 30, 45)
  
  assert_true(time1.is_before(time2))
  assert_false(time2.is_before(time1))
  assert_false(time1.is_before(time3))
}

test "LocalTime::is_after works correctly" {
  let time1 = LocalTime::new(14, 30, 45)
  let time2 = LocalTime::new(15, 30, 45)
  let time3 = LocalTime::new(14, 30, 45)
  
  assert_true(time2.is_after(time1))
  assert_false(time1.is_after(time2))
  assert_false(time1.is_after(time3))
}

test "LocalTime::to_string formats correctly" {
  let time1 = LocalTime::new(9, 5, 8)
  let time2 = LocalTime::new(14, 30, 45)
  
  assert_eq(time1.to_string(), "09:05:08")
  assert_eq(time2.to_string(), "14:30:45")
}

test "LocalTime::to_string_with_nano formats correctly" {
  let time1 = LocalTime::new_with_nano(14, 30, 45, 123456789)
  let time2 = LocalTime::new(14, 30, 45)
  
  assert_eq(time1.to_string_with_nano(), "14:30:45.123456789")
  assert_eq(time2.to_string_with_nano(), "14:30:45")
}