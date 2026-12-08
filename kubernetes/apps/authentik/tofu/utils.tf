resource "authentik_property_mapping_provider_scope" "email_verified" {
  name       = "email-verified"
  scope_name = "email"
  expression = <<-EOT
    return {
        "email": request.user.email,
        "email_verified": True
    }
  EOT
}
