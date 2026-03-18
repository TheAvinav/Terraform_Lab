# 1. Define the Provider (Local file system)
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# 2. Define a Variable (This makes the text dynamic)
variable "message" {
  type    = string
  default = "Hello from Terraform"
}

# 3. Define the Resource (The actual file to be created)
resource "local_file" "hello" {
  content  = var.message
  filename = "${path.module}/hello.txt"
}

# 4. Define an Output (To show the path in the terminal)
output "file_path" {
  value = local_file.hello.filename
}
