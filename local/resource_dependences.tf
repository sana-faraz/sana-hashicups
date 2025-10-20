resource "tls_private_key" "pvtkey"{
   algorithm = "RSA"
   rsa_bits = 4096 
} 

resource "local_file" "key_details" {
  filename = "/root/key.txt"
  content = tls_private_key.pvtkey.private_key_pem # Implicit dependency
}

resource "local_file" "whale" {
    filename = "/root/whale"
    content = "whale"
    depends_on = [ local_file.krill ] # Explicit dependency so that terraform follows order
  
}

resource "local_file" "krill" {
    filename = "/root/krill"
    content = "krill"
  
}