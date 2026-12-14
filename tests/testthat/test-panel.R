test_that("plot_panel combines plots with tags", {
  skip_if_not_installed("ggplot2")
  skip_if_not_installed("patchwork", "1.3.0")
  r0 <- div_rarefy(png_ants, q = 0, .by = season, knots = 10)
  r2 <- div_rarefy(png_ants, q = 2, .by = season, knots = 10)
  p <- plot_panel(ggplot2::autoplot(r0), ggplot2::autoplot(r2), ncol = 2)
  expect_s3_class(p, "patchwork")
  expect_equal(p$patches$annotation$tag_levels, list("a"))
  expect_s3_class(plot_panel(list(ggplot2::autoplot(r0))), "patchwork")
  expect_error(plot_panel(1), "ggplot")
  expect_error(plot_panel(), "at least one")
})

test_that("plot_save writes a white figure at journal width", {
  skip_if_not_installed("ggplot2")
  r0 <- div_rarefy(png_ants, q = 0, .by = season, knots = 10)
  f <- tempfile(fileext = ".png")
  expect_equal(plot_save(ggplot2::autoplot(r0), f, size = "double"), f)
  expect_true(file.exists(f))
})

test_that("plot_panel combines the panels' alt text", {
  skip_if_not_installed("patchwork", "1.3.0")
  r <- div_rarefy(png_ants, q = 0, .by = season, knots = 5)
  p <- plot_panel(ggplot2::autoplot(r), ggplot2::autoplot(r))
  expect_match(ggplot2::get_alt_text(p), "^Figure with 2 panels\\. Plot of")
})
