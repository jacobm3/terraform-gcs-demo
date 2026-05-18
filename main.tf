resource "random_pet" "bucket_suffix" {
  length    = 2
  separator = "-"
}

resource "google_storage_bucket" "demo" {
  provider = google-beta

  name          = "jmarts-${random_pet.bucket_suffix.id}"
  location      = var.region
  force_destroy = true

  uniform_bucket_level_access = true
}
