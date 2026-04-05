locals {
  client = length(var.data.client) > 0 && var.data.client != "null" ? "${var.data.client}-" : ""
  role   = var.role != null && length(var.role) > 0 && var.role != "null" ? "-${var.role}" : ""

  resource_name       = "${local.client}${var.data.project}-${var.data.type}${local.role}-${var.environment}"
  resource_group_name = "${local.client}${var.data.project}-${var.environment}"
}