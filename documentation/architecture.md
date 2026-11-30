# Architecture

## Components

- **Terraform** provisions an EC2 instance and a security group in the default VPC.
- **Ansible** performs initial host configuration and optional security-baseline tasks.
- **Puppet** demonstrates desired-state enforcement for baseline packages and a managed marker file.
- **Nagios** provides example host, SSH, and disk monitoring object definitions.
- **GitHub Actions** runs formatting and syntax validation on pull requests and pushes.

## Recommended lab topology

For a small learning lab, use one Ubuntu EC2 target and run Ansible from your workstation. Add a separate monitoring VM for Nagios when you are ready to practice distributed monitoring. A Puppet Server can be added as a separate host for agent/server certificate workflows.

Do not expose monitoring or Puppet ports publicly. Restrict them to the private network or administrator CIDRs that require access.
