#define _POSIX_C_SOURCE 200809L
#include <time.h>
#include <stdlib.h>
#include <string.h>
#ifdef _WIN32
#include <windows.h>
#endif
#include <stdio.h>
#include "moonbit.h"

#define TZ_BUF_SIZE 64

// Returns current epoch seconds (UTC)
int64_t mbt_times_ffi_current_epoch_seconds()
{
#ifdef _WIN32
    FILETIME ft;
    GetSystemTimeAsFileTime(&ft);
    ULARGE_INTEGER uli;
    uli.LowPart = ft.dwLowDateTime;
    uli.HighPart = ft.dwHighDateTime;
    // Convert from Windows FILETIME (100-nanosecond intervals since January 1, 1601)
    // to Unix epoch seconds
    return (uli.QuadPart - 116444736000000000ULL) / 10000000ULL;
#else
    return (long long)time(NULL);
#endif
}

// Returns current date packed as (year << 16) | (month << 8) | day
int32_t mbt_times_ffi_current_date()
{
#ifdef _WIN32
    SYSTEMTIME st;
    GetLocalTime(&st);
    return (st.wYear << 16) | (st.wMonth << 8) | st.wDay;
#else
    time_t t = time(NULL);
    struct tm *tm_info = localtime(&t);
    int year = tm_info->tm_year + 1900;
    int month = tm_info->tm_mon + 1;
    int day = tm_info->tm_mday;
    return (year << 16) | (month << 8) | day;
#endif
}

// Returns current time packed as (hour << 16) | (minute << 8) | second
int32_t mbt_times_ffi_current_time()
{
#ifdef _WIN32
    SYSTEMTIME st;
    GetLocalTime(&st);
    return (st.wHour << 16) | (st.wMinute << 8) | st.wSecond;
#else
    time_t t = time(NULL);
    struct tm *tm_info = localtime(&t);
    int hour = tm_info->tm_hour;
    int minute = tm_info->tm_min;
    int second = tm_info->tm_sec;
    return (hour << 16) | (minute << 8) | second;
#endif
}

int64_t mbt_times_ffi_current_epoch_nanos()
{
    struct timespec ts;
    clock_gettime(CLOCK_REALTIME, &ts);
    return (long long)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

char* get_timezone() {
    static char buf[TZ_BUF_SIZE];
    memset(buf, 0, TZ_BUF_SIZE);
    
#ifdef _WIN32
    // Get Windows timezone information
    TIME_ZONE_INFORMATION tzi;
    GetTimeZoneInformation(&tzi);
    // Convert wide string to narrow string
    wcstombs(buf, tzi.StandardName, TZ_BUF_SIZE);
    if (strlen(buf) > 0) {
        return buf;
    }
#else
    // Use tzname array
    tzset();  // initialize tzname
    if (tzname[0] && strlen(tzname[0]) > 0) {
        snprintf(buf, TZ_BUF_SIZE, "%s", tzname[0]);
        return buf;
    }

    // Fallback: environment variable
    char *tz_env = getenv("TZ");
    if (tz_env && strlen(tz_env) > 0) {
        snprintf(buf, TZ_BUF_SIZE, "%s", tz_env);
        return buf;
    }
#endif

    // Fallback to UTC
    snprintf(buf, TZ_BUF_SIZE, "UTC");
    return buf;
}


moonbit_bytes_t mbt_times_ffi_system_default_timezone()
{
    char *tz = get_timezone();
    // On Linux, you could parse /etc/localtime or use other platform-specific APIs for more accuracy
    int len = strlen(tz);
    moonbit_bytes_t bytes = moonbit_make_bytes(len, 0);
    memcpy(bytes, tz, len);
    return bytes;
}
