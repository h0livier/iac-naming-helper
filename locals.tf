locals {
  client = length(var.data.client) > 0 && var.data.client != "null" ? "${var.data.client}-" : ""
  role   = var.role != null && length(var.role) > 0 && var.role != "null" ? "-${var.role}" : ""
  separator = var.use-separator ? "-" : ""

  resource_name       = "${local.client}${var.data.project}${local.separator}${var.data.type}${local.role}${local.separator}${var.environment}"
  resource_group_name = "${local.client}${var.data.project}${local.separator}${var.environment}"
}