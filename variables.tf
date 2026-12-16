variable "api_management_notification_recipient_emails" {
  description = <<EOT
Map of api_management_notification_recipient_emails, attributes below
Required:
    - api_management_id
    - email
    - notification_type
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    api_management_id = string
    email             = string
    notification_type = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_notification_recipient_emails : (
        can(regex("^(/[^/]+/[^/]+)+$", v.api_management_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_notification_recipient_emails : (
        contains(["AccountClosedPublisher", "BCC", "NewApplicationNotificationMessage", "NewIssuePublisherNotificationMessage", "PurchasePublisherNotificationMessage", "QuotaLimitApproachingPublisherNotificationMessage", "RequestPublisherNotificationMessage"], v.notification_type)
      )
    ])
    error_message = "must be one of: \"AccountClosedPublisher\", \"BCC\", \"NewApplicationNotificationMessage\", \"NewIssuePublisherNotificationMessage\", \"PurchasePublisherNotificationMessage\", \"QuotaLimitApproachingPublisherNotificationMessage\", \"RequestPublisherNotificationMessage\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_notification_recipient_emails : (
        length(v.email) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

