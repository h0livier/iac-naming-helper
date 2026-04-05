# naming-helper

Terraform helper module to generate consistent resource names and resource group names.

## Requirements

- Terraform `>= 1.14.0`

## Naming Logic

The module builds names from the following patterns:

- Resource name: `<client-><project>-<type><-role>-<environment>`
- Resource group name: `<client-><project>-<environment>`

Where:

- `client-` is included only when `data.client` is not empty and not equal to `"null"`.
- `-role` is included only when `role` is not empty and not equal to `"null"`.
- `environment` must be one of `d`, `s`, `t`, `p`.

## Inputs

| Name | Description | Type | Default | Required |
| --- | --- | --- | --- | --- |
| `data` | Naming data containing `client`, `project`, and `type` | `object` | n/a | yes |
| `role` | The role of the resource | `string` | `null` | no |
| `environment` | The environment of the project (`d`, `s`, `t`, `p`) | `string` | n/a | yes |

`data` object schema:

```hcl
data = {
  client  = optional(string, "null")
  project = string
  type    = string
}
```

## Outputs

| Name | Description |
| --- | --- |
| `name` | The generated resource name |
| `resource_group` | The generated resource group name |

## Usage

```hcl
module "naming" {
  source = "./naming-helper"

  data = {
    client  = "acme"
    project = "payments"
    type    = "app"
  }

  role        = "api"
  environment = "d"
}

output "resource_name" {
  value = module.naming.name
}

output "resource_group_name" {
  value = module.naming.resource_group
}
```

## Example Result

With the usage above:

- `name` = `acme-payments-app-api-d`
- `resource_group` = `acme-payments-d`
