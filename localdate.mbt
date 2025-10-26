///|
/// LocalDate represents a date without time-of-day or timezone information
struct LocalDate {
  year : Int
  month : Int
  day : Int
} derive(Show,Eq,Hash)

///|
/// Create a new LocalDate
pub fn LocalDate::new(year : Int, month : Int, day : Int) -> LocalDate {
  { year, month, day }
}

///|
/// Get the year
pub fn LocalDate::year(self : LocalDate) -> Int {
  self.year
}

///|
/// Get the month (1-12)
pub fn LocalDate::month(self : LocalDate) -> Int {
  self.month
}

///|
/// Get the day of month (1-31)
pub fn LocalDate::day(self : LocalDate) -> Int {
  self.day
}

///|
/// Check if a year is a leap year
fn is_leap_year(year : Int) -> Bool {
  (year % 4 == 0 && year % 100 != 0) || year % 400 == 0
}

///|
/// Get days in month
fn days_in_month(year : Int, month : Int) -> Int {
  match month {
    1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
    4 | 6 | 9 | 11 => 30
    2 => if is_leap_year(year) { 29 } else { 28 }
    _ => 0
  }
}

///|
/// Validate date
fn is_valid_date(year : Int, month : Int, day : Int) -> Bool {
  if year < 1 || month < 1 || month > 12 || day < 1 {
    return false
  }
  day <= days_in_month(year, month)
}

///|
/// Create a validated LocalDate, return None if invalid
pub fn LocalDate::of(year : Int, month : Int, day : Int) -> LocalDate? {
  if is_valid_date(year, month, day) {
    Some({ year, month, day })
  } else {
    None
  }
}

///|
/// Get current date
pub fn LocalDate::now() -> LocalDate {
  let (year, month, day) = @ffi.current_date()
  { year, month, day }
}

///|
/// Add days to date
pub fn LocalDate::plus_days(self : LocalDate, days : Int) -> LocalDate {
  let mut year = self.year
  let mut month = self.month
  let mut day = self.day + days
  while day > days_in_month(year, month) {
    day = day - days_in_month(year, month)
    month = month + 1
    if month > 12 {
      month = 1
      year = year + 1
    }
  }
  while day < 1 {
    month = month - 1
    if month < 1 {
      month = 12
      year = year - 1
    }
    day = day + days_in_month(year, month)
  }
  { year, month, day }
}

///|
/// Add months to date
pub fn LocalDate::plus_months(self : LocalDate, months : Int) -> LocalDate {
  let total_months = self.year * 12 + self.month - 1 + months
  let new_year = total_months / 12
  let new_month = total_months % 12 + 1
  let max_day = days_in_month(new_year, new_month)
  let new_day = if self.day > max_day { max_day } else { self.day }
  { year: new_year, month: new_month, day: new_day }
}

///|
/// Add years to date
pub fn LocalDate::plus_years(self : LocalDate, years : Int) -> LocalDate {
  let new_year = self.year + years
  let max_day = days_in_month(new_year, self.month)
  let new_day = if self.day > max_day { max_day } else { self.day }
  { year: new_year, month: self.month, day: new_day }
}

///|
/// Calculate days between two dates
pub fn LocalDate::until(self : LocalDate, other : LocalDate) -> Int {
  let days1 = self.to_epoch_day()
  let days2 = other.to_epoch_day()
  days2 - days1
}

///|
/// Convert to epoch days (1970-01-01 = 0, proleptic Gregorian)
fn LocalDate::to_epoch_day(self : LocalDate) -> Int {
  let y = self.year
  let m = self.month
  let d = self.day

  // Adjust months so that March is the first month
  let a = (14 - m) / 12
  let y_adj = y + 4800 - a
  let m_adj = m + 12 * a - 3
  let epoch_day = d + ((153 * m_adj + 2) / 5) + 365 * y_adj + (y_adj / 4) - (y_adj / 100) + (y_adj / 400) - 32045 - 2440588 // Days from 0000-03-01 to 1970-01-01
  epoch_day
}

///|
/// Check if this date is before another date
pub fn LocalDate::is_before(self : LocalDate, other : LocalDate) -> Bool {
  if self.year != other.year {
    self.year < other.year
  } else if self.month != other.month {
    self.month < other.month
  } else {
    self.day < other.day
  }
}

///|
/// Check if this date is after another date
pub fn LocalDate::is_after(self : LocalDate, other : LocalDate) -> Bool {
  if self.year != other.year {
    self.year > other.year
  } else if self.month != other.month {
    self.month > other.month
  } else {
    self.day > other.day
  }
}

///|
/// Create a copy with different year
pub fn LocalDate::with_year(self : LocalDate, year : Int) -> LocalDate {
  { year, month: self.month, day: self.day }
}

///|
/// Create a copy with different month
pub fn LocalDate::with_month(self : LocalDate, month : Int) -> LocalDate {
  { year: self.year, month, day: self.day }
}

///|
/// Create a copy with different day
pub fn LocalDate::with_day(self : LocalDate, day : Int) -> LocalDate {
  { year: self.year, month: self.month, day }
}

///|
/// Format date as string (YYYY-MM-DD)
pub fn LocalDate::to_string(self : LocalDate) -> String {
  let year_str = self.year.to_string()
  let month_str = if self.month < 10 {
    "0" + self.month.to_string()
  } else {
    self.month.to_string()
  }
  let day_str = if self.day < 10 {
    "0" + self.day.to_string()
  } else {
    self.day.to_string()
  }
  year_str + "-" + month_str + "-" + day_str
}
