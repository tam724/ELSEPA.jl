function Base.convert(::Type{DATABASE_PATH_T}, path::String)
    if length(path) > 100
        error("Elsepa only allows database pathlength of 100")
    end
    # Fortran CHARACTER expects trailing spaces, not NUL bytes.
    buf = ntuple(i -> i <= length(path) ? Cchar(path[i]) : Cchar(' '), 100)
    return DATABASE_PATH_T(buf)
end

function __init__()
    # Load library at runtime
    handle = dlopen(LIB_PATH)
    LIB_HANDLE_REF[] = handle
    
    # Resolve symbols
    dcstab_ptr = cglobal(dlsym(handle, :dcstab_), DCSTAB_T)
    DCSTAB_PTR_REF[] = dcstab_ptr
    
    database_path_ptr = cglobal(dlsym(handle, :database_path_), DATABASE_PATH_T)
    DATABASE_PATH_REF[] = database_path_ptr

    # Set the database path in the library
    db_path = joinpath(@__DIR__, "..", "deps", "elsepa", "elsepa-2020", "database")
    # Ensure it ends with / as required by Fortran code (concatenation)
    if !endswith(db_path, "/")
        db_path *= "/"
    end
    
    unsafe_store!(DATABASE_PATH_REF[], convert(DATABASE_PATH_T, db_path))
    return
end
