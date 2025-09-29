
#' Process Maternal Mortality Data
#'
#' Reads the maternal mortality dataset (2000–2019) and reshapes it into
#' long format with columns for country code, year, and mortality estimate.
#'
#' @param path Path to the maternal_mortality.csv file.
#'
#' @return A tibble with columns:
#' \describe{
#'   \item{iso}{ISO3 country code}
#'   \item{year}{Year (numeric, 2000–2019)}
#'   \item{maternal_mortality}{Maternal mortality ratio (per 100,000 live births)}
#' }
#'
#' @examples
#' \dontrun{
#' maternal_long <- maternal_function("data/original/maternal_mortality.csv")
#' head(maternal_long)
#' }
#'
#' @export
maternal_function <- function(path) {
  read.csv(path, header = TRUE) %>%
    tidyr::pivot_longer(
      cols = "X2000":"X2019",
      names_to = "year",
      values_to = "maternal_mortality"
    ) %>%
    dplyr::mutate(
      year = as.numeric(sub("X", "", year))
    ) %>%
    dplyr::select(iso, year, maternal_mortality)
}
