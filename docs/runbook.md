# Operations runbook

## Baseline

After Terraform apply, from infra/:

```bash
aws ssm start-session --target "$(terraform output -raw instance_id)" --region "$(terraform output -raw region)"
```

If SSM fails, check instance state, instance role, registration, outbound networking and caller permissions.

On the EC2 instance:

```bash
sudo cloud-init status --wait
sudo tail -n 80 /var/log/linux-ops-bootstrap.log
cat /etc/os-release
sudo systemctl status nginx --no-pager
sudo systemctl status amazon-cloudwatch-agent --no-pager
sudo systemctl list-timers --all
curl -i http://127.0.0.1/
free -m
df -h
ss -lnt
sudo tail -n 10 /var/log/linux-ops-health.log
```

Check CloudWatch for LinuxOpsLab memory/disk metrics, AWS/EC2 CPU metrics, logs and four alarms. Allow time for ingestion and evaluation.

## Controlled incident: NGINX outage

Only on your lab instance; record UTC timestamps and verify monitoring is healthy before stopping NGINX.

```bash
sudo systemctl stop nginx
sudo systemctl start linux-ops-health.service || true
sudo tail -n 10 /var/log/linux-ops-health.log
sudo journalctl -u linux-ops-health.service -n 20 --no-pager
```

Expected: UNHEALTHY log and a CloudWatch alarm after evaluation. Verify actual alarm and optional SNS notification.

Recover promptly:

```bash
sudo nginx -t
sudo systemctl start nginx
sudo systemctl start linux-ops-health.service
curl -i http://127.0.0.1/
sudo tail -n 10 /var/log/linux-ops-health.log
```

Confirm HTTP 200, HEALTHY log and alarm recovery.

## Troubleshooting

| Symptom | Checks |
|---|---|
| NGINX fails | nginx -t; journalctl -u nginx |
| Connection refused | systemctl status nginx; ss -lnt |
| Missing probe logs | systemctl status linux-ops-health.timer; journalctl -u linux-ops-health.service |
| Missing metrics | Agent logs, IAM role, outbound network |
| High memory/disk | free -m; ps aux --sort=-%mem; df -h |
| Bootstrap failure | cloud-init status --long; /var/log/linux-ops-bootstrap.log |

After the exercise, follow README cleanup.
