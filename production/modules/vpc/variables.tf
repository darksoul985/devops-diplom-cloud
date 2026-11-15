variable "vpc_name" {
  type = string
  default = "network-vpc"
  description = "The main network for a netology`s diplom"
}

variable "vpc_subnets" {
  type = set(object({
    name = string,
    zone = string,
    cidr = string
  }))
  description = "The set is intended for creating subnets."
  default = [
    {
      name = "subnet-d"
      zone = "ru-central1-d"
      cidr = "10.0.1.0/24"
    }, 
    {
      name = "subnet-e",
      zone = "ru-central1-e"
      cidr = "10.0.2.0/24"
    }, 
    {
      name = "subnet-f",
      zone = "ru-central1-e"
      cidr = "10.0.3.0/24"
    }
  ]   
}
