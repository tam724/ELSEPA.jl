@enum IELEC ELECTRON=-1 POSITRON=1

"""
    MNUCL::Int

Nuclear charge density model selection parameter.

# Values
- `1` : Point nucleus (P)
- `2` : Uniform distribution (U)
- `3` : Fermi distribution (F)
- `4` : Helm's uniform-uniform distribution (Uu)

"""
@enum MNUCL POINT_NUCLEUS=1 UNIFORM_DISTRIBUTION=2 FERMI_DISTRIBUTION=3 HELM_DISTRIBUTION=4



@kwdef struct ELSEPA
    ielec::IELEC=ELECTRON
    mnucl::MNUCL=FERMI_DISTRIBUTION
end

function elsepa(E::ELSEPA, ev::Real, Z::Integer )
    return _elsepa(Integer(E.ielec), ev, Z, Z, Integer(E.mnucl))
end
