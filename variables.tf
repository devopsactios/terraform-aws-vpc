variable "project" {
  type = string
}

variable "environment" {
    type = string
    validation {
      condition = contains(["dev","uat","prod"], var.environment)  
      error_message = "Environments should be one of dev, qa, uat or prod"
      
    }
    
}

variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
  
}

variable "vpc_final_tags" {
     type = map
     default = {}
}

variable "public_subnet_cidrs" {
    type = list
    default = ["10.0.0.1/24", "10.0.0.2/24"]
}

variable "public_subnet_tags" {
     type = map
     default = {}
}

variable "private_subnet_cidrs" {
    type = list
    default = ["10.0.0.11/24", "10.0.0.12/24"]
  
}

variable "private_subnet_tags" {
    type = map
    default = {}
  
}

variable "database_subnet_cidrs" {
    type = list
    default = ["10.0.0.21/24", "10.0.0.22/24"]
  
}

variable "database_subnet_tags" {
    type = map 
    default = {}
  
}


variable "public_route_table_tags" {
    default = {}
    type = map
}


variable "private_route_table_tags" {
    default = {}
    type = map
}
variable "database_route_table_tags" {
    default = {}
    type = map
}



variable "eip_tags" {

    type = map 
    default = {}
  
}

variable "igw_tags" {
    type = map
    default = {}
}


variable "nat_gateway_tags" {
    default = {}
    type = map
}