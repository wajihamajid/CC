# Deployment Guide
1. Configure terraform/terraform.tfvars and run terraform init + terraform apply.
2. Run sudo ansible-playbook -i inventory.ini site.yml --connection=local twice on EC2.
3. Complete Gitea setup via HTTPS and verify Git push/pull and S3 backup/restore.
