///|
/// ZoneId represents a timezone identifier
struct ZoneId {
  id : String
  offset_seconds : Int
} derive(Show, Eq, Hash)

///|
/// Create a new ZoneId
pub fn ZoneId::new(id : String, offset_seconds : Int) -> ZoneId {
  { id, offset_seconds }
}

///|
/// Get the timezone ID
pub fn ZoneId::id(self : ZoneId) -> String {
  self.id
}

///|
/// Get the offset in seconds from UTC
pub fn ZoneId::offset_seconds(self : ZoneId) -> Int {
  self.offset_seconds
}

///|
/// Get the offset in hours
pub fn ZoneId::offset_hours(self : ZoneId) -> Int {
  self.offset_seconds / 3600
}

///|
/// Common timezone constants

///|
/// UTC timezone
pub fn ZoneId::utc() -> ZoneId {
  { id: "UTC", offset_seconds: 0 }
}

///|
/// GMT timezone (same as UTC)
pub fn ZoneId::gmt() -> ZoneId {
  { id: "GMT", offset_seconds: 0 }
}

///|
/// Eastern Standard Time (UTC-5)
pub fn ZoneId::est() -> ZoneId {
  { id: "America/New_York", offset_seconds: -5 * 3600 }
}

///|
/// Eastern Daylight Time (UTC-4)
pub fn ZoneId::edt() -> ZoneId {
  { id: "America/New_York", offset_seconds: -4 * 3600 }
}

///|
/// Central Standard Time (UTC-6)
pub fn ZoneId::cst() -> ZoneId {
  { id: "America/Chicago", offset_seconds: -6 * 3600 }
}

///|
/// Central Daylight Time (UTC-5)
pub fn ZoneId::cdt() -> ZoneId {
  { id: "America/Chicago", offset_seconds: -5 * 3600 }
}

///|
/// Mountain Standard Time (UTC-7)
pub fn ZoneId::mst() -> ZoneId {
  { id: "America/Denver", offset_seconds: -7 * 3600 }
}

///|
/// Mountain Daylight Time (UTC-6)
pub fn ZoneId::mdt() -> ZoneId {
  { id: "America/Denver", offset_seconds: -6 * 3600 }
}

///|
/// Pacific Standard Time (UTC-8)
pub fn ZoneId::pst() -> ZoneId {
  { id: "America/Los_Angeles", offset_seconds: -8 * 3600 }
}

///|
/// Pacific Daylight Time (UTC-7)
pub fn ZoneId::pdt() -> ZoneId {
  { id: "America/Los_Angeles", offset_seconds: -7 * 3600 }
}

///|
/// Central European Time (UTC+1)
pub fn ZoneId::cet() -> ZoneId {
  { id: "Europe/Berlin", offset_seconds: 1 * 3600 }
}

///|
/// Central European Summer Time (UTC+2)
pub fn ZoneId::cest() -> ZoneId {
  { id: "Europe/Berlin", offset_seconds: 2 * 3600 }
}

///|
/// Japan Standard Time (UTC+9)
pub fn ZoneId::jst() -> ZoneId {
  { id: "Asia/Tokyo", offset_seconds: 9 * 3600 }
}

///|
/// China Standard Time (UTC+8)
pub fn ZoneId::cst_china() -> ZoneId {
  { id: "Asia/Shanghai", offset_seconds: 8 * 3600 }
}

///|
/// Australia Eastern Standard Time (UTC+10)
pub fn ZoneId::aest() -> ZoneId {
  { id: "Australia/Sydney", offset_seconds: 10 * 3600 }
}

///|
/// Australia Eastern Daylight Time (UTC+11)
pub fn ZoneId::aedt() -> ZoneId {
  { id: "Australia/Sydney", offset_seconds: 11 * 3600 }
}

///|
/// Create ZoneId from offset string (e.g., "+05:30", "-08:00")
pub fn ZoneId::of_offset_string(offset_str : String) -> ZoneId {
  if offset_str.length() < 6 {
    return ZoneId::utc()
  }
  let sign = offset_str[0]
  let hour_str = (try? offset_str[1:3]).unwrap()
  let minute_str = (try? offset_str[4:6]).unwrap()
  let hour = @strconv.parse_int(hour_str.to_string()) catch { _ => 0 }
  let minute = @strconv.parse_int(minute_str.to_string()) catch { _ => 0 }
  let offset_seconds = hour * 3600 + minute * 60
  let final_offset = if sign == '-' { -offset_seconds } else { offset_seconds }
  { id: offset_str, offset_seconds: final_offset }
}

