
const LIB_PATH = joinpath(@__DIR__, "..", "deps", "libelsepa.$(Libdl.dlext)")

struct DATABASE_PATH_T
    PATHE::NTuple{100, Cchar}
end

const NGT = 650

# COMMON/DCSTAB/ECS,TCS1,TCS2,TH(NGT),XT(NGT),DCST(NGT),SPOL(NGT),ERROR(NGT),NTAB
mutable struct DCSTAB_T
    ECS::Float64
    TCS1::Float64
    TCS2::Float64
    TH::NTuple{NGT, Float64}
    XT::NTuple{NGT, Float64}
    DCST::NTuple{NGT, Float64}
    SPOL::NTuple{NGT, Float64}
    ERROR::NTuple{NGT, Float64}
    NTAB::Int32
end

# COMMON/CTOTCS/TOTCS,ABCS
struct CTOTCS_T
    TOTCS::Float64
    ABCS::Float64
end

# Global references to hold runtime pointers
const LIB_HANDLE_REF = Ref{Ptr{Cvoid}}(C_NULL)
const DCSTAB_PTR_REF = Ref{Ptr{DCSTAB_T}}(C_NULL)
const DATABASE_PATH_REF = Ref{Ptr{DATABASE_PATH_T}}(C_NULL)
