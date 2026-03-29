
<!-- README.md is generated from README.Rmd. Please edit that file -->

# oncomock

<!-- badges: start -->

<!-- badges: end -->

**oncomock** provides some fun, mock datasets to visualise in
ggoncoplot. It also provides helpers for parsing data into oncoplottable
forms

## Installation

You can install the development version of oncomock from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("selkamand/oncomock")
```

## Quick start

Datasets are built into package

``` r
library(oncomock)

head(scientists)
#>                        fullname firstname   lastname letters position index
#> 1          maria gaetana agnesi     maria     agnesi       m    first     1
#> 2          maria gaetana agnesi     maria     agnesi       a   middle     2
#> 3          maria gaetana agnesi     maria     agnesi       r   middle     3
#> 4          maria gaetana agnesi     maria     agnesi       i   middle     4
#> 5          maria gaetana agnesi     maria     agnesi       a     last     5
#> 6 muhammad ibn jābir al-battānī  muhammad al-battānī       m    first     1
```
