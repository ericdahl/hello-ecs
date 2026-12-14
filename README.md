# hello-ecs

A small, self-contained Terraform example of running a container on **Amazon ECS with Fargate**
behind an **Application Load Balancer**.

The container is [`traefik/whoami`](https://github.com/traefik/whoami), a tiny web server that
answers each request with details about the task that served it (hostname, IP addresses, request
headers). Refreshing the page shows the ALB spreading requests across tasks.

## What it creates

- **VPC:** a VPC with one public subnet per AZ (default 2), an internet gateway and a route table
- **ALB:** an HTTP listener on port 80 and an `ip` target group that health checks `/health`
- **ECS:** a cluster with Container Insights, a Fargate (ARM64) task definition and a service with:
  - a deployment circuit breaker that rolls back failed deployments
  - target tracking autoscaling on ALB requests per target (1 to 4 tasks)
- **IAM:** a task execution role that can only write to the app's log group
- **CloudWatch Logs:** a log group for the container, with 3-day retention
- **Security groups:** internet to the ALB on 80, ALB to the tasks on 80, and optionally your IP to the tasks directly

This is a demo, not a production template. To avoid NAT gateway costs, the tasks run in public
subnets with public IPs; security groups only allow traffic from the ALB (and your admin CIDR, if
you set one). The listener is plain HTTP.

For a more complete ECS setup (EC2 capacity, spot, draining, modules), see
[ericdahl/tf-ecs](https://github.com/ericdahl/tf-ecs).

## Prerequisites

- Terraform 1.5 or later
- AWS credentials for an account where you can create VPC, ALB, ECS, IAM and CloudWatch Logs resources

## Deploy

```bash
cd terraform
terraform init
terraform apply
```

Then open the URL that Terraform prints:

```bash
curl "$(terraform output -raw url)"
```

Run it a few times to see different tasks answer.

### Variables

| Variable | Default | Description |
|---|---|---|
| `aws_region` | `us-west-2` | Region to deploy into |
| `az_count` | `2` | Number of AZs and public subnets |
| `container_image` | `traefik/whoami:v1.12.0` | Image to run |
| `desired_count` | `2` | Tasks to start with |
| `max_count` | `4` | Most tasks autoscaling will run |
| `admin_cidr_ingress` | none | Optional CIDR (such as `203.0.113.10/32`) allowed to reach tasks directly on port 80 |

Example:

```bash
terraform apply -var 'admin_cidr_ingress=203.0.113.10/32'
```

## Clean up

```bash
cd terraform
terraform destroy
```

## CI

The `terraform` GitHub Actions workflow runs `terraform fmt -check` and `terraform validate` on
pull requests and pushes to `master`.
