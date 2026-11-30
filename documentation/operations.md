# Operations and validation

## Configuration drift exercise

1. Run the Ansible baseline playbook and record the time.
2. Change a harmless managed setting in a disposable lab VM (for example, edit `/etc/devops-config-managed`).
3. Run Ansible in check mode to observe the proposed correction.
4. Run the Puppet catalog and observe whether the managed file returns to its declared content.
5. Record detection time, remediation time, and final state.
6. Restore the lab to its original state.

Do not deliberately weaken SSH, firewall, or access controls on an internet-facing production host.

## Useful commands

```bash
# Terraform
terraform fmt -check -recursive
terraform validate
terraform plan

# Ansible
ansible-playbook -i inventory/hosts.ini playbooks/site.yml --syntax-check
ansible-playbook -i inventory/hosts.ini playbooks/site.yml --check --diff

# Puppet
sudo puppet parser validate puppet/manifests/site.pp
sudo puppet apply puppet/manifests/site.pp

# Nagios
sudo nagios -v /usr/local/nagios/etc/nagios.cfg
```

## Evidence to add to your project report

- Terraform plan/apply output with account identifiers redacted
- EC2 instance and security group screenshots
- Ansible play recap
- Puppet catalog run output
- Nagios service status screenshot
- Before/after drift evidence and measured remediation time
