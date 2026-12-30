#!/usr/bin/env python3
"""Calendar helper for Zecaro prompt clarifier: every date in a plan is computed here, never in the head.

Usage:
    python calendar.py 2026-12-01 2026-12-31
    python calendar.py 2026-12-01 2026-12-31 --equal 4

Prints, for the period:
  - day count, start and end weekday, month length when the period is a whole month
  - Monday-based blocks (calendar weeks), each with dates, weekday range and day count
  - the leftover days before the first Monday, if the period does not start on one
  - with --equal N: an alternative of N equal chunks, so rule 21/33 gets a named alternative
  - the weekday of every boundary, so "the last day of block N" can be checked (rule 43)
"""
import argparse
import datetime as dt

WEEKDAYS = {
    0: "Monday", 1: "Tuesday", 2: "Wednesday", 3: "Thursday",
    4: "Friday", 5: "Saturday", 6: "Sunday",
}


def day(d):
    return "%s (%s)" % (d.strftime("%d.%m.%Y"), WEEKDAYS[d.weekday()])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("start")
    ap.add_argument("end")
    ap.add_argument("--equal", type=int, default=0,
                    help="print an alternative of N equal chunks")
    a = ap.parse_args()
    s = dt.date.fromisoformat(a.start)
    e = dt.date.fromisoformat(a.end)
    if e < s:
        raise SystemExit("end is before start")

    days = (e - s).days + 1
    print("period: %s - %s" % (day(s), day(e)))
    print("days: %d" % days)
    if s.day == 1 and (e + dt.timedelta(days=1)).day == 1:
        print("whole month: %s, length %d" % (s.strftime("%m.%Y"), days))

    if s.weekday() != 0:
        first_monday = s + dt.timedelta(days=(7 - s.weekday()))
        print("before the first Monday: %s - %s (%d d., weekend=%s)" % (
            day(s), day(first_monday - dt.timedelta(days=1)),
            (first_monday - s).days,
            "yes" if any(d.weekday() >= 5 for d in
                         [s + dt.timedelta(days=i) for i in range((first_monday - s).days)]) else "no"))

    print("\nblocks by calendar weeks (Mon-Sun):")
    blocks = []
    d = s
    cur = []
    while d <= e:
        if d.weekday() == 0 and cur:
            blocks.append(cur)
            cur = []
        cur.append(d)
        d += dt.timedelta(days=1)
    if cur:
        blocks.append(cur)
    total = 0
    for i, b in enumerate(blocks, 1):
        total += len(b)
        print("  %d) %s - %s, %d d., %s-%s" % (
            i, b[0].strftime("%d.%m"), b[-1].strftime("%d.%m.%Y"), len(b),
            WEEKDAYS[b[0].weekday()], WEEKDAYS[b[-1].weekday()]))
        print("     last day of block %d: %s" % (i, day(b[-1])))
    print("  total days: %d (must equal %d)" % (total, days))

    if a.equal:
        n = a.equal
        base, extra = divmod(days, n)
        print("\nalternative: %d equal blocks" % n)
        d = s
        for i in range(n):
            size = base + (1 if i < extra else 0)
            b_end = d + dt.timedelta(days=size - 1)
            print("  %d) %s - %s, %d d., starts %s" % (
                i + 1, d.strftime("%d.%m"), b_end.strftime("%d.%m.%Y"), size,
                WEEKDAYS[d.weekday()]))
            d = b_end + dt.timedelta(days=1)
        print("  total: %d" % days)


if __name__ == "__main__":
    main()
