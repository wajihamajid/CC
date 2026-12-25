# Security Controls
* SSH (22) restricted to admin /32 IP in AWS Security Group and UFW.
* HTTP (80) redirects 301 to HTTPS (443); port 3000 blocked externally.
* EC2 uses IAM Instance Profile for S3 (zero static keys); .gitignore blocks secrets.
