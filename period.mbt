///|
/// Period represents a date-based amount of time
struct Period {
  years : Int
  months : Int
  days : Int
}derive(Show,Eq,Hash)

///|
/// Create a new Period
pub fn Period::new(years : Int, months : Int, days : Int) -> Period {
  { years, months, days }
}

///|
/// Create a zero period
pub fn Period::zero() -> Period {
  { years: 0, months: 0, days: 0 }
}

///|
/// Create a period of years
pub fn Period::of_years(years : Int) -> Period {
  { years, months: 0, days: 0 }
}

///|
/// Create a period of months
pub fn Period::of_months(months : Int) -> Period {
  { years: 0, months, days: 0 }
}

///|
/// Create a period of days
pub fn Period::of_days(days : Int) -> Period {
  { years: 0, months: 0, days }
}

///|
/// Get years component
pub fn Period::years(self : Period) -> Int {
  self.years
}

///|
/// Get months component
pub fn Period::months(self : Period) -> Int {
  self.months
}

///|
/// Get days component
pub fn Period::days(self : Period) -> Int {
  self.days
}

///|
/// Check if period is zero
pub fn Period::is_zero(self : Period) -> Bool {
  self.years == 0 && self.months == 0 && self.days == 0
}

///|
/// Check if period is negative
pub fn Period::is_negative(self : Period) -> Bool {
  self.years < 0 || self.months < 0 || self.days < 0
}

///|
/// Check if period is positive
pub fn Period::is_positive(self : Period) -> Bool {
  (self.years >= 0 && self.months >= 0 && self.days >= 0) && (self.years > 0 || self.months > 0 || self.days > 0)
}

///|
/// Add two periods
pub fn Period::plus(self : Period, other : Period) -> Period {
  { 
    years: self.years + other.years,
    months: self.months + other.months,
    days: self.days + other.days
  }
}

///|
/// Subtract another period
pub fn Period::minus(self : Period, other : Period) -> Period {
  { 
    years: self.years - other.years,
    months: self.months - other.months,
    days: self.days - other.days
  }
}

///|
/// Multiply period by a scalar
pub fn Period::multiplied_by(self : Period, multiplicand : Int) -> Period {
  { 
    years: self.years * multiplicand,
    months: self.months * multiplicand,
    days: self.days * multiplicand
  }
}

///|
/// Divide period by a scalar
pub fn Period::divided_by(self : Period, divisor : Int) -> Period {
  if divisor == 0 {
    Period::zero()
  } else {
    { 
      years: self.years / divisor,
      months: self.months / divisor,
      days: self.days / divisor
    }
  }
}

///|
/// Negate period
pub fn Period::negated(self : Period) -> Period {
  { 
    years: -self.years,
    months: -self.months,
    days: -self.days
  }
}

///|
/// Get absolute value of period
pub fn Period::abs(self : Period) -> Period {
  if self.is_negative() {
    self.negated()
  } else {
    self
  }
}

///|
/// Normalize period (convert excess days to months, excess months to years)
pub fn Period::normalized(self : Period) -> Period {
  let total_months = self.years * 12 + self.months
  let new_years = total_months / 12
  let new_months = total_months % 12
  
  { years: new_years, months: new_months, days: self.days }
}

///|
/// Add period to a LocalDate
pub fn Period::add_to_date(self : Period, date : LocalDate) -> LocalDate {
  date.plus_years(self.years).plus_months(self.months).plus_days(self.days)
}

///|
/// Subtract period from a LocalDate
pub fn Period::subtract_from_date(self : Period, date : LocalDate) -> LocalDate {
  date.plus_years(-self.years).plus_months(-self.months).plus_days(-self.days)
}

///|
/// Compare two periods
pub fn Period::compare(self : Period, other : Period) -> Int {
  let self_total_months = self.years * 12 + self.months
  let other_total_months = other.years * 12 + other.months
  
  if self_total_months < other_total_months {
    -1
  } else if self_total_months > other_total_months {
    1
  } else if self.days < other.days {
    -1
  } else if self.days > other.days {
    1
  } else {
    0
  }
}

///|
/// Check if this period is less than another period
pub fn Period::is_less_than(self : Period, other : Period) -> Bool {
  self.compare(other) < 0
}

///|
/// Check if this period is less than or equal to another period
pub fn Period::is_less_than_or_equal_to(self : Period, other : Period) -> Bool {
  self.compare(other) <= 0
}

///|
/// Check if this period is greater than another period
pub fn Period::is_greater_than(self : Period, other : Period) -> Bool {
  self.compare(other) > 0
}

///|
/// Check if this period is greater than or equal to another period
pub fn Period::is_greater_than_or_equal_to(self : Period, other : Period) -> Bool {
  self.compare(other) >= 0
}

///|
/// Check if this period equals another period
pub fn Period::equals(self : Period, other : Period) -> Bool {
  self.years == other.years && self.months == other.months && self.days == other.days
}

///|
/// Calculate period between two dates
pub fn Period::between(start : LocalDate, end : LocalDate) -> Period {
  let mut years = 0
  let mut months = 0
  let mut days = 0
  
  let mut current = start
  
  // Calculate years
  while current.plus_years(1).is_before(end) {
    years = years + 1
    current = current.plus_years(1)
  }
  
  // Calculate months
  while current.plus_months(1).is_before(end) {
    months = months + 1
    current = current.plus_months(1)
  }
  
  // Calculate days
  days = end.until(current)
  
  { years, months, days: -days }
}

///|
/// Format period as string (P#Y#M#D format)
pub fn Period::to_string(self : Period) -> String {
  let parts : Array[String] = []
  
  if self.years != 0 {
    parts.push(self.years.to_string() + "Y")
  }
  if self.months != 0 {
    parts.push(self.months.to_string() + "M")
  }
  if self.days != 0 {
    parts.push(self.days.to_string() + "D")
  }
  
  if parts.length() == 0 {
    "P0D"
  } else {
    "P" + parts.join("")
  }
}

///|
/// Format period as human-readable string
pub fn Period::to_human_readable(self : Period) -> String {
  let parts : Array[String] = []
  
  if self.years != 0 {
    let year_str = if self.years == 1 { "1 year" } else { self.years.to_string() + " years" }
    parts.push(year_str)
  }
  if self.months != 0 {
    let month_str = if self.months == 1 { "1 month" } else { self.months.to_string() + " months" }
    parts.push(month_str)
  }
  if self.days != 0 {
    let day_str = if self.days == 1 { "1 day" } else { self.days.to_string() + " days" }
    parts.push(day_str)
  }
  
  if parts.length() == 0 {
    "0 days"
  } else if parts.length() == 1 {
    parts[0]
  } else if parts.length() == 2 {
    parts[0] + " and " + parts[1]
  } else {
    parts[0] + ", " + parts[1] + ", and " + parts[2]
  }
}