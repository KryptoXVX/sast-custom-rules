// ruleid: glappsec_unsafe-open-go
os.Open("/etc/passwd")

// ruleid: glappsec_unsafe-open-go
os.Open(absPath)

// ruleid: glappsec_unsafe-open-go
defer os.Open("/var/log/messages")

// ruleid: glappsec_unsafe-open-go
os.Open(f)

// ok: glappsec_unsafe-open-go
safeopen.OpenBeneath("/secure", "file.txt")