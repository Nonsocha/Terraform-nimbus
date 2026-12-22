## Nimbus Infra – Terraform Infrastructure

This repository contains Infrastructure as Code (IaC) for deploying a complete Azure environment using Terraform.
The goal is to provide a clean, modular, and production-ready setup that can be reused for real-world DevOps projects.

### Resource
- Resource Group – Central place for all resources

- Storage Account + Blob Container – Remote backend for Terraform state

- Azure Container Registry (ACR) – Stores Docker images securely

- Azure Kubernetes Service (AKS) – Runs containerized applications

- Azure Key Vault – Securely manages secrets and keys
RBAC Assignments – Granular permissions for AKS, ACR, and Key Vault



```
terraform/
├── main.tf             # Resource group and root definitions
├── provider.tf         # Provider configs (AzureRM, etc.)
├── backend.tf          # Remote state backend
├── variables.tf        # Input variables
├── local.tf            # Local naming conventions
├── storage.tf          # Storage Account + Blob Container
├── acr.tf              # Azure Container Registry
├── aks.tf              # Azure Kubernetes Service
├── keyvault.tf         # Azure Key Vault
├── rbac.tf             # Role assignments (ACR pull, KeyVault access)
├── output.tf           # Terraform outputs
└── .gitignore          # Excludes .terraform/, state files, etc.

```
### Tools and prerequisites
- Terraform CLI for provisioning infrastructure
- Azure Cli for azure authentification and management
- Azure subscription for hosting infrastructure

#### Check installation
```
terraform version

az version

git --version

```

Log into azure

![azlogin](./image/az%20login.PNG)



Folder and there Function 


Provider.tf  
 This is where you declare the cloude provider  terraform would communicate with.

backend.tf 
  The backend.tf defines where terraform configures the backend and specify the storage location and the method terraform use to manage the statefile.

 Resource group.tf 
   This is where the resources group are created

 acr.tf contains the Terraform resource configuration used to create and manage an Azure Container Registry (ACR) in

 aks.tf contains the Terraform resource configuration used to provision and manage Azure Kubernetes Service (AKS) in Azure.

 keyvault.tf defines the infrastructure configuration required to create and manage Azure Key Vault, which securely stores secrets, passwords, API keys, and certificates.

 storage.tf contains the Terraform resource configuration used to provision and manage an Azure Storage Account and its associated storage services, such as Blob Storage containers.

 rbac.tf defines the role assignments and access permissions that control who can access Azure resources, what actions they can perform, and at what scope.

 variables.tf declares input variables that make Terraform configurations reusable, flexible and easier to maintain.


outputs.tf defines values from provisioned infrastructure that Terraform makes available for display or reuse in other configurations.

terraform.tfstate serves as Terraform's memory of the infrastructure it manages.


### Create Resource Group

![resources](./image/resource.PNG)

### Create Azure Kubernates Service

![aks](./image/aks.PNG)

### Create Azure Container Registry

![acr](./image/acr.PNG)


### Create Key-Vault

![key-vault](./image/Key-vault.PNG)


### Create a Storage Account

![storage](./image/Storage.PNG)

### Create Role-Base-Access-Control

![rbac](./image/Rbac.PNG)


Some Error and How it was resolved

![error](./image/error2.PNG)

![error](./image/Capture%203.PNG)


Firstly, my  Azure subscription has not registered the resource providers required to create the infrastructure.So, i ran this commands to fix the errors 

#### Aks

```
  az provider register --namespace Microsoft.ContainerService
 ```

 #### Container Registery

 ```
 az provider register --namespace Microsoft.ContainerRegistry
 ```
 #### Key Vault

 ```
   az provider register --namespace Microsoft.KeyVault
 ```

 #### Storage Account

 ```
 az provider register --namespace Microsoft.Storage
 ```

 Then i checked my registration status

 ```
 az provider list --query "[?namespace=='Microsoft.ContainerService' || namespace=='Microsoft.ContainerRegistry' || namespace=='Microsoft.KeyVault' || namespace=='Microsoft.Storage'].{Provider:namespace, Status:registrationState}" --output table
 ```

 ![capture](./image/capure%201.PNG)

 The Second Error was the VM size was rejected

 i used
  ```
 Standard_D2_v2
 ```   

i have to change it to 
```
Standard_D2_v4
``` 

To deploy the infrastructure to azure 

Firstly i ran

Terraform init prepares terraform

![init](./image/init.PNG)

Terraform Validate

![validate](./image/validate.PNG)

Terraform Plan is for the preview what terraform intends to create 

![plan](./image/plan.PNG)

Terraform apply excute the planned infrastructure

![apply](./image/apply.PNG)


![azure](./image/Azure.PNG)


The thing we should look at is infrastructure drift,state management,resource recycle and importing existing infrastructure:

### Life-cycle in terraform

Terraform provides lifecycle meta-arguments that control how resources are created, updated, replaced, and destroyed.

-  create_before_destroy → creates a replacement before destroying the old resource.
-  
  ![create](./image/create.PNG)

- prevent_destroy → prevents Terraform from destroying the protected resource.
  
  ![life](./image/life-cycle.PNG)

  ![destory](./image/destory.PNG)