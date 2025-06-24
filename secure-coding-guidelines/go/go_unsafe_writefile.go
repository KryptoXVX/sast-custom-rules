// ruleid: glappsec_unsafe_writefile
os.WriteFile("/etc/passwd", []byte("evil"), 0644)

// ruleid: glappsec_unsafe_writefile
os.WriteFile(path, []byte("evil"), 0644)

// ruleid: glappsec_unsafe_writefile
defer os.WriteFile("/etc/passwd", []byte("deferred evil"), 0644)

// ruleid: glappsec_unsafe_writefile
os.WriteFile(f, []byte("loop evil"), 0644)

// ok: glappsec_unsafe_writefile
safeopen.WriteFileBeneath("/secure", "file.txt", []byte("good"), 0644)
