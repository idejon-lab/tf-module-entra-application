resource "azuread_application" "this" {
  display_name     = var.name
  owners           = var.owners
  sign_in_audience = "AzureADMyOrg"
  api {
    requested_access_token_version = 2
    dynamic "oauth2_permission_scope" {
      for_each = var.scopes
      content {
        id                         = oauth2_permission_scope.value.id
        value                      = oauth2_permission_scope.key
        type                       = "Admin"
        enabled                    = true
        admin_consent_display_name = oauth2_permission_scope.key
        admin_consent_description  = oauth2_permission_scope.value.description
      }
    }
  }
  dynamic "app_role" {
    for_each = var.roles
    content {
      id                   = app_role.value.id
      value                = app_role.key
      display_name         = app_role.key
      description          = app_role.value.description
      allowed_member_types = app_role.value.allowed_member_types
      enabled              = true
    }
  }
  dynamic "required_resource_access" {
    for_each = var.api_access
    content {
      resource_app_id = required_resource_access.value.client_id
      dynamic "resource_access" {
        for_each = required_resource_access.value.permissions
        content {
          id   = resource_access.value.id
          type = resource_access.value.type
        }
      }
    }
  }
  public_client { redirect_uris = var.redirect_uris }
}
resource "azuread_service_principal" "this" {
  client_id                    = azuread_application.this.client_id
  owners                       = var.owners
  app_role_assignment_required = true
}
resource "azuread_application_identifier_uri" "this" {
  count          = length(var.scopes) > 0 ? 1 : 0
  application_id = azuread_application.this.id
  identifier_uri = "api://${azuread_application.this.client_id}"
}
