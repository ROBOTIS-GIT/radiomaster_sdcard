# Copyright 2026 ROBOTIS CO., LTD.
# SPDX-License-Identifier: Apache-2.0
# Author: Eunsung Kim

"""Check the Pocket manifest, fork identity, notices, and 200-slot table."""

import csv
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def verify_notices(fw, files):
    # Check packaging and attribution, not whether distribution is authorized.
    require(fw["license"] == files[fw["id"]]["license"] == "GPL-2.0-only",
            "Inconsistent EdgeTX license")
    for item in files.values():
        if item["category"] == "sound":
            require(item["license"] == "NOASSERTION",
                    f"Review voice rights before assigning a license: {item['target']}")
    for name in ("LICENSE", "NOTICE.md", "THIRD_PARTY_LICENSES.md",
                 "LICENSES/Apache-2.0.txt", "LICENSES/GPL-2.0-only.txt",
                 "LICENSES/Pocket-notices.txt",
                 "LICENSES/GCC-runtime.txt", "LICENSES/Newlib.txt"):
        path = ROOT / name
        require(path.is_file() and path.read_bytes().strip(), f"Missing notice: {name}")
    notices = (ROOT / "LICENSES/Pocket-notices.txt").read_text(encoding="utf-8")
    require("tinyusb/LICENSE" in notices and "CMSIS_4/Include" in notices
            and "SPDX-License-Identifier: Apache-2.0" not in notices, "Component notices out of date")
    require(not (ROOT / "sdcard/RADIO/k1-estop.txt").exists(), "Never ship a saved stop state")
    require(not (ROOT / "sdcard/RADIO/radio.yml").exists(), "Never ship unit-specific radio settings")
    for name in ("README.md", "NOTICE.md"):
        require(fw["commit"] in (ROOT / name).read_text(encoding="utf-8"),
                f"Firmware source link out of date: {name}")


def main():
    manifest = json.loads((ROOT / "manifest.json").read_text(encoding="utf-8"))
    require(manifest["target"] == "radiomaster-pocket", "Unexpected radio target")
    files = {}
    targets = set()
    for item in manifest["files"]:
        name, target = item["id"], item["target"]
        require(name not in files, f"Duplicate ID: {name}")
        require(target.casefold() not in targets, f"Duplicate target: {target}")
        targets.add(target.casefold())
        path = (ROOT / item["source"]).resolve()
        require(ROOT / "sdcard" in path.parents and item["source"] == "sdcard/" + target,
                f"Invalid package path: {target}")
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        require(item["sha256"] == digest, f"Checksum mismatch: {target} (actual: {digest})")
        files[name] = item

    shipped = {str(p.relative_to(ROOT)) for p in (ROOT / "sdcard").rglob("*") if p.is_file()}
    listed = {item["source"] for item in files.values()} | {"sdcard/RADIO/k1-radio-name.txt"}
    require(shipped == listed, f"Unlisted or missing files: {sorted(shipped ^ listed)}")
    fw = manifest["firmware"]
    image = files[fw["id"]]
    require(not fw["workingTreeBuild"] and image["sha256"] == fw["sha256"]
            and image["source"] == fw["binPath"], "Inconsistent firmware metadata")
    require(re.fullmatch(r"[a-f0-9]{40}", fw["commit"])
            and re.fullmatch(r"[a-f0-9]{8,40}", fw["git"])
            and fw["commit"].startswith(fw["git"]), "Invalid firmware revision")
    version = fw["version"].split("-")[0]
    require(manifest["sdCardVersion"] == version.rsplit(".", 1)[0]
            and image["target"] == f"FIRMWARE/K1-{version}-POCKET.bin",
            "Firmware filename or SD version mismatch")
    raw = (ROOT / fw["binPath"]).read_bytes()
    boot, app = raw[:32768], raw[32768:]
    stamp = f"edgetx-pocket-{version} ({fw['git']})".encode()
    require(len(raw) <= 512 * 1024 and stamp in boot and stamp in app
            and f"EdgeTX ({fw['version']})".encode() in app, "Wrong Pocket image or Git stamp")
    # EdgeTX encodes an LCD line break as 0x1e in the About screen.
    require(f"custom branch of EdgeTX v{version}" in manifest["packageName"]
            and f"custom branch of EdgeTX\x1ev{version} (ROBOTIS K1)".encode() in app
            and b"ROBOTIS K1 custom branch" in app, "Missing K1 custom branch identification")
    verify_notices(fw, files)
    serial = (ROOT / "sdcard/RADIO/k1-radio-name.txt").read_text().strip()
    require(serial == fw["bootName"] == "SNPR50A0000"
            and re.findall(rb"K1BOOT: (SNPR50A[0-9]+)", app) == [serial.encode()],
            "Only the generic serial belongs in the package")
    with (ROOT / files["main-mode-table"]["source"]).open(encoding="ascii", newline="") as src:
        rows = list(csv.reader(line for line in src if line.strip() and not line.startswith("#")))
    require(len(rows) == 200, "Expected 200 CH11 slots")
    for i, row in enumerate(rows):
        require(len(row) == 3 and 1 <= len(row[0].strip()) <= 20
                and row[1:] == [str(1000 + i * 5), str(i - 100)], f"Invalid CH11 slot: {i}")
    print(f"PASS: {len(files)} files, {version} ({fw['git']}), {serial}, {len(rows)} slots")


if __name__ == "__main__":
    main()
