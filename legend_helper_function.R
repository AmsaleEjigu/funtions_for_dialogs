# legend_n(): a compact legend with group sizes. Add it to any ggplot with +
#
#   ■ Women (n=273)  ■ Men (n=122)
#
# data         : the data the counts come from, ONE ROW PER RESPONDENT
#                (use the unstacked data, or each person is counted once per question)
# var          : the grouping column, with or without quotes: Gender or "Gender".
# answered     : optional columns that must be answered (not missing) for a
#                respondent to be counted, so n matches the people in the graph
# aesthetic    : "fill" for bars/areas, "colour" for points/lines, or both
# key_size     : size of the coloured squares, in cm
# text_size    : size of the legend text

legend_n <- function(data, var, answered = NULL, aesthetic = c("fill", "y")) {
  aesthetic <- match.arg(aesthetic)

  var_expr <- substitute(var)
  if (is.name(var_expr) && as.character(var_expr) %in% names(data)) var <- as.character(var_expr)
  if (!var %in% names(data)) stop("Column not found in the data: ", var, call. = FALSE)

  if (!is.null(answered))
    data <- data[stats::complete.cases(data[answered]), , drop = FALSE]

  n <- table(as.character(data[[var]]))   # missing values are not counted

  label_n <- function(groups) {
    counts <- as.integer(n[groups])
    counts[is.na(counts)] <- 0
    paste0(groups, " (n=", counts, ")")
  }

  if (aesthetic == "fill") ggplot2::scale_fill_discrete(labels = label_n)
  else ggplot2::scale_y_discrete(labels = label_n)
}
