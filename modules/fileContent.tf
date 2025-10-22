resource "time_static" "time_update" {
  # Some resources have no attributes
}

resource "local_file" "time" {
  filename = "${path.module}/time.txt"
  content  = "Time stamp of this file is ${time_static.time_update.id}" #Reference and interpolation
  # Implicit Dependency 
  lifecycle {
    ignore_changes = [content] # Ignore changes in the file content wven if updated manually; file is created only in the begining
  }
}
data "local_file" "time" {
  filename = local_file.time.filename
}

output "time_file_content" {
  value       = data.local_file.time.content
  description = "Content of the time.txt file"
}