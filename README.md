# unified-marketing-roas-infra(e.g Localstack AWS Infrastucture setup)

## Perquisites

* **OS:** Ubuntu (or Linux/WSL2)
*  **Docker & Docker Compose** installed running
*  **Terraform** (Infrastucture as code)


## Getting Started

### 1. Start Localstack
Run Localstack via Docker default edge port (`4566`):
```bash
docker run --rm -it -p 4566:4566 -p localstack/localstack

```
### 2. Configure Dummy aws Credentials

LocalStack requires dummy credentials to run AWS CLI terraform commands locally:

```bash
aws configure set aws_access_key_id "test"
aws configure set aws_secret_access_key "test"
aws configure set region "us-east-1"
```


### 3. Deploy Infrastructure with terraform 


Initialize and apply terraform configuration

```bash
terraform init
terraform plan -var-file='dev.tfvars'
terraform apply -var-file='dev.tfvars'
