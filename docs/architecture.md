# Architecture

```mermaid
flowchart TB
    subgraph sub["Azure Subscription"]
        subgraph pol["Governance (Azure Policy)"]
            P["Require tags:<br/>costCenter · owner · environment"]
        end

        subgraph rg["rg-lz-dev-core"]
            subgraph vnet["vnet-lz-dev (10.10.0.0/16)"]
                subgraph app["snet-app (10.10.1.0/24)"]
                    NSG1["NSG: deny-by-default<br/>+ optional admin allowlist"]
                end
                subgraph data["snet-data (10.10.2.0/24)"]
                    NSG2["NSG: deny-by-default"]
                end
            end
            KV["Key Vault<br/>RBAC · firewall · purge protection"]
            LOG["Log Analytics<br/>central workspace"]
        end
    end

    app -- "service endpoint" --> KV
    NSG1 -.-> LOG
    NSG2 -.-> LOG
```

## Design decisions

| Decision | Rationale |
|---|---|
| One NSG per subnet, deny-by-default | Explicit allow rules only; the admin rule is conditionally created (`for_each` over an empty map when no IPs are given) |
| Key Vault with RBAC authorization | Access policies are legacy; RBAC integrates with PIM and is auditable |
| Key Vault firewall `default_action = Deny` | Network isolation by default, opened only via service endpoints and an explicit IP allowlist |
| Tag enforcement via built-in policy | No custom policy definition to maintain; assignment per tag key via `for_each` |
| `optional()` in subnet object type | Callers only specify what differs from the default — less boilerplate |
| Naming convention `<type>-<project>-<env>-<name>` | Follows Microsoft CAF abbreviations (rg-, vnet-, snet-, nsg-, kv-, log-) |
