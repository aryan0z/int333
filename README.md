# DevOps Advanced Configuration Management

A practical DevOps starter project combining **Terraform, Ansible, Puppet, Nagios, AWS EC2, and GitHub Actions**.

The project provisions infrastructure, configures Linux hosts, enforces baseline settings, monitors services, and validates automation code in CI.

> **Status:** Starter template. Review all variables, security-group rules, AMIs, and deployment costs before applying anything in AWS.

## Architecture

```text
Developer
   |
   | git push
   v
GitHub Repository ---- GitHub Actions (syntax / formatting checks)
   |
   | Terraform
   v
AWS VPC / Security Group / EC2
   |
   +---- Ansible: initial setup, packages, users, SSH baseline
   |
   +---- Puppet: enforce desired configuration state
   |
   +---- Nagios: host and service monitoring
```

## Repository layout

```text
.
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/hosts.ini.example
│   ├── playbooks/site.yml
│   ├── playbooks/security_baseline.yml
│   └── roles/common/{defaults,tasks,templates}/
├── puppet/
│   ├── manifests/site.pp
│   └── modules/baseline/{manifests,files}/
├── terraform/
│   ├── versions.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── main.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── monitoring/nagios/
│   ├── commands.cfg
│   └── localhost.cfg
├── scripts/
│   ├── system-audit.sh
│   └── backup-example.sh
├── documentation/
│   ├── architecture.md
│   ├── installation.md
│   └── operations.md
└── .github/workflows/validate.yml
```

## Prerequisites

- Git
- Terraform >= 1.6
- Ansible >= 2.15
- AWS CLI configured with an IAM identity that can manage the resources in this project
- An AWS account and an EC2 key pair
- Ubuntu 22.04/24.04 target host for the Ansible examples
- Puppet 8 agent/server if using the Puppet section
- Nagios Core installed on a monitoring host if using the Nagios examples

## Quick start

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/DevOps-Advanced-Configuration-Management.git
cd DevOps-Advanced-Configuration-Management
```

### 2. Provision AWS infrastructure

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and set a valid AWS region, Ubuntu AMI ID for that region, your public IPv4 address in CIDR form (for example `203.0.113.10/32`), and an existing EC2 key-pair name.

Then run:

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
```

Copy the public IP from the output. **Do not commit `terraform.tfvars`, state files, private keys, or credentials.** Terraform state may contain sensitive information; use a secure remote backend and locking for team use.

To remove the lab resources when finished:

```bash
terraform destroy
```

### 3. Configure Ansible

From the repository root:

```bash
cp ansible/inventory/hosts.ini.example ansible/inventory/hosts.ini
```

Edit the inventory with the EC2 public IP and the path to your SSH private key. Then:

```bash
cd ansible
ansible-inventory -i inventory/hosts.ini --graph
ansible all -i inventory/hosts.ini -m ping
ansible-playbook -i inventory/hosts.ini playbooks/site.yml --syntax-check
ansible-playbook -i inventory/hosts.ini playbooks/site.yml --check --diff
ansible-playbook -i inventory/hosts.ini playbooks/site.yml
```

The playbook installs baseline packages and writes a managed marker file. The security baseline playbook is intentionally separate because SSH changes can lock you out if your access assumptions are wrong.

### 4. Apply Puppet baseline

Install and configure a Puppet agent using the official Puppet documentation for your OS and Puppet version. Ensure the agent is enrolled with your Puppet Server and certificates are signed before applying the catalog.

On a Puppet agent:

```bash
sudo puppet agent --test
```

For a standalone manifest test (where Puppet is installed):

```bash
sudo puppet apply puppet/manifests/site.pp
```

### 5. Configure Nagios checks

Copy the example object definitions into the appropriate Nagios configuration directory on your monitoring server, adjust host addresses and command paths, then validate before reloading:

```bash
sudo nagios -v /usr/local/nagios/etc/nagios.cfg
```

The exact Nagios binary/config paths vary by distribution and installation method. The included files are examples, not a complete Nagios installation.

## Git workflow

```bash
git status
git add README.md ansible puppet terraform monitoring scripts documentation .github
git commit -m "Add DevOps configuration management starter project"
git push -u origin main
```

Suggested ongoing commit sequence:

1. `feat(terraform): provision lab compute infrastructure`
2. `feat(ansible): add reusable Linux baseline role`
3. `feat(puppet): enforce baseline configuration`
4. `feat(monitoring): add Nagios host and service checks`
5. `ci: validate Terraform and Ansible configuration`

## Security and cost notes

- The EC2 security group defaults to SSH from a single administrator CIDR. Do not use `0.0.0.0/0` for SSH.
- The example does not expose Nagios web UI or agent ports. Add narrowly scoped rules only if your topology requires them.
- Use IAM roles/instance profiles instead of storing AWS access keys on instances.
- Never commit `.pem` files, `.env` files, Terraform state, or real inventory files.
- Review the AMI, instance type, region, and estimated costs before applying.
- The Ansible security hardening playbook is opt-in. Keep an existing SSH session open and verify a second login before ending it.
- Use this only on systems and AWS accounts you own or are authorized to administer.

## Project milestones

- [ ] Terraform provisions an EC2 lab host
- [ ] Ansible configures baseline packages and settings
- [ ] Puppet enforces a desired-state baseline
- [ ] Nagios monitors host reachability and critical services
- [ ] GitHub Actions validates Terraform and Ansible files
- [ ] Drift experiment documents detection and remediation time
- [ ] Architecture diagram and evidence screenshots added

## License

MIT. See [LICENSE](LICENSE).
