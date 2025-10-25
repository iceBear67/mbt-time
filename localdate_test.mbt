test "LocalDate::new creates date correctly" {
  let date = LocalDate::new(2024, 1, 15)
  assert_eq(date.year(), 2024)
  assert_eq(date.month(), 1)
  assert_eq(date.day(), 15)
}

test "LocalDate::of validates date correctly" {
  // Valid date
  let valid_date = LocalDate::of(2024, 1, 15)
  assert_true(valid_date.is_some())
  
  // Invalid dates
  let invalid_month = LocalDate::of(2024, 13, 15)
  assert_true(invalid_month.is_none())
  
  let invalid_day = LocalDate::of(2024, 1, 32)
  assert_true(invalid_day.is_none())
  
  let invalid_feb_day = LocalDate::of(2023, 2, 29) // 2023 is not a leap year
  assert_true(invalid_feb_day.is_none())
}

test "LocalDate::plus_days handles normal addition" {
  let date = LocalDate::new(2024, 1, 15)
  let new_date = date.plus_days(10)
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 1)
  assert_eq(new_date.day(), 25)
}

test "LocalDate::plus_days handles month boundary" {
  let date = LocalDate::new(2024, 1, 25)
  let new_date = date.plus_days(10)
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 2)
  assert_eq(new_date.day(), 4)
}

test "LocalDate::plus_days handles year boundary" {
  let date = LocalDate::new(2023, 12, 25)
  let new_date = date.plus_days(10)
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 1)
  assert_eq(new_date.day(), 4)
}

test "LocalDate::plus_days handles negative days" {
  let date = LocalDate::new(2024, 1, 15)
  let new_date = date.plus_days(-10)
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 1)
  assert_eq(new_date.day(), 5)
}

test "LocalDate::plus_days handles leap year" {
  let date = LocalDate::new(2024, 2, 28) // 2024 is a leap year
  let new_date = date.plus_days(1)
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 2)
  assert_eq(new_date.day(), 29)
}

test "LocalDate::plus_months handles normal addition" {
  let date = LocalDate::new(2024, 1, 15)
  let new_date = date.plus_months(3)
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 4)
  assert_eq(new_date.day(), 15)
}

test "LocalDate::plus_months handles year boundary" {
  let date = LocalDate::new(2023, 10, 15)
  let new_date = date.plus_months(5)
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 3)
  assert_eq(new_date.day(), 15)
}

test "LocalDate::plus_months handles day overflow" {
  let date = LocalDate::new(2024, 1, 31)
  let new_date = date.plus_months(1) // February
  assert_eq(new_date.year(), 2024)
  assert_eq(new_date.month(), 2)
  assert_eq(new_date.day(), 29) // 2024 is leap year
}

test "LocalDate::plus_years handles normal addition" {
  let date = LocalDate::new(2024, 1, 15)
  let new_date = date.plus_years(2)
  assert_eq(new_date.year(), 2026)
  assert_eq(new_date.month(), 1)
  assert_eq(new_date.day(), 15)
}

test "LocalDate::plus_years handles leap year day overflow" {
  let date = LocalDate::new(2024, 2, 29) // Leap year
  let new_date = date.plus_years(1) // Non-leap year
  assert_eq(new_date.year(), 2025)
  assert_eq(new_date.month(), 2)
  assert_eq(new_date.day(), 28) // Adjusted to last valid day
}

test "LocalDate::until calculates days between dates" {
  let date1 = LocalDate::new(2024, 1, 1)
  let date2 = LocalDate::new(2024, 1, 10)
  let days = date1.until(date2)
  assert_eq(days, 9)
}

test "LocalDate::until handles negative result" {
  let date1 = LocalDate::new(2024, 1, 10)
  let date2 = LocalDate::new(2024, 1, 1)
  let days = date1.until(date2)
  assert_eq(days, -9)
}

test "LocalDate::is_before works correctly" {
  let date1 = LocalDate::new(2024, 1, 1)
  let date2 = LocalDate::new(2024, 1, 2)
  let date3 = LocalDate::new(2024, 1, 1)
  
  assert_true(date1.is_before(date2))
  assert_false(date2.is_before(date1))
  assert_false(date1.is_before(date3))
}

test "LocalDate::is_after works correctly" {
  let date1 = LocalDate::new(2024, 1, 1)
  let date2 = LocalDate::new(2024, 1, 2)
  let date3 = LocalDate::new(2024, 1, 1)
  
  assert_true(date2.is_after(date1))
  assert_false(date1.is_after(date2))
  assert_false(date1.is_after(date3))
}

test "LocalDate::to_string formats correctly" {
  let date1 = LocalDate::new(2024, 1, 5)
  let date2 = LocalDate::new(2024, 12, 25)
  
  assert_eq(date1.to_string(), "2024-01-05")
  assert_eq(date2.to_string(), "2024-12-25")
}