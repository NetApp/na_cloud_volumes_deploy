variable "location" {
  description = "The Azure location where all resources in this example should be created."

  validation {
    condition     = length(var.location) <= 16 
    error_message = "The project tag must be no more than 16 characters, and only contain letters, numbers, and hyphens."
  }
}

variable "prefix" {
  description = "The prefix used for all resources used by this NetApp Volume"

  
}

variable "az_vnet_address_space" {
    description = "The address space used by the virtual network"
}

variable "az_subnet_address_prefix" {
    description = "The address prefix used to create the subnet"
}

variable "az_volume_path" {
  description = "path used to create voume"
}

variable "az_capacity_pool_size" {
  description = "Enter the size in Tb for the netapp capacity pool"
}

variable "vnet_creation_bool" {
  description = "Do you want to create a new vnet?"
  type = bool
}

variable "subnet_creation_bool" {
  description = "Do you want to create a new Subnet?"
  type = bool
}

variable "subnet_id_for_anf_vol" {
  description = "Enter the Subnet ID needed for creating ANF volume"
}

variable "az_netapp_pool_service_level" {
  description = "Enter the service level for creating the netapp pool"
}

variable "az_netapp_vol_service_level" {
  description = "Enter the service level to be used to create the new netapp ANF volume"
}

variable "az_netapp_vol_protocol" {
  description = "Enter the protocol to be used for the new netapp volume"
}

variable "az_netapp_vol_security_style" {
  description = "Enter the Netapp volume security style"
}

variable "az_netapp_vol_storage_quota" {
  description = "Enter the Storage quota in GB for the new netapp volume"
}