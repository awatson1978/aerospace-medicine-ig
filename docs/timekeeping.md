# Timekeeping - Aerospace Medicine Implementation Guide v0.8.1

* [**Table of Contents**](toc.md)
* **Timekeeping**

## Timekeeping

### Overview

A clinical record is a timeline. On Earth the timeline is easy to take for granted: every system agrees on UTC, a day is 86,400 SI seconds, and a calendar date has twelve months. Away from Earth none of that holds. A Mars sol is about 39 minutes 35 seconds longer than a day, local clocks depend on longitude, and no Mars calendar is official. Clocks on the Moon run at a different rate from clocks on Earth.

This page defines how this guide carries off-Earth time in FHIR. Mars time is modeled now. Lunar time, clock synchronization and lunar calendars are planned and have placeholder sections below.

The word **time** hides at least four different things:

| | | |
| :--- | :--- | :--- |
| Absolute physical instant | `2041-09-11T05:54:00Z` | Native FHIR`instant`,`dateTime`,`Period`,`Timing` |
| Continuous planetary coordinate | Mars Sol Date 59612.91024 | [Mars Time Coordinate](StructureDefinition-mars-time-coordinate.md) |
| Local or coordinated clock readout | 03:00:44 LMST at Jezero | `display`and`displayScale`in the Mars Time Coordinate |
| Human or mission calendar | Wednesday, M-December 17, 1085 MCE; Sol 189 | [MCE Calendar Date](StructureDefinition-mce-calendar-date.md),[Mission Sol](StructureDefinition-mission-sol.md) |

Collapsing these into one FHIR `dateTime` creates ambiguity exactly where medicine cannot afford it. The model used here is layered instead:

**FHIR absolute instant → Mars continuous coordinate → one or more projections** (MTC, MXT, LMST, LTST, an MCE calendar date, a mission sol).

The clinical fact stays fixed even when its human representation changes, and a FHIR server that has never heard of Mars time can still sort, search and exchange the record.

### Rules

1. A Mars calendar or local-time representation**SHALL NOT**replace a FHIR-required absolute timestamp when the physical instant is known.
1. Mars time representations**SHALL**be treated as alternate representations of the same clinical event time, unless they are explicitly mission-relative scheduling constructs such as a mission sol.
1. Durations**SHALL**be expressed in SI units. A stretched Mars hour, minute or second**SHALL NOT**be encoded as UCUM`h`,`min`or`s`.
1. The Martian Common Era calendar**SHALL**be identified explicitly as a calendar system and**SHALL NOT**be assumed to be the civil calendar of Mars.
1. LMST and LTST values**SHALL**include or resolve to the Mars surface location whose longitude was used to compute them.
1. Every machine-generated Mars representation**SHALL**identify the conversion algorithm and version used.

### Mars Time

#### Mars Sol Date and clock readouts

The **Mars Sol Date (MSD)** is a continuous count of mean solar sols, the Mars analog of a Julian Date. Its fractional part is the fraction of the sol elapsed since mean solar midnight at the prime meridian (the crater Airy-0). MSD is the one value the [Mars Time Coordinate](StructureDefinition-mars-time-coordinate.md) extension requires. Every clock readout is derived from it, so two readouts of the same instant cannot drift apart.

| | | |
| :--- | :--- | :--- |
| **MTC**(Coordinated Mars Time) | Mean solar time at the prime meridian, shown as 24 stretched hours per sol. NASA's Mars24 calls the same quantity Mean Solar Time or Airy Mean Time. It is a convention, not a ratified standard. | No |
| **MXT**(Mars Extended Time) | The same elapsed part of the sol, counted in SI hours, minutes and seconds, so the readout runs to about 24:39:35. | No |
| **LMST**(Local Mean Solar Time) | Mean solar time at a stated longitude. Progresses uniformly; the usual basis for a settlement or mission clock. | Yes |
| **LTST**(Local True Solar Time) | Apparent solar time at a stated longitude: LMST plus the Mars equation of time. Follows the actual Sun and can differ from LMST by about 50 minutes. | Yes |

The codes are defined in [TimeScaleCS](CodeSystem-time-scale-cs.md), which also holds `UTC`, `TAI` and `TT` and is shared across planetary bodies. [MarsTimeScaleVS](ValueSet-mars-time-scale-vs.md) selects the four Mars readouts.

A Mars clock readout is a display string, not a FHIR `time`. FHIR `time` and `dateTime` reject hour 24, which MXT reaches every sol, and an MTC "second" is about 2.7% longer than an SI second.

#### Longitude convention

