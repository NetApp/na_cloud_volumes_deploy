locals {
    selected_case = lookup(var.options, var.choice, "Choice '(${var.choice})' not found in options!")
    anf_create = local.selected_case == "Azure ANF"? true:false
    aws_sn_create = local.selected_case == "AWS CVO Single Node"? true:false
    aws_ha_create = local.selected_case == "AWS CVO HA"? true:false
    aws_fsx_create = local.selected_case == "AWS FSX"? true:false
    anf_data_protection_create = local.selected_case == "Azure ANF Data Protection"? true:false
    anf_dual_protocol_create = local.selected_case == "Azure ANF Dual Protocol"? true:false
    anf_vol_snap_create = local.selected_case == "Azure ANF Volume from Snapshot"? true:false
    az_cvo_single_node = local.selected_case == "Azure CVO Single Node"? true:false
    az_cvo_ha = local.selected_case == "Azure CVO HA"? true:false
    #gcp_cvs_create = local.selected_case == "GCP CVS"? true:false
}

module "anf" {
    source = ".//azure/anf"
    #anf_create = local.anf_create
    providers = {
      azurerm = azurerm.azure
    }
    count = local.anf_create ? 1 : 0

    location = var.location
    prefix = var.prefix
    az_vnet_address_space = var.az_vnet_address_space
    az_subnet_address_prefix = var.az_subnet_address_prefix
    az_volume_path = var.az_volume_path
    az_capacity_pool_size = var.az_capacity_pool_size
    vnet_creation_bool = var.vnet_creation_bool
    subnet_creation_bool = var.subnet_creation_bool
    subnet_id_for_anf_vol = var.subnet_id_for_anf_vol
    az_netapp_pool_service_level = var.az_netapp_pool_service_level
    az_netapp_vol_service_level = var.az_netapp_vol_service_level
    az_netapp_vol_protocol = var.az_netapp_vol_protocol
    az_netapp_vol_security_style = var.az_netapp_vol_security_style
    az_netapp_vol_storage_quota = var.az_netapp_vol_storage_quota
}

module "anf_data_protection" {
    source = ".//azure/anf_data_protection"
    #anf_data_protection_create = local.anf_data_protection_create
    count = local.anf_data_protection_create ? 1 : 0

    location = var.location
    alt_location = var.alt_location
    prefix = var.prefix
    az_vnet_primary_address_space = var.az_vnet_primary_address_space
    az_vnet_secondary_address_space = var.az_vnet_secondary_address_space
    az_subnet_primary_address_prefix = var.az_subnet_primary_address_prefix
    az_subnet_secondary_address_prefix = var.az_subnet_secondary_address_prefix
    az_volume_path_primary = var.az_volume_path_primary
    az_volume_path_secondary = var.az_volume_path_secondary
    az_capacity_pool_size_primary = var.az_capacity_pool_size_primary
    az_capacity_pool_size_secondary = var.az_capacity_pool_size_secondary
    vnet_primary_creation_bool = var.vnet_primary_creation_bool
    vnet_secondary_creation_bool = var.vnet_secondary_creation_bool
    subnet_primary_creation_bool = var.subnet_primary_creation_bool
    subnet_secondary_creation_bool = var.subnet_secondary_creation_bool
    primary_subnet_id_for_anf_vol = var.primary_subnet_id_for_anf_vol
    secondary_subnet_id_for_anf_vol = var.secondary_subnet_id_for_anf_vol
    az_netapp_pool_service_level_primary = var.az_netapp_pool_service_level_primary
    az_netapp_pool_service_level_secondary = var.az_netapp_pool_service_level_secondary
    az_netapp_vol_service_level_primary = var.az_netapp_vol_service_level_primary
    az_netapp_vol_service_level_secondary = var.az_netapp_vol_service_level_secondary
    az_netapp_vol_protocol_primary = var.az_netapp_vol_protocol_primary
    az_netapp_vol_protocol_secondary = var.az_netapp_vol_protocol_secondary
    az_netapp_vol_storage_quota_primary = var.az_netapp_vol_storage_quota_primary
    az_netapp_vol_storage_quota_secondary = var.az_netapp_vol_storage_quota_secondary
    dp_replication_frequency = var.dp_replication_frequency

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


module "az_cvo_single_node_deployment" {
    source = ".//azure/cvo_single_node_deployment"

    az_cvo_single_node = local.az_cvo_single_node

    refresh_token = "token"

    az_connector_name = "TFConnectorAzure"
    az_connector_location = "eastus2"
    az_connector_subscription_id = "id"
    az_connector_company = "NetApp"
    az_connector_resource_group = "rg"
    az_connector_subnet_id = "Subnet1"
    az_connector_vnet_id = "vnet"
    az_connector_network_security_group_name = "sg"
    az_connector_associate_public_ip_address = false
    az_connector_account_id = "account-id"
    az_connector_admin_password = "pwd"
    az_connector_admin_username = "uname"

    az_tenant_id = "tenant-id"
    az_application_id = "app-id"
    az_application_key = "app-key"

    az_cvo_name = "TerraformCVOAzure"
    az_cvo_location = "eastus2"
    az_cvo_subnet_id = "Subnet1"
    az_cvo_vnet_id = "vnet"
    az_cvo_vnet_resource_group = "rg"
    az_cvo_data_encryption_type = "AZURE"
    az_cvo_storage_type = "Premium_LRS"
    az_cvo_svm_password = "pwd"
    az_cvo_workspace_id = "workspace"
    az_cvo_capacity_tier = "Blob"
    az_cvo_writing_speed_state = "NORMAL"
    az_cvo_ontap_version = "latest"
    az_cvo_instance_type = "Standard_E4s_v3"
    az_cvo_license_type = "azure-cot-explore-paygo"
    az_cvo_nss_account = "account"
}

module "az_cvo_ha_deployment" {
    source = ".//azure/cvo_ha_deployment"

    az_cvo_ha = local.az_cvo_ha

    refresh_token = "token"

    az_connector_name = "TFConnectorAzure"
    az_connector_location = "eastus2"
    az_connector_subscription_id = "id"
    az_connector_company = "NetApp"
    az_connector_resource_group = "rg"
    az_connector_subnet_id = "Subnet1"
    az_connector_vnet_id = "vnet"
    az_connector_network_security_group_name = "sg"
    az_connector_associate_public_ip_address = false
    az_connector_account_id = "account-id"
    az_connector_admin_password = "pwd"
    az_connector_admin_username = "uname"

    az_tenant_id = "tenant-id"
    az_application_id = "app-id"
    az_application_key = "app-key"

    az_cvo_name = "TerraformCVOAzure"
    az_cvo_location = "eastus2"
    az_cvo_subnet_id = "Subnet1"
    az_cvo_vnet_id = "vnet"
    az_cvo_vnet_resource_group = "rg"
    az_cvo_data_encryption_type = "AZURE"
    az_cvo_storage_type = "Premium_LRS"
    az_cvo_svm_password = "pwd"
    az_cvo_workspace_id = "workspace"
    az_cvo_capacity_tier = "Blob"
    az_cvo_writing_speed_state = "NORMAL"
    az_cvo_ontap_version = "latest"
    az_cvo_instance_type = "Standard_E4s_v3"
    az_cvo_license_type = "azure-cot-explore-paygo"
    az_cvo_nss_account = "account"

}


module "aws_sn" {
    source = ".//aws/cvo_single_node_deployment"

    #refresh token
    refresh_token = var.refresh_token

    #connector details
    aws_connector_deploy_bool = var.aws_connector_deploy_bool

    #if aws_connector_deploy_bool is set to false
    aws_connector_client_id = var.aws_connector_client_id

    #if aws_connector_deploy_bool is set to true
    aws_connector_name = var.aws_connector_name
    aws_connector_region = var.aws_connector_region
    aws_connector_key_name = var.aws_connector_key_name
    aws_connector_company = var.aws_connector_company
    aws_connector_instance_type = var.aws_connector_instance_type
    aws_connector_subnet_id = var.aws_connector_subnet_id
    aws_connector_security_group_id = var.aws_connector_security_group_id
    aws_connector_iam_instance_profile_name = var.aws_connector_iam_instance_profile_name
    aws_connector_account_id = var.aws_connector_account_id
    aws_connector_public_ip_bool = var.aws_connector_public_ip_bool

    #cvo details
    cvo_name = var.cvo_name
    cvo_region = var.cvo_region
    cvo_subnet_id = var.cvo_subnet_id
    cvo_vpc_id = var.cvo_vpc_id
    cvo_svm_password = var.cvo_svm_password
    cvo_writing_speed_state = var.cvo_writing_speed_state

}

module "aws_ha" {
    source = ".//aws/cvo_ha_deployment"

    #refresh token
    refresh_token = var.refresh_token

    #connector details
    aws_connector_deploy_bool = var.aws_connector_deploy_bool

    #if aws_connector_deploy_bool is set to false
    aws_connector_client_id = var.aws_connector_client_id

    #if aws_connector_deploy_bool is set to true
    aws_connector_name = var.aws_connector_name
    aws_connector_region = var.aws_connector_region
    aws_connector_key_name = var.aws_connector_key_name
    aws_connector_company = var.aws_connector_company
    aws_connector_instance_type = var.aws_connector_instance_type
    aws_connector_subnet_id = var.aws_connector_subnet_id
    aws_connector_security_group_id = var.aws_connector_security_group_id
    aws_connector_iam_instance_profile_name = var.aws_connector_iam_instance_profile_name
    aws_connector_account_id = var.aws_connector_account_id
    aws_connector_public_ip_bool = var.aws_connector_public_ip_bool

    #cvo details
    cvo_name = var.cvo_name
    cvo_region = var.cvo_region
    cvo_is_ha = var.cvo_is_ha
    cvo_failover_mode = var.cvo_failover_mode
    cvo_node1_subnet_id = var.cvo_node1_subnet_id
    cvo_node2_subnet_id = var.cvo_node2_subnet_id
    cvo_mediator_subnet_id = var.cvo_mediator_subnet_id
    cvo_mediator_key_pair_name = var.cvo_mediator_key_pair_name
    cvo_cluster_floating_ip = var.cvo_cluster_floating_ip
    cvo_data_floating_ip = var.cvo_data_floating_ip
    cvo_data_floating_ip2 = var.cvo_data_floating_ip2
    cvo_svm_floating_ip = var.cvo_svm_floating_ip
    cvo_route_table_ids = var.cvo_route_table_ids
    cvo_vpc_id = var.cvo_vpc_id
    cvo_svm_password = var.cvo_svm_password
    cvo_license_type = var.cvo_license_type

}

module "aws_fsx" {
    source = ".//aws/fsx_deployment"

    #refresh token
    refresh_token = var.refresh_token

    #connector details
    aws_connector_deploy_bool = var.aws_connector_deploy_bool

    #if aws_connector_deploy_bool is set to true
    aws_connector_name = var.aws_connector_name
    aws_connector_region = var.aws_connector_region
    aws_connector_key_name = var.aws_connector_key_name
    aws_connector_company = var.aws_connector_company
    aws_connector_instance_type = var.aws_connector_instance_type
    aws_connector_subnet_id = var.aws_connector_subnet_id
    aws_connector_security_group_id = var.aws_connector_security_group_id
    aws_connector_iam_instance_profile_name = var.aws_connector_iam_instance_profile_name
    aws_connector_account_id = var.aws_connector_account_id
    aws_connector_public_ip_bool = var.aws_connector_public_ip_bool

    #fsx details
    fsx_name = var.fsx_name
    fsx_region = var.fsx_region
    fsx_primary_subnet_id = var.fsx_primary_subnet_id
    fsx_secondary_subnet_id = var.fsx_secondary_subnet_id
    fsx_account_id = var.fsx_account_id
    fsx_workspace_id = var.fsx_workspace_id
    fsx_admin_password = var.fsx_admin_password
    fsx_throughput_capacity = var.fsx_throughput_capacity
    fsx_storage_capacity_size = var.fsx_storage_capacity_size
    fsx_storage_capacity_size_unit = var.fsx_storage_capacity_size_unit
    fsx_cloudmanager_aws_credential_name = var.fsx_cloudmanager_aws_credential_name

}
/*
module "gcp_cvs" {
    source = ".//gcp/gcp_cvs"
    gcp_cvs_create = local.gcp_cvs_create
}*/
