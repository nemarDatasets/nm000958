"""Reconstruct the recording list in memory from the exact LABNIRS release."""
from collections import Counter
import hashlib
import re
from zipfile import ZipFile


def inventory(path, summary, pattern):
    with path.open("rb") as stream:
        if hashlib.file_digest(stream, "sha256").hexdigest() != summary["sha256"]:
            raise ValueError("Expected Repeat_fnirs.zip v1 from HHH")
    rows = []
    counts = Counter()
    with ZipFile(path) as archive:
        for member in archive.infolist():
            name = path.name + "!" + member.filename
            if not re.search(pattern, name):
                continue
            with archive.open(member) as data:
                next(data)
                if next(data).split(b",")[1] != b"flag":
                    raise ValueError("Missing LABNIRS flag column")
                flags = Counter(int(line.split(b",", 2)[1]) for line in data if line.strip())
            flags.pop(0, None)
            if flags == {2: 1, 1088: 120}:
                counts["repeatextra"] += 1
            elif flags[1088] in (23, 24) and flags == {2: 1, 1088: flags[1088], 4160: 6}:
                counts["repeat"] += 1
            else:
                raise ValueError("Unexpected trigger counts")
            rows.append(dict(path=name, size=member.file_size, format="generic:csv",
                             conditions=sorted(flags)))
    if counts != summary["runs"]:
        raise ValueError("Unexpected run totals")
    return {"recordings": rows, "exts": {"csv": len(rows)}}
