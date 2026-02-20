#' Plot kmeans clustering result
#'
#' this function plots two variables with cluster colors and centers
#'
#' @param x numeric vector (first variable)
#' @param y numeric vector (second variable)
#' @param k number of clusters
#'
#' @return plot
#'
#' @keywords kmeans, plot
#'
#' @export
#'
#' @examples
#'
#' x <- iris$Petal.Length
#' y <- iris$Petal.Width
#'
#' my_kmeans_plot(x, y, 3)
#'
my_kmeans_plot <- function(x, y, k) {
  
  data <- cbind(x, y)
  
  km <- kmeans(data, centers = k)
  
  plot(data,
       col = km$cluster,
       pch = 20,
       cex = 2)
  
  points(km$centers,
         pch = 4,
         cex = 4,
         lwd = 4)
  
}