# AWS Linux Infrastructure & Monitoring

An industry-inspired, single-instance cloud operations portfolio lab. Provision a Linux web server, manage it securely, collect metrics and logs, detect outages and practice incident recovery. This is not a production or high-availability deployment.

## Architecture

```mermaid
flowchart TD
  U[Operator / AWS CLI] --> S[Systems Manager Session Manager]
  T[Terraform] --> V
  subgraph V[VPC / public subnet / zero inbound rules]
    E[EC2 Amazon Linux 2023]
    N[NGINX]
    H[systemd timer / Bash probe]
    A[CloudWatch agent]
    E --- N
    H --> N
    H --> A
    N --> A
  end
  S --> E
  A --> C[CloudWatch metrics and logs]
  E --> C
  C --> M[CloudWatch alarms]
  M --> SNS[Optional SNS email]
  G[GitHub Actions] --> Q[Terraform validation and Bash tests]
```

## Skills demonstrated

| Area | Implementation |
|---|---|
| Linux administration | DNF, permissions, systemd, NGINX, log rotation |
| AWS networking | VPC, subnet, internet gateway, route table, no inbound rules |
| Security | Instance role, Session Manager, IMDSv2, encrypted EBS |
| Observability | CPU/RAM/disk metrics, logs, alarms, optional SNS |
| Automation | Terraform, cloud-init, Bash, GitHub Actions |
| Incident response | Controlled outage and manual recovery |

## Run locally

```bash
bash tests/test_healthcheck.sh
```

Four mock tests cover HTTP 200, HTTP 503, connection failure and timeout.

## Deploy (optional; AWS charges may apply)

Requirements: authorized AWS sandbox account, AWS CLI, Terraform 1.6+, Session Manager plugin. Use temporary credentials or SSO. Set AWS budget alerts and review pricing first. Do not use root credentials.

```bash
aws sts get-caller-identity
cd infra
cp example.tfvars terraform.tfvars
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=lab.tfplan
# Review the plan and costs before applying.
terraform apply lab.tfplan
terraform output
```

Default region: Mumbai (ap-south-1); instance: t3.micro (x86_64). Set a unique project name per lab. If optional alert_email is configured, confirm SNS subscription. No HTTP or SSH ports are exposed to the internet. Access via Session Manager.

EC2, EBS, public IPv4, CPU credits, CloudWatch and SNS can incur charges. Free Tier eligibility varies; budget alerts are not hard spending caps. CI never deploys resources.

## Operations and evidence

Follow [the runbook](docs/runbook.md) to verify the instance, simulate an NGINX outage and recover. Use [the evidence checklist](docs/evidence.md) to document actual results, not invented screenshots.

## Cleanup

```bash
cd infra
terraform plan -destroy
terraform destroy
```

Review and approve destruction; verify all resources have been removed and check Billing. Keep state until cleanup is complete. Never commit state, credentials, actual tfvars or plan files. Commit the provider lock file after successful initialization.

## Limitations

- Single instance, no high availability or public HTTPS.
- Public IP enables outbound connectivity; security group blocks inbound traffic.
- AWS-managed policies simplify the lab; production requires narrower permissions.
- Local state is for individual use only.
- Health alarm detects observed failure logs, not absent telemetry; add a heartbeat alarm in a later iteration.
- Local mock tests passed in the starter. Terraform validation, CI results and AWS deployment require verification.
- GitHub Actions tags are versioned but not immutable.

## References

- [CloudWatch agent configuration](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Agent-Configuration-File-Details.html)
- [Session Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager.html)
- [AWS Pricing Calculator](https://calculator.aws/)
