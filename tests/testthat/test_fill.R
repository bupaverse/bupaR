
#### eventlog ####

test_that("test fill on eventlog with default .direction", {

  load("./testdata/patients_fill_na.rda")
  load("./testdata/patients_fill_na_df.rda")

  log <- patients_fill_na %>%
    fill(!!resource_id_(.))

  df <- patients_fill_na_df %>%
    fill(resource)

  expect_s3_class(log, "eventlog")

  expect_false(any(is.na(log[[resource_id(log)]])))
  expect_equal(log[[resource_id(log)]], df[["resource"]])
})

test_that("test fill on eventlog with .direction = 'downup'", {

  load("./testdata/patients_fill_na.rda")
  load("./testdata/patients_fill_na_df.rda")

  log <- patients_fill_na %>%
    fill(!!resource_id_(.), .direction = "downup")

  df <- patients_fill_na_df %>%
    fill(resource, .direction = "downup")

  expect_s3_class(log, "eventlog")

  expect_false(any(is.na(log[[resource_id(log)]])))
  expect_equal(log[[resource_id(log)]], df[["resource"]])
})

test_that("test fill on grouped_eventlog with default .direction", {

  load("./testdata/patients_fill_na_grouped.rda")
  load("./testdata/patients_fill_na_grouped_df.rda")

  log <- patients_fill_na_grouped %>%
    fill(!!resource_id_(.))

  df <- patients_fill_na_grouped_df %>%
    fill(resource)

  expect_s3_class(log, "grouped_eventlog")

  # Expect 10th element (first Samanta of Jane Doe) to be NA.
  expect_true(is.na(log[[resource_id(log)]][10]))
  expect_equal(log[[resource_id(log)]], df[["resource"]])
  expect_equal(group_vars(log), group_vars(patients_fill_na_grouped))
})

test_that("test fill on grouped_eventlog with .direction = 'downup'", {

  load("./testdata/patients_fill_na_grouped.rda")
  load("./testdata/patients_fill_na_grouped_df.rda")

  log <- patients_fill_na_grouped %>%
    fill(!!resource_id_(.), .direction = "downup")

  df <- patients_fill_na_grouped_df %>%
    fill(resource, .direction = "downup")

  expect_s3_class(log, "grouped_eventlog")

  expect_false(any(is.na(log[[resource_id(log)]])))
  expect_equal(log[[resource_id(log)]], df[["resource"]])
  expect_equal(group_vars(log), group_vars(patients_fill_na_grouped))
})


#### activitylog ####

test_that("test fill on activitylog with default .direction", {

  load("./testdata/patients_act_fill_na.rda")
  load("./testdata/patients_act_fill_na_df.rda")

  log <- patients_act_fill_na %>%
    fill(!!resource_id_(.))

  df <- patients_act_fill_na_df %>%
    fill(resource)

  expect_s3_class(log, "activitylog")

  expect_false(any(is.na(log[[resource_id(log)]])))
  expect_equal(log[[resource_id(log)]], df[["resource"]])
})

test_that("test fill on eventlog with .by", {

  skip_if(!(".by" %in% names(formals(tidyr::fill))))

  load("./testdata/patients_fill_na.rda")
  load("./testdata/patients_fill_na_df.rda")

  log <- patients_fill_na %>%
    fill(!!resource_id_(.), .by = !!case_id_(.))

  df <- patients_fill_na_df %>%
    fill(resource, .by = patient)

  expect_s3_class(log, "eventlog")
  expect_equal(log[[resource_id(log)]], df[["resource"]])
})

test_that("fill is documented via reexports without a standalone usage entry", {

  rd_db <- if (dir.exists("../../man")) {
    tools::Rd_db(dir = "../..")
  } else {
    tools::Rd_db(package = "bupaR")
  }

  expect_false("fill.Rd" %in% names(rd_db))
  expect_true("reexports.Rd" %in% names(rd_db))

  reexports_rd <- rd_db[["reexports.Rd"]]
  tags <- vapply(reexports_rd, attr, character(1), "Rd_tag")
  reexport_aliases <- vapply(
    reexports_rd[tags == "\\alias"],
    function(x) paste(unlist(x), collapse = ""),
    character(1)
  )

  expect_true("fill" %in% reexport_aliases)
  expect_false("\\usage" %in% tags)

  if (file.exists(system.file("Meta", "Rd.rds", package = "bupaR"))) {
    codoc_res <- tools::codoc(package = "bupaR")
    expect_length(codoc_res[intersect(c("fill.Rd", "reexports.Rd"), names(codoc_res))], 0)
  }
})
