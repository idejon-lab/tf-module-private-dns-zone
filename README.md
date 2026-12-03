# tf-module-private-dns-zone

A private DNS zone with links to caller-supplied VNets and explicit A records. No implicit VM registration.

Status: source update published to `main` on 2026-12-03. An authenticated example plan passed on 2026-11-29 with provider auto-registration disabled; no example apply has been performed. Existing `v0.1.0` identifies the previously tagged source; current `main` changes are untagged and are not a release pin.

Inputs and outputs: [generated reference](README-module.md).

Run `terraform -chdir=example init`, then `terraform -chdir=example plan -var-file=config/eastus-dev.tfvars` using credentials for a disposable test subscription/account. The example provisions its own dependencies. Read the plan before applying; clean up only that example's state afterward.

This module does not configure providers or a backend. Use caller-chosen map keys, not unknown resource IDs, for collections. No credentials are accepted or output.

GitHub Actions: `.github/workflows/checks.yml` runs credential-free PR validation. Release source contains no credentials or live installation inputs. Examples require resource providers to be registered separately.
