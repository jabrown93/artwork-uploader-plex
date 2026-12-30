import os
import sys

uid = int(os.environ.get("PUID") or 1000)
gid = int(os.environ.get("PGID") or 1000)
print(f"Starting with PUID={uid} and PGID={gid}", flush=True)
os.setgroups([])
os.setgid(gid)
os.setuid(uid)
os.execv(sys.executable, [sys.executable, "/app/src/artwork_uploader.py", *sys.argv[1:]])
