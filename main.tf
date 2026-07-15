locals {
  effective_content = var.sensitive_content ? sensitive(var.content) : var.content
}

resource "local_file" "this" {
  filename             = var.file_path
  content              = local.effective_content
  file_permission      = var.file_permission
  directory_permission = var.directory_permission
}
