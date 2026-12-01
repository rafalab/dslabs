test_that("notifications_reading has the documented structure", {
  d <- notifications_reading
  expect_equal(nrow(d), 180)
  expect_equal(names(d), c("id", "order", "text", "condition", "comprehension",
                           "reading_time_s", "daily_phone_hours", "age"))
  expect_true(all(table(d$id) == 2))                      # two texts each
  expect_true(all(tapply(d$condition, d$id, function(x) setequal(x, c("silent", "notifications")))))
  expect_true(all(tapply(d$text, d$id, function(x) setequal(x, c("A", "B")))))
  expect_true(all(d$comprehension %in% c(0:20, NA)))
  expect_equal(sum(is.na(d$comprehension)), 2)            # left uncleaned
  expect_equal(sum(d$age < 18), 2)                        # one typo, two rows
})

test_that("notifications_reading has the intended effects", {
  w <- reshape(d <- notifications_reading[, c("id", "condition", "comprehension",
                                              "daily_phone_hours")],
               idvar = c("id", "daily_phone_hours"), timevar = "condition",
               direction = "wide")
  w <- w[complete.cases(w), ]
  cost <- w$comprehension.silent - w$comprehension.notifications
  paired <- t.test(w$comprehension.silent, w$comprehension.notifications,
                   paired = TRUE)
  expect_gt(mean(cost), 0)                                 # notifications hurt
  expect_lt(paired$p.value, 0.001)
  expect_gt(t.test(comprehension ~ condition, data = d)$p.value, 0.05)
  expect_gt(cor(cost, w$daily_phone_hours), 0.2)
})
