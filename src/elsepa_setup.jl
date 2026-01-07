@enum IELEC ELECTRON=-1 POSITRON=1

"""
    @enum MNUCL

Nuclear charge density model selection parameter.

# Values
- `POINT_NUCLEUS` : Point nucleus (P)
- `UNIFORM_DISTRIBUTION` : Uniform distribution (U)
- `FERMI_DISTRIBUTION` : Fermi distribution (F)
- `HELM_DISTRIBUTION` : Helm's uniform-uniform distribution (Uu)

"""
@enum MNUCL POINT_NUCLEUS=1 UNIFORM_DISTRIBUTION=2 FERMI_DISTRIBUTION=3 HELM_DISTRIBUTION=4

"""
    @enum MELEC

Electron density model selection parameter.

# Values
- `TFM` : TFM analytical density
- `TFD` : TFD analytical density
- `DHFS` : DHFS analytical density
- `DF` : DF numerical density, read from 'Z_zzz.DEN'
- `USR` : Density read from file 'density.usr'

"""
@enum MELEC TFM=1 TFD=2 DHFS=3 DF=4 USR=5

""" 
    abstract type MUFIN

Aggregation effects.

# Values
- `FREE_ATOM` : Free atom
- `MUFIN_TIN` : Muffin-tin model

# Fields
- `RMUF` : Muffin-tin radius (in Bohr units)
- `VMOL` : Muffin-tin potential (in eV)

"""
abstract type MUFIN end
struct FREE_ATOM{T <: Real} <: MUFIN
    RMUF::T
    VMOL::T
end
Base.Integer(x::FREE_ATOM) = 0
rmuf(x::FREE_ATOM) = x.RMUF
vmol(x::FREE_ATOM) = x.VMOL

struct MUFIN_TIN{T <: Real} <: MUFIN
    RMUF::T
    VMOL::T
end
Base.Integer(x::MUFIN_TIN) = 1
rmuf(x::MUFIN_TIN) = x.RMUF
vmol(x::MUFIN_TIN) = x.VMOL

"""
    @enum MEXCH

Exchange correction for electrons.

# Values
- `NO_EXCHANGE` : No exchange correction
- `FURNESS_MCCARTHY` : Furness-McCarthy (FM)
- `THOMAS_FERMI` : Thomas-Fermi (TF)
- `RILEY_TRUHLAR` : Riley-Truhlar (RT)

"""
@enum MEXCH NO_EXCHANGE=0 FURNESS_MCCARTHY=1 THOMAS_FERMI=2 RILEY_TRUHLAR=3

"""
    abstract type MCPOL

Correlation-polarization correction.

# Values
- `NO_CPOL` : No correlation-polarization correction
- `BUCKINGHAM` : Buckingham potential (B)
- `LDA` : Local density approximation (LDA)

# Fields
 -`VPOLA` : Atomic polarizability (in cm**3)
 -`VPOLB` : Cutoff radius parameter b_pol (used only in BUCKINGHAM and LDA).

"""
abstract type MCPOL end
struct NO_CPOL{T <: Real} <: MCPOL
    VPOLA::T
end
Base.Integer(x::NO_CPOL) = 0
vpola(x::NO_CPOL) = x.VPOLA
vpolb(::NO_CPOL{T}) where T = zero(T)
struct BUCKINGHAM{T <: Real} <: MCPOL
    VPOLA::T
    VPOLB::T
end
Base.Integer(x::BUCKINGHAM) = 1
vpola(x::BUCKINGHAM) = x.VPOLA
vpolb(x::BUCKINGHAM) = x.VPOLB

struct LDA{T <: Real} <: MCPOL
    VPOLA::T
    VPOLB::T
end
Base.Integer(x::LDA) = 2
vpola(x::LDA) = x.VPOLA
vpolb(x::LDA) = x.VPOLB

"""
    abstract type MABS

Absorption correction (imaginary potential).

# Values
- `NO_ABS` : No absorption correction
- `LDA_I` : LDA-I (electron-hole excitations only)
- `LDA_II` : LDA-II (full Lindhard dielectric function)

# Fields
- `VABSA` : Strength of the absorption potential
- `VABSD` : Energy gap, DELTA (eV) (used only in LDA_I and LDA_II)

"""
abstract type MABS end
struct NO_ABS{T <: Real} <: MABS
    VABSA::T
end
Base.Integer(x::NO_ABS) = 0
vabsa(x::NO_ABS) = x.VABSA
vabsd(::NO_ABS{T}) where T = zero(T)

struct LDA_I{T <: Real} <: MABS
    VABSA::T
    VABSD::T
end
Base.Integer(x::LDA_I) = 1
vabsa(x::LDA_I) = x.VABSA
vabsd(x::LDA_I) = x.VABSD

struct LDA_II{T <: Real} <: MABS
    VABSA::T
    VABSD::T
end
Base.Integer(x::LDA_II) = 2
vabsa(x::LDA_II) = x.VABSA
vabsd(x::LDA_II) = x.VABSD

"""
    IHEF::Int

High-energy factorization flag.

# Values
- `NO_HEF` : Phase shifts for whole atom with optional corrections
- `HEF_SCREENING` : High-energy factorization with screening factor from 'Z_zzz.DFS'
- `HEF_MOTT_BORN` : For E > 100 MeV, Mott DCS × nuclear form factor × screening factor

"""
@enum IHEF NO_HEF=0 HEF_SCREENING=1 HEF_MOTT_BORN=2

@kwdef struct ElsepaSetup
    ielec::IELEC=ELECTRON
    mnucl::MNUCL=FERMI_DISTRIBUTION
    melec::MELEC=DF
    mufin::MUFIN=FREE_ATOM{Float64}(-1.0, -1.0)
    mexch::MEXCH=FURNESS_MCCARTHY
    mcpol::MCPOL=NO_CPOL{Float64}(-1.0)
    mabs::MABS=LDA_II{Float64}(0.835, 0.0)
    hef::IHEF=HEF_SCREENING
end

function elsepa(E::ElsepaSetup, ev::Real, Z::Integer)
    return _elsepa(;
        ielec = Integer(E.ielec),
        ev=ev,
        iz=Z,
        nelec=Z,
        mnucl=Integer(E.mnucl),
        melec=Integer(E.melec),
        mufin=Integer(E.mufin),
        rmuf=rmuf(E.mufin),
        vmol=vmol(E.mufin),
        mexch=Integer(E.mexch),
        mcpol=Integer(E.mcpol),
        vpola=vpola(E.mcpol),
        vpolb=vpolb(E.mcpol),
        mabs=Integer(E.mabs),
        vabsa=vabsa(E.mabs),
        vabsd=vabsd(E.mabs),
        ihef=Integer(E.hef),
        iw=6)
end

function differential_cross_section(res::DCSTAB_T)
    return linear_interpolation(collect(res.TH[1:res.NTAB]), collect(res.DCST[1:res.NTAB]), extrapolation_bc=Reflect())
end

differential_cross_section(E::ElsepaSetup, ev::Real, Z::Integer) = differential_cross_section(elsepa(E, ev, Z))