///|
/// Create ZoneId from offset hours
pub fn ZoneId::of_offset_hours(hours : Int) -> ZoneId {
  let sign = if hours < 0 { '-' } else { '+' }
  let abs_hours = hours.abs()
  let id = sign.to_string() +
    (if abs_hours < 10 { "0" } else { "" }) +
    abs_hours.to_string() +
    ":00"
  { id, offset_seconds: hours * 3600 }
}

///|
/// Get offset as string (e.g., "+05:30", "-08:00")
pub fn ZoneId::offset_string(self : ZoneId) -> String {
  let abs_offset = self.offset_seconds.abs()
  let hours = abs_offset / 3600
  let minutes = abs_offset % 3600 / 60
  let sign = if self.offset_seconds < 0 { '-' } else { '+' }
  let hour_str = if hours < 10 {
    "0" + hours.to_string()
  } else {
    hours.to_string()
  }
  let minute_str = if minutes < 10 {
    "0" + minutes.to_string()
  } else {
    minutes.to_string()
  }
  sign.to_string() + hour_str + ":" + minute_str
}

///|
/// Check if this timezone is UTC
pub fn ZoneId::is_utc(self : ZoneId) -> Bool {
  self.offset_seconds == 0
}

///|
/// Convert local time to UTC
pub fn ZoneId::local_to_utc(
  self : ZoneId,
  local_time : LocalDateTime,
) -> LocalDateTime {
  local_time.plus_seconds(-self.offset_seconds)
}

///|
/// Convert UTC to local time
pub fn ZoneId::utc_to_local(
  self : ZoneId,
  utc_time : LocalDateTime,
) -> LocalDateTime {
  utc_time.plus_seconds(self.offset_seconds)
}

///|
/// Get system default timezone
pub fn ZoneId::system_default() -> ZoneId {
  ZoneId::of(@ffi.current_tz())
}

///|
/// Get corresponding ZoneId for a given zone name
pub fn ZoneId::of(zone : String) -> ZoneId {
  match zone {
    // Handle common timezone abbreviations
    "EST" => ZoneId::est()
    "EDT" => ZoneId::edt()
    "CST" => ZoneId::cst()
    "CDT" => ZoneId::cdt()
    "MST" => ZoneId::mst()
    "MDT" => ZoneId::mdt()
    "PST" => ZoneId::pst()
    "PDT" => ZoneId::pdt()
    "CET" => ZoneId::cet()
    "CEST" => ZoneId::cest()
    "JST" => ZoneId::jst()
    "AEST" => ZoneId::aest()
    "AEDT" => ZoneId::aedt()
    "UTC" | "GMT" => ZoneId::utc()
    "America/New_York" => ZoneId::est() // Using EST as base
    "America/Chicago" => ZoneId::cst() // Using CST as base
    "America/Denver" => ZoneId::mst() // Using MST as base
    "America/Los_Angeles" => ZoneId::pst() // Using PST as base
    "Europe/London" => { id: "Europe/London", offset_seconds: 0 }
    "Europe/Paris" | "Europe/Berlin" | "Europe/Rome" => ZoneId::cet()
    "Asia/Tokyo" => ZoneId::jst()
    "Asia/Shanghai" => ZoneId::cst_china()
    "Asia/Kolkata" => { id: "Asia/Kolkata", offset_seconds: 5 * 3600 + 1800 }
    "Asia/Dubai" => { id: "Asia/Dubai", offset_seconds: 4 * 3600 }
    "Australia/Sydney" | "Australia/Melbourne" => ZoneId::aest()
    "Pacific/Auckland" => { id: "Pacific/Auckland", offset_seconds: 12 * 3600 }
    "Pacific/Honolulu" => { id: "Pacific/Honolulu", offset_seconds: -10 * 3600 }
    _ =>
      if zone.starts_with("+") || zone.starts_with("-") {
        ZoneId::of_offset_string(zone)
      } else {
        ZoneId::utc()
      }
  }
}

///|
/// Get available timezone IDs (stub - would return actual timezone database in real implementation)
/// 懒得写
pub fn ZoneId::get_available_zone_ids() -> Array[String] {
  [
    "UTC", "GMT", "America/New_York", "America/Chicago", "America/Denver", "America/Los_Angeles",
    "Europe/London", "Europe/Paris", "Europe/Berlin", "Europe/Rome", "Asia/Tokyo",
    "Asia/Shanghai", "Asia/Kolkata", "Asia/Dubai", "Australia/Sydney", "Australia/Melbourne",
    "Pacific/Auckland", "Pacific/Honolulu",
  ]
}

///|
/// Format ZoneId as string
pub fn ZoneId::to_string(self : ZoneId) -> String {
  self.id + "(" + self.offset_string() + ")"
}
