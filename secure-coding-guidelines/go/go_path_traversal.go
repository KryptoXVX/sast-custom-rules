func OpenFile(filepath string) (file *os.File, fi os.FileInfo, err error) {
    //ok: glappsec_path-traversal-go
	file, err = os.Open(filepath.Clean(filepath))

    //ok: glappsec_path-traversal-go
	file, err = path.Join(path.Clean(filepath))

    //ruleid: glappsec_path-traversal-go
    file, err = os.Open(filepath)

    //ruleid: glappsec_path-traversal-go
    file, err = path.Join(filepath, "test")
}