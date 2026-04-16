# Calendar

I had Claude-Sonnet 4.6 figure out the meanings of the `calendar_dates.txt` entries in the 2024 feed; below is a mix of my and Claude's notes.

## Original feed's `calendar_dates.txt`

The original feed uses **only `calendar_dates.txt`** (all rows are `exception_type=1`, i.e. service added) with no base `calendar.txt`. The service IDs break down into clear roles:

| Service(s) | Day type | Notes |
|---|---|---|
| **5, 8** | Monday–Friday | Core weekday pair, run together throughout the whole period |
| **6, 9** | Saturday | Run together; service 9 absent on holiday Saturdays |
| **7, 10** | Sunday | Run together throughout |
| **1, 2, 3** | Weekday / Sat / Sun | Extra services only present Jan–Feb; likely a seasonal school-period supplement — **not included** for present day |
| **11** | Holidays (any dow) | Replaces 5+8 on weekday holidays; runs alone or with Carnival special |
| **4** | Carnival (Mon+Tue) | Ran alongside 11 on Carnival days only |
| **12** | Good Friday only | Replaced all other services |
| **13** | Holiday Saturday | Ran alongside 6, replacing 9 (e.g. on May 25) |

The holiday mapping confirmed against official Argentine holidays (https://www.argentina.gob.ar/jefatura/feriados-nacionales-2026 and https://www.calendarr.com/argentina/feriados-argentina/).

---

## What was generated

**`calendar.txt`** — a 3-month base calendar (Apr 15 – Jul 15 2026) covering the 6 regular services (5, 6, 7, 8, 9, 10).

**`calendar_dates.txt`** — holiday overrides for the remaining public holidays in that window:

| Date | Holiday | Action |
|---|---|---|
| May 1 (Fri) | Día del Trabajador | Remove 5+8, add 11 |
| May 25 (Mon) | Revolución de Mayo | Remove 5+8, add 11 |
| Jun 15 (Mon) | Güemes (trasladado) | Remove 5+8, add 11 |
| Jun 20 (Sat) | Belgrano (inamovible) | Remove 9, add 13 |
| Jul 13 (Mon) | Independencia (trasladado from Jul 9 Thu) | Remove 5+8, add 11 |

**Important caveats:**
- Services **4** (Carnival) and **12** (Good Friday) have no dates remaining in this window — they've already passed in 2026.
- Services **1/2/3** (winter supplement) are excluded since they only appeared Jan–late Feb in the source data.
- You should **extend the end date** and add new holiday overrides as the Argentine government publishes them (bridge days/"turísticos" are declared by decree and can change year to year).
- The July 10 "día no laborable turístico" (bridge after July 9 Independencia) is a non-mandatory tourist day — based on the original data's treatment of May 25 "turístico" bridges, you may want to add a service 13 entry for it if the operator historically treats it as a holiday schedule.
