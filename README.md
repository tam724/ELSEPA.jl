# Elsepa.jl

This project provides a julia wrapper for `ELSEPA`–*Dirac partial-wave calculation of elastic scattering of electrons and positrons by atoms, positive ions and molecules* by F. Salvat, A. Jablonski and C. Powell.

## Installation
To build the elsepa library, a Fortran compiler `gfortran` is required. 
```julia
pkg> add https://github.com/tam724/ELSEPA.jl
pkg> build Elsepa
```

## License

The original code of `ELSEPA` is licensed under **CC BY-NC 3.0**. You may use, modify, and redistribute the original code **for non-commercial purposes only**, provided you give proper attribution.
 - The `ELSEPA` source code is obtained from https://doi.org/10.17632/w4hm5vymym.1
 - The `ELSEPA` source code is supplement to http://doi.org/10.1016/j.cpc.2020.107704

For modifications to the published code, see: [/deps/elsepa/README.md](/deps/elsepa/README.md)

#### Non-Commercial Use Only
By using or redistributing this project, you agree to comply with the **non-commercial restriction** of CC BY-NC 3.0.

