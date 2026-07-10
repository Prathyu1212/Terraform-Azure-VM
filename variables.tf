variable "subscription_id" {

  description = "Azure Subscription"

  type = string

}

variable "location" {

  description = "Azure Region"

  type = string

}

variable "resource_group_name" {

  description = "Resource Group"

  type = string

}

variable "vnet_name" {

  description = "Virtual Network"

  type = string

}

variable "subnet_name" {

  description = "Subnet"

  type = string

}
variable "vm_name" {
  description = "Virtual Machine Name"
  type        = string
}

variable "vm_size" {
  description = "VM Size"
  type        = string
}

variable "admin_username" {
  description = "Administrator Username"
  type        = string
}

variable "admin_password" {
  description = "Administrator Password"
  type        = string
}