Local solar time depends on longitude, so the direction of longitude must be unambiguous. The [Areographic Coordinates](StructureDefinition-areographic-coordinates.md) extension uses planetocentric latitude and **east-positive longitude, 0 ≤ λ < 360**, the IAU convention used for modern Mars mapping. NASA's Mars24 publishes its local-time formulas with west-positive longitude. Convert before using them:

```
longitudeWest = (360 - longitudeEast) mod 360
LMST = MTC + longitudeEast / 15        (hours, modulo 24)
LTST = LMST + equationOfTime / 15      (equation of time in degrees)

```

Confusing the two directions at 135°E displaces a local clock by nine hours.

#### The Martian Common Era calendar

The Martian Common Era (MCE) calendar was created by Hal E. Fulton in 2008. It is one of dozens of proposed Mars calendars and is recognized by no space agency or government. This guide carries it as an optional human-readable projection through the [MCE Calendar Date](StructureDefinition-mce-calendar-date.md) extension, and names it with a code from [MarsCalendarSystemCS](CodeSystem-mars-calendar-system-cs.md) so that another calendar can be added later without changing clinical resources.

* **24 months.** Terrestrial month names alternate with zodiac names: M-January, Gemini, M-February, Cancer, M-March, Leo, M-April, Virgo, M-May, Libra, M-June, Scorpio, M-July, Sagittarius, M-August, Capricorn, M-September, Aquarius, M-October, Pisces, M-November, Aries, M-December, Taurus.
* **Month length.** Months 1 to 23 have 28 sols. Month 24 (Taurus) has 24 sols in a short year and 25 in a long year.
* **Year length.** A short year has 668 sols and a long year 669. Odd years are long and even years short, except that multiples of 10 are long, multiples of 100 are short, and multiples of 1000 are long.
* **Week.** A continuous seven-sol week ([MCEWeekdayCS](CodeSystem-mce-weekday-cs.md)) that is not reset at year boundaries. 1/1/1 MCE is a Sunday.
* **Epoch.** 1/1/1 MCE is the sol containing the northern vernal equinox nearest the start of the terrestrial Common Era, beginning at prime-meridian mean midnight: integer MSD −665773 in MarsDate 2.0.1. The solar-longitude series behind that constant is fitted for roughly 1874 to 2127, so year 1 is an extrapolation and the epoch is a frozen convention, not a measurement. This is why rule 6 requires the algorithm and version.

An MCE date names a sol at the prime meridian, not an instant and not a local date. A site east of the prime meridian reaches local midnight before the MCE date changes. In the [appendicitis example](Encounter-Emergency-Appendicitis-Sol189.md) the encounter starts at 03:00 local time at Jezero while it is still 21:50 MTC on the previous MCE sol.

An MCE date such as `1085-23-17` cannot be written as a FHIR `date`, which permits only months 01 to 12.

#### Mission Sol

"Sol 189" is an ordinal relative to a mission event. It is not an MCE day number and not an MSD. The [Mission Sol](StructureDefinition-mission-sol.md) extension carries the number together with what makes it computable: an anchor instant, a reference to the mission encounter, or both.

Unless the mission's own definition says otherwise, this guide counts as follows: **Sol 0 is the sol containing the anchor instant, and the number increases at each local mean solar midnight at the mission site.**

These terms look interchangeable and are not:

| | |
| :--- | :--- |
| [Flight Day](StructureDefinition-flight-day.md)189 | Earth days relative to launch |
| Mission Sol 189 | Mars sols relative to a mission-defined surface epoch |
| MCE date | A civil calendar date at the prime meridian |
| MSD | A continuous global Mars time coordinate |
| LMST | A local mean solar clock |

### Clinical Semantics

#### Which elements to annotate

The Mars Time Coordinate and MCE Calendar Date extensions attach to the temporal primitive, not to the resource. Typical carriers are `Observation.effective[x]`, `Procedure.performed[x]`, `Encounter.period.start` and `.end`, `MedicationAdministration.effective[x]`, `Specimen.collection.collected[x]`, and `Communication.sent` and `.received`.

Annotate the `start` and `end` of a `Period` independently. The two ends can fall on different sols.

#### Durations stay SI

A dose interval of 8 h, an infusion over 30 min and an exercise session of 45 min are SI durations on Mars as on Earth. One sol is 1.0274912517 Earth days (88,775.244 SI seconds), so a quarter of a sol is not 6 h. If a protocol means "once every quarter-sol", model that planetary schedule explicitly.

FHIR `Timing.repeat.periodUnit = d` means a 24-hour day. It **SHALL NOT** be read as a sol.

#### Circadian observations need both clocks

Sleep and circadian data are where UTC alone is insufficient. "At what physical instant did melatonin onset occur?" and "at what local solar phase did it occur?" are different questions. An observation that carries the [Circadian Phase](StructureDefinition-circadian-phase.md) extension can carry the absolute instant, the MSD, and an LMST or LTST readout with the subject's location. LTST follows actual sunlight and suits light-exposure analysis; LMST progresses uniformly and suits scheduling.

#### Event time is not receipt time

With a one-way light time of 3 to 22 minutes, a measurement has several legitimate timestamps: when the crew took it, when it was transmitted, when Earth received it and when the record system ingested it. `Observation.effective[x]` remains the event time. Transmission and receipt belong in communication resources and provenance, and the [Communication Delay](StructureDefinition-communication-delay.md) and [Communication Latency](StructureDefinition-communication-latency.md) extensions describe the link without touching the clinical timestamp.

### Artifacts

| | |
| :--- | :--- |
| [Mars Time Coordinate](StructureDefinition-mars-time-coordinate.md) | Mars Sol Date for an existing FHIR timestamp, with an optional clock readout |
| [MCE Calendar Date](StructureDefinition-mce-calendar-date.md) | Optional MCE civil-calendar projection |
| [Mission Sol](StructureDefinition-mission-sol.md) | Mission-relative sol number with explicit epoch |
| [TimeScaleCS](CodeSystem-time-scale-cs.md),[MarsTimeScaleVS](ValueSet-mars-time-scale-vs.md) | UTC, TAI, TT, MTC, MXT, LMST, LTST |
| [MarsCalendarSystemCS](CodeSystem-mars-calendar-system-cs.md),[MarsCalendarSystemVS](ValueSet-mars-calendar-system-vs.md) | Calendar systems, starting with MCE |
| [MCEWeekdayCS](CodeSystem-mce-weekday-cs.md),[MCEWeekdayVS](ValueSet-mce-weekday-vs.md) | Days of the MCE week |
| [mars-msd](SearchParameter-mars-msd.md) | Number search on the Mars Sol Date |
| [mission-sol](SearchParameter-mission-sol.md) | Number search on the mission sol |
| [Areographic Coordinates](StructureDefinition-areographic-coordinates.md) | Now states planetocentric, east-positive longitude |

Examples:

* [Timekeeping Fixture - 2010-01-01](Observation-Timekeeping-Fixture-2010-01-01.md): an observation time annotated with MSD, MTC and an MCE date.
* [Autonomous Medical Encounter - Appendicitis Sol 189](Encounter-Emergency-Appendicitis-Sol189.md): mission sol on the encounter, and MSD, LMST at the [Jezero habitat](Location-MarsHabitat-Jezero.md) and MCE date on each end of the period.

An annotated timestamp looks like this:

```
{
  "resourceType": "Observation",
  "status": "final",
  "code": { "text": "Timekeeping conformance fixture (no clinical content)" },
  "effectiveDateTime": "2010-01-01T00:00:00Z",
  "_effectiveDateTime": {
    "extension": [
      {
        "url": "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-time-coordinate",
        "extension": [
          { "url": "marsSolDate", "valueDecimal": 48346.39498 },
          { "url": "displayScale", "valueCode": "MTC" },
          { "url": "display", "valueString": "09:28:45 MTC" },
          { "url": "algorithm", "valueUri": "https://www.giss.nasa.gov/tools/mars24/help/algorithm.html" },
          { "url": "algorithmVersion", "valueString": "AM2000" }
        ]
      },
      {
        "url": "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mce-calendar-date",
        "extension": [
          { "url": "calendar", "valueCode": "mce" },
          { "url": "year", "valuePositiveInt": 1069 },
          { "url": "month", "valuePositiveInt": 3 },
          { "url": "sol", "valuePositiveInt": 9 },
          { "url": "weekday", "valueCode": "sun" },
          { "url": "display", "valueString": "Sunday, M-February 9, 1069 MCE" },
          { "url": "algorithm", "valueUri": "https://github.com/Hal9000/MarsDate" },
          { "url": "algorithmVersion", "valueString": "2.0.1" }
        ]
      }
    ]
  }
}

```

#### Searching

The Mars Sol Date is a plain number, so ordered comparison works without stretching FHIR's ISO `date` search syntax. To retrieve the observations of one sol:

```
GET [base]/Observation?mars-msd=ge59612&mars-msd=lt59613

```

Mission sols are comparable only within one mission, so combine the parameter with a patient or mission filter:

