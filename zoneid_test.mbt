test "ZoneId::new creates zone correctly" {
  let zone = ZoneId::new("America/New_York", -5 * 3600)
  assert_eq(zone.id(), "America/New_York")
  assert_eq(zone.offset_seconds(), -18000)
  assert_eq(zone.offset_hours(), -5)
}

test "ZoneId::utc returns UTC timezone" {
  let utc = ZoneId::utc()
  assert_eq(utc.id(), "UTC")
  assert_eq(utc.offset_seconds(), 0)
  assert_true(utc.is_utc())
}

test "ZoneId::gmt returns GMT timezone" {
  let gmt = ZoneId::gmt()
  assert_eq(gmt.id(), "GMT")
  assert_eq(gmt.offset_seconds(), 0)
}

test "ZoneId::est returns Eastern Standard Time" {
  let est = ZoneId::est()
  assert_eq(est.id(), "America/New_York")
  assert_eq(est.offset_seconds(), -18000)
  assert_eq(est.offset_hours(), -5)
}

test "ZoneId::edt returns Eastern Daylight Time" {
  let edt = ZoneId::edt()
  assert_eq(edt.id(), "America/New_York")
  assert_eq(edt.offset_seconds(), -14400)
  assert_eq(edt.offset_hours(), -4)
}

test "ZoneId::pst returns Pacific Standard Time" {
  let pst = ZoneId::pst()
  assert_eq(pst.id(), "America/Los_Angeles")
  assert_eq(pst.offset_seconds(), -28800)
  assert_eq(pst.offset_hours(), -8)
}

test "ZoneId::cet returns Central European Time" {
  let cet = ZoneId::cet()
  assert_eq(cet.id(), "Europe/Berlin")
  assert_eq(cet.offset_seconds(), 3600)
  assert_eq(cet.offset_hours(), 1)
}

test "ZoneId::jst returns Japan Standard Time" {
  let jst = ZoneId::jst()
  assert_eq(jst.id(), "Asia/Tokyo")
  assert_eq(jst.offset_seconds(), 32400)
  assert_eq(jst.offset_hours(), 9)
}

test "ZoneId::of_offset_string parses positive offset correctly" {
  let zone = ZoneId::of_offset_string("+05:30")
  assert_eq(zone.offset_seconds(), 19800) // 5.5 hours
  assert_eq(zone.offset_hours(), 5)
}

test "ZoneId::of_offset_string parses negative offset correctly" {
  let zone = ZoneId::of_offset_string("-08:00")
  assert_eq(zone.offset_seconds(), -28800)
  assert_eq(zone.offset_hours(), -8)
}

test "ZoneId::of_offset_string handles invalid format" {
  let zone = ZoneId::of_offset_string("invalid")
  assert_eq(zone.offset_seconds(), 0) // Defaults to UTC
}

test "ZoneId::of_offset_hours creates zone correctly" {
  let zone1 = ZoneId::of_offset_hours(5)
  let zone2 = ZoneId::of_offset_hours(-8)
  
  assert_eq(zone1.offset_seconds(), 18000)
  assert_eq(zone2.offset_seconds(), -28800)
}

test "ZoneId::offset_string formats positive offset correctly" {
  let zone = ZoneId::new("Test", 19800) // +05:30
  let offset_str = zone.offset_string()
  assert_eq(offset_str, "+05:30")
}

test "ZoneId::offset_string formats negative offset correctly" {
  let zone = ZoneId::new("Test", -28800) // -08:00
  let offset_str = zone.offset_string()
  assert_eq(offset_str, "-08:00")
}

test "ZoneId::offset_string formats partial hour correctly" {
  let zone = ZoneId::new("Test", 6300) // +01:45
  let offset_str = zone.offset_string()
  assert_eq(offset_str, "+01:45")
}

test "ZoneId::is_utc detects UTC correctly" {
  let utc = ZoneId::utc()
  let est = ZoneId::est()
  
  assert_true(utc.is_utc())
  assert_false(est.is_utc())
}

test "ZoneId::local_to_utc converts correctly" {
  let est = ZoneId::est() // UTC-5
  let local_time = LocalDateTime::of(2024, 1, 15, 12, 0, 0)
  let utc_time = est.local_to_utc(local_time)
  
  assert_eq(utc_time.year(), 2024)
  assert_eq(utc_time.month(), 1)
  assert_eq(utc_time.day(), 15)
  assert_eq(utc_time.hour(), 17) // 12 + 5 = 17
}

test "ZoneId::utc_to_local converts correctly" {
  let est = ZoneId::est() // UTC-5
  let utc_time = LocalDateTime::of(2024, 1, 15, 17, 0, 0)
  let local_time = est.utc_to_local(utc_time)
  
  assert_eq(local_time.year(), 2024)
  assert_eq(local_time.month(), 1)
  assert_eq(local_time.day(), 15)
  assert_eq(local_time.hour(), 12) // 17 - 5 = 12
}

test "ZoneId::to_string formats correctly" {
  let zone = ZoneId::new("America/New_York", -18000)
  let zone_str = zone.to_string()
  assert_eq(zone_str, "America/New_York(-05:00)")
}