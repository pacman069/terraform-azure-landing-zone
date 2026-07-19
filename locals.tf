locals {
  # Consistent naming: <project>-<environment>-<resource>
  name_prefix = "${var.project}-${var.environment}"

  common_tags = merge(var.tags, {
    environment = var.environment
    project     = var.project
  })
}
