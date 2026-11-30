"""Fetch public World Bank data for Canada, 2015-2025, into seeds/*.csv.

Indicators (World Bank API, no key needed):
  GDP (current US$)            NY.GDP.MKTP.CD
  Exports of goods/services   NE.EXP.GNFS.CD
  Imports of goods/services   NE.IMP.GNFS.CD
  Inflation, consumer prices  FP.CPI.TOTL.ZG

Run from the canada_macro/ folder:  python3 scripts/fetch_world_bank.py
Output: seeds/canada_gdp.csv, seeds/canada_trade.csv, seeds/canada_inflation.csv
Each CSV has: year, indicator, value
"""
import csv
import json
import urllib.request
from pathlib import Path

BASE = "https://api.worldbank.org/v2/country/CAN/indicator"
INDICATORS = {
    "canada_gdp": ["NY.GDP.MKTP.CD"],
    "canada_trade": ["NE.EXP.GNFS.CD", "NE.IMP.GNFS.CD"],
    "canada_inflation": ["FP.CPI.TOTL.ZG"],
}
YEARS = "2015:2025"

def fetch(indicator):
    url = f"{BASE}/{indicator}?date={YEARS}&format=json&per_page=100"
    with urllib.request.urlopen(url, timeout=30) as resp:
        payload = json.load(resp)
    rows = []
    for item in payload[1] or []:
        if item.get("value") is None:
            continue
        rows.append(
            {
                "year": int(item["date"]),
                "indicator": item["indicator"]["id"],
                "value": float(item["value"]),
            }
        )
    return sorted(rows, key=lambda r: (r["indicator"], r["year"]))

def main():
    seeds = Path(__file__).resolve().parent.parent / "seeds"
    seeds.mkdir(exist_ok=True)
    for name, indicators in INDICATORS.items():
        rows = []
        for indicator in indicators:
            rows.extend(fetch(indicator))
        out = seeds / f"{name}.csv"
        with out.open("w", newline="", encoding="utf-8") as f:
            writer = csv.DictWriter(f, fieldnames=["year", "indicator", "value"])
            writer.writeheader()
            writer.writerows(rows)
        print(f"Wrote {out} ({len(rows)} rows)")

if __name__ == "__main__":
    main()
