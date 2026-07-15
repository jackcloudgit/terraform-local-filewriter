output "file_path" {
  description = "Path of the file that was written."
  value       = local_file.this.filename
}

output "content_sha256" {
  description = "SHA256 hash of the file content (hex)."
  value       = local_file.this.content_sha256
}

output "format" {
  description = "Format hint that was passed in."
  value       = var.format
}
