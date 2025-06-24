// ruleid: glappsec_unsafe_readfile
os.ReadFile("/etc/shadow")

// ruleid: glappsec_unsafe_readfile
os.ReadFile(path)

// ruleid: glappsec_unsafe_readfile
defer os.ReadFile("/etc/passwd")

// ruleid: glappsec_unsafe_readfile
os.ReadFile(f)

// ok: glappsec_unsafe_readfile
safeopen.ReadFileBeneath("/secure", "file.txt")
