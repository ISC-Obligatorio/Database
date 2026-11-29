variable "private_subnet_rds_ids" {
    type = list(string)  
}

variable "db_name" {
    type = string  
}

variable "username" {
    type = string
}

variable "password" {
    type = string
    sensitive = true # Oculta valor de las salidas de Terraform
}

variable "sg_rds_id" {} # Me lo pasa el archivo main desde el modulo de SG