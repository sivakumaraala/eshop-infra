variable "project_name" {
  type        = string
  description = "Project name prefix."
  default     = "test-microservice"
}

variable "environment" {
  type        = string
  description = "Target environment name."
}

variable "location" {
  type        = string
  description = "Azure region."
  default     = "centralus"
}

variable "tags" {
  type        = map(string)
  description = "Optional tags."
  default     = {}
}

variable "resource_group_name" {
  type        = string
  description = "Optional explicit resource group name."
  default     = null
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Virtual network address space."
  default     = ["10.30.0.0/16"]
}

variable "aks_subnet_prefix" {
  type        = list(string)
  description = "AKS subnet address prefix."
  default     = ["10.30.1.0/24"]
}
