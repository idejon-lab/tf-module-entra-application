output "client_id" { value = azuread_application.this.client_id }
output "object_id" { value = azuread_application.this.object_id }
output "service_principal_id" { value = azuread_service_principal.this.object_id }
output "identifier_uri" { value = length(var.scopes) > 0 ? azuread_application_identifier_uri.this[0].identifier_uri : null }
