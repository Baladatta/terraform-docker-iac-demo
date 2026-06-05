output "container_name" {
  description = "The name of the Docker container created by Terraform."
  value       = docker_container.nginx.name
}

output "container_id" {
  description = "The ID of the Docker container created by Terraform."
  value       = docker_container.nginx.id
}

output "image_name" {
  description = "The Docker image used to create the container."
  value       = docker_image.nginx.name
}
