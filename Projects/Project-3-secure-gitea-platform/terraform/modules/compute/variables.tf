variable "project_name"       { type = string }
variable "environment"        { type = string }
variable "instance_type"      { type = string }
variable "key_name"           { type = string }
variable "subnet_id"          { type = string }
variable "security_group_ids" { type = list(string) }
variable "backup_bucket_arn"  { type = string }
variable "common_tags"        { type = map(string) }
