func PathTest(evilPath string) {
    goodprefix := "/home/directory/"

    //ruleid: glappsec_path-traversal-go
	result1 := path.Join("goodprefix", evilPath)
    
    //ruleid: glappsec_path-traversal-go
	result2 := path.Join(goodprefix, path.Clean(evilPath))

    //ok: glappsec_path-traversal-go
	result3 := path.Join(goodprefix, path.Join("/", path.Clean(evilPath)))
}

func PathTest2(evilPath string) {
    //ruleid: glappsec_path-traversal-go
	result1 := path.Join("goodprefix", evilPath)
   
    os.Open(result1)

    //ok: glappsec_path-traversal-go
	result3 := os.Open(path.Join(goodprefix, path.Join("/", path.Clean(evilPath))))
}