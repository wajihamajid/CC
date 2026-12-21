# System Architecture
* VPC 10.30.0.0/16 & Public Subnet 10.30.1.0/24 in ap-southeast-2.
* EC2 t3.small (Ubuntu 24.04) running Docker, Gitea (127.0.0.1:3000), Nginx TLS (443), and UFW.
* Private S3 bucket with AES256 encryption and Public Access Block enabled.
