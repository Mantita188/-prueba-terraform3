output "instance_ids" {
  description = "Mapa de IDs de las instancias creadas"
  value       = { for k, v in aws_instance.app_server : k => v.id }
}