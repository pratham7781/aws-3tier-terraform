# Highly Available 3-Tier Web Application on AWS (Terraform)

A production-style, highly available 3-tier architecture on AWS, fully provisioned with modular Terraform and validated by a GitHub Actions CI pipeline.

## Architecture

```
                        Internet
                            |
                    [ Application Load Balancer ]        <- Public subnets (AZ-a, AZ-b)
                       |                 |
              [ EC2 App (AZ-a) ]  [ EC2 App (AZ-b) ]     <- Private app subnets, Auto Scaling Group (2-4)
                       \                 /
                     [ RDS MySQL (Multi-AZ optional) ]   <- Isolated DB subnets (no internet route)

  NAT Gateway (public subnet) gives app servers outbound-only internet access.
  CloudWatch alarms -> SNS -> Email
```

> Replace this with a draw.io diagram image: `docs/architecture.png`

## Key Features

- **High availability:** resources spread across 2 Availability Zones; ALB health checks plus ASG self-healing.
- **Auto scaling:** target-tracking policy keeps average CPU near 50% (2 to 4 instances).
- **Network isolation:** public, private-app and isolated DB subnets; security groups chained ALB -> App -> DB.
- **Secure by default:** no SSH keys (SSM Session Manager), IMDSv2 enforced, encrypted RDS storage, DB password managed by Secrets Manager.
- **Infrastructure as Code:** reusable Terraform modules, S3 remote state with native state locking.
- **CI pipeline:** `terraform fmt`, `validate`, TFLint and Checkov security scanning on every push and PR.
- **Monitoring:** CloudWatch alarms for CPU, unhealthy hosts, 5xx errors and RDS storage, with email alerts.

## Tech Stack

AWS (VPC, EC2, ALB, Auto Scaling, RDS, IAM, SSM, Secrets Manager, CloudWatch, SNS, S3) · Terraform · GitHub Actions · TFLint · Checkov

## Project Structure

```
bootstrap/          # one-time: S3 bucket for remote state
envs/dev/           # root module for the dev environment
modules/
  vpc/              # VPC, subnets, IGW, NAT, route tables
  security/         # security groups
  alb/              # load balancer, target group, listener
  asg/              # launch template, ASG, scaling policy, IAM for SSM
  rds/              # MySQL database
  monitoring/       # CloudWatch alarms, SNS
.github/workflows/  # CI pipeline
```

## Deploy

```bash
cd bootstrap && terraform init && terraform apply -var="bucket_name=<unique-name>"
cd ../envs/dev
cp terraform.tfvars.example terraform.tfvars   # set alert_email
terraform init && terraform plan && terraform apply
```

## Testing & Evidence


 
### VPC network layout (2 AZs, public / app / DB subnets)
![VPC resource map](docs/vpc-resource-map.png)
 
### Load balancing across Availability Zones
Refreshing the page shows different instances in different AZs.
 
![Load balancing 1](docs/load-balancing-1.png)
![Load balancing 2](docs/load-balancing-2.png)
 
### Healthy targets behind the ALB
![Target group healthy](docs/target-group-healthy.png)
 
### App tier to database connectivity (via SSM, no SSH)
![DB connection](docs/db-connection.png)
 
### Self-healing: terminated instance automatically replaced
![Self-healing](docs/self-healing.png)
 
### Auto scaling under CPU load
![Auto scaling](docs/auto-scaling.png)
 
### CloudWatch alarms and email alerts
![CloudWatch alarms](docs/cloudwatch-alarms.png)

 
### CI pipeline (fmt, validate, TFLint, Checkov)
![CI pipeline](docs/ci-pipeline.png)

## Cost

Roughly a few US dollars per day while running (NAT Gateway, ALB, 2x t3.micro, db.t3.micro). The stack is destroyed after each session with `terraform destroy` and recreated from code in about 15 minutes.

## Future Improvements

- HTTPS with ACM + Route 53 custom domain
- One NAT Gateway per AZ and RDS Multi-AZ for full production HA
- GitHub Actions OIDC role to run `terraform plan` / `apply` from CI
- WAF in front of the ALB


