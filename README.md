# terraform-docker-iac-demo

## Project Objective

Provision a Docker container using Terraform Infrastructure as Code (IaC). The project uses the Terraform Docker provider to pull the `nginx:latest` image and create a running container with port mapping.

## Tools Used

- Terraform
- Docker
- kreuzwerker/docker Terraform provider

## Terraform Workflow

1. `terraform init` - initializes the working directory and downloads provider plugins.
2. `terraform plan` - generates an execution plan and shows which resources will be created.
3. `terraform apply` - applies the plan to provision infrastructure.
4. `terraform state` - inspects Terraform-managed resource state.
5. `terraform destroy` - removes the provisioned resources.

## terraform init explanation

`terraform init` downloads and configures the providers required by the configuration. It also initializes the `.terraform` directory and prepares the workspace for Terraform operations.

## terraform plan explanation

`terraform plan` previews the actions Terraform will take to reach the desired state defined in the configuration. It does not make changes, but shows resource creation, updates, or deletion.

## terraform apply explanation

`terraform apply` executes the proposed changes from the plan and provisions the resources. It creates the Docker image and container as defined in `main.tf`.

## terraform state explanation

Terraform state stores metadata about managed resources in a local file. It allows Terraform to track resource IDs, dependencies, and the current infrastructure state.

## terraform destroy explanation

`terraform destroy` removes resources created by Terraform and updates the state to reflect that the infrastructure has been destroyed.

## Folder Structure

```text
terraform-docker-iac-demo/
├── main.tf
├── versions.tf
├── outputs.tf
├── execution-logs.md
├── README.md
├── .gitignore
└── screenshots/
```

## Expected Output

After `terraform apply`, Terraform should create:

- A Docker image resource for `nginx:latest`
- A Docker container named `terraform-nginx`
- A port mapping from host port `8080` to container port `80`

Expected outputs in Terraform:

- `container_name` = `terraform-nginx`
- `container_id` = the container ID
- `image_name` = `nginx:latest`

## Screenshots Section

Include screenshots of the Terraform workflow and the running Docker container in the browser or Docker dashboard. Place screenshot files in the `screenshots/` directory.
