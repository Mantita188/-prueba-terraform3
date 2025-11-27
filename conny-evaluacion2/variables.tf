variable "aws_region" {
  description = "Región de AWS donde se desplegará la infraestructura"
  type        = string
  default     = "us-east-1"
}

variable "my_ip" {
  description = "Tu IP pública para acceso SSH y BD (formato CIDR)"
  type        = string
  default     = "186.11.14.10/32"
}

variable "db_username" {
  description = "Usuario maestro de la base de datos"
  type        = string
  default     = "admin"
  sensitive   = true
}

variable "db_password" {
  description = "Contraseña maestra de la base de datos"
  type        = string
  default     = "ClaveSegura12345"
  sensitive   = true
}

variable "server_config" {
  description = "Mapa de configuración de servidores para la Evaluación 3"
  type = map(object({
    app_name = string
    cpu      = number
    ram      = string
    os       = string
    disk     = number
  }))

  default = {
    "WebServer-App1-A" = { app_name = "Sitio Clientes App 1",  cpu = 2, ram = "4GB", os = "Linux",   disk = 50 }
    "WebServer-App1-B" = { app_name = "Sitio Clientes App 1",  cpu = 2, ram = "4GB", os = "Linux",   disk = 50 }
    "WebServer-App1-C" = { app_name = "Sitio Clientes App 1",  cpu = 2, ram = "4GB", os = "Linux",   disk = 50 }
    "WebServer-App2-A" = { app_name = "Sitio BackOffice App2", cpu = 4, ram = "8GB", os = "Windows", disk = 100 }
    "WebServer-App2-B" = { app_name = "Sitio BackOffice App2", cpu = 4, ram = "8GB", os = "Windows", disk = 100 }
  }
}