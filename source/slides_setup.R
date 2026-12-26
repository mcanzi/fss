source("theme.R", local = environment())

grow_bars <- function(shown, step, fill = kingfisher) {
  list(
    enter(ggplot2::geom_col(data = shown, fill = fill, width = 0.6), "grow", step),
    enter(ggplot2::geom_text(ggplot2::aes(label = label), shown, vjust = -0.5, colour = mist), step = step,
          delay = 0.4 + 0.13 * (seq_len(nrow(shown)) - 1))
  )
}

dodged_bars <- function(data, value, group, labelled = FALSE) {
  side_by_side <- ggplot2::position_dodge(width = 0.8)
  lapply(seq_along(levels(data[[group]])), \(step) {
    hidden <- as.integer(data[[group]]) != step
    data[[value]][hidden] <- 0
    if (labelled) data$label[hidden] <- ""
    list(
      enter(ggplot2::geom_col(data = data, position = side_by_side, width = 0.7), "grow", step),
      if (labelled) enter(ggplot2::geom_text(ggplot2::aes(label = label), data, position = side_by_side, vjust = -0.4,
                                             colour = mist), step = step, delay = 0.5)
    )
  })
}
