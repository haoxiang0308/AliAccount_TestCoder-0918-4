# Lista de instancias de ejemplo en HCL (HashiCorp Configuration Language)

instance_list = [
  {
    name         = "web-server-01"
    instance_type = "t3.micro"
    ami          = "ami-0abcdef1234567890"
    region       = "us-west-2"
  },
  {
    name         = "web-server-02"
    instance_type = "t3.small"
    ami          = "ami-0abcdef1234567890"
    region       = "us-west-2"
  },
  {
    name         = "database-server-01"
    instance_type = "t3.medium"
    ami          = "ami-0fedcba0987654321"
    region       = "us-west-2"
  }
]