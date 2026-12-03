variable "tenant_id" { type = string }
variable "owner_object_id" { type = string }
provider "azuread" { tenant_id = var.tenant_id }
module "example" {
  source = "../"
  name   = "example-alz-api"
  owners = [var.owner_object_id]
  scopes = { "Example.Read" = { id = "f6d1ddfa-aaf4-4d92-81bb-0611f137b201", description = "Read example data" } }
}
