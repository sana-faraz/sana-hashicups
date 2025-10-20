# Primitive types: string, number, bool
# "Hello ${var.name}" → Hello Mark
variable "name" {
     type = string
     default = "Mark"
  
}
# count = var.isIt ? 1 : 0
variable "isIt" {
     type = bool
     default = true
  
}
# ${var.distance * 2} → 10
variable "distance" {
     type = number
     default = 5
  
}
# Collection types: list, map, set
# ${var.jedi["filename"]} → /root/first-jedi
variable "jedi" {
     type = map
     default = {
     filename = "/root/first-jedi"
     content = "phanius"
     }
  
}

# ${var.gender[0]} → Male
variable "gender" {
     type = list(string)
     default = ["Male", "Female"]
}
variable "hard_drive" {
     type = map
     default = {
          slow = "HHD"
          fast = "SSD"
     }
}
variable "users" {
     type = set(string)
     default = ["tom", "jerry", "pluto", "daffy", "donald", "jerry", "chip", "dale"]


}

#Structural types: object, tuple
# ${var.server.name} or ${var.server.tags[0]}
variable "server" {
  type = object({
    name     = string
    cpu      = number
    memory   = number
    tags     = list(string)
  })
  default = {
    name   = "web-server"
    cpu    = 4
    memory = 16
    tags   = ["prod", "frontend"]
  }
}

# ${var.coordinates[1]} → 42
variable "coordinates" {
  type = tuple([string, number, bool])
  default = ["Earth", 42, true]
}

# Dynamic Type- can be anything
variable "any_type" {
  default = "I can be anything"
}

output "name"        { value = var.name }
output "number"      { value = var.isIt }
output "distance"    { value = var.distance }
output "jedi"        { value = var.jedi }
output "gender"      { value = var.gender }
output "hard_drive"  { value = var.hard_drive }
output "users"       { value = var.users }
output "server"      { value = var.server }
output "coordinates" { value = var.coordinates }

/*
Setting variables
1. If no default then it asks while apply command
2. CLI override: terraform apply -var="distance=10"
terraform apply -var='server={"name":"api-server","cpu":2,"memory":8,"tags":["dev","backend"]}'
3. tfvars file
4. Env export TF_VAR_name="Luke"
export TF_VAR_distance=77; prefix with TF_VAR
*/

  




