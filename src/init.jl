function Base.convert(::Type{FILEPATH_T}, path::String)
    if length(path) > 100
        error("Elsepa only allows database pathlength of 100")
    end
    # Fortran CHARACTER expects trailing spaces, not NUL bytes.
    buf = ntuple(i -> i <= length(path) ? Cchar(path[i]) : Cchar(' '), 100)
    return FILEPATH_T(buf)
end

null_device() = Sys.iswindows() ? "NUL" : "/dev/null"

function __init__()
    # Load library at runtime
    handle = dlopen(LIB_PATH)
    LIB_HANDLE_REF[] = handle
    
    # Resolve symbols
    dcstab_ptr = cglobal(dlsym(handle, :dcstab_), DCSTAB_T)
    DCSTAB_PTR_REF[] = dcstab_ptr
    
    database_path_ptr = cglobal(dlsym(handle, :database_path_), FILEPATH_T)

    # Set the database path in the library
    db_path = joinpath(@__DIR__, "..", "deps", "elsepa", "elsepa-2020", "database")
    if !endswith(db_path, Base.Filesystem.path_separator)
        db_path *= Base.Filesystem.path_separator
    end
    
    unsafe_store!(database_path_ptr, convert(FILEPATH_T, db_path))

    dpwai_path_ptr = cglobal(dlsym(handle, :dpwai_file_path_), FILEPATH_T)
    unsafe_store!(dpwai_path_ptr, convert(FILEPATH_T, null_device()))

    return
end
