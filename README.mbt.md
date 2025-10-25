# MoonBit Time Library

This library provides comprehensive date and time utilities for the MoonBit language, inspired by Java's `java.time` API. It offers types and functions for working with instants, durations, periods, local dates/times, zoned datetimes, and formatting/parsing.

## Features
- **Instant**: Represents a point in time (timestamp).
- **Duration**: Represents a time-based amount (seconds, nanoseconds).
- **Period**: Represents a date-based amount (years, months, days).
- **LocalDate**: Represents a date without time-zone.
- **LocalTime**: Represents a time without time-zone.
- **LocalDateTime**: Combines date and time without time-zone.
- **ZonedDateTime**: Combines date, time, and time-zone.
- **ZoneId**: Represents a time-zone identifier.
- **DateTimeFormatter**: Formatting and parsing of date/time objects.

Currently, only JS and native (including Windows, but only Linux is tested) are supported. On unsupported platforms, functions that depends on current date/time will simply return zero or "UTC" timezone.

## Installation
Add this package to your MoonBit project dependencies in `moon.pkg.json`.

## Usage Examples

### 1. Working with Instants
```MoonBit
let now = instant.now()
let epoch = instant.of_epoch_second(0)
```

### 2. Durations
```MoonBit
let d = duration.of_seconds(3600) // 1 hour
d.inspect() // "PT1H"
```

### 3. Periods
```MoonBit
let p = period.of(1, 2, 15) // 1 year, 2 months, 15 days
p.inspect() // "P1Y2M15D"
```

### 4. LocalDate
```MoonBit
let date = localdate.of(2025, 10, 25)
date.inspect() // "2025-10-25"
```

### 5. LocalTime
```MoonBit
let time = localtime.of(14, 30, 0)
time.inspect() // "14:30:00"
```

### 6. LocalDateTime
```MoonBit
let dt = localdatetime.of(2025, 10, 25, 14, 30, 0)
dt.inspect() // "2025-10-25T14:30:00"
```

### 7. ZonedDateTime & ZoneId
```MoonBit
let zone = zoneid.of("Asia/Shanghai")
let zdt = zoneddatetime.of(2025, 10, 25, 14, 30, 0, zone)
zdt.inspect() // "2025-10-25T14:30:00+08:00[Asia/Shanghai]"
```

### 8. Formatting and Parsing
```MoonBit
let fmt = datetimeformatter.of_pattern("yyyy-MM-dd")
let date = localdate.of(2025, 10, 25)
let str = fmt.format_date(date) // "2025-10-25"
let parsed = fmt.parse_date("2025-10-25")
```
### 9. Parsing and Formatting with Patterns
```MoonBit
let fmt = datetimeformatter.of_pattern("yyyy-MM-dd HH:mm:ss")
let dt = localdatetime.of(2025, 10, 25, 14, 30, 0)
let str = fmt.format_datetime(dt) // "2025-10-25 14:30:00"
let parsed = fmt.parse_datetime("2025-10-25 14:30:00")
```

### 10. Duration Arithmetic
```MoonBit
let d1 = duration.of_minutes(90)
let d2 = duration.of_seconds(30)
let total = duration.plus(d1, d2)
total.inspect() // "PT1H30M30S"
```

### 11. Period Arithmetic
```MoonBit
let p1 = period.of(1, 0, 0)
let p2 = period.of(0, 6, 0)
let combined = period.plus(p1, p2)
combined.inspect() // "P1Y6M"
```

### 12. LocalDate Operations
```MoonBit
let date = localdate.of(2025, 10, 25)
let nextDay = localdate.plus_days(date, 1)
nextDay.inspect() // "2025-10-26"
let prevMonth = localdate.minus_months(date, 1)
prevMonth.inspect() // "2025-09-25"
```

### 13. LocalTime Operations
```MoonBit
let time = localtime.of(23, 59, 59)
let nextMinute = localtime.plus_minutes(time, 1)
nextMinute.inspect() // "00:00:59"
```

### 14. ZonedDateTime Conversion
```MoonBit
let zone = zoneid.of("UTC")
let dt = localdatetime.of(2025, 10, 25, 14, 30, 0)
let zdt = zoneddatetime.of_localdatetime(dt, zone)
zdt.inspect() // "2025-10-25T14:30:00Z[UTC]"
```

### 15. Comparing Dates and Times
```MoonBit
let d1 = localdate.of(2025, 10, 25)
let d2 = localdate.of(2025, 10, 26)
let isBefore = localdate.is_before(d1, d2) // true
let t1 = localtime.of(10, 0, 0)
let t2 = localtime.of(9, 0, 0)
let isAfter = localtime.is_after(t1, t2) // true
```

### 16. Handling Invalid Inputs
```MoonBit
// This will return an error or None if the date is invalid
let invalid = localdate.of(2025, 2, 30)
// Use pattern matching or error handling as needed
```

### 17. Inspecting and Debugging
```MoonBit
let i = instant.now()
let d = duration.of_seconds(60)
let date = localdate.of(2025, 10, 25)
inspect(i)
inspect(d)
inspect(date)
```

## Testing
Run all tests with:
```sh
moon test
```