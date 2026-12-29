# Multi-Tier Web Stack with Terraform and Nginx

## 1. Project Overview

This project deploys a multi-tier web application on AWS using Terraform.
It contains one Nginx proxy server and three Apache backend servers.
Nginx handles HTTPS requests, load balancing, caching and backend failover.

## 2. Architecture Diagram

```mermaid
flowchart TD
    Client -->|HTTPS 443| Nginx
    subgraph AWS VPC
        Nginx -->|HTTP 80| Web1[Apache Web 1]
        Nginx -->|HTTP 80| Web2[Apache Web 2]
        Nginx -->|HTTP 80| Web3[Apache Web 3 - Backup]
    end
## 3. Prerequisites

Before starting the project, make sure the following tools and requirements are available:

- AWS account with suitable permissions.
- Terraform installed.
- AWS CLI installed and configured.
- Git installed.
- SSH key pair available.
- Basic knowledge of Terraform and AWS services.

## 4. Project Structure

The project is divided into separate Terraform modules:

- `main.tf`: Main infrastructure configuration.
- `variables.tf`: Input variables.
- `outputs.tf`: Deployment outputs.
- `locals.tf`: Local values and public IP detection.
- `modules/networking`: VPC networking resources.
- `modules/security`: Security groups.
- `modules/webserver`: EC2 web server resources.
- `scripts`: Apache and Nginx setup scripts.

## 5. Infrastructure Configuration

The infrastructure is deployed in the AWS Singapore region (`ap-southeast-1`).

It includes:

- One custom VPC.
- One public subnet.
- One Internet Gateway.
- One route table.
- One Nginx proxy EC2 instance.
- Three Apache backend EC2 instances.

All EC2 instances use the configured Amazon Linux 2023 AMI.

## 6. Terraform Modules

### Networking Module

Creates the public subnet, Internet Gateway and route table. It connects the subnet to the internet through the Internet Gateway.

### Security Module

Creates separate security groups for the Nginx proxy and Apache backend servers.

### Webserver Module

Creates EC2 instances and key pairs. It also runs the required setup scripts through user data.

## 7. Security Group Rules

| Port | Source | Purpose |
|---|---|---|
| 22 | My public IP | SSH access |
| 80 | Internet for Nginx | HTTP access |
| 443 | Internet for Nginx | HTTPS access |
| 80 | Nginx security group | Backend HTTP access |

Backend servers are not directly open to public HTTP traffic.

## 8. EC2 Web Servers

The project uses four EC2 instances:

- Nginx proxy server: Receives client requests.
- Web-1: Primary Apache backend.
- Web-2: Primary Apache backend.
- Web-3: Backup Apache backend.

Apache is installed and started automatically using the setup script.

## 9. Nginx Configuration

Nginx is configured to provide:

- HTTPS using a self-signed SSL certificate.
- Load balancing between Web-1 and Web-2.
- Web-3 as a backup backend.
- Proxy caching.
- Custom error pages.
- Rate limiting.
- Access and error logging.
- Backend health monitoring.

## 10. Deployment Instructions

Run the following commands from the project directory:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the Terraform plan before deployment. If the planned resources are correct, deploy using:

```bash
terraform apply
```

After deployment, display the output values:

```bash
terraform output
```

## 11. Testing

After deployment, perform these checks:

1. Open the Nginx HTTPS URL in a browser.
2. Check that the backend response is displayed.
3. Refresh the page to observe load balancing.
4. Test the backup server after stopping a primary backend.
5. Check that HTTP requests are redirected to HTTPS.
6. Verify the Nginx access and error logs.

## 12. Log Locations

Nginx logs:

- `/var/log/nginx/access.log`
- `/var/log/nginx/error.log`

Apache logs:

- `/var/log/httpd/access_log`
- `/var/log/httpd/error_log`

## 13. Backup and Availability

Web-3 is configured as a backup backend server. It can receive traffic when the primary backend servers are unavailable.

The project uses one Nginx proxy instance in one availability zone, so the proxy remains a single point of failure.

## 14. Troubleshooting

Common problems can include:

- Incorrect AWS credentials or permissions.
- Invalid Terraform configuration.
- Incorrect security group rules.
- SSH connection failures.
- EC2 user-data script errors.
- Nginx or Apache service failures.

Terraform validation, AWS instance status checks and server logs can help identify these problems.

## 15. Cleanup

After completing the assignment and testing, remove the created AWS resources using:

```bash
terraform destroy
```

Confirm the destruction when Terraform asks for approval.

## 16. Conclusion

This project demonstrates how Terraform can automate AWS infrastructure deployment using reusable modules. Nginx provides HTTPS, load balancing, caching and backup routing, while Apache servers host the backend web pages.

## 17. Error Pages, Rate Limiting and Health Monitoring

### Custom Error Pages
Nginx displays custom 404, 502 and 503 error pages when requests fail.

### Rate Limiting
Nginx uses a limit of 5 requests per second per client IP.
Excess requests receive HTTP 429 Too Many Requests.

### Backend Health Monitoring
The backend-health-check.sh script checks all three Apache servers every 30 seconds.
It records HEALTHY or FAILED status with timestamps in:
/var/log/backend-health.log

### Testing Results
- Custom 404 page tested successfully.
- Custom 502 page tested successfully when all backends were stopped.
- Rate limiting returned HTTP 429.
- Backend health monitoring detected unavailable servers.
- Primary servers were restored after testing.

## 18. Resource Cleanup and Verification

### Terraform Destroy
After completing deployment and testing, all AWS resources were removed using:

terraform destroy

### Verification
The following commands were used to verify cleanup:

terraform state list

aws ec2 describe-instances

### Results
- Terraform state list returned no resources.
- AWS EC2 query returned an empty list [].
- All assignment EC2 instances were successfully terminated.
- AWS resources were cleaned up after testing.
