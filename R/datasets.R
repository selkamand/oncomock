# #' Lists available datasets
# #'
# #' @return a data.frame descriping available datasets
# #'
# #' @examples
# #' oncomock_datasets()
# #'
# #' @export
# oncomock_datasets <- function() {
#   ls_datasets <- datasets()
#   names(ls_datasets)
# }
#
datasets <- function() {
  list(
    scientists = oncomock_scientist_names
  )
}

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
#' @examples
#' oncomock_dataset_names()
#'
oncomock_scientist_names <- function() {
  scientist_names <- c(
    "Maria Gaetana Agnesi",
    "Muhammad ibn Jābir al-Battānī",
    "Frances E. Allen",
    "June Almeida",
    "André-Marie Ampère",
    "Piero Angela",
    "Archimedes",
    "Maria Ardinghelli",
    "Aryabhata",
    "Wanda Austin",
    "Amedeo Avogadro",
    "Charles Babbage",
    "Leo Baekeland",
    "Stefan Banach",
    "John Bardeen",
    "Jean Jennings Bartik",
    "Laura Bassi",
    "Antoine Henri Becquerel",
    "Alexander Graham Bell",
    "Claude Bernard",
    "Homi J. Bhabha",
    "Bhaskara II",
    "Elizabeth Blackwell",
    "Niels Bohr",
    "Ludwig Boltzmann",
    "Kathleen Booth",
    "Anita Borg",
    "Satyendra Nath Bose",
    "Evelyn Boyd Granville",
    "Brahmagupta",
    "Walter Brattain",
    "Vital Brazil",
    "Sydney Brenner",
    "Emmett Brown",
    "Santiago Ramón y Cajal",
    "Georg Cantor",
    "Michelangelo Caravaggio",
    "Albertina Carlsson",
    "Rachel Carson",
    "Anders Celsius",
    "Subrahmanyan Chandrasekhar",
    "Alonzo Church",
    "Jane Colden",
    "Gerty Cori",
    "Charles-Augustin de Coulomb",
    "Seymour Cray",
    "Francis Crick",
    "Marie Curie",
    "Haskell Curry",
    "Joan Curran",
    "Georges Cuvier",
    "Jean d'Alembert",
    "Charles Darwin",
    "Leonardo da Vinci",
    "René Descartes",
    "Edsger Dijkstra",
    "Donna Dubinsky",
    "Annie Easley",
    "Thomas Edison",
    "Albert Einstein"
  )

  oncoify_names(scientist_names)
}
