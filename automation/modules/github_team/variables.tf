variable "name" {
  description = "The name of the team"
  type        = string
}

variable "description" {
  description = "A description of the team"
  type        = string
  default     = null
}

variable "privacy" {
  description = "The level of privacy for the team (secret or closed)"
  type        = string
  default     = "closed"
  nullable    = false

  validation {
    condition     = contains(["secret", "closed"], var.privacy)
    error_message = "Privacy must be either 'secret' or 'closed'"
  }
}

variable "notification_setting" {
  description = "The notification setting for the team (notifications_enabled or notifications_disabled)"
  type        = string
  default     = "notifications_enabled"
  nullable    = false

  validation {
    condition     = contains(["notifications_enabled", "notifications_disabled"], var.notification_setting)
    error_message = "Notification setting must be either 'notifications_enabled' or 'notifications_disabled'."
  }
}

variable "notify" {
  description = "Whether to notify the entire team when a review is requested from the team"
  type        = bool
  default     = true
  nullable    = false
}

variable "review_request_delegation_algorithm" {
  description = "The algorithm used to assign reviewers when a review is requested from the team (ROUND_ROBIN or LOAD_BALANCE)"
  type        = string
  default     = "ROUND_ROBIN"
  nullable    = false

  validation {
    condition     = contains(["ROUND_ROBIN", "LOAD_BALANCE"], var.review_request_delegation_algorithm)
    error_message = "Review request delegation algorithm must be either 'ROUND_ROBIN' or 'LOAD_BALANCE'."
  }
}

variable "review_request_delegation_member_count" {
  description = "The number of team members to assign to a review request"
  type        = number
  default     = 1
  nullable    = false

  validation {
    condition     = var.review_request_delegation_member_count >= 1 && floor(var.review_request_delegation_member_count) == var.review_request_delegation_member_count
    error_message = "Review request delegation member count must be a positive integer."
  }
}

variable "members" {
  description = "List of team members with their role (member or maintainer)"
  type = list(object({
    username = string
    role     = optional(string, "member")
  }))

  validation {
    condition     = alltrue([for member in var.members : contains(["member", "maintainer"], member.role)])
    error_message = "Each member role must be either 'member' or 'maintainer'."
  }
}

variable "org_roles" {
  description = "Map of organization role name to role_id to assign to this team"
  type        = map(number)
  default     = {}
  nullable    = false
}
