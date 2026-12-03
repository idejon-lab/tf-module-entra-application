<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0, < 2.0.0 |
| <a name="requirement_azuread"></a> [azuread](#requirement\_azuread) | ~> 3.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azuread"></a> [azuread](#provider\_azuread) | ~> 3.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azuread_application.this](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/application) | resource |
| [azuread_application_identifier_uri.this](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/application_identifier_uri) | resource |
| [azuread_service_principal.this](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/service_principal) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_api_access"></a> [api\_access](#input\_api\_access) | Declared downstream permissions. Consent is a separate caller-owned operation. | `map(object({ client_id = string, permissions = map(object({ id = string, type = string })) }))` | `{}` | no |
| <a name="input_name"></a> [name](#input\_name) | Caller-selected resource name; never silently truncated. | `string` | n/a | yes |
| <a name="input_owners"></a> [owners](#input\_owners) | Existing directory object IDs of application owners. | `set(string)` | n/a | yes |
| <a name="input_redirect_uris"></a> [redirect\_uris](#input\_redirect\_uris) | Exact native client callback URIs; use PKCE. | `list(string)` | `[]` | no |
| <a name="input_roles"></a> [roles](#input\_roles) | App roles with stable UUIDs. | `map(object({ id = string, description = string, allowed_member_types = set(string) }))` | `{}` | no |
| <a name="input_scopes"></a> [scopes](#input\_scopes) | Delegated scopes with stable UUIDs. | `map(object({ id = string, description = string }))` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_client_id"></a> [client\_id](#output\_client\_id) | n/a |
| <a name="output_identifier_uri"></a> [identifier\_uri](#output\_identifier\_uri) | n/a |
| <a name="output_object_id"></a> [object\_id](#output\_object\_id) | n/a |
| <a name="output_service_principal_id"></a> [service\_principal\_id](#output\_service\_principal\_id) | n/a |
<!-- END_TF_DOCS -->