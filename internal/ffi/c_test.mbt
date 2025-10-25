test "test C ffi" {
  assert_true(current_date().0 >= 2025)
  current_time() |> ignore
  current_tz() |> ignore
  epoch_seconds() |> ignore
  epoch_nanos() |> ignore
}