#' Letters in the names of famous scientists
#'
#' An oncoplottable dataset describing letters in
#' the first names of famous scientists.
#'
#' Scientist names were sourced from nextflow's name-generator
#' https://github.com/nextflow-io/nextflow
#'
#' @return a data.frame compatible with ggoncoplot
#'
#' @format ## `scientists`
#' A data frame with 397 rows and 6 columns:
#' \describe{
#'   \item{fullname}{full name}
#'   \item{firstname}{first name}
#'   \item{lastname}{last name}
#'   \item{letters}{letter in scientist first name}
#'   \item{position}{position of letter in first name.
#'   One of 'first', 'middle', 'last', or 'only'}
#'   \item{index}{1-based index of letter in first name}
#' }
#' @source https://github.com/nextflow-io/nextflow
"scientists"
