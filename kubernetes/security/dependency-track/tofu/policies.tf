locals {
  exposed_epss_severities = toset(["CRITICAL", "HIGH"])
}

resource "dependencytrack_policy" "exposed_epss" {
  for_each  = local.exposed_epss_severities
  name      = "Internet-exposed ${lower(each.key)} vuln with EPSS > 0.05"
  operator  = "ALL"
  violation = "FAIL"
}

resource "dependencytrack_policy_condition" "exposed_epss_severity" {
  for_each = local.exposed_epss_severities
  policy   = dependencytrack_policy.exposed_epss[each.key].id
  subject  = "SEVERITY"
  operator = "IS"
  value    = each.key
}

resource "dependencytrack_policy_condition" "exposed_epss_score" {
  for_each = local.exposed_epss_severities
  policy   = dependencytrack_policy.exposed_epss[each.key].id
  subject  = "EPSS"
  operator = "NUMERIC_GREATER_THAN"
  value    = "0.05"
}

resource "dependencytrack_policy_tag" "exposed_epss" {
  for_each = local.exposed_epss_severities
  provider = dependencytrackv5
  policy   = dependencytrack_policy.exposed_epss[each.key].id
  tag      = urlencode("security.kalexlab.xyz/exposure=internet")
}
