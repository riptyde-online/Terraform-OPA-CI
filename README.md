# Terraform Infrastructure with OPA Policy Enforcement

## Overview

This project demonstrates an Infrastructure as Code (IaC) approach to provisioning and validating cloud infrastructure on AWS using Terraform, Open Policy Agent (OPA), and GitHub Actions.

The main objective is to integrate policy-based security and compliance checks into the infrastructure workflow, allowing infrastructure configurations to be evaluated against predefined rules before deployment.

The project explores how automated policy enforcement can improve infrastructure security, consistency, and reliability within a CI/CD workflow.

## Technologies

- **Terraform** – Infrastructure as Code for AWS resource provisioning.
- **AWS** – Cloud infrastructure provider.
- **Open Policy Agent (OPA)** – Policy-based validation and enforcement.
- **Rego** – Policy language used to define infrastructure security rules.
- **GitHub Actions** – Automated CI workflow for policy validation.

## Project Structure

```text
.
├── .github/
│   └── workflows/
│       └── opa-check.yml
│
├── modules/
│   ├── compute.tf
│   ├── iam.tf
│   ├── logging.tf
│   ├── main.tf
│   ├── network.tf
│   ├── output.tf
│   ├── security.tf
│   └── variables.tf
│
├── policies/
│   ├── compute.rego
│   ├── iam.rego
│   ├── network.rego
│   └── storage.rego
│
└── README.md
```

### Terraform Modules

The `modules/` directory contains the Terraform configurations responsible for defining the AWS infrastructure.

The configurations are organized by functional areas:

- **Compute:** Compute-related infrastructure resources.
- **IAM:** Identity and Access Management configuration.
- **Logging:** Logging infrastructure.
- **Network:** Network infrastructure and configuration.
- **Security:** Security-related infrastructure resources.
- **Main:** Main Terraform configuration and resource composition.
- **Variables and Outputs:** Input variables and exported values.

### OPA Policies

The `policies/` directory contains Rego policies used to evaluate infrastructure configurations.

Policies are separated into different areas:

- `compute.rego` – Compute-related security rules.
- `iam.rego` – IAM and access-control rules.
- `network.rego` – Network security rules.
- `storage.rego` – Storage-related security rules.

This separation makes policies easier to maintain, extend, and manage independently.

## CI/CD Integration

The project uses GitHub Actions to automate policy validation through the workflow defined in:

`.github/workflows/opa-check.yml`

The workflow integrates OPA-based checks into the development process, helping identify infrastructure configurations that do not comply with the defined policies.

AWS credentials are managed through GitHub Actions Secrets rather than being stored directly in the repository.

## Getting Started

### Prerequisites

- Terraform CLI
- AWS account and configured credentials
- Open Policy Agent (OPA)
- Git

### Clone the repository

```bash
git clone https://github.com/riptyde-online/Terraform-OPA-CI-Copy2.git

cd Terraform-OPA-CI-Copy2
```

### Initialize Terraform

```bash
terraform init
```

### Validate Terraform configuration

```bash
terraform validate
```

**Note:** Run Terraform commands from the directory containing the relevant root configuration. Adjust the working directory if the project uses a different execution structure.

## Project Goals

This project explores several infrastructure engineering concepts:

- Infrastructure as Code using Terraform.
- Policy-as-Code with OPA and Rego.
- Automated security validation.
- CI/CD integration with GitHub Actions.
- Separation of infrastructure definitions and security policies.
- Secure handling of cloud credentials.

## Author

**riptyde**

GitHub: [@riptyde-online](https://github.com/riptyde-online)
