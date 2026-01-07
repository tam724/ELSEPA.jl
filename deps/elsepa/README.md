# ELSEPA
*Dirac partial-wave calculation of elastic scattering of electrons and positrons by atoms, positive ions and molecules*

## License

The original code is licensed under **CC BY-NC 3.0**. You may use, modify, and redistribute the original code **for non-commercial purposes only**, provided you give proper attribution.

Original source:
 - https://doi.org/10.17632/w4hm5vymym.1
 - http://doi.org/10.1016/j.cpc.2020.107704

# Patches
 - [elsepa2020.f](/deps/elsepa/elsepa-2020/elsepa2020.f): replace PATHE with a variable in COMMON, so we can set it at runtime
- [elsepa2020.f](/deps/elsepa/elsepa-2020/elsepa2020.f): add IF guards to disable file output of `scfield.dat` and `scatamp.dat`
- [elsepa2020.f](/deps/elsepa/elsepa-2020/elsepa2020.f): enable setting the `dpwai.dat` file path at runtime
