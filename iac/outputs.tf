output "frontend_bucket_name" {
  value = module.s3_frontend.bucket_name
}

output "frontend_bucket_arn" {
  value = module.s3_frontend.bucket_arn
}

output "website_endpoint" {
  description = "Frontend website endpoint"
  value       = module.s3_frontend.website_endpoint
}