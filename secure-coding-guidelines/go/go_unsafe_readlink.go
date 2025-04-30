// ruleid: glappsec_unsafe_readlink
os.Readlink("/tmp/evil_symlink")

// ruleid: glappsec_unsafe_readlink
os.Readlink("/var/log/../private_data")

// ruleid: glappsec_unsafe_readlink
os.Readlink("../../etc/passwd")

// ruleid: glappsec_unsafe_readlink
os.Readlink(userSuppliedPath)

// ok: glappsec_unsafe_readlink
safeopen.ReadlinkBeneath("/secure", "/tmp/safe_symlink")