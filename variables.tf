variable "file_path" {
  description = "Absolute or relative path of the file to create."
  type        = string

  validation {
    condition     = length(var.file_path) > 0
    error_message = "file_path cannot be empty."
  }
}

variable "content" {
  description = "Raw string content written to the file. Render templates upstream (e.g. templatefile())."
  type        = string
}

variable "format" {
  description = "Optional content format hint: one of 'raw', 'json', 'yaml'. Only affects the exported 'format' output tag."
  type        = string
  default     = "raw"

  validation {
    condition     = contains(["raw", "json", "yaml"], var.format)
    error_message = "format must be one of: raw, json, yaml."
  }
}

variable "file_permission" {
  description = "Unix-style permission string for the created file."
  type        = string
  default     = "0644"
}

variable "directory_permission" {
  description = "Unix-style permission string for any parent directories created."
  type        = string
  default     = "0755"
}

variable "sensitive_content" {
  description = "If true, treats content as sensitive so Terraform does not display it in plans."
  type        = bool
  default     = false
}
