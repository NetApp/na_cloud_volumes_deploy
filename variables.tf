variable "options" {
    default = {
        "1" = "AWS CVO Single Node",
        "2" = "AWS CVO HA",
        "3" = "AWS FSX",
        "4" = "AWS CVS"
        "5" = "Azure CVO Single Node",
        "6" = "Azure CVO HA",
        "7" = "Azure ANF",
        "8" = "Azure ANF Data Protection",
        "9" = "Azure ANF Dual Protocol",
        "10" = "Azure ANF Volume from Snapshot",
        "11" = "GCP CVO Single Node",
        "12" = "GCP CVO HA",
        "13" = "GCP CVS"
    }

}

variable "choice" {

}

variable "location" {
  description = "Azure Region"
  default = ""
}

variable "refresh_token" {
  description = "The refresh token from NetApp cloud manager."
  default = ""
}

variable "aws_connector_deploy_bool" {
  description = "Do you want to create a new AWS Connector?"
  default = false
  type = bool
}

variable "aws_connector_client_id" {
  description = "ID of AWS Connector instance"
  default = ""
}

variable "aws_connector_name" {
  description = "Name of the AWS Connector"
  default = ""
}

variable "aws_connector_region" {
    description = "Region for AWS Connector deployment"
    default = ""
}

variable "aws_connector_key_name" {
    description = "Key name for AWS Connector"
    default = ""
}

variable "aws_connector_company" {
  description = "Name of the org"
  default = ""
}

variable "aws_connector_instance_type" {
  description = "Instance type for AWS connector"
  default = ""
}

variable "aws_connector_subnet_id" {
  description = "Subnet ID"
  default = ""
}

variable "aws_connector_security_group_id" {
  description = "Security group ID"
  default = ""
}

variable "aws_connector_iam_instance_profile_name" {
  description = "Profile name of the IAM account for connector"
  default = ""
}

variable "aws_connector_account_id" {
  description = "Connector account ID"
  default = ""
}

variable "aws_connector_public_ip_bool" {
  description = "Do you want to link a public IP?"
  default = false
  type = bool
}

variable "cvo_name" {
  description = "Name of the CVO Instance"
  default = ""
}

variable "cvo_region" {
  description = "Region for NetApp CVO"
  default = ""
}

variable "cvo_subnet_id" {
  description = "CVO Subnet ID"
  default = ""
}

variable "cvo_vpc_id" {
  description = "CVO VPC ID"
  default = ""
}

variable "cvo_svm_password" {
  description = "CVO SVM Password"
  default = ""
}

variable "cvo_writing_speed_state" {
  description = "CVO Writing speed state"
  default = ""
}

variable "cvo_is_ha"{
  description = "Do you want to deploy CVO in HA pair?"
  default = false
  type = bool
}

variable "cvo_failover_mode" {
  description = "Failover mode for NetApp CVO"
  default = "FloatingIP"
}

variable "cvo_node1_subnet_id" {
  description = "CVO Subnet ID for node1"
  default = ""
}

variable "cvo_node2_subnet_id" {
  description = "CVO Subnet ID for node2"
  default = ""
}

variable "cvo_mediator_subnet_id" {
  description = "CVO Subnet ID for mediator"
  default = ""
}

variable "cvo_mediator_key_pair_name" {
  description = "CVO Key Pair name for mediator"
  default = ""
}

variable "cvo_cluster_floating_ip" {
  description = "CVO Cluster Floating IP"
  default = ""
}

variable "cvo_data_floating_ip" {
  description = "CVO Data Floating IP 1"
  default = ""
}

variable "cvo_data_floating_ip2" {
  description = "CVO Data Floating IP 2"
  default = ""
}

variable "cvo_svm_floating_ip" {
  description = "CVO SVM Floating IP"
  default = ""
}

variable "cvo_route_table_ids" {
  description = "CVO List of route table IDs"
  default = [""]
  type = list(string)
}

variable "cvo_license_type" {
  description = "CVO License Type"
  default = "cot-standard-paygo"
}

variable "fsx_name" {
  description = "Name of the FSX Instance"
  default = ""
}

variable "fsx_region" {
  description = "AWS Region for FSx"
  default = ""
}

variable "fsx_primary_subnet_id" {
  description = "FSx Primary Subnet ID"
  default = ""
}

variable "fsx_secondary_subnet_id" {
  description = "FSx Secondary Subnet ID"
  default = ""
}

variable "fsx_account_id" {
  description = "NetApp Cloudmanager Account ID for FSx deployment"
  default = ""
}

variable "fsx_workspace_id" {
  description = "NetApp Cloudmanager Workspace ID for FSx deployment"
  default = ""
}

variable "fsx_admin_password" {
  description = "FSx Admin Password"
  default = ""
}

variable "fsx_throughput_capacity" {
  description = "Throughput Capacity for AWS ONTAP FSx"
  default = ""
}

variable "fsx_storage_capacity_size" {
  description = "Storage Capacity Size for AWS ONTAP FSx"
  default = ""
}

variable "fsx_storage_capacity_size_unit" {
  description = "Storage Capacity Size Unit for AWS ONTAP FSx"
  default = ""
}

variable "fsx_cloudmanager_aws_credential_name" {
  description = "Netapp Cloudmanager Credential Name for FSx Deployment"
  default = ""
}


variable "prefix" {
  description = "The prefix used for all resources used by this NetApp Volume"
  default = ""
}
variable "az_vnet_address_space" {
  description = "The address space used by the virtual network"
  default = ""
}
variable "az_subnet_address_prefix" {
  description = "The address prefix used to create the subnet"
  default = ""
}
variable "az_volume_path" {
  description = "path used to create volume"
  default = ""
}
variable "az_capacity_pool_size" {
  description = "Enter the size in Tb for the netapp capacity pool"
  default = ""
}
variable "vnet_creation_bool" {
  description = "Do you want to create a new vnet?"
  type = bool
  default = false
}
variable "subnet_creation_bool" {
  description = "Do you want to create a new Subnet?"
  type = bool
  default = false
}
variable "subnet_id_for_anf_vol" {
  description = "Enter the Subnet ID needed for creating ANF volume"
  default = ""
}
variable "az_netapp_pool_service_level" {
  description = "Enter the service level for creating the netapp pool"
  default = ""
}
variable "az_netapp_vol_service_level" {
  description = "Enter the service level to be used to create the new netapp ANF volume"
  default = ""
}
variable "az_netapp_vol_protocol" {
  description = "Enter the protocol to be used for the new netapp volume"
  default = ""
}
variable "az_netapp_vol_security_style" {
  description = "Enter the Netapp volume security style"
  default = ""
}
variable "az_netapp_vol_storage_quota" {
  description = "Enter the Storage quota in GB for the new netapp volume"
  default = ""
}
#variable "anf_create" {
#
#}
variable "az_vnet_primary_address_space" {
    description = "The address space used by the primary virtual network"
    default = ""
}
variable "az_vnet_secondary_address_space" {
    description = "The address space used by the secondary virtual network"
    default = ""
}
variable "az_subnet_primary_address_prefix" {
    description = "The address prefix used to create the primary subnet"
    default = ""
}
variable "az_subnet_secondary_address_prefix" {
    description = "The address prefix used to create the secondary subnet"
    default = ""
}
variable "az_volume_path_primary" {
  description = "path used to create primary volume"
  default = ""
}
variable "az_volume_path_secondary" {
  description = "path used to create secondary volume"
  default = ""
}
variable "az_capacity_pool_size_primary" {
  description = "Enter the size in Tb for the primary netapp capacity pool"
  default = ""
}
variable "az_capacity_pool_size_secondary" {
  description = "Enter the size in Tb for the secondary netapp capacity pool"
  default = ""
}
variable "vnet_primary_creation_bool" {
  description = "Do you want to create a new primary vnet?"
  type = bool
  default = false
}
variable "vnet_secondary_creation_bool" {
  description = "Do you want to create a new secondary vnet?"
  type = bool
  default = false
}
variable "subnet_primary_creation_bool" {
  description = "Do you want to create a new primary Subnet?"
  type = bool
  default = false
}
variable "subnet_secondary_creation_bool" {
  description = "Do you want to create a new secondary Subnet?"
  type = bool
  default = false
}
variable "primary_subnet_id_for_anf_vol" {
  description = "Enter the primary Subnet ID needed for creating ANF volume"
  default = ""
}
variable "secondary_subnet_id_for_anf_vol" {
  description = "Enter the secondary Subnet ID needed for creating ANF volume"
  default = ""
}
variable "az_netapp_pool_service_level_primary" {
  description = "Enter the primary service level for creating the netapp pool"
  default = ""
}
variable "az_netapp_pool_service_level_secondary" {
  description = "Enter the secondary service level for creating the netapp pool"
  default = ""
}
variable "az_netapp_vol_service_level_primary" {
  description = "Enter the primary service level to be used to create the new netapp ANF volume"
  default = ""
}
variable "az_netapp_vol_service_level_secondary" {
  description = "Enter the secondary service level to be used to create the new netapp ANF volume"
  default = ""
}
variable "az_netapp_vol_protocol_primary" {
  description = "Enter the primary protocol to be used for the new netapp volume"
  default = ""
}
variable "az_netapp_vol_protocol_secondary" {
  description = "Enter the secondary protocol to be used for the new netapp volume"
  default = ""
}
variable "az_netapp_vol_storage_quota_primary" {
  description = "Enter the primary Storage quota in GB for the new netapp volume"
  default = ""
}
variable "az_netapp_vol_storage_quota_secondary" {
  description = "Enter the secondary Storage quota in GB for the new netapp volume"
  default = ""
}
/*
variable "anf_data_protection_create" {
}*/
variable "dp_replication_frequency" {
  description = "Enter the frequency of CRR required"
  default = ""
}
variable "alt_location" {
  description = "The Azure location where the secondary volume will be created."
  default = ""
}
