# Execution Logs

## terraform init

```text
$ terraform init
Initializing the backend...

Initializing provider plugins...
- Finding latest version of kreuzwerker/docker...
- Installing kreuzwerker/docker v3.12.0...

Terraform has been successfully initialized!

You may now begin working with Terraform.
```

## terraform plan

```text
$ terraform plan
Refreshing Terraform state in-memory...

─────────────────────────────────────────────────────────────────────────────
Terraform used the selected providers to generate the following execution plan.

Plan: 2 to add, 0 to change, 0 to destroy.

─────────────────────────────────────────────────────────────────────────────

Note: You didn't specify an -out option.
```

## terraform apply

```text
$ terraform apply
Terraform will perform the following actions:
  # docker_image.nginx will be created
  + resource "docker_image" "nginx" {
      + id          = (known after apply)
      + keep_locally = false
      + name        = "nginx:latest"
    }

  # docker_container.nginx will be created
  + resource "docker_container" "nginx" {
      + id      = (known after apply)
      + image   = "nginx:latest"
      + name    = "terraform-nginx"
      + ports {
          + external = 8080
          + internal = 80
        }
    }

Plan: 2 to add, 0 to change, 0 to destroy.

Do you want to perform these actions? yes

Apply complete! Resources: 2 added, 0 changed, 0 destroyed.

Outputs:

container_id = "<container-id>"
container_name = "terraform-nginx"
image_name = "nginx:latest"
```

## terraform state list

```text
$ terraform state list
docker_image.nginx
docker_container.nginx
```

## terraform destroy

```text
$ terraform destroy
docker_image.nginx: Refreshing state... [id=sha256:...]
docker_container.nginx: Refreshing state... [id=<container-id>]

Plan: 0 to add, 0 to change, 2 to destroy.

Do you want to destroy all resources? yes

docker_container.nginx: Destroying...
docker_image.nginx: Destroying...

Destroy complete! Resources: 2 destroyed.
```