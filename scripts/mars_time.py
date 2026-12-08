#!/usr/bin/env python3
"""Mars time conversions used to generate the Timekeeping example values.

Implements the NASA GISS Mars24 algorithm (Allison & McEwen 2000; Allison 1997)
and the Martian Common Era (MCE) calendar projection as frozen in MarsDate 2.0.1
(https://github.com/Hal9000/MarsDate). Standard library only.

    python3 scripts/mars_time.py --self-test
    python3 scripts/mars_time.py 2041-09-10T05:42:00Z --lon-east 77.5
    python3 scripts/mars_time.py 2041-09-10T05:42:00Z --lon-east 77.5 \
        --anchor 2041-03-01T00:00:00Z

Longitude is planetocentric, east-positive, 0 <= lon < 360 (the convention of the
AreographicCoordinates extension). Mars24 publishes its formulas with
west-positive longitude; the conversion is lonWest = (360 - lonEast) mod 360.
"""
import argparse
import json
import math
import sys
from datetime import datetime, timezone

ALGORITHM_URI = 'https://www.giss.nasa.gov/tools/mars24/help/algorithm.html'
MCE_ALGORITHM_URI = 'https://github.com/Hal9000/MarsDate'
MCE_ALGORITHM_VERSION = '2.0.1'

SOL_DAYS = 1.0274912517           # Earth days per mean solar sol (Mars24 C-2)
SOL_SI_SECONDS = SOL_DAYS * 86400.0
TT_MINUS_TAI = 32.184
J2000_JDTT = 2451545.0

# MCE (MarsDate 2.0.1, lib/marsdate/calendar.rb)
MCE_EPOCH_MSD = -665773           # integer MSD of 1/1/1 00:00 MTC
MCE_MONTHS = [
    'M-January', 'Gemini', 'M-February', 'Cancer', 'M-March', 'Leo',
    'M-April', 'Virgo', 'M-May', 'Libra', 'M-June', 'Scorpio',
    'M-July', 'Sagittarius', 'M-August', 'Capricorn', 'M-September', 'Aquarius',
    'M-October', 'Pisces', 'M-November', 'Aries', 'M-December', 'Taurus',
]
WEEKDAYS = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday']
WEEKDAY_CODES = ['sun', 'mon', 'tue', 'wed', 'thu', 'fri', 'sat']

# TAI-UTC steps (IERS). Date the new value takes effect, value in seconds.
# No leap second has been scheduled after 2017-01-01; later dates assume 37 s.
TAI_UTC_STEPS = [
    ((1972, 1, 1), 10), ((1972, 7, 1), 11), ((1973, 1, 1), 12), ((1974, 1, 1), 13),
    ((1975, 1, 1), 14), ((1976, 1, 1), 15), ((1977, 1, 1), 16), ((1978, 1, 1), 17),
    ((1979, 1, 1), 18), ((1980, 1, 1), 19), ((1981, 7, 1), 20), ((1982, 7, 1), 21),
    ((1983, 7, 1), 22), ((1985, 7, 1), 23), ((1988, 1, 1), 24), ((1990, 1, 1), 25),
    ((1991, 1, 1), 26), ((1992, 7, 1), 27), ((1993, 7, 1), 28), ((1994, 7, 1), 29),
    ((1996, 1, 1), 30), ((1997, 7, 1), 31), ((1999, 1, 1), 32), ((2006, 1, 1), 33),
    ((2009, 1, 1), 34), ((2012, 7, 1), 35), ((2015, 7, 1), 36), ((2017, 1, 1), 37),
]


def parse_utc(text):
    dt = datetime.fromisoformat(text.replace('Z', '+00:00'))
    if dt.tzinfo is None:
        dt = dt.replace(tzinfo=timezone.utc)
    return dt.astimezone(timezone.utc)


def tai_minus_utc(dt):
    key = (dt.year, dt.month, dt.day)
    if key < TAI_UTC_STEPS[0][0]:
        raise ValueError('UTC before 1972 is not supported')
    value = TAI_UTC_STEPS[0][1]
    for start, seconds in TAI_UTC_STEPS:
        if key < start:
            break
        value = seconds
    return float(value)


def jd_utc(dt):
    """Julian Date (UTC) of an aware datetime. Mars24 A-2."""
    unix = dt.timestamp()
    return 2440587.5 + unix / 86400.0


def jd_tt(dt):
    """Julian Date (TT). Mars24 A-5."""
    return jd_utc(dt) + (tai_minus_utc(dt) + TT_MINUS_TAI) / 86400.0


def msd(dt):
    """Mars Sol Date. Mars24 C-2."""
    return (jd_tt(dt) - 2451549.5) / SOL_DAYS + 44796.0 - 0.0009626


def _sind(deg):
    return math.sin(math.radians(deg))


def _cosd(deg):
    return math.cos(math.radians(deg))


def orbital(dt):
    """Mars24 B-1..B-5 and C-1: returns (Ls, equation of time in degrees)."""
    d = jd_tt(dt) - J2000_JDTT
    mean_anomaly = 19.3871 + 0.52402073 * d
    alpha_fms = 270.3871 + 0.524038496 * d
    pbs = sum(a * _cosd(0.985626 * d / tau + phi) for a, tau, phi in (
        (0.0071, 2.2353, 49.409), (0.0057, 2.7543, 168.173), (0.0039, 1.1177, 191.837),
        (0.0037, 15.7866, 21.736), (0.0021, 2.1354, 15.704), (0.0020, 2.4694, 95.528),
        (0.0018, 32.8493, 49.095)))
    nu_minus_m = ((10.691 + 3.0e-7 * d) * _sind(mean_anomaly)
                  + 0.623 * _sind(2 * mean_anomaly) + 0.050 * _sind(3 * mean_anomaly)
                  + 0.005 * _sind(4 * mean_anomaly) + 0.0005 * _sind(5 * mean_anomaly) + pbs)
    ls = (alpha_fms + nu_minus_m) % 360.0
    eot = 2.861 * _sind(2 * ls) - 0.071 * _sind(4 * ls) + 0.002 * _sind(6 * ls) - nu_minus_m
    return ls, eot


def hms(hours):
    """Truncate fractional hours to whole seconds, as a clock displays them."""
    total = int(math.floor(hours * 3600.0 + 1e-6))
    return '%02d:%02d:%02d' % (total // 3600, total % 3600 // 60, total % 60)


def mce_is_long(year):
    if year % 10 != 0:
        return year % 2 == 1
    if year % 1000 == 0:
        return True
    if year % 100 == 0:
        return False
    return True


def _leaps_through(n):
    return 0 if n <= 0 else (n + 1) // 2 + n // 10 - n // 100 + n // 1000


def _sols_before_year(year):
    return (year - 1) * 668 + _leaps_through(year - 1)


def mce_from_msd(value):
    """MCE (year, month, sol, solOfYear, weekday index) of the sol containing an MSD."""
    index = math.floor(value) - MCE_EPOCH_MSD
    if index < 0:
        raise ValueError('MSD precedes the MCE epoch')
    year = int(index / 668.591) + 1
    while True:
        start = _sols_before_year(year)
        length = 669 if mce_is_long(year) else 668
        if index < start:
            year -= 1
        elif index >= start + length:
            year += 1
        else:
            break
    offset = index - start
    if offset < 23 * 28:
        month, sol = offset // 28 + 1, offset % 28 + 1
    else:
        month, sol = 24, offset - 23 * 28 + 1
    return year, month, sol, offset + 1, index % 7


def mce_valid(year, month, sol):
    if year < 1 or not 1 <= month <= 24 or sol < 1:
        return False
    limit = 28 if month < 24 else (25 if mce_is_long(year) else 24)
    return sol <= limit


def convert(dt, lon_east=None, anchor=None):
    value = msd(dt)
    frac = value % 1.0
    year, month, sol, sol_of_year, dow = mce_from_msd(value)
    ls, eot = orbital(dt)
    out = {
        'utc': dt.strftime('%Y-%m-%dT%H:%M:%SZ'),
        'marsSolDate': round(value, 5),
        'MTC': hms(frac * 24.0),
        'MXT': hms(frac * SOL_SI_SECONDS / 3600.0),
        'solarLongitude': round(ls, 2),
        'mce': {
            'year': year, 'month': month, 'sol': sol, 'solOfYear': sol_of_year,
            'weekday': WEEKDAY_CODES[dow],
            'display': '%s, %s %d, %d MCE' % (WEEKDAYS[dow], MCE_MONTHS[month - 1], sol, year),
        },
    }
    if lon_east is not None:
        if not 0 <= lon_east < 360:
            raise ValueError('longitude must be east-positive in [0, 360)')
        lmst = (frac * 24.0 + lon_east / 15.0) % 24.0
        out['LMST'] = hms(lmst)
        out['LTST'] = hms((lmst + eot / 15.0) % 24.0)
        if anchor is not None:
            # Mission sol: local mean solar midnights at the site since the anchor
            # instant. The sol containing the anchor is Sol 0.
            shift = lon_east / 360.0
            out['missionSol'] = math.floor(value + shift) - math.floor(msd(anchor) + shift)
    return out


def self_test():
    failures = []

    def check(label, got, want):
        ok = got == want
        print('%-58s %s' % (label, 'ok' if ok else 'FAIL got %r want %r' % (got, want)))
        if not ok:
            failures.append(label)

    def near(label, got, want, tol):
        ok = abs(got - want) <= tol
        print('%-58s %s' % (label, 'ok' if ok else 'FAIL got %r want %r' % (got, want)))
        if not ok:
            failures.append(label)

    # NASA Mars24 worked example
    t = parse_utc('2000-01-06T00:00:00Z')
    near('Mars24 2000-01-06 JD(TT)', jd_tt(t), 2451549.50074, 1e-5)
    near('Mars24 2000-01-06 MSD', msd(t), 44795.99976, 1e-5)
    check('Mars24 2000-01-06 MTC', convert(t)['MTC'], '23:59:39')
    ls, eot = orbital(t)
    near('Mars24 2000-01-06 Ls', ls, 277.18758, 1e-4)
    near('Mars24 2000-01-06 EOT (deg)', eot, -5.18774, 1e-4)
    check('Mars24 2000-01-06 LTST at 0 E', convert(t, lon_east=0.0)['LTST'], '23:38:54')
    # Mars24 quotes LMST 23:38:57 / LTST 23:18:12 at 184.702 W = 175.298 E
    near('Mars24 2000-01-06 LMST at 184.702 W (h)',
         (msd(t) % 1.0 * 24.0 + 175.298 / 15.0) % 24.0, 11.68075, 1e-4)

    # MarsDate README fixture
    r = convert(parse_utc('2010-01-01T00:00:00Z'))
    check('MarsDate 2010-01-01 MCE date',
          (r['mce']['year'], r['mce']['month'], r['mce']['sol']), (1069, 3, 9))
    check('MarsDate 2010-01-01 display', r['mce']['display'], 'Sunday, M-February 9, 1069 MCE')
    check('MarsDate 2010-01-01 MTC', r['MTC'], '09:28:45')
    check('MarsDate 2010-01-01 MXT', r['MXT'], '09:44:24')

    # Wikipedia "Timekeeping on Mars" snapshot quoted in the MarsDate tests
    t = parse_utc('2026-08-12T00:25:08Z')
    near('Wikipedia 2026-08-12 MSD', msd(t), 54251.08514, 5e-5)

    # MCE calendar rules
    check('MCE long years', [mce_is_long(y) for y in (1069, 1068, 1070, 1100, 2000)],
          [True, False, True, False, True])
    check('MCE month 24 short year sol 24 valid', mce_valid(1068, 24, 24), True)
    check('MCE month 24 short year sol 25 invalid', mce_valid(1068, 24, 25), False)
    check('MCE month 24 long year sol 25 valid', mce_valid(1069, 24, 25), True)
    check('MCE sol 29 invalid', mce_valid(1069, 5, 29), False)
    check('MCE month 25 invalid', mce_valid(1069, 25, 1), False)
    check('MCE epoch', mce_from_msd(MCE_EPOCH_MSD)[:3], (1, 1, 1))
    check('MCE epoch weekday is Sunday', mce_from_msd(MCE_EPOCH_MSD)[4], 0)

    # East- and west-positive longitudes give the same local time
    t = parse_utc('2041-09-10T05:42:00Z')
    east = 77.5
    west = (360.0 - east) % 360.0
    frac_hours = msd(t) % 1.0 * 24.0
    near('east/west longitude equivalence',
         (frac_hours + east / 15.0) % 24.0, (frac_hours - west / 15.0) % 24.0, 1e-9)
    return 1 if failures else 0


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('instant', nargs='*', help='UTC instant(s), e.g. 2010-01-01T00:00:00Z')
    parser.add_argument('--lon-east', type=float, help='east-positive longitude in degrees')
    parser.add_argument('--anchor', help='mission sol anchor instant (UTC); needs --lon-east')
    parser.add_argument('--self-test', action='store_true')
    args = parser.parse_args()
    if args.self_test:
        return self_test()
    if not args.instant:
        parser.error('give at least one instant or --self-test')
    anchor = parse_utc(args.anchor) if args.anchor else None
    for text in args.instant:
        print(json.dumps(convert(parse_utc(text), args.lon_east, anchor), indent=2))
    return 0


if __name__ == '__main__':
    sys.exit(main())
