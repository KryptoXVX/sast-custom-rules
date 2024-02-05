def readFile(x)
  #ruleid: path-traversal
  File.open(x)
end

def secureReadFile(x)
  Gitlab::PathTraversal.check_path_traversal!(x)
  #ok: path-traversal
  File.write(x)
end

def secureReadFile(x)
  Gitlab::PathTraversal.check_allowed_absolute_path!(x)
  random()
  #ruleid: path-traversal
  File.write(x)
end

#ruleid: path-traversal
File.read(params[:filename])

Gitlab::PathTraversal.check_allowed_absolute_path!(params[:filename])
#ruleid: path-traversal
File.write(params[:filename])

Gitlab::PathTraversal.check_path_traversal!!(params[:filename])
#ok: path-traversal
File.write(params[:filename])

Gitlab::PathTraversal.check_allowed_absolute_path_and_path_traversal!(params[:filename])
#ok: path-traversal
File.read(params[:filename])
