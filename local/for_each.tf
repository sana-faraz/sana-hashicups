variable "users" {
  default = ["alice", "bob", "carol"]
}

resource "aws_iam_user" "user" {
  for_each = toset(var.users) // WIll remove duplicates
  name     = each.value
}

resource "aws_iam_user" "example" {
  count = length(var.users) // When you want duplicates
  name  = var.users[count.index] // count.index
}



variable "user_roles" {
  type = map(string)
  default = {
    alice   = "admin"
    bob     = "developer"
  }
}

resource "aws_iam_user" "example" {
  for_each = var.user_roles

  name = each.key
  tags = {
    role = each.value
  }
}