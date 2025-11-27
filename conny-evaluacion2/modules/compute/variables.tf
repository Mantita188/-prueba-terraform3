variable "private_subnet_ids" {
  description = "Lista de IDs de subredes privadas para las instancias"
  type        = list(string)
}

variable "web_sg_id" {
  description = "ID del security group para los web servers"
  type        = string
}
variable "servers" {
  description = "Mapa de configuración de servidores con OS, CPU, RAM y Disco"
  type = map(object({
    app_name = string
    cpu      = number
    ram      = string
    os       = string
    disk     = number
  }))
}