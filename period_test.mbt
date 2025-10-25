test "Period::new creates period correctly" {
  let period = Period::new(2, 3, 15)
  assert_eq(period.years(), 2)
  assert_eq(period.months(), 3)
  assert_eq(period.days(), 15)
}

test "Period::zero creates zero period" {
  let period = Period::zero()
  assert_eq(period.years(), 0)
  assert_eq(period.months(), 0)
  assert_eq(period.days(), 0)
  assert_true(period.is_zero())
}

test "Period::of_years creates year-only period" {
  let period = Period::of_years(5)
  assert_eq(period.years(), 5)
  assert_eq(period.months(), 0)
  assert_eq(period.days(), 0)
}

test "Period::of_months creates month-only period" {
  let period = Period::of_months(8)
  assert_eq(period.years(), 0)
  assert_eq(period.months(), 8)
  assert_eq(period.days(), 0)
}

test "Period::of_days creates day-only period" {
  let period = Period::of_days(20)
  assert_eq(period.years(), 0)
  assert_eq(period.months(), 0)
  assert_eq(period.days(), 20)
}

test "Period::is_negative works correctly" {
  let positive = Period::new(1, 2, 3)
  let negative = Period::new(-1, 2, 3)
  let zero = Period::zero()
  
  assert_false(positive.is_negative())
  assert_true(negative.is_negative())
  assert_false(zero.is_negative())
}

test "Period::is_positive works correctly" {
  let positive = Period::new(1, 2, 3)
  let negative = Period::new(-1, 2, 3)
  let zero = Period::zero()
  
  assert_true(positive.is_positive())
  assert_false(negative.is_positive())
  assert_false(zero.is_positive())
}

test "Period::plus adds periods correctly" {
  let period1 = Period::new(2, 3, 10)
  let period2 = Period::new(1, 2, 5)
  let result = period1.plus(period2)
  assert_eq(result.years(), 3)
  assert_eq(result.months(), 5)
  assert_eq(result.days(), 15)
}

test "Period::minus subtracts periods correctly" {
  let period1 = Period::new(3, 5, 10)
  let period2 = Period::new(1, 2, 3)
  let result = period1.minus(period2)
  assert_eq(result.years(), 2)
  assert_eq(result.months(), 3)
  assert_eq(result.days(), 7)
}

test "Period::multiplied_by scales period correctly" {
  let period = Period::new(2, 3, 4)
  let result = period.multiplied_by(3)
  assert_eq(result.years(), 6)
  assert_eq(result.months(), 9)
  assert_eq(result.days(), 12)
}

test "Period::divided_by divides period correctly" {
  let period = Period::new(6, 9, 12)
  let result = period.divided_by(3)
  assert_eq(result.years(), 2)
  assert_eq(result.months(), 3)
  assert_eq(result.days(), 4)
}

test "Period::divided_by handles division by zero" {
  let period = Period::new(6, 9, 12)
  let result = period.divided_by(0)
  assert_true(result.is_zero())
}

test "Period::negated negates period correctly" {
  let period = Period::new(2, 3, 4)
  let result = period.negated()
  assert_eq(result.years(), -2)
  assert_eq(result.months(), -3)
  assert_eq(result.days(), -4)
}

test "Period::abs returns absolute value" {
  let positive = Period::new(2, 3, 4)
  let negative = Period::new(-2, -3, -4)
  let zero = Period::zero()
  
  assert_eq(positive.abs().years(), 2)
  assert_eq(negative.abs().years(), 2)
  assert_eq(zero.abs().years(), 0)
}

test "Period::normalized converts excess months to years" {
  let period = Period::new(2, 15, 10) // 2 years, 15 months, 10 days
  let normalized = period.normalized()
  assert_eq(normalized.years(), 3) // 2 + 15/12 = 3
  assert_eq(normalized.months(), 3) // 15 % 12 = 3
  assert_eq(normalized.days(), 10)
}

test "Period::add_to_date adds period to date correctly" {
  let date = LocalDate::new(2024, 1, 15)
  let period = Period::new(1, 2, 10)
  let new_date = period.add_to_date(date)
  assert_eq(new_date.year(), 2025)
  assert_eq(new_date.month(), 3)
  assert_eq(new_date.day(), 25)
}

test "Period::subtract_from_date subtracts period from date correctly" {
  let date = LocalDate::new(2024, 3, 25)
  let period = Period::new(1, 2, 10)
  let new_date = period.subtract_from_date(date)
  assert_eq(new_date.year(), 2023)
  assert_eq(new_date.month(), 1)
  assert_eq(new_date.day(), 15)
}

test "Period::compare compares periods correctly" {
  let period1 = Period::new(2, 3, 10)
  let period2 = Period::new(3, 2, 5)
  let period3 = Period::new(2, 3, 10)
  
  assert_eq(period1.compare(period2), -1) // 2y3m < 3y2m
  assert_eq(period2.compare(period1), 1)
  assert_eq(period1.compare(period3), 0)
}

test "Period::between calculates period between dates" {
  let start = LocalDate::new(2024, 1, 15)
  let end = LocalDate::new(2025, 3, 25)
  let period = Period::between(start, end)
  
  assert_eq(period.years(), 1)
  assert_eq(period.months(), 2)
  assert_eq(period.days(), 10)
}

test "Period::to_string formats correctly" {
  let period1 = Period::new(2, 3, 10)
  let period2 = Period::zero()
  let period3 = Period::new(1, 0, 0)
  
  assert_eq(period1.to_string(), "P2Y3M10D")
  assert_eq(period2.to_string(), "P0D")
  assert_eq(period3.to_string(), "P1Y")
}

test "Period::to_human_readable formats complex periods" {
  let period1 = Period::new(2, 3, 10)
  let period2 = Period::new(1, 0, 1)
  let period3 = Period::new(0, 1, 0)
  let period4 = Period::zero()
  
  assert_eq(period1.to_human_readable(), "2 years, 3 months, and 10 days")
  assert_eq(period2.to_human_readable(), "1 year and 1 day")
  assert_eq(period3.to_human_readable(), "1 month")
  assert_eq(period4.to_human_readable(), "0 days")
}