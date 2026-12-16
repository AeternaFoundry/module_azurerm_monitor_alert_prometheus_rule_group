variable "monitor_alert_prometheus_rule_groups" {
  description = <<EOT
Map of monitor_alert_prometheus_rule_groups, attributes below
Required:
    - location
    - name
    - resource_group_name
    - scopes
    - rule (block):
        - action (optional, block):
            - action_group_id (required)
            - action_properties (optional)
        - alert (optional)
        - alert_resolution (optional, block):
            - auto_resolved (optional)
            - time_to_resolve (optional)
        - annotations (optional)
        - enabled (optional)
        - expression (required)
        - for (optional)
        - labels (optional)
        - record (optional)
        - severity (optional)
Optional:
    - cluster_name
    - description
    - interval
    - rule_group_enabled
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location            = string
    name                = string
    resource_group_name = string
    scopes              = list(string)
    cluster_name        = optional(string)
    description         = optional(string)
    interval            = optional(string)
    rule_group_enabled  = optional(bool)
    tags                = optional(map(string))
    rule = list(object({
      action = optional(list(object({
        action_group_id   = string
        action_properties = optional(map(string))
      })))
      alert = optional(string)
      alert_resolution = optional(object({
        auto_resolved   = optional(bool)
        time_to_resolve = optional(string)
      }))
      annotations = optional(map(string))
      enabled     = optional(bool)
      expression  = string
      for         = optional(string)
      labels      = optional(map(string))
      record      = optional(string)
      severity    = optional(number)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        length(v.rule) >= 1
      )
    ])
    error_message = "Each rule list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (item.action == null || (length(item.action) <= 5))])
      )
    ])
    error_message = "Each action list must contain at most 5 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        length(v.name) >= 1 && length(v.name) <= 260
      )
    ])
    error_message = "must be between 1 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (item.action == null || alltrue([for item in item.action : (length(item.action_group_id) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (item.alert == null || (length(item.alert) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (length(item.expression) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (item.for == null || (length(item.for) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (item.record == null || (length(item.record) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (item.alert_resolution == null || (item.alert_resolution.time_to_resolve == null || (length(item.alert_resolution.time_to_resolve) > 0)))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        alltrue([for item in v.rule : (item.severity == null || (item.severity >= 0 && item.severity <= 4))])
      )
    ])
    error_message = "must be between 0 and 4"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        v.cluster_name == null || (length(v.cluster_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        v.interval == null || (length(v.interval) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_alert_prometheus_rule_groups : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

