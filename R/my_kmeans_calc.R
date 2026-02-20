#' Calculate kmeans clustering result
#'
#' this function performs kmeans clustering on two selected columns
#'
#' @param x numeric vector (first variable)
#' @param y numeric vector (second variable)
#' @param k number of clusters
#'
#' @return kmeans clustering result
#'
#' @keywords kmeans, cluster
#'
#' @export
#'
#' @examples
#'
#' x <- iris$Sepal.Length
#' y <- iris$Sepal.Width
#'
#' my_kmeans_calc(x, y, 3)
#'
my_kmeans_calc <- function(x, y, k) {
  
  data <- cbind(x, y)
  
  kmeans(data, centers = k)
  
}
