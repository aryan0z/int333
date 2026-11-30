# Installation guide

## Workstation tools

Install Git, Terraform, AWS CLI, and Ansible using their official installation guides. Verify:

```bash
git --version
terraform version
aws --version
ansible --version
```

Configure AWS CLI with an IAM role/profile or short-lived credentials. Do not put credentials in this repository.

## Terraform

See the root README quick-start section. Supply an AMI ID that exists in the selected region and an existing key-pair name. The example intentionally requires an administrator `/32` CIDR.

## Ansible

Copy `ansible/inventory/hosts.ini.example` to `ansible/inventory/hosts.ini`, replace the placeholder IP and key path, then test connectivity with `ansible all -m ping`.

## Puppet

Install Puppet Server and Agent according to the official Puppet platform documentation. Configure agent `server` settings, request/sign the certificate, and run `puppet agent --test`. For a quick standalone manifest test, run `sudo puppet apply puppet/manifests/site.pp` after installing Puppet.

## Nagios

Install Nagios Core and its plugins using the official guide for your distribution. Copy or include the sample object definitions, update host address and plugin paths, validate the configuration, then reload Nagios.
