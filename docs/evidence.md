# Portfolio evidence checklist

Capture only real execution. Redact account IDs, IPs, personal identifiers and credentials.

- [ ] Terraform validation and CI success
- [ ] EC2 running with encrypted EBS and IMDSv2
- [ ] Security group with zero inbound rules
- [ ] Session Manager and HTTP 200
- [ ] Linux service and timer status
- [ ] CPU, RAM and disk metrics
- [ ] HEALTHY and UNHEALTHY logs
- [ ] Alarm triggered and recovered
- [ ] SNS notification (optional)
- [ ] Terraform destroy and AWS cleanup verified

## Incident report

| Field | Actual observation |
|---|---|
| Incident start UTC | |
| Alarm observed UTC | |
| Root cause | |
| Diagnostic commands and results | |
| Recovery actions | |
| HTTP restored UTC | |
| Alarm cleared UTC | |
| Lessons learned | |

## Resume bullet (only after successful deployment)

Provisioned and monitored an AWS EC2 Linux web server using Terraform, NGINX, Systems Manager, Bash, systemd and CloudWatch; verified service failure detection and recovery through a controlled incident exercise and implemented GitHub Actions checks.
