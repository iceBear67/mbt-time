///|
extern "C" fn mbt_times_ffi_current_date() -> Int = "mbt_times_ffi_current_date"

///|
extern "C" fn mbt_times_ffi_current_time() -> Int = "mbt_times_ffi_current_time"

///|
extern "C" fn mbt_times_ffi_current_epoch_seconds() -> Int64 = "mbt_times_ffi_current_epoch_seconds"

extern "C" fn mbt_times_ffi_current_epoch_nanos() -> Int64 = "mbt_times_ffi_current_epoch_nanos"

extern "C" fn mbt_times_ffi_system_default_timezone() -> Bytes = "mbt_times_ffi_system_default_timezone"