

locals {
    selected_case = lookup(var.options, var.choice, "Choice '(${var.choice})' not found in options!")
    anf_create = local.selected_case == "Azure ANF"? true:false
    aws_sn_create = local.selected_case == "AWS CVO Single Node"? true:false
    anf_data_protection_create = local.selected_case == "Azure ANF Data Protection"? true:false
    anf_dual_protocol_create = local.selected_case == "Azure ANF Dual Protocol"? true:false
    anf_vol_snap_create = local.selected_case == "Azure ANF Volume from Snapshot"? true:false
    #az_cvo_single_node = local.selected_case == "Azure CVO Single Node"? true:false
    #az_cvo_ha = local.selected_case == "Azure CVO HA"? true:false
    #gcp_cvs_create = local.selected_case == "GCP CVS"? true:false
}

module "anf" {
    source = ".//azure/anf"
    anf_create = local.anf_create
    
    location = var.location
    prefix = "example"
    az_vnet_address_space = "10.0.0.0/16"
    az_subnet_address_prefix = "10.0.1.0/24"
    az_volume_path = "my-unique-file-path"
    az_capacity_pool_size = 4
    vnet_creation_bool = false
    subnet_creation_bool = false
    subnet_id_for_anf_vol = "subnet-id-here"
    az_netapp_pool_service_level = "Premium"
    az_netapp_vol_service_level = "Premium"
    az_netapp_vol_protocol = "NFSv4.1"
    az_netapp_vol_security_style = "Unix"
    az_netapp_vol_storage_quota = 100
}

module "anf_data_protection" {
    source = ".//azure/anf_data_protection"
    anf_data_protection_create = local.anf_data_protection_create
    
    location = "East US 2"
    alt_location = "East US"
    prefix = "example"
    az_vnet_primary_address_space = "10.0.0.0/16"
    az_vnet_secondary_address_space = "172.30.136.0/27"
    az_subnet_primary_address_prefix = "10.0.1.0/24"
    az_subnet_secondary_address_prefix = "172.30.136.0/27"
    az_volume_path_primary = "my-unique-file-path"
    az_volume_path_secondary = "my-unique-file-path-1"
    az_capacity_pool_size_primary = 4
    az_capacity_pool_size_secondary = 4
    vnet_primary_creation_bool = false
    vnet_secondary_creation_bool = false
    subnet_primary_creation_bool = false
    subnet_secondary_creation_bool = false
    primary_subnet_id_for_anf_vol = "subnet-id-here"
    secondary_subnet_id_for_anf_vol = "subnet-id-here"
    az_netapp_pool_service_level_primary = "Premium"
    az_netapp_pool_service_level_secondary = "Premium"
    az_netapp_vol_service_level_primary = "Premium"
    az_netapp_vol_service_level_secondary = "Premium"
    az_netapp_vol_protocol_primary = "NFSv4.1"
    az_netapp_vol_protocol_secondary = "NFSv4.1"
    az_netapp_vol_storage_quota_primary = 100
    az_netapp_vol_storage_quota_secondary = 100
    dp_replication_frequency = "10minutes"
    
}

module "anf_dual_protocol" {
    source = ".//azure/anf_dual_protocol"
    anf_dual_protocol_create = local.anf_dual_protocol_create
    
    location = var.location
    prefix = "example"
    az_vnet_address_space = "10.0.0.0/16"
    az_subnet_address_prefix = "10.0.1.0/24"
    az_volume_path = "my-unique-file-path"
    az_capacity_pool_size = 4
    vnet_creation_bool = false
    subnet_creation_bool = false
    subnet_id_for_anf_vol = "subnet-id-here"
    az_netapp_pool_service_level = "Standard"
    az_netapp_vol_service_level = "Standard"
    az_netapp_vol_protocol1 = "CIFS"
    az_netapp_vol_protocol2 = "NFSv3"
    az_netapp_vol_storage_quota = 100
    smb_server_username = "pmcadmin"
    smb_server_password = "test123"
    smb_server_name = "SMBSERVER"
    smb_dns_servers = "10.2.0.4"
}

module "anf_volume_from_snapshot" {
    source = ".//azure/anf_volume_from_snapshot"
    anf_vol_snap_create = local.anf_vol_snap_create
    
    location = var.location
    prefix = "example"
    az_vnet_address_space = "10.0.0.0/16"
    az_subnet_address_prefix = "10.0.1.0/24"
    az_volume_path = "my-unique-file-path"
    az_capacity_pool_size = 4
    vnet_creation_bool = false
    subnet_creation_bool = false
    subnet_id_for_anf_vol = "subnet-id-here"
    az_netapp_pool_service_level = "Standard"
    az_netapp_vol_service_level = "Standard"
    az_netapp_vol_protocol = "NFSv3"
    az_netapp_vol_storage_quota = 100
    snapshot_id = "snapshot-id-here"
}

/*
module "az_cvo_single_node_deployment" {
    source = ".//azure/az_cvo_single_node_deployment"

    az_cvo_single_node = local.az_cvo_single_node

    refresh_token = "refresh-token-here"

    az_connector_name = "TFConnectorAzure"
    az_connector_location = "eastus2"
    az_connector_subscription_id = "Connector-subscription-id"
    az_connector_company = "NetApp"
    az_connector_resource_group = "Resource-group-here"
    az_connector_subnet_id = "Subnet1"
    az_connector_vnet_id = "vnet-id-here"
    az_connector_network_security_group_name = "vnet-security-group=here"
    az_connector_associate_public_ip_address = false
    az_connector_account_id = "connector-account-id-here"
    az_connector_admin_password = "connector-password-here"
    az_connector_admin_username = "connector-username-here"

    az_cvo_name = "CVO_name"
    az_cvo_location = "eastus2"
    az_cvo_subscription_id = "CVO_subscription_id"
    az_cvo_subnet_id = "Subnet1"
    az_cvo_vnet_id = "vnet-id-here"
    az_cvo_vnet_resource_group = "vnet-security-group-here"
    az_cvo_data_encryption_type = "AZURE"
    az_cvo_storage_type = "Premium_LRS"
    az_cvo_svm_password = "SVM-password-here"
    az_cvo_workspace_id = "workspace-id-here"
    az_cvo_capacity_tier = "Blob"
    az_cvo_writing_speed_state = "NORMAL"
    az_cvo_ontap_version = "latest"
    az_cvo_instance_type = "Standard_E4s_v3"
    az_cvo_license_type = "azure-cot-explore-paygo"
    az_cvo_nss_account = "NSS-account-here"
}

module "az_cvo_ha_deployment" {
    source = ".//azure/az_cvo_ha_deployment"

    az_cvo_ha = local.az_cvo_ha

    refresh_token = "refresh-token-here"

    az_connector_name = "TFConnectorAzureHA"
    az_connector_location = "eastus2"
    az_connector_subscription_id = "subscription-id-here"
    az_connector_company = "NetApp"
    az_connector_resource_group = "resource-group-here"
    az_connector_subnet_id = "Subnet1"
    az_connector_vnet_id = "vnet-id-here"
    az_connector_network_security_group_name = "security-group-here"
    az_connector_associate_public_ip_address = false
    az_connector_account_id = "account-id-here"
    az_connector_admin_password = "password-here"
    az_connector_admin_username = "username-here"

    az_cvo_name = "TerraformCVOAzureHA"
    az_cvo_location = "eastus2"
    az_cvo_subscription_id = "subscription-id-here"
    az_cvo_subnet_id = "Subnet1"
    az_cvo_vnet_id = "vnet-id-here"
    az_cvo_vnet_resource_group = "resource-group-here"
    az_cvo_data_encryption_type = "AZURE"
    az_cvo_storage_type = "Premium_LRS"
    az_cvo_svm_password = "svm-password-here"
    az_cvo_workspace_id = "workspace-id-here"
    az_cvo_capacity_tier = "Blob"
    az_cvo_writing_speed_state = "NORMAL"
    az_cvo_ontap_version = "latest"
    az_cvo_instance_type = "Standard_DS4_v2"
    az_cvo_license_type = "azure-ha-cot-standard-paygo"
    az_cvo_nss_account = "nss-account-here"
    
}
*/

module "aws_sn" {
    source = ".//aws/cvo_single_node_deployment"
    aws_sn_create = local.aws_sn_create
    
    #refresh token
    refresh_token = "refresh-token-here"

    #connector details
    aws_connector_deploy_bool = true

    #if aws_connector_deploy_bool is set to false
    aws_connector_client_id = "client_id"

    #if aws_connector_deploy_bool is set to true
    aws_connector_name = "conector-name"
    aws_connector_region = "us-east-1"
    aws_connector_key_name = "connector-key"
    aws_connector_company = "NetApp"
    aws_connector_instance_type = "t3.xlarge"
    aws_connector_subnet_id = "connector_subnet_id"
    aws_connector_security_group_id = "sg_id"
    aws_connector_iam_instance_profile_name = "profile_name"
    aws_connector_account_id = "account_id"
    aws_connector_public_ip_bool = false

    #cvo details
    cvo_name = "cvo_aws_name"
    cvo_region = "us-east-1"
    cvo_subnet_id = "subnet_id"
    cvo_vpc_id = "vpc_id"
    cvo_svm_password = "password"
    cvo_writing_speed_state = "NORMAL"

}
/*
module "gcp_cvs" {
    source = ".//gcp/gcp_cvs"
    gcp_cvs_create = local.gcp_cvs_create
}*/