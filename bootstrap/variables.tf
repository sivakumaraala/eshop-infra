variable "location" {
  type        = string
  description = "Azure region."
  default     = "centralus"
}

variable "state_resource_group_name" {
  type        = string
  description = "Resource group for Terraform state."
  default     = "test-microservice-tfstate-rg"
}

variable "state_storage_account_name" {
  type        = string
  description = "Storage account for Terraform state."
  default     = "testmicroservicetfstate"
}

variable "state_container_name" {
  type        = string
  description = "Blob container for Terraform state."
  default     = "tfstate"
}

variable "tags" {
  type        = map(string)
  description = "Optional tags."
  default     = {}
}
