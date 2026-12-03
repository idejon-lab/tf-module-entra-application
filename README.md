# tf-module-entra-application

An application registration and service principal in an existing tenant. No tenant creation, users, passwords, automatic consent, or role grants. Assignment is required; the root must grant access explicitly.

Status: published source draft. No authenticated example plan for this source update has been run. Do not tag until the release checklist in the workspace guide is satisfied.

Inputs and outputs: [generated reference](README-module.md).

Run `terraform -chdir=example init`, then `terraform -chdir=example plan -var-file=config/identity-dev.tfvars` using credentials for a disposable test subscription/account. The example provisions its own dependencies. Read the plan before applying; clean up only that example's state afterward.

This module does not configure providers or a backend. Use caller-chosen map keys, not unknown resource IDs, for collections. No credentials are accepted or output.

GitHub Actions: `.github/workflows/checks.yml` runs credential-free PR validation. The Azure Pipelines file is retained as a legacy starter; live example plans are still required before tagging.
