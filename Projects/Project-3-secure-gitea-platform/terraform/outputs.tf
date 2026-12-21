output "gitea_https_url" {
  description = "Public HTTPS URL for Gitea via Nginx"
  value       = "https://${module.compute.public_ip}"
}

output "instance_id" {
  description = "EC2 Instance ID"
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "EC2 Public IP address"
  value       = module.compute.public_ip
}

output "backup_bucket_name" {
  description = "Private S3 Backup Bucket Name"
  value       = module.backup_bucket.bucket_name
}
