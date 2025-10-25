///|
/// Returns year, month, day
pub fn current_date() -> (Int, Int, Int) {
  let date = mbt_times_ffi_current_date()
  (date >> 16, (date >> 8) & 0xFF, date & 0xFF)
}

///|
/// Returns hour, minute, second
pub fn current_time() -> (Int, Int, Int) {
  let time = mbt_times_ffi_current_time()
  (time >> 16, (time >> 8) & 0xFF, time & 0xFF)
}

///|
pub fn epoch_nanos() -> Int64 {
  mbt_times_ffi_current_epoch_nanos()
}

///|
pub fn epoch_seconds() -> Int64 {
  mbt_times_ffi_current_epoch_seconds()
}

///|
pub fn current_tz() -> String {
  mbt_times_ffi_system_default_timezone()
  .iter()
  .map(it => it.to_char())
  .to_array()
  |> String::from_array
}
