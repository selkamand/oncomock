# Dataset creation helpers

#' Oncofy Names into Letter-Level Dataset
#'
#' Transforms a character vector of full names into a tidy, oncoplot-ready
#' dataset by decomposing each individual's first name into its constituent
#' letters. Each letter is represented as a separate row, alongside the
#' corresponding full name, first name, and last name.
#'
#' This helper is part of a family of `oncofy_*` functions designed to
#' standardize inputs into structures suitable for oncoplot-style visualisation.
#'
#' @param fullnames A character vector of full names (e.g., `"Jane Doe"`).
#'
#' @return A data.frame with one row per letter and the following columns:
#' \describe{
#'   \item{fullname}{Full name (lowercased).}
#'   \item{firstname}{Extracted first name.}
#'   \item{lastname}{Extracted last name.}
#'   \item{letters}{Individual letters from the first name.}
#' }
#'
#' @details
#' All names are converted to lowercase prior to processing.
#' The function assumes full names are space-separated into
#' first and last names
#'
#' @examples
#' oncofy_names(c("Jane Doe", "John Smith"))
#'
#' @export
oncofy_names <- function(fullnames) {
  # To lower case
  fullnames <- tolower(fullnames)

  # First Name & lastname
  firstnames <- sub(x = fullnames, pattern = " .*$", replacement = "")
  lastnames <- sub(x = fullnames, pattern = ".* (.*)$", "\\1")

  # Split firstname into letters (create data.frame)
  ls_dfs <- lapply(X = seq_along(fullnames), function(i) {
    fullname <- fullnames[i]
    firstname <- firstnames[i]
    lastname <- lastnames[i]

    # Character vector of letters in firstname
    letters <- unlist(strsplit(firstname, split = ""))

    # Vector describing letter positions (first, middle, last)
    pos_idx <- seq_along(letters)
    position <- rep("middle", times = length(letters))
    position[1] <- "first"
    position[length(position)] <- "last"

    if (length(position) == 1) {
      position <- "only"
    }

    data.frame(
      fullname = rep(fullname, times = length(letters)),
      firstname = rep(firstname, times = length(letters)),
      lastname = rep(lastname, times = length(letters)),
      letters = letters,
      position = position,
      index = pos_idx
    )
  })

  data <- as.data.frame(do.call(rbind, args = ls_dfs))

  # Return Dataset
  return(data)
}


#' Convert List to Oncoplottable data.frame
#'
#' Transforms a named list into a tidy data.frame where each element
#' is expanded into rows with corresponding sample names.
#'
#' @param l A named list where each  top-level element represents a sample
#' and elements are character vectors describing mutated genes
#'
#' @return A data.frame with columns:
#' \describe{
#'   \item{sample}{Name of the list element.}
#'   \item{values}{Values associated with each sample.}
#' }
#'
#' @examples
#' oncofy_list(list(sample1 = c("geneA", "geneB"), sample2 = "geneC"))
#'
#' @export
oncofy_list <- function(l) {
  # Assertions
  if (!is.list(l)) stop("expected list, got ", toString(class(l)))

  # Grab sample names
  samplenames <- names(l)

  # Error if any elements are unnamed
  if (is.null(samplenames)) stop("List must be named")
  if (any(!nzchar(samplenames))) stop("All elements of list must be named")

  # Create dataset
  ls_dfs <- lapply(seq_along(l), function(i) {
    s <- samplenames[i]
    v <- as.character(l[[i]])

    data.frame(
      sample = rep(s, times = length(v)),
      genes = v
    )
  })

  data <- as.data.frame(do.call(rbind, args = ls_dfs))
  return(data)
}
