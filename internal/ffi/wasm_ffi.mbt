///|
fn mbt_times_ffi_current_date() -> Int {
  0
}

///|
fn mbt_times_ffi_current_time() -> Int {
  0
}

///|
fn mbt_times_ffi_current_epoch_seconds() -> Int64 {
  0
}

///|
fn mbt_times_ffi_current_epoch_nanos() -> Int64 {
  0
}

///|
fn mbt_times_ffi_system_default_timezone() -> Bytes {
  return "UTC".iter().map(it => it.to_int().to_byte()).to_array()
    |> Bytes::from_array
}