```
GET [base]/Encounter?mission-sol=189&subject=Patient/MarsCrewMember2

```

The ordinary date search stays authoritative for clinical chronology:

```
GET [base]/Observation?date=ge2041-09-11T00:00:00Z

```

### Conformance Test Vectors

Two implementations should compute the same Mars values and reject the same invalid data. The vectors below are published by their sources and are reproduced by `scripts/mars_time.py --self-test` in this guide's repository, which generated every Mars value in the examples.

| | | |
| :--- | :--- | :--- |
| `2000-01-06T00:00:00Z` | MSD 44795.99976; MTC 23:59:39; Ls 277.19° | NASA Mars24 worked example |
| `2010-01-01T00:00:00Z` | Sunday, M-February 9, 1069 MCE; MTC 09:28:45; MXT 09:44:24 | MarsDate |
| `2026-08-12T00:25:08Z` | MSD 54251.08514 | Wikipedia (quoted in MarsDate test suite) |

MSD values are given to five decimal places (about one second). The underlying solar-longitude model does not justify finer agreement.

Boundary cases:

| | |
| :--- | :--- |
| Month 24, short year, sol 24 | valid |
| Month 24, short year, sol 25 | invalid |
| Month 24, long year, sol 25 | valid |
| Any month, sol 29 | invalid |
| MCE month 25 | invalid |
| MXT readout between 24:00 and 24:39 | valid as a Mars display string; invalid as a FHIR`time` |
| FHIR`dateTime`with hour 24 | invalid |
| LMST or LTST display without a location | invalid |
| East-positive versus west-positive conversion | same local time |
| MTC and MXT readouts of one MSD | same instant |
| An instant just before and just after Mars midnight | exactly one MCE sol each |
| UTC → MSD → UTC | round trip within one second |

The extensions enforce the calendar and location rules as invariants (`mce-1` to `mce-3`, `mtc-1`, `msol-1`).

### Lunar Time

**Planned. No lunar time artifacts are defined yet.**

Lunar time is a different problem from Mars time, which is why it will get its own extensions next to the Mars ones and not a shared abstraction.

* **Clock rate.** A clock on the lunar surface runs faster than one on Earth by roughly 56 to 59 microseconds per Earth day, with smaller periodic variations. The effect is negligible for a clinical record and decisive for navigation and network synchronization.
* **Coordinated Lunar Time (LTC).** In April 2024 the White House Office of Science and Technology Policy directed NASA to work with other agencies and international partners on a lunar time standard, and in August 2024 the International Astronomical Union adopted resolutions on a lunar reference system and Lunar Coordinate Time. The standard is not yet final.
* **Solar day.** A lunar solar day lasts about 29.5 Earth days, so local solar time is an illumination and thermal parameter, not a civil clock. Crews are expected to keep a 24-hour schedule tied to a coordinated scale.

`TimeScaleCS` is shared so that lunar scales can be added as codes when they are defined. See the [Artemis](missions-artemis.md) page for the mission context.

### Clock Synchronization and Calendars

**Planned.** Future sections will cover network time distribution (NTP and its delay-tolerant successors), atomic clocks and time transfer for cislunar and deep-space assets, the provenance of a device clock (which scale it kept and when it was last synchronized), and lunar calendars.

### References

* [Allison M, McEwen M. A post-Pathfinder evaluation of areocentric solar coordinates with improved timing recipes for Mars seasonal/diurnal climate studies. Planetary and Space Science 48:215-235, 2000](https://doi.org/10.1016/S0032-0633%2899%2900092-6)
* [NASA GISS. Mars24 Sunclock: Algorithm and Worked Examples](https://www.giss.nasa.gov/tools/mars24/help/algorithm.html)
* [Fulton HE. The Martian Common Era calendar (marscalendar.org)](https://marscalendar.org/)
* [MarsDate: a date-time library for a Martian calendar (GitHub)](https://github.com/Hal9000/MarsDate)
* [Timekeeping on Mars (Wikipedia)](https://en.wikipedia.org/wiki/Timekeeping_on_Mars)
* [Ashby N, Patla BR. A Relativistic Framework to Estimate Clock Rates on the Moon. The Astronomical Journal 168:112, 2024](https://doi.org/10.3847/1538-3881/ad643a)
* [FHIR R4 Datatypes](https://hl7.org/fhir/R4/datatypes.html)
* [FHIR R4 Extensibility](https://hl7.org/fhir/R4/extensibility.html)
* [FHIR R4 Search](https://hl7.org/fhir/R4/search.html)

