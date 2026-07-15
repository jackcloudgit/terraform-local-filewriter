# terraform-local-filewriter

Thin wrapper around `local_file` for writing rendered content to disk with:

- Sensitive-content handling
- Configurable file/directory permissions
- A `format` hint output (`raw` / `json` / `yaml`) so downstream tooling can
  identify how to consume the file

> Note: The file is written on the machine running Terraform. In a Terraform
> Cloud remote run, that's the TFC worker — the file exists only for the
> lifetime of the run unless you also upload it somewhere.

## Usage

```hcl
module "app_config" {
  source  = "app.terraform.io/<YOUR-ORG>/local-filewriter/local"
  version = "~> 0.1"

  file_path = "${path.module}/generated/app.json"
  format    = "json"
  content   = jsonencode({
    env     = "dev"
    version = "1.0.0"
  })
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `file_path` | Path of file to create. | `string` | n/a (required) |
| `content` | File content (pre-rendered). | `string` | n/a (required) |
| `format` | `raw`, `json`, or `yaml` (hint only). | `string` | `"raw"` |
| `file_permission` | Unix permission string. | `string` | `"0644"` |
| `directory_permission` | Unix permission string for parent dirs. | `string` | `"0755"` |
| `sensitive_content` | Mark content as sensitive. | `bool` | `false` |

## Outputs

| Name | Description |
|------|-------------|
| `file_path` | Written path. |
| `content_sha256` | Hex-encoded SHA256 of written content. |
| `format` | The format hint that was passed in. |

## Requirements

- Terraform `>= 1.5.0`
- `hashicorp/local` `>= 2.4.0, < 3.0.0`
