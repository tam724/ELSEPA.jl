using Libdl

const SRC_DIR = joinpath(@__DIR__, "elsepa/elsepa-2020/")
const LIB_PATH = joinpath(@__DIR__, "libelsepa.$(Libdl.dlext)")

function build()
    if isnothing(Sys.which("gfortran"))
        error("gfortran not found. Please install gfortran.")
    end

    println("Checking source directory: $SRC_DIR")

    src_files = [
        joinpath(SRC_DIR, "radial.f"),
        joinpath(SRC_DIR, "elsepa2020.f"),
    ]
    for file in src_files
        if !isfile(file)
            error("Required file not found: $file")
        end
    end

    # Compile with -shared -fPIC
    cmd = `gfortran -shared -fPIC -o $LIB_PATH $src_files`
    println("Running: $cmd")
    run(cmd)
    println("Built $LIB_PATH successfully.")
end

build()
