output "bucket_name" {
  description = "The name of the created GCS bucket."
  value       = google_storage_bucket.demo.name
}

output "bucket_url" {
  description = "The gs:// URL of the created GCS bucket."
  value       = google_storage_bucket.demo.url
}
