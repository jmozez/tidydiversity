# tidydiversity (development version)

* `trait_rlq()` no longer triggers the R CMD check NOTE about ade4 functions and
  variables that are not visible to the checker.

* Installation instructions now recommend r-universe binaries (no Rtools or Xcode
  needed on Windows or macOS), and there is a new Installation and
  troubleshooting article.
* New beta diversity tools from current methods literature:
  - `beta_lcbd()` and `beta_scbd()`: local and species contributions to
    beta diversity (Legendre and De Caceres 2013), with a permutation test
    and Holm-adjusted p-values for each site. Values match
    `adespatial::beta.div()`.
  - `beta_zeta()`: zeta diversity (Hui and McGeoch 2014), the mean number
    of species shared by any 1 to n sites, computed exactly from species
    occupancy, with the retention ratio and a Simpson-scaled version;
    `glance()` compares exponential and power-law forms of the decline.
  - `beta_raup_crick()`: Raup-Crick dissimilarity against the probabilistic
    null model of Chase et al. (2011), separating differences in
    composition from differences in richness.
  - `beta_tbi()`: the temporal beta diversity index (Legendre 2019), which
    splits the change at each site between two surveys into species
    losses and gains and tests which sites changed in exceptional ways.
    Values match `adespatial::TBI()`.

