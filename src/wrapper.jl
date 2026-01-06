"""
    elsepa(;
        ielec::Integer = -1,    # -1: electron, +1: positron
        ev::Real = 100.0,       # Kinetic energy (eV)
        iz::Integer = 1,        # Atomic number
        nelec::Integer = -1,    # Number of electrons (-1 = IZ)
        mnucl::Integer = 3,     # Nuclear charge distribution (1:P, 2:U, 3:F, 4:Uu)
        melec::Integer = 4,     # Electron density model (1:TFM, 2:TFD, 3:DHFS, 4:DF)
        mufin::Integer = 0,     # Muffin-tin (0:free, 1:muffin)
        rmuf::Real = -1.0,      # Muffin-tin radius (cm)
        vmol::Real = -1.0,      # Atoms per unit volume (1/cm^3)
        mexch::Integer = 1,     # Exchange (0:none, 1:FM, 2:TF, 3:RT)
        mcpol::Integer = 0,     # Correlation-polarization (0:none, 1:B, 2:LDA)
        vpola::Real = -1.0,     # Atomic polarizability (cm^3)
        vpolb::Real = -1.0,     # Cutoff parameter b_pol
        mabs::Integer = 0,      # Absorption (0:none, 1:LDA-I, 2:LDA-II)
        vabsa::Real = -1.0,     # Absorption strength
        vabsd::Real = -1.0,     # Energy gap (eV)
        ihef::Integer = 1,      # High-E factorization (0:no, 1:yes, 2:Mott-Born)
        iw::Integer = 6         # Output unit (6=stdout)
    )

Wrapper for the ELSEPA subroutine. 
Calculates elastic scattering of electrons and positrons by atoms/ions.

# Returns
A `DCSTAB_T` struct containing the results:
- `ECS`: Total cross section (cm^2)
- `TCS1`, `TCS2`: Transport cross sections
- `TH`: Scattering angles (deg)
- `DCST`: Differential cross section (cm^2/sr)
- `SPOL`: Spin polarization
- `NTAB`: Number of angles
"""
function _elsepa(
    ielec::Integer = -1,
    ev::Real = 100.0,
    iz::Integer = 1,
    nelec::Integer = -1,
    mnucl::Integer = 3,
    melec::Integer = 4,
    mufin::Integer = 0,
    rmuf::Real = -1.0,
    vmol::Real = -1.0,
    mexch::Integer = 1,
    mcpol::Integer = 0,
    vpola::Real = -1.0,
    vpolb::Real = -1.0,
    mabs::Integer = 0,
    vabsa::Real = -1.0,
    vabsd::Real = -1.0,
    ihef::Integer = 1,
    iw::Integer = 6
    )

    # Defaults logic handling similar to elscata.f if needed,
    # but here we pass directly what user gives.
    # Note: nelec=-1 implies IZ in our wrapper logic below
    
    _nelec = nelec < 0 ? iz : nelec
    
    # Prepare arguments as Ref for Fortran pass-by-reference
    r_ielec = Ref{Int32}(Int32(ielec))
    r_ev    = Ref{Float64}(Float64(ev))
    r_iz    = Ref{Int32}(Int32(iz))
    r_nelec = Ref{Int32}(Int32(_nelec))
    r_mnucl = Ref{Int32}(Int32(mnucl))
    r_melec = Ref{Int32}(Int32(melec))
    r_mufin = Ref{Int32}(Int32(mufin))
    r_rmuf  = Ref{Float64}(Float64(rmuf))
    r_vmol  = Ref{Float64}(Float64(vmol))
    r_mexch = Ref{Int32}(Int32(mexch))
    r_mcpol = Ref{Int32}(Int32(mcpol))
    r_vpola = Ref{Float64}(Float64(vpola))
    r_vpolb = Ref{Float64}(Float64(vpolb))
    r_mabs  = Ref{Int32}(Int32(mabs))
    r_vabsa = Ref{Float64}(Float64(vabsa))
    r_vabsd = Ref{Float64}(Float64(vabsd))
    r_ihef  = Ref{Int32}(Int32(ihef))
    r_iw    = Ref{Int32}(Int32(iw))

    redirect_stdout(devnull) do
        ccall(dlsym(LIB_HANDLE_REF[], :elsepa_), Cvoid,
            (Ref{Int32}, Ref{Float64}, Ref{Int32}, Ref{Int32}, Ref{Int32}, Ref{Int32},
            Ref{Int32}, Ref{Float64}, Ref{Float64}, Ref{Int32}, Ref{Int32}, Ref{Float64},
            Ref{Float64}, Ref{Int32}, Ref{Float64}, Ref{Float64}, Ref{Int32}, Ref{Int32}),
            r_ielec, r_ev, r_iz, r_nelec, r_mnucl, r_melec,
            r_mufin, r_rmuf, r_vmol, r_mexch, r_mcpol, r_vpola,
            r_vpolb, r_mabs, r_vabsa, r_vabsd, r_ihef, r_iw
        )
    end

    # Read results from Common Block
    return unsafe_load(DCSTAB_PTR_REF[])
end
