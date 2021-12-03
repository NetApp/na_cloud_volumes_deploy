

locals {
    selected_case = lookup(var.options, var.choice, "Choice '(${var.choice})' not found in options!")
    anf_create = local.selected_case == "Azure ANF"? true:false
    aws_sn_create = local.selected_case == "AWS CVO Single Node"? true:false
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
    subnet_id_for_anf_vol = "/subscriptions/398e471c-3b42-4ae7-9b59-ce5bb5e6108d/resourceGroups/balaanf/providers/Microsoft.Network/virtualNetworks/aro-vnet/subnets/trident-subnet"
    az_netapp_pool_service_level = "Premium"
    az_netapp_vol_service_level = "Premium"
    az_netapp_vol_protocol = "NFSv4.1"
    az_netapp_vol_security_style = "Unix"
    az_netapp_vol_storage_quota = 100
}


module "aws_sn" {
    source = ".//aws/cvo_single_node_deployment"
    aws_sn_create = local.aws_sn_create
    
    #refresh token
    refresh_token = "refresh roken"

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

output "anf_create" {
    value = local.anf_create
}

output "aws_sn_create" {
    value = local.aws_sn_create
}