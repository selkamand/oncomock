# Dataset creation helpers

#' Oncofy Names into Letter-Level Dataset
#'
#' Transforms a character vector of full names into a tidy, oncoplot-ready
#' dataset by decomposing each individual's first name into its constituent
#' letters. Each letter is represented as a separate row, alongside the
#' corresponding full name, first name, and last name.
#'
#' This helper is part of a family of `oncoify_*` functions designed to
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
#' All names are converted to lowercase prior to processing. The function assumes
#' names are space-separated into first and last components.
#'
#' @examples
#' oncoify_names(c("Jane Doe", "John Smith"))
#'
#' @export
oncoify_names <- function(fullnames) {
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
      position_index = pos_idx
    )
  })

  data <- as.data.frame(do.call(rbind, args = ls_dfs))

  # Return Dataset
  return(data)
}


strings_to_letter_dataframe <- function(strings, col1name = "strings", col2name = "letters") {
  ls_dfs <- lapply(X = strings, function(n) {
    letters <- unlist(strsplit(n, split = ""))
    name <- rep(n, times = nchar(n))
    data.frame(strings = name, letters = letters)
  })

  data <- as.data.frame(do.call(rbind, args = ls_dfs))

  colnames(data) <- c(col1name, col2name)

  # Return Data
  return(data)
}
