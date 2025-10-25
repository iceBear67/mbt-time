test "Duration::new creates duration correctly" {
  let duration = Duration::new(3600L, 500_000_000)
  assert_eq(duration.seconds(), 3600L)
  assert_eq(duration.nanos(), 500_000_000)
}

test "Duration::zero creates zero duration" {
  let duration = Duration::zero()
  assert_eq(duration.seconds(), 0L)
  assert_eq(duration.nanos(), 0)
  assert_true(duration.is_zero())
}

test "Duration::of_days creates correct duration" {
  let duration = Duration::of_days(5L)
  assert_eq(duration.to_days(), 5L)
  assert_eq(duration.to_hours(), 120L)
  assert_eq(duration.to_minutes(), 7200L)
  assert_eq(duration.to_seconds(), 432000L)
}

test "Duration::of_hours creates correct duration" {
  let duration = Duration::of_hours(3L)
  assert_eq(duration.to_hours(), 3L)
  assert_eq(duration.to_minutes(), 180L)
  assert_eq(duration.to_seconds(), 10800L)
}

test "Duration::of_minutes creates correct duration" {
  let duration = Duration::of_minutes(45L)
  assert_eq(duration.to_minutes(), 45L)
  assert_eq(duration.to_seconds(), 2700L)
}

test "Duration::of_seconds creates correct duration" {
  let duration = Duration::of_seconds(90L)
  assert_eq(duration.to_seconds(), 90L)
  assert_eq(duration.to_millis(), 90000L)
}

test "Duration::of_millis creates correct duration" {
  let duration = Duration::of_millis(1500L)
  assert_eq(duration.to_millis(), 1500L)
  assert_eq(duration.to_seconds(), 1L)
  assert_eq(duration.nanos(), 500_000_000)
}

test "Duration::of_nanos creates correct duration" {
  let duration = Duration::of_nanos(1_500_000_000L)
  assert_eq(duration.to_nanos(), 1_500_000_000L)
  assert_eq(duration.to_seconds(), 1L)
  assert_eq(duration.nanos(), 500_000_000)
}

test "Duration::plus adds durations correctly" {
  let duration1 = Duration::of_seconds(10L)
  let duration2 = Duration::of_seconds(5L)
  let result = duration1.plus(duration2)
  assert_eq(result.to_seconds(), 15L)
}

test "Duration::plus handles nanosecond overflow" {
  let duration1 = Duration::new(10L, 500_000_000)
  let duration2 = Duration::new(5L, 600_000_000)
  let result = duration1.plus(duration2)
  assert_eq(result.seconds(), 16L)
  assert_eq(result.nanos(), 100_000_000)
}

test "Duration::minus subtracts durations correctly" {
  let duration1 = Duration::of_seconds(10L)
  let duration2 = Duration::of_seconds(3L)
  let result = duration1.minus(duration2)
  assert_eq(result.to_seconds(), 7L)
}

test "Duration::minus handles negative result" {
  let duration1 = Duration::of_seconds(5L)
  let duration2 = Duration::of_seconds(10L)
  let result = duration1.minus(duration2)
  assert_eq(result.to_seconds(), -5L)
}

test "Duration::multiplied_by scales duration correctly" {
  let duration = Duration::of_seconds(5L)
  let result = duration.multiplied_by(3L)
  assert_eq(result.to_seconds(), 15L)
}

test "Duration::divided_by divides duration correctly" {
  let duration = Duration::of_seconds(15L)
  let result = duration.divided_by(3L)
  assert_eq(result.to_seconds(), 5L)
}

test "Duration::divided_by handles division by zero" {
  let duration = Duration::of_seconds(10L)
  let result = duration.divided_by(0L)
  assert_true(result.is_zero())
}

test "Duration::negated negates duration correctly" {
  let duration = Duration::of_seconds(10L)
  let result = duration.negated()
  assert_eq(result.to_seconds(), -10L)
}

test "Duration::is_negative works correctly" {
  let positive = Duration::of_seconds(10L)
  let negative = Duration::of_seconds(-10L)
  let zero = Duration::zero()
  
  assert_false(positive.is_negative())
  assert_true(negative.is_negative())
  assert_false(zero.is_negative())
}

test "Duration::is_positive works correctly" {
  let positive = Duration::of_seconds(10L)
  let negative = Duration::of_seconds(-10L)
  let zero = Duration::zero()
  
  assert_true(positive.is_positive())
  assert_false(negative.is_positive())
  assert_false(zero.is_positive())
}

test "Duration::abs returns absolute value" {
  let positive = Duration::of_seconds(10L)
  let negative = Duration::of_seconds(-10L)
  let zero = Duration::zero()
  
  assert_eq(positive.abs().to_seconds(), 10L)
  assert_eq(negative.abs().to_seconds(), 10L)
  assert_eq(zero.abs().to_seconds(), 0L)
}

test "Duration::compare compares durations correctly" {
  let duration1 = Duration::of_seconds(10L)
  let duration2 = Duration::of_seconds(15L)
  let duration3 = Duration::of_seconds(10L)
  
  assert_eq(duration1.compare(duration2), -1)
  assert_eq(duration2.compare(duration1), 1)
  assert_eq(duration1.compare(duration3), 0)
}

test "Duration::is_less_than works correctly" {
  let duration1 = Duration::of_seconds(10L)
  let duration2 = Duration::of_seconds(15L)
  
  assert_true(duration1.is_less_than(duration2))
  assert_false(duration2.is_less_than(duration1))
}

test "Duration::is_greater_than works correctly" {
  let duration1 = Duration::of_seconds(10L)
  let duration2 = Duration::of_seconds(15L)
  
  assert_true(duration2.is_greater_than(duration1))
  assert_false(duration1.is_greater_than(duration2))
}

test "Duration::to_string formats correctly" {
  let duration1 = Duration::of_seconds(10L)
  let duration2 = Duration::of_millis(1500L)
  
  assert_eq(duration1.to_string(), "10s")
  assert_eq(duration2.to_string(), "1500ms")
}

test "Duration::to_human_readable formats complex durations" {
  let duration1 = Duration::of_days(1L).plus(Duration::of_hours(2L)).plus(Duration::of_minutes(30L))
  let duration2 = Duration::of_seconds(65L)
  let duration3 = Duration::zero()
  
  assert_eq(duration1.to_human_readable(), "1d 2h 30m")
  assert_eq(duration2.to_human_readable(), "1m 5s")
  assert_eq(duration3.to_human_readable(), "0s")
}