#' Maternal Mortality Data
#'
#' Maternal mortality ratio estimates (per 100,000 live births) for 186 countries,
#' covering the years 2000–2019. Each row corresponds to a country with its
#' associated ISO3 code and modeled estimates across years.
#'
#' @docType data
#' @format A data frame with 186 rows and 23 columns:
#' \describe{
#'   \item{iso}{ISO3 country code}
#'   \item{country}{Country name}
#'   \item{indicator}{Description of indicator (maternal mortality ratio, modeled estimate)}
#'   \item{X2000–X2019}{Maternal mortality ratio values for each year 2000–2019}
#' }
#' @source World Bank
#' @references WHO, UNICEF, UNFPA, World Bank Group, and United Nations Population Division (2021).
#' Trends in Maternal Mortality 2000 to 2019.
"maternal_mortality"

