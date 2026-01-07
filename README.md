# Elsepa.jl

This project provides a julia wrapper for `ELSEPA`–*Dirac partial-wave calculation of elastic scattering of electrons and positrons by atoms, positive ions and molecules* by F. Salvat, A. Jablonski and C. Powell.

## Installation
To build the elsepa library, a Fortran compiler `gfortran` is required. 
```julia
pkg> add https://github.com/tam724/Elsepa.jl
pkg> build Elsepa
```

## Example
The following code will run ELSEPA with **default** settings and compute the differential cross-section of Silver. Change the settings accordingly!
```julia
julia> using Elsepa, Plots
julia> Z = 47 # atomic number
julia> ϵ = 1000.0 # projectle energy in u"eV"
julia> δσδΩ = Elsepa.differential_cross_section(Elsepa.ElsepaSetup(), ϵ, Z);
julia> plot(0:0.01:180, θ -> δσδΩ(θ), yaxis=:log, xlabel="θ", ylabel="DCS", label="Z=$Z", title="DCS of Silver(Z=$Z)")
```

![Example Plot Output](/example_dcs_silver.png)

### Note
ELSEPA computes the differential cross-section for a range of angles. We use [Interpolations.jl](https://github.com/JuliaMath/Interpolations.jl) to interpolate the resulting data.


## License

The original code of `ELSEPA` is licensed under **CC BY-NC 3.0**. You may use, modify, and redistribute the original code **for non-commercial purposes only**, provided you give proper attribution.
 - The `ELSEPA` source code is obtained from https://doi.org/10.17632/w4hm5vymym.1
 - The `ELSEPA` source code is supplement to http://doi.org/10.1016/j.cpc.2020.107704

For modifications to the published code, see: [/deps/elsepa/README.md](/deps/elsepa/README.md)

#### Non-Commercial Use Only
By using or redistributing this project, you agree to comply with the **non-commercial restriction** of CC BY-NC 3.0.

## Further Information
A python wrapper is for ELSEPA is available at [https://github.com/eScatter/elsepa](https://github.com/eScatter/elsepa).
