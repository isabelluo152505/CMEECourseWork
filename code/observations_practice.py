import csv


def load_observations(path):
    with open(path, newline="", encoding="utf-8") as stream:
        return list(csv.DictReader(stream))

def parse_count(count_text):
    if not isinstance(count_text, str):
        raise ValueError("count must be text")

    if count_text == "":
        return None

    count = int(count_text)

    if count < 0:
        raise ValueError("count cannot be negative")

    return count


def summarise_site(rows, site):    
    if not isinstance(rows, list):
        raise ValueError("rows must be a list")


    if not isinstance(site, str) or site == "":
        raise ValueError("site must be non-empty text")

    known_total = None
    missing_count = 0
    seen = set()

    for row in rows:
        if not isinstance(row, dict):
            raise ValueError("each row must be a dictionary")

        if set(row) != {"site", "date", "count"}:
            raise ValueError("each row must have site, date and count only")

        for field in ("site", "date", "count"):
            if not isinstance(row[field], str):
                raise ValueError("all field values must be text")

        if row["site"] == "" or row["date"] == "":
            raise ValueError("site and date cannot be empty")

        count = parse_count(row["count"])

        if row["site"] != site:
            continue

        record = (row["site"], row["date"], row["count"])
        if record in seen:
            continue
        seen.add(record)

        

        if count is None:
            missing_count += 1
        else:
            if known_total is None:
                known_total = count
            else:
                known_total += count

    return known_total, missing_count


# Deliberately faulty teaching example, used only for comparison.
def suggested_total(rows, site):
    total = 0
    seen = set()
    for row in rows:
        record = (row["site"], row["date"], row["count"])
        if record in seen:
            continue
        seen.add(record)
        if row["site"] == site and row["count"] != "":
            total += int(row["count"])
    return total



if __name__ == "__main__":
    rows = load_observations("data/bootcamp_observations.csv")
    for site in sorted({row["site"] for row in rows}):
        print(f"{site}: {summarise_site(rows, site)}")