* Epidemiology is no longer part of tidydiversity. The epidemiological
  tools (disease incidence and prevalence, epidemic curves and growth,
  outbreaks and surveillance) live in the separate package
  [tidyepidemio](https://jmozez.github.io/tidyepidemio/). The spatial
  side of epidemics (the spread of an epidemic across a landscape) stays
  with the spatial and remote sensing companion tidymapr, so the test that
  routes an epidemic question through tidyvisor to tidymapr is kept.
  Incidence data in the ecological sense (species detected in sampling
  units, as in `div_hill(unit = )`) are unchanged.

* `ord_interpret()` ends with the same two sections as the interpretations
  of tidyvisor:
  - "After the overall test": after a constrained ordination, each factor
    with three or more levels that has a significant effect is followed up
    with pairwise PERMANOVA (Holm-adjusted; code that runs on the fitted
    ordination) and a check of dispersion; a non-significant factor is not;
    an unconstrained ordination points to `beta_permanova()` and
    `beta_dispersion()`.
  - "For the paper": a sentence for the Results (pseudo-F, p, permutations,
    adjusted R-squared; or the variation of the axes, or the stress), the
    figure with `autoplot()` and `ggsave()` at a journal column width, the
    table, and what the Methods must state (method, transformation,
    dissimilarity, scaling, permutations, vegan version). PRC and variation
    partitioning get their own versions.

* Ordination advice prints its values without quotes (`Sites: 8`), and its
  heading names the question ("what are the main patterns?").

* README and website: installation lists tidydiversity first, then tidymapr and
  tidyvisor, saying what each does; the navigation bar links to the
  tidyvisor website.

* Components of CANOCO that were missing:
  - `ord_design()`: restricted permutation designs (blocks, split-plot
    with whole plots, time series and transects, rectangular grids, with
    mirror images), for `ord_test()`, `ord_select()` and `ord_effects()`
    (`design` argument).
  - `ord_effects()`: CANOCO's simple and conditional effects of each
    explanatory variable (variation explained, pseudo-F, p-value), with
    Holm or false-discovery-rate adjusted p-values.
  - `ord_select()` reports p-values adjusted for the number of candidate
    variables (`adjust`, Holm by default).
  - `ord_fit(downweight = TRUE)`: downweighting of rare species for CA, DCA
    and CCA.
  - `ord_species_fit()`: the fit of each species or site to the first axes;
    `autoplot(species_fit = )` draws only species above a fit threshold.
  - Log-ratio analysis: `ord_fit(transform = "logratio")` (log(y + 1),
    centred by sites and species); PCA of it is LRA, RDA of it is
    constrained LRA.
  - `ord_predict()`: supplementary sites placed in an existing PCA, CA, RDA
    or CCA from their species composition.
  - `ord_cva()`: canonical variate analysis (discriminant analysis) of
    groups of sites, with a permutation test of their separation.
  - `trait_dcca()`: double constrained correspondence analysis (dc-CA) of
    traits and environment, with the max test (douconca).
  - `trait_rlq()`: RLQ analysis with the combined fourth-corner test
    (models 2 and 4).
  - `ord_coca()`: co-correspondence analysis of two communities at the
    same sites, predictive or symmetric (cocorresp).

* Two classic species-environment pairs in the layout CANOCO uses, a
  species table (sites by species) and an environment table (one row per
  site) linked by `site`: `dune_species` and `dune_env` (Dutch dune
  meadows; Jongman et al. 1987) and `vare_species` and `vare_env` (lichen
  pastures and soil chemistry; Väre et al. 1995), from vegan.
* `ord_advise()` gains `env`, like `ord_fit()`, so the environment table of
  such a pair can be given separately.

* `ord_advise()` measures the gradient length as CANOCO reports it, on the
  longest of the four DCA axes rather than the first alone, and states the
  rule with its thresholds: below 3 SD linear, above 4 SD unimodal, 3 to 4 SD
  both appropriate.

* tidyvisor is now a package of its own, shared with tidymapr.
  tidydiversity imports it, registers its advisor (`ord_advise()` and
  `ord_interpret()`) when loaded, and re-exports `tidyvisor()`, so one
  `tidyvisor()` serves both packages, whichever is loaded.

# tidydiversity 0.3.0

* Argument names from vegan, betapart and indicspecies are accepted as
  aliases: `method` for `distance` in `beta_permanova()`, `beta_dispersion()`
  and `beta_welch()`; vegan's numeric `scaling = 1, 2, 3` in `ord_fit()`;
  `by = NULL` in `ord_test()`; `model.type` (also `"exp"`, `"pow"`) in
  `beta_decay_model()`; and `duleg` in `beta_indicator()`.

* `beta_pair()`, `beta_multi()` and `beta_decay()` accept `index.family` as an
  alias of `index`, the name used by betapart, so
  `beta_multi(x, index.family = "sorensen")` works as it does there.

* New **tidyvisor**, the package's advisor: `tidyvisor()` advises on the
  analysis when given data and interprets the results when given a fit.
* New `ord_advise()` recommends an ordination and its test from the question
  and the data: unconstrained or constrained, linear or unimodal (from the
  DCA gradient length), with checks for zeros, presence-absence data, rare
  species, too many or collinear site variables, the plots that suit the
  question, and the code to run.
* New `ord_interpret()` explains an ordination, principal response curves or
  variation partitioning in plain sentences: variation explained (against the
  broken stick), permutation tests, the direction of each site variable,
  groups, the species at each end of the axes, NMDS stress, and how to read
  the diagram.
* New article, "A gallery of ordination diagrams", shows every diagram type
  on the classic vegan data sets (`dune`, `varespec`, `mite`, `pyrifos`);
  the help examples of `autoplot()`, `ord_style()`, `ord_prc()` and
  `ord_test()` use them too.

* `autoplot()` of an ordination gains `type = "vandobben"` (CANOCO's t-value
  biplot with Van Dobben circles; species coloured by exact t-tests) and
  `type = "stability"` (95% ellipses of bootstrap ordinations, rotated onto the
  original by Procrustes analysis), and an `inset` option that adds a scree or
  Shepard diagram in a corner of the biplot.

* `autoplot()` for ordinations gains `type =` for the main diagram types
  of multivariate analysis, all styled with `ord_style()`:
  `"gradient"` (the axis meaning written at its ends, sites joined along a
  gradient, arrow width following r squared, species sorted along the
  first axis in a panel below), `"response"` (species response curves
  from a quadratic Poisson GLM or a GAM, with confidence bands from the
  model on the link scale), `"scree"` (with the broken-stick
  expectation), `"shepard"` (NMDS, with stress and R squared) and
  `"tvalue"` (species that increase or decrease with a site variable,
  from exact t-tests). `ord_fit()` keeps the community matrix for these.
* New `ord_prc()`: principal response curves (van den Brink and ter Braak
  1999) of treatments against a control over time, with a permutation
  test restricted within times, and the classic PRC diagram from
  `autoplot()`.
* `ord_varpart()` results now have an `autoplot()` method: a Venn-style
  diagram of the adjusted R squared of each fraction (two or three sets),
  or a bar chart (four sets).
* `autoplot()` for ordinations no longer colours sites on a continuous
  colour bar. As in CANOCO, sites are drawn as categories: a numeric
  `colour` variable becomes ordered classes, each with its own colour and
  symbol.
* `autoplot()` for ordinations gains `surface`, which draws a continuous
  site variable as fitted contour lines (a thin-plate GAM as in
  `vegan::ordisurf()`, or a linear trend surface with fewer than 15
  sites), and `size`, which scales the site symbols to a numeric variable
  (a CANOCO attribute plot). Continuous variables are lines (arrows or
  contours), factors are centroids, sites and species are points.
* Ordination diagrams draw species as points (crosses with italic labels)
  in every method, as `vegan::plot.rda()` does; `species_arrows = TRUE`
  gives a PCA/RDA biplot with species arrows. Arrows are otherwise kept
  for continuous environmental variables.
* New `ord_style()` and `autoplot(style = )`: every colour, symbol, size,
  line width and font of an ordination diagram can be set. The default
  look follows CANOCO 5, tuned for print: filled site symbols with a thin
  outline, hairlines through the origin, crosses for species, heavier
  arrows for environmental variables.
* Ordination diagrams now have a key for every kind of element: sites,
  species (arrows or crosses), continuous variables (arrows), factor
  centroids and contours, each with its own symbol.
* New `div_invasion()`: native and alien richness, the alien share of
  species and of individuals per site (levels of invasion).
* New `div_homogenisation()`: biotic homogenisation between two surveys,
  the change in mean pairwise Jaccard or Sorensen similarity among the
  same sites, with a site-bootstrap interval and the part due to alien
  species. Similarities match `vegan::vegdist()`.
* New `range_edges()`: the lower and upper edges, midpoint, breadth and
  abundance-weighted optimum of each species along a gradient, with flags
  for edges truncated at the ends of the transect.
* New `range_shift_resurvey()` and `range_shift_test()`: shifts of edges,
  midpoints and optima between a historical survey and a resurvey, with
  bootstrap intervals and an exact sign test across species.
* New `range_shift_validate()` and `range_shift_expected()`: hindcast
  validation of projected range shifts against resurveys (bias, error,
  correlation, calibration slope, direction and the share of the expected
  shift that species realised, with a bootstrap interval).

# tidydiversity 0.2.0

## Bug fixes

* Site order is now stable and documented: outputs of `div_hill()`,
  `div_coverage()`, `ord_fit()` and every other function follow the factor
  levels of the site column, or else natural order (numbers inside names
  compared numerically, so "200m" comes before "1200m"), whatever the order
  of the input rows. Before, sites came in order of first appearance, and
  joining site data by position gave silently wrong results. Joins inside
  the package are by site name.
* `ord_fit()` fitted passive environmental variables on all retained axes
  (up to three) while the biplot showed two, so their p-values did not
  describe the plot. New `choices` (default `1:2`, as in
  `vegan::envfit()`) sets the axes for both the test and the arrows, and
  the `envfit` table reports the axes, the number of permutations and
  whether the test was exact. New `permutations = "exact"` enumerates every
  ordering of the sites (n!; 5,040 for 7 sites), and `seed` makes random
  permutation tests reproducible. `beta_permanova()` also accepts
  `permutations = "exact"`.
* `div_standardise()`: the default target coverage is now documented and
  chosen by `level`: `"max_extrapolation"` (default, the rule of
  `iNEXT::estimateD()`: the lowest coverage reached at twice each sample
  size) or `"min_observed"` (the lowest observed coverage). The target is
  returned in a new `target` column, and a site that cannot reach it (for
  example one singleton and no doubletons) now gives a warning instead of
  being returned silently at a lower coverage.
* `model_count()` printed the whole deparsed `glm()` function as the call;
  it now prints a readable call such as
  `glm(formula = richness ~ poly(elevation, 2), family = poisson, data = data)`.

## New features

* `beta_mantel()`: Mantel and partial Mantel tests (Spearman by default)
  on `beta_dist()` results, distance matrices or site values, with exact
  permutations and a choice of tail, returned as a one-row tibble. Equal to
  `vegan::mantel()` and `vegan::mantel.partial()`.
* `beta_turnover_counts()`: species shared, lost and gained between
  adjacent (or all, or chosen) pairs of sites, with Sørensen and Jaccard
  dissimilarity split into turnover and nestedness, and Bray-Curtis into
  balanced variation and abundance gradient; equal to betapart. Sites with
  no species are kept with a warning, and undefined indices are `NA`.
* `beta_decay_boot()`: distance-decay slopes with bootstrap confidence
  intervals that resample sites, and the difference between two transects
  or taxa.
* New vignette "An elevational-gradient workflow".

# tidydiversity 0.1.0

## Sampling effort and drivers of richness gradients

* New `div_effort()`: the additional individuals or sampling units needed
  to reach a target sample coverage (Chao and Jost 2012) or a target
  fraction of the estimated richness (Chao et al. 2009), solved exactly
  so the answers agree with the extrapolated curves of `div_rarefy()`.
* New `range_partition()`: splits the variation in richness along a
  gradient into parts explained by the mid-domain null model (geometry),
  by environmental variables, by both, and neither (adjusted R², equal to
  `vegan::varpart()`), with F tests of the unique fractions.

## Mid-domain effect (RangeModel)

* New `range_through()`: range-through interpolation along elevational
  or latitudinal gradients.
* New `range_mde()`: mid-domain null models of richness along a gradient,
  with uniform placement of ranges (Colwell and Hurtt 1994; exact
  expectation) or the spreading-dye model (equal to rangemodelR), a
  simulation interval per site, R² and a global test (`glance()`), and an
  `autoplot()` method. New article "Mid-domain effect and range-through
  interpolation".

## EstimateS and SpadeR estimators

* New `div_richness()`: the classic non-parametric richness estimators of
  EstimateS and SpadeR, with bootstrap standard errors and log-normal
  intervals. Abundance data: Chao1, bias-corrected Chao1, iChao1 (Chiu et
  al. 2014), ACE, ACE-1 and first- and second-order jackknife. Incidence
  data: Chao2, bias-corrected Chao2, iChao2, ICE, ICE-1, jackknives and
  the bootstrap estimator. Point estimates equal SpadeR and vegan.
* New `div_fisher_alpha()`: Fisher's log-series alpha, equal to
  `vegan::fisher.alpha()`.
* New `beta_shared()`: the Chao1- and Chao2-shared estimators of the
  number of species two sites share, including undetected shared species
  (Chao et al. 2000), equal to SpadeR.
* New `beta_chao()`: Chao et al. (2005) abundance- and incidence-based
  Jaccard and Sørensen similarities corrected for unseen shared species,
  next to the classic indices; equal to SpadeR and to
  `vegan::vegdist(method = "chao")`.

* A named `palette` in `autoplot()` methods that misses a category is now an
  error naming the category; before, ggplot2 drew that category grey without
  a warning. Fully named palettes always coloured categories by name.

* All geospatial and mapping code has moved to the companion package
  [tidymapr](https://tidymapr.in4metrix.dev/): the `geo_*()` verbs,
  `as_sf()`, `as_spat_raster()`, `plot_sites()`, `plot_geo()`,
  `plot_topo()`, `geo_save()`, the `sdm_*()` functions and `plot_sdm()`,
  the spatial stem verbs `stems_quadrat()`, `stems_habitat()`,
  `stems_neighbours()` and `stems_habitat_test()`, the
  `geo_example_*()` helpers and the `png_ants_sites` coordinates. Load
  both packages to map diversity results; tidymapr returns the same
  tibbles and ggplots. tidydiversity no longer suggests any spatial
  package, and the map figures have left its README and website.
* Maps now use real, published records only. New `png_ants_sites` holds
  the published bait GPS of the 16 Mt Wilhelm ant transects (Mottl, Moses
  and Klimes 2023, <https://doi.org/10.5281/zenodo.8191946>), and `geo_example_sites()`
  returns their band centroids instead of invented coordinates (the
  `"wanang"` option, which had no published coordinates, is removed). The
  README and the new "Maps (bonus)" section of the website Gallery show a
  study-site map, a Hill-number map, an SRTM elevation map and an SDM of
  *Oecophylla smaragdina* from GBIF records (CC0 / CC BY 4.0, shipped in
  `inst/extdata/gbif_oecophylla_png.csv`) and WorldClim 2.1, rendered by
  `data-raw/gallery_maps.R`. The simulated stem map and demonstration SDM
  figures are gone. `plot_sdm()` no longer adds a default
  "demonstration" subtitle.
* Tile basemaps from maptiles are now projected to the map CRS and drawn
  the right way up, and tile zoom is chosen from the map extent so site
  maps are sharp.

* Map interoperability: `as_sf()` and `as_spat_raster()` return CRS-aware
  **sf** / **terra** objects for optional use with tmap and leaflet
  (Suggests only; not hard Imports).
* Tidy replacements for the Moses et al. (2021) Biotropica plotting stack
  (<https://doi.org/10.1111/btp.12914>): `plot_partial()` (visreg-like partial effects),
  `plot_surface()` (plotmo / visreg2d-like two-predictor contours), and
  `model_count()` (Poisson, quasi-Poisson, negative binomial, binomial,
  quasi-binomial) so callers never need visreg, plotmo or aods3.
* Geospatial follow-up: environmental distance in `geo_distance()` /
  `geo_decay()` (Euclidean or Gower on bioclim columns); Hill-number site
  maps via `plot_geo()` with scale bar and north arrow; `geo_elevation()`
  (SRTM-style DEM with cache / offline path); `geo_mem()` (dbMEM /
  PCNM); `geo_rarefy_spatial()`; `geo_grain()` (MAUP / multi-grain Hill
  numbers); `geo_middomain()`; CHELSA-CMIP6 via `geo_chelsa(scenario=,
  year=)`; ForestGEO `stems_habitat_test()` (torus); tidy SDM family
  `sdm_fit()` / `sdm_predict()` / `sdm_evaluate()` / `plot_sdm()` (glm,
  gam, native maxnet-like; no Java Maxent, no biomod2); `geo_as_features()`
  for prioritizr hand-off. Spectral / rgee remain deferred. New Rcpp
  kernels for Euclidean distances, neighbour counts, torus shifts,
  spatial rarefaction and SDM link functions.
* ForestGEO-style census verbs: `stems_as_trees()`, `stems_quadrat()`,
  `stems_abundance()`, `stems_basal_area()`, `stems_size_class()`,
  `stems_demography()`, `stems_habitat()`, `stems_as_community()`,
  `stems_neighbours()`, plus `geo_example_censuses()`.
* `plot_topo()` maps ForestGEO-style stems (`gx`, `gy`, DBH, species)
  over contour and hillshade backdrops. `geo_example_stems()`,
  `geo_example_dem()` and `geo_example_censuses()` are simulated test data
  for checking code only; no map in the documentation is drawn from them.
* Basemaps for `plot_sites()` and `plot_geo()` via `basemap` / `geo_basemap()`
  (`none`, `coast`, OSM / Carto / ESRI tiles with offline coast fallback, or a
  user raster). Vector verbs: `geo_buffer()`, `geo_crop()`,
  `geo_intersection()`, `geo_difference()`, `geo_union()`, `geo_area()`,
  `geo_centroid()`, `geo_bbox()`, `geo_join()`, `geo_distance_to()`. Raster
  verbs: `geo_raster_read()`, `geo_raster_crop()`, `geo_raster_mask()`,
  `geo_raster_resample()`, `geo_raster_project()`, `geo_raster_terrain()`,
  `geo_raster_focal()`, `geo_raster_zonal()`. Bioclimate: `geo_bioclim_vars()`,
  `geo_bioclim()`, `geo_worldclim()`, `geo_chelsa()` with cache and offline
  `path` (cite Fick and Hijmans 2017; Karger et al. 2017).
* `plot_sites()` draws publication-ready study-site maps (grouping,
  labels, raster or coastline backdrop, facets, scale bar and north arrow
  without map-package dependencies). `geo_example_sites()` returns the
  published bait GPS positions for the Mt Wilhelm elevation bands. SDM tools such as biomod2 and Maxent
  remain out of scope until rebuilt as tidy verbs.
* Geospatial workflow (native tidyverse-style verbs; **sf** and **terra**
  as Suggests): `geo_as_sf()`, `geo_drop_geometry()`, `geo_extract()`,
  `geo_clean()` (occurrence flags rebuilt so callers never need
  CoordinateCleaner), `geo_gbif()`, `geo_distance()`, `geo_decay()`
  (feeds `beta_decay_model()` with great-circle or elevational distance),
  `plot_geo()` and `geo_moran()` (Moran's I with a permutation p-value,
  rebuilt so callers never need spdep). Compiled haversine kernels speed
  large distance tables. New article "Geospatial diversity workflows".

* Package scaffold.
* New plots: `plot_venn()` draws Venn diagrams of the species shared by two
  to four groups; `plot_phylo()` draws a phylogeny with a column of
  relative abundances per site and can highlight the branches (Faith's PD)
  of one site; `plot_trait_space()` places species in a PCoA trait space
  with each group's convex hull (functional richness) and
  community-weighted mean.
* New dataset `wanang_caterpillars`: 9,363 Lepidoptera larvae of 849
  morphospecies reared from host trees in primary and secondary forest at
  Wanang (Butterill and Redmond 2023, GBIF, CC BY 4.0).
* Citations corrected: Moses et al. (2023) pages 2212-2229, Dahl et al.
  (2024) volume 56 pages 90-97, the Portal Project data paper (Ernest et al.
  2018, bioRxiv) and the authors and years of the Plowman et al. and Luk et
  al. Dryad datasets, all checked against Crossref and DataCite.
* Input checks: `beta_hill()`, `beta_hill_pair()` and `div_completeness()`
  now reject infinite `q`, which used to return `NaN`. Bootstrapping a
  sample of more than 2,147,483,647 individuals now gives a clear error
  instead of failing inside `stats::rmultinom()`. `div_evenness()` and the
  other extrapolating verbs no longer fail at high `q`, where the
  asymptotic estimator is undefined; they fall back to the observed value.
* `div_completeness()` warns when a sample has only singletons: estimates
  for q > 0 are then unreliable and can be negative (as in iNEXT.4steps).
* tidydiversity is dedicated to the memory of Filip Damen (about
  1966-2026) of Wanang Village, Papua New Guinea: a new article tells his
  story, linked from the navigation bar and the README.
* `beta_permanova()` now defaults to `by = "margin"`: each term is tested
  after all the others, so results no longer depend on the order of terms
  in the formula. The previous default, sequential tests
  (`by = "terms"`, also vegan's default), is still available.
* `beta_decay_model()`: fits exponential or power distance-decay models of
  similarity to `beta_decay()` output and tests them by permuting sites
  (Mantel-style). Estimates match `betapart::decay.model()`; the p-value
  uses (1 + count) / (1 + permutations), so it is never zero.
* `beta_hill_pair()`: pairwise Hill-number gamma, alpha and beta with the
  four normalised dissimilarities (Chao, Chiu and Jost 2014) for every
  pair of sites. At q = 0 it gives Sorensen and Jaccard, at q = 2
  Morisita-Horn. `beta_dist()` and `autoplot()` accept its output.
* Ordination plots and the pairwise heatmap keep a fixed aspect ratio; they
  now paint the whole image white, so no transparent margin is left on
  web pages, slides or transparent devices.
* Plots on the website: the site's dark mode no longer inverts figures
  (it turned white plots black and changed their colours); every figure
  is shown white with its true colours.
* Ordination plots: all labels (species, sites, variables, centroids) are
  placed in one layer that avoids every point and every other label;
  leader lines for moved labels are faint and dotted, and no longer look
  like species vectors. The help page and article explain every line
  type. The text layer no longer adds "a" keys to the legend.
* Coverage plots repel site labels instead of overprinting them and show
  no axis tick above 100%; facet panels have more space between them.
* `beta_indicator()` now corrects p-values for multiple testing
  (`adjust = "holm"` by default; new column `p.adj`) and selects species
  on the adjusted values. Use `adjust = "none"` for the previous
  behaviour.
* `autoplot()` for `beta_hill()` results: gamma, alpha and beta, or the
  four dissimilarities, against q with bootstrap intervals.
* Website: every figure, including reference-page examples, now has an
  opaque white background, so no plot turns dark in the site's dark mode.
  New gallery entry, README tables and text for `beta_hill()` and
  `beta_welch()`.
* `beta_welch()`: Welch-type PERMANOVA (W*d; Hamidi et al. 2019), robust
  to unequal dispersion; equals Welch's F in one Euclidean dimension.
* `beta_hill()`: coverage-standardised gamma, alpha and beta Hill
  numbers with four normalised dissimilarities (Chao et al. 2023), for
  taxonomic, phylogenetic (`type = "PD"`) and functional (`type = "FD"`,
  threshold or AUC) diversity, abundance or incidence (`unit`) data, and
  bootstrap confidence intervals (`nboot`); point estimates match
  iNEXT.beta3D exactly.
* Trait-based ecology, following the *Handbook of Trait-Based Ecology*
  (de Bello et al. 2021): `trait_dist()` (Gower, gawdis),
  `trait_cwm()`, `trait_cwm_test()` (max test), `trait_fd_indices()` (FRic, FEve,
  FDiv, FDis, Rao), `trait_rao()` (alpha/beta/gamma with equivalent numbers),
  `trait_ses()` (null models), `trait_itv()` (intra- vs interspecific
  variability) and `trait_fourth_corner()`. `data_aravo()` loads the ade4
  alpine plant data. Trait probability densities (`trait_tpd()`,
  `trait_tpd_dissim()`, computed natively after `TPD::TPDs()`), and
  phylogenetic signal (`phylo_signal()`, with a fast native Blomberg's
  K), `phylo_dist()` and `phylo_combine_dist()`. New article
  "Trait-based ecology".
* Testing community composition: `beta_permanova()` (PERMANOVA, with
  restricted permutations), `beta_dispersion()` (homogeneity of
  dispersion, with `autoplot()`), `ord_select()` (forward selection with
  double stopping), `ord_varpart()` (variation partitioning with tests)
  and `beta_indicator()` (indicator species). Results match vegan and
  indicspecies exactly. New article "Testing community composition".
* tidymodels integration: `model_group_folds()` (site-blocked
  cross-validation), `model_case_weights()` (inverse-variance weights from
  diversity SEs) and the recipe step `step_hill()`. New article
  "Modelling diversity with tidymodels".
* Multi-panel figures: `plot_panel()` combines plots with patchwork, adding
  panel tags (a, b, ...), shared legends and white backgrounds;
  `plot_save()` saves at journal column widths (85, 120 or 175 mm) and
  300 dpi.
* Ordination: `ord_fit()` fits PCA, CA, DCA, PCoA, NMDS, RDA, CCA and
  db-RDA (with partial versions through `Condition()`) to long community
  data with vegan, returning tidy scores; results match vegan exactly.
  Variables are fitted passively to unconstrained ordinations, as in
  CANOCO. `ord_test()` gives tidy permutation tests, and `autoplot()`
  draws CANOCO-style biplots and triplots with ellipses, hulls, spiders
  and non-overlapping labels. New article "Ordination: biplots and
  triplots".
* `wanang_butterflies` combines three species that the source spreadsheet
  listed in two columns each (189 species, counts unchanged).
* `png_ants` leaves out its single dry-season record at 2700 m, so both
  seasons cover the same five elevations (200 to 2200 m) and can be
  compared directly.
* Plots no longer print "Ignoring unknown labels" messages, and long
  site legends wrap instead of running off the figure.
* Incidence data for TD, PD and FD: `div_hill()`, `div_estimate()`,
  `div_coverage()`, `div_rarefy()` and `div_standardise()` gain `unit`
  (the sampling-unit column) and `n_units` (units sampled, including empty
  ones). Estimates, rarefaction, extrapolation, coverage and bootstrap
  intervals are incidence-based (Chao et al. 2014); for PD a branch is
  present in a unit when any species below it was detected. Results match
  iNEXT.3D on its fish survey and iNEXT on the `png_ants` baits.
* `png_ants` gains `baits`, the number of baits set at each elevation and
  season, for incidence-based estimates with `unit = bait`.
* Example data are now real, published field data from Papua New Guinea,
  replacing the simulated `ant_gradient`: `png_ants` (ants at nutrient
  baits along Mt Wilhelm; Moses et al. 2023), `png_tree_ants` (tree-nesting
  ants in three plots; Plowman et al. 2020), `png_frogs` (frogs along
  Mt Wilhelm; Dahl et al. 2024) and `wanang_butterflies` (butterfly
  monitoring at Wanang; Luk et al. 2019). Each is rebuilt from its Zenodo
  deposit by a script in `data-raw/`.
* New case-study articles for the Papua New Guinea ants, frogs and
  butterflies.
* Rarefaction and extrapolation are about 60 times faster on large samples,
  with identical results.
* Phylogenetic (PD) and functional (FD) diversity: `div_hill()`,
  `div_estimate()`, `div_rarefy()` and `div_standardise()` gain
  `type = c("TD", "PD", "FD")` with `tree`, `reftime`, `pd_unit`,
  `distance` and `tau` (including `tau = "auc"`). Point estimates match
  iNEXT.3D to within 1e-6.
* Bootstrap standard errors and confidence intervals for PD and FD in
  `div_estimate()`, `div_standardise()` and `div_rarefy()`, previously `NA`.
  The bootstrap community adds undetected species with estimated branch
  lengths (PD) or distances (FD).
* New article "TD, PD and FD on one scale", and a rewritten home page.
* `div_completeness()` and `div_evenness()` give sample completeness and
  evenness profiles (classes E1 to E5) that match iNEXT.4steps.
* `autoplot()` methods for every result type: `div_hill()` profiles and
  gradients, `div_estimate()`, `div_coverage()`, `beta_pair()` heatmaps and
  `beta_multi()` stacked bars.
