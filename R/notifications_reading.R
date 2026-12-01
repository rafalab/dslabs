#' Phone notifications and reading comprehension
#'
#' Simulated results of a lab study on phone notifications and reading.
#' Each of 90 university students came to the lab once and read two short
#' texts (text A and text B, about 1,500 words each) with their own phone on
#' the desk. For one text, the phone's notifications were on, and the
#' researchers sent messages at random moments while the student was
#' reading; for the other text, the phone was silenced. After each text the
#' student answered 20 comprehension questions. Which text was read with
#' notifications, and which condition came first, varied across students.
#' Before the session, each student reported how many hours a day they
#' usually spend on their smartphone.
#'
#' \itemize{
#'   \item id. Student identifier.
#'   \item order. Whether this text was the first (1) or the second (2) one
#'     read in the session.
#'   \item text. The text read, \code{A} or \code{B}.
#'   \item condition. The phone condition while reading this text,
#'     \code{silent} or \code{notifications}.
#'   \item comprehension. Number of correct answers, out of 20.
#'   \item reading_time_s. Time taken to read the text, in seconds.
#'   \item daily_phone_hours. Self-reported daily smartphone use, in hours.
#'   \item age. Age in years.
#' }
#'
#' @details The data are as exported from the experiment software: they
#'   have not been checked or cleaned. Look at them before analysing.
#'
#' @docType data
#'
#' @usage notifications_reading
#'
#' @format An object of class \code{"data.frame"}.
#'
#' @keywords datasets
#'
#' @source Simulated in \code{data-raw/reflavor_datasets.R} with a fixed
#'   seed.
#'
#' @note These are not real data. They are simulated to have plausible
#'   properties. Unlike most behdslabs datasets, this one is not a transform
#'   of a dslabs dataset.
#'
#' @examples
#' notifications_reading |> head()
#' with(notifications_reading, table(text, condition))
"notifications_reading"
