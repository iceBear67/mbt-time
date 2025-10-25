///|
extern "js" fn mbt_times_ffi_current_date() -> Int =
  #| ()=>{
  #|  const now = new Date();
  #|  const year = now.getFullYear();
  #|  const month = now.getMonth() + 1;
  #|  const day = now.getDate();
  #|  return (year << 16) | (month << 8) | day;}

///|
extern "js" fn mbt_times_ffi_current_time() -> Int =
  #|() => {
  #|  const now = new Date();
  #|  const hour = now.getHours();
  #|  const minute = now.getMinutes();
  #|  const second = now.getSeconds();
  #|  return (hour << 16) | (minute << 8) | second;}

///|
extern "js" fn mbt_times_ffi_current_epoch_seconds() -> Int64 =
  #|
  #|  () => Math.floor(Date.now() / 1000);

///|
extern "js" fn mbt_times_ffi_current_epoch_nanos() -> Int64 =
  #|() => {
  #|  if (typeof performance !== 'undefined' && performance.now) {
  #|   // Use high-resolution timer if available
  #|    const epochMs = Date.now();
  #|    const highResMs = performance.now();
  #|    const totalMs = epochMs + (highResMs - Math.floor(highResMs));
  #|    return BigInt(Math.floor(totalMs * 1000000));
  #|  } else {
  #|    // Fallback: just use ms
  #|    return BigInt(Date.now()) * 1000000n;
  #|  }}
  
extern "js" fn mbt_times_ffi_system_default_timezone() -> Bytes 
#|  () => {
#|    try {
#|      // Try to get timezone using Intl API
#|      const timezone = Intl.DateTimeFormat().resolvedOptions().timeZone;
#|      // Convert the timezone string to bytes (UTF-8)
#|      const encoder = new TextEncoder();
#|      return encoder.encode(timezone);
#|    } catch {
#|      // Fallback to UTC if Intl API is not available
#|      return new TextEncoder().encode("UTC");
#|    }
#|  }
