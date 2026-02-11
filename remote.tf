terraform { 
  backend \"remote\" { 
    hostname = "app.staging.terraform.io" 
    organization = "tf-tce-devs-staging" 

    workspaces { 
      name = "sana-hashicups" 
    } 
  } 
}
