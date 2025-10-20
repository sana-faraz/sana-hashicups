resource "local_file" "time" {
  filename = "${path.module}/time${timestamp()}.txt"
  content  = "Timestamp"

  lifecycle {
    create_before_destroy = true
  }
}