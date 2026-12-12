# Cloud Computing & Cybersecurity Quick Reference

## 1. AWS Cloud Fundamentals
- **IAM Least Privilege:** Grant scoped roles (`AssumeRole`) rather than embedding static access keys in repositories.
- **VPC Isolation:** Separate public subnets (ALB / NAT) from private subnets (application servers & RDS).
- **Compute & Storage:** EC2 / ECS / Lambda for workloads; S3 with bucket encryption and block-public-access enabled.

## 2. Red Hat Enterprise Linux (RHEL) Essentials
- **Service Management:** `systemctl status|start|enable <service>`, `journalctl -u <service> -xe`
- **Firewall & SELinux:** `firewall-cmd --list-all`, `getenforce`, `semanage port -l`
- **Permissions & Process Audits:** `chmod`, `chown`, `ss -tulnp`, `ps aux`

## 3. Cybersecurity & Networking Checklist
- Hash passwords with memory-hard / salted KDFs (`Argon2id` or `PBKDF2-HMAC-SHA256`), never raw SHA-256 or MD5.
- Always validate and parameterize SQL queries to prevent SQL injection.
- Enforce TLS in transit and verify artifact checksums (`sha256sum`) prior to deployment.
