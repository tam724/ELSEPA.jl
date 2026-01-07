module TestRunOutput
using Test
using CSV
using DataFrames
using Elsepa

# use the same settings from "deps/elsepa/elsepa-2020/test-run-output/dcs_1p000e03.dat"
E = Elsepa.ElsepaSetup(mabs=Elsepa.LDA_I(2.0, 4.67), mcpol=Elsepa.LDA(5.1e-24, 7.70552))
res = Elsepa.elsepa(E, 1000.0, 80)

# load data from "deps/elsepa/elsepa-2020/test-run-output/dcs_1p000e03.dat"
filepath = joinpath(@__DIR__, "../deps/elsepa/elsepa-2020/test-run-output/dcs_1p000e03.dat")
df = DataFrame(CSV.File(filepath, header=["THETA", "MU", "DCS", "DCS_1", "SHERMAN", "ERROR"], skipto=44, ignoreemptyrows=true, ignorerepeated=true, delim=' '))
rtol=1e-5 ## values are rounded to 5 decimal points in the output file
@test all(isapprox.(collect(res.TH[1:res.NTAB]), df.THETA, rtol=rtol))
@test all(isapprox.(collect(res.XT[1:res.NTAB]), df.MU, rtol=rtol))
@test all(isapprox.(collect(res.DCST[1:res.NTAB]), df.DCS, rtol=rtol)) 
@test all(isapprox(collect(res.SPOL[1:res.NTAB]), df.SHERMAN, rtol=rtol))

function extract_value(path::AbstractString, value_name)
    for line in eachline(path)
        if occursin(value_name, line)
            m = match(r"=\s*([+-]?\d+\.\d+(?:[Ee][+\-]?\d+)?)", line)
            val = m !== nothing ? m.captures[1] : nothing
            return val === nothing ? nothing : parse(Float64, val)
        end
    end
    return nothing
end

@test isapprox(res.ECS, extract_value(filepath, "Total elastic cross section"), rtol=rtol)
@test isapprox(res.TCS1, extract_value(filepath, "1st transport cross section"), rtol=rtol)
@test isapprox(res.TCS2, extract_value(filepath, "2nd transport cross section"), rtol=rtol)

end
