# terraform-gcs-demo

Minimal Terraform demo that creates a single Google Cloud Storage bucket using
the `google-beta` provider. The bucket name is prefixed with `jmarts-` and
suffixed with a randomly generated two-word animal name (e.g.
`jmarts-curious-otter`) via the `random_pet` resource.

## Files

- `versions.tf` — Terraform and provider version constraints.
- `providers.tf` — `google-beta` provider configuration.
- `variables.tf` — input variables (`project_id`, `region`).
- `main.tf` — `random_pet` + `google_storage_bucket` resources.
- `outputs.tf` — bucket name and URL outputs.
- `docs/google-beta-schema.md` — generated provider schema reference.

## Usage

```sh
export GOOGLE_APPLICATION_CREDENTIALS=/path/to/key.json
terraform init
terraform apply -var project_id=YOUR_PROJECT_ID
```
