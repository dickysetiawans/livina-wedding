"""Package an already compiled Linux/amd64 binary; never includes .env credentials."""
from pathlib import Path
import hashlib
import io
import struct
import tarfile

root = Path(__file__).resolve().parents[2]
binary = root / "backend-go/prebuilt/livina-api"
header = binary.read_bytes()[:64]
if len(header) < 64 or header[:6] != b"\x7fELF\x02\x01" or struct.unpack_from("<H", header, 18)[0] != 62:
    raise SystemExit("Expected a Linux ELF64 amd64 binary at backend-go/prebuilt/livina-api")
files = [
    ".dockerignore", "LICENSE", "backend-go/Dockerfile.prebuilt",
    "backend-go/compose.small-vps.yaml", "backend-go/.env.small-vps.example",
    "backend-go/scripts/small-vps.sh", "backend-go/SMALL-VPS.md",
    "backend-go/prebuilt/livina-api",
]
files += [p.relative_to(root).as_posix() for directory in ["backend-go/migrations", "supabase/migrations"] for p in sorted((root / directory).glob("*.sql"))]
destination = root / "backend-go/dist/livina-small-vps-linux-amd64.tar.gz"
destination.parent.mkdir(parents=True, exist_ok=True)
with tarfile.open(str(destination), "w:gz", format=tarfile.PAX_FORMAT) as archive:
    for name in files:
        path = root / name
        info = archive.gettarinfo(str(path), arcname=name)
        info.uid = info.gid = 0
        info.uname = info.gname = "root"
        info.mode = 0o755 if name.endswith("/livina-api") or name.endswith(".sh") else 0o644
        data = path.read_bytes()
        if name != "backend-go/prebuilt/livina-api":
            data = data.replace(b"\r\n", b"\n")
        info.size = len(data)
        archive.addfile(info, io.BytesIO(data))
checksum = hashlib.sha256(destination.read_bytes()).hexdigest()
destination.with_suffix(destination.suffix + ".sha256").write_text(checksum + "  " + destination.name + "\n", encoding="utf-8")
print(destination)
print("SHA256:", checksum)
