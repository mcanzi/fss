slide_palette <- list(
  pandan = "#93a84a", hornbill = "#8db6c6", kingfisher = "#a06ae6", orchid = "#d5813f",
  mist = "#ebe2cd", moss = "#6b7d38", muted = "#a69d89", floor_col = "#121310",
  vine = "#343a2e", dim_col = "#21241e", qr_dark = "#121310", qr_light = "#ebe2cd"
)
list2env(slide_palette, envir = environment())

knitr::opts_chunk$set(
  comment = "",
  collapse = FALSE,
  class.output = "r-output",
  class.message = "r-output r-message",
  class.warning = "r-output r-message",
  class.error = "r-output r-error",
  dev.args = list(bg = "transparent")
)

plot_font <- ""
if (requireNamespace("ragg", quietly = TRUE) && requireNamespace("systemfonts", quietly = TRUE)) {
  plot_font <- "Atkinson Hyperlegible Next Slides"
  if (!plot_font %in% systemfonts::registry_fonts()$family) {
    systemfonts::register_font(
      plot_font,
      plain = "fonts/AtkinsonHyperlegibleNext-Regular.ttf",
      bold = "fonts/AtkinsonHyperlegibleNext-Bold.ttf",
      italic = "fonts/AtkinsonHyperlegibleNext-Italic.ttf",
      bolditalic = "fonts/AtkinsonHyperlegibleNext-BoldItalic.ttf"
    )
  }
  knitr::opts_chunk$set(dev = "ragg_png")
}

ggplot2::theme_set(
  ggplot2::theme_minimal(base_size = 18, base_family = plot_font) +
    ggplot2::theme(
      plot.background = ggplot2::element_rect(fill = "transparent", colour = NA),
      panel.background = ggplot2::element_rect(fill = "transparent", colour = NA),
      panel.grid = ggplot2::element_line(colour = vine),
      panel.grid.minor = ggplot2::element_blank(),
      text = ggplot2::element_text(colour = mist),
      axis.text = ggplot2::element_text(colour = muted),
      strip.text = ggplot2::element_text(colour = mist, hjust = 0),
      legend.position = "bottom"
    )
)
if (nzchar(plot_font)) {
  ggplot2::update_geom_defaults("text", list(family = plot_font))
  ggplot2::update_geom_defaults("label", list(family = plot_font))
}
options(
  ggplot2.discrete.colour = c(kingfisher, hornbill, orchid),
  ggplot2.discrete.fill = c(kingfisher, hornbill, orchid)
)

lecture_file <- sub("\\..*$", ".html", basename(knitr::current_input()))
lecture_count <- length(list.files(pattern = "^[0-9]{2}_.*\\.qmd$"))
lecture_label <- sprintf('"Lecture %d of %d"', as.integer(substr(lecture_file, 1, 2)), lecture_count)
slides_url <- paste0("https://mcanzi.de/fss/", lecture_file)

qr_uri <- ""
if (requireNamespace("qrcode", quietly = TRUE)) {
  qr_file <- tempfile(fileext = ".svg")
  qrcode::generate_svg(qrcode::qr_code(slides_url), filename = qr_file,
                       foreground = qr_dark, background = qr_light, show = FALSE)
  qr_uri <- xfun::base64_uri(qr_file)
}
qr_css <- if (nzchar(qr_uri)) sprintf('url("%s")', qr_uri) else "none"

frames <- function(plots, alt = "") {
  opts <- knitr::opts_current$get()
  device <- if (requireNamespace("ragg", quietly = TRUE)) ragg::agg_png else "png"
  files <- vapply(seq_along(plots), \(i) {
    file <- knitr::fig_path(".png", number = i)
    dir.create(dirname(file), recursive = TRUE, showWarnings = FALSE)
    ggplot2::ggsave(file, plots[[i]], width = opts$fig.width, height = opts$fig.height,
                    dpi = opts$dpi, device = device, bg = "transparent")
    file
  }, character(1))
  n <- length(files)
  classes <- c(".fragment .fade-out", rep(".fragment .fade-in-then-out", max(n - 2, 0)), ".fragment")
  index <- c(1, seq_len(n - 1))
  alt <- rep_len(alt, n)
  images <- sprintf('![](%s){%s fragment-index=%d fig-alt="%s"}', files, classes, index, alt)
  cat("::: {.r-stack}", images, ":::", sep = "\n\n")
}
