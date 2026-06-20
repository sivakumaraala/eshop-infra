locals {
  common_tags = merge(
    {
      project    = "test-microservice"
      managed-by = "terraform"
      purpose    = "tfstate"
    },
    var.tags
  )
}

