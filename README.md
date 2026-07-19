# Terraform Azure Landing Zone

A minimal, production-minded Azure landing zone built with Terraform — demonstrating module design, secure-by-default networking, governance via Azure Policy, and automated quality gates in CI.

[![Terraform CI](https://github.com/YOUR_USER/terraform-azure-landing-zone/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/YOUR_USER/terraform-azure-landing-zone/actions)

> **Purpose:** Portfolio project. Deploys a small but realistic foundation — the same patterns scale to enterprise landing zones (management groups, hub-spoke, private endpoints).

## What it deploys

| Component | Details |
|---|---|
| **Networking** | VNet with configurable subnets (`for_each` over a typed object map), one NSG per subnet with a deny-by-default inbound posture and an optional admin IP allowlist |
| **Security** | Key Vault with RBAC authorization, purge protection, and a network firewall (`Deny` by default, service-endpoint access from the app subnet) |
| **Monitoring** | Central Log Analytics workspace with configurable retention |
| **Governance** | Azure Policy assignments enforcing required tags (`costCenter`, `owner`, `environment`) on every resource group |

See [docs/architecture.md](docs/architecture.md) for a diagram and the reasoning behind each design decision.

## Repository structure

```
.
├── main.tf                  # Root module — wires the child modules together
├── variables.tf             # Typed, validated inputs
├── locals.tf                # Naming convention & common tags
├── outputs.tf
├── modules/
│   ├── network/             # VNet, subnets, NSGs, associations
│   ├── security/            # Key Vault (RBAC, firewall)
│   ├── monitoring/          # Log Analytics
│   └── governance/          # Tag-enforcement policy assignments
├── docs/architecture.md     # Diagram + design decisions
└── .github/workflows/       # fmt · validate · tflint · checkov
```

## Highlighted Terraform patterns

- **Typed object variables with `optional()`** — callers only override what differs from defaults
- **Input validation** — e.g. `environment` restricted to `dev|test|prod`, project name regex-checked
- **Conditional resources** — the NSG admin rule only exists if `allowed_admin_ips` is non-empty (`for_each` over an empty map otherwise)
- **Consistent naming via `locals`** — CAF-style abbreviations (`rg-`, `vnet-`, `snet-`, `kv-`, `log-`)
- **Remote state** — `azurerm` backend, configured via a partial `backend.hcl` (never committed)

## Usage

```bash
# 1. Provide backend + variable values (examples are in the repo)
cp backend.hcl.example backend.hcl
cp terraform.tfvars.example terraform.tfvars

# 2. Init, plan, apply
terraform init -backend-config=backend.hcl
terraform plan -out=plan.out
terraform apply plan.out
```

Requirements: Terraform ≥ 1.9, azurerm ~> 4.0, an Azure subscription with `Owner` (policy assignments require it) or `Contributor` + `Resource Policy Contributor`.

> 💡 Everything fits into the free tier / minimal cost: no compute is deployed, Log Analytics is pay-per-GB, Key Vault standard SKU. `terraform destroy` cleans up completely (Key Vault soft delete: 7 days).

## CI pipeline

Every push and PR runs:

1. `terraform fmt -check` — formatting
2. `terraform validate` — syntax & internal consistency
3. `tflint` with the azurerm ruleset — provider-specific best practices
4. `checkov` — security misconfiguration scanning, results uploaded as SARIF to the GitHub Security tab

## Roadmap / possible extensions

- Hub-spoke topology with VNet peering
- Private endpoints instead of service endpoints
- Budget alerts + cost anomaly detection (FinOps)
- `terraform-docs` auto-generated module documentation via pre-commit hook

## License

MIT
