## R CMD check results

0 errors | 0 warnings | 1 note

* checking CRAN incoming feasibility ... NOTE
  New maintainer:
    Joash Joshua Ayo <joashjoshua789@gmail.com>
  Old maintainer(s):
    Roel M. Hogervorst <hogervorst.rm@gmail.com>

On one of the win-builder runs (R-release) the same check also reported
"Found the following (possibly) invalid ROR IDs: 019jywm96". This is the ROR ID
of rOpenSci, added to DESCRIPTION at CRAN's request in the previous release.
The R-devel run did not report it, so it looks like a temporary lookup failure.

## Test environments

* win-builder: R-release (4.6.2) and R-devel (2026-12-16 r91107)
* GitHub Actions: ubuntu-latest (R-devel, R-release, R-oldrel-1),
  macos-latest (R-release), windows-latest (R-release)

## Maintainer change

The maintainer changes from Roel M. Hogervorst to Joash Joshua Ayo.
Roel M. Hogervorst stays an author and will confirm the change by email.

## Changes

This release has two new functions and a set of bug fixes; see NEWS.md.
The minimum R version is now 3.4.0, the version that the dependency tibble needs.

## Reverse dependencies

I checked the 3 reverse dependencies on CRAN (fakir, r2dii.data, salty), comparing
R CMD check results for the CRAN version and this version of charlatan
(r-devel/recheck, "most" dependents).

 * I saw 0 new problems
 * I failed to check 0 packages
