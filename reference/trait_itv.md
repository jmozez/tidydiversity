# Intra- and interspecific trait variability

Decomposes variation in community trait means into the part caused by
species turnover (interspecific) and the part caused by trait change
within species (intraspecific), following Leps et al. (2011). It
compares the *specific* average (CWM from site-specific species means)
with the *fixed* average (CWM from species means over all sites).

## Usage

``` r
trait_itv(
  data,
  traits,
  site = site,
  species = species,
  abundance = NULL,
  cols,
  formula = NULL
)
```

## Arguments

- data:

  A data frame in long format, with one row per record.

- traits:

  A data frame of trait values measured per site: columns for site,
  species and the trait(s). Several rows per site and species
  (individuals) are averaged.

- site, species:

  \<[`tidy-select`](https://dplyr.tidyverse.org/reference/dplyr_tidy_select.html)\>
  The column holding site identifiers and the column holding species
  names.

- abundance:

  \<[`tidy-select`](https://dplyr.tidyverse.org/reference/dplyr_tidy_select.html)\>
  The column holding counts. If `NULL` (the default), a column called
  `abundance` is used when present, otherwise every row counts as one
  individual.

- cols:

  \<[`tidy-select`](https://dplyr.tidyverse.org/reference/dplyr_tidy_select.html)\>
  Trait columns of `traits`.

- formula:

  Optional one-sided formula of site variables. If given, the sums of
  squares are those explained by the formula; otherwise the total sums
  of squares are decomposed.

## Value

A tibble with one row per trait and component (`"turnover"`,
`"intraspecific"`, `"covariation"`, `"total"`), the sum of squares `ss`
and its share `prop` of the total.

## References

Leps, J. et al. (2011). Community trait response to environment:
disentangling species turnover vs intraspecific trait variability
effects. *Ecography*, 34, 856-863.
[doi:10.1111/j.1600-0587.2010.06904.x](https://doi.org/10.1111/j.1600-0587.2010.06904.x)

## Examples

``` r
comm <- tibble::tibble(
  site = rep(c("a", "b", "c"), each = 2),
  species = rep(c("x", "y"), 3),
  n = c(3, 1, 1, 1, 1, 3)
)
# Specific leaf area measured at each site
traits <- tibble::tibble(
  site = rep(c("a", "b", "c"), each = 2),
  species = rep(c("x", "y"), 3),
  sla = c(10, 20, 12, 22, 14, 24)
)
trait_itv(comm, traits, abundance = n, cols = sla)
#> # A tibble: 4 × 4
#>   trait component        ss  prop
#>   <chr> <chr>         <dbl> <dbl>
#> 1 sla   turnover       12.5 0.309
#> 2 sla   intraspecific   8   0.198
#> 3 sla   covariation    20   0.494
#> 4 sla   total          40.5 1    
```
