# Combine functional and phylogenetic distances

Combines a functional and a phylogenetic dissimilarity into one, as
`sqrt(w * F^2 + (1 - w) * P^2)` after scaling each to a maximum of 1
(the approach of Cadotte et al. 2013 and de Bello et al. 2017). Only
species present in both are kept.

## Usage

``` r
phylo_combine_dist(functional, phylogenetic, weight = 0.5)
```

## Arguments

- functional, phylogenetic:

  `dist` objects labelled by species.

- weight:

  Weight `w` of the functional part, between 0 and 1.

## Value

A `dist` object.

## References

Cadotte, M. W. et al. (2013). The ecology of differences: assessing
community assembly with trait and evolutionary distances. *Ecology
Letters*, 16, 1234-1244.
[doi:10.1111/ele.12161](https://doi.org/10.1111/ele.12161)

## Examples

``` r
set.seed(1)
tree <- ape::rcoal(6)
# A functional distance from one trait, labelled by the same species
size <- stats::setNames(1:6, tree$tip.label)
functional <- stats::dist(size)
phylo_combine_dist(functional, phylo_dist(tree), weight = 0.5)
#>           t1        t5        t6        t4        t3
#> t5 0.1509229                                        
#> t6 0.3778948 0.2877577                              
#> t4 0.4927519 0.3778948 0.2464427                    
#> t3 0.6187120 0.4927519 0.3474680 0.2260941          
#> t2 1.0000000 0.9055385 0.8246211 0.7615773 0.7211103
```
