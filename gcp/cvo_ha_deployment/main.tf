terraform {  
  required_providers {
    netapp-cloudmanager = {
      source = "NetApp/netapp-cloudmanager"
    }
  }
}

provider "netapp-cloudmanager" {
  refresh_token = "tEP9w2G53A-87kXfybkNymWs3M30qbmGruGit--z7pBWp"
}

resource "netapp-cloudmanager_connector_gcp" "cl-occm-gcp" {
  provider = netapp-cloudmanager
  name = "gcpvedanttest"
  project_id = "rt1822926"
  zone = "us-east4-a"
  company = "NetApp"
  service_account_email = "rt1822926@rt1822926.iam.gserviceaccount.com"
  service_account_path = "keygcp.json"
  account_id = "account-ptacNtpH"
}

resource "netapp-cloudmanager_cvo_gcp" "cl-cvo-gcp" {
  is_ha = true
  provider = netapp-cloudmanager
  name = "terraformcvogcp"
  project_id = "rt1822926"
  zone = "us-east4-a"
  node1_zone = "us-east4-a"
  node2_zone = "us-east4-b"
  mediator_zone = "us-east4-c"
  vpc_id = "gcp-vpc-core"
  subnet_id = "gcp-vpc-core-private"
  vpc0_node_and_data_connectivity = "gcp-vpc-core"
  vpc1_cluster_connectivity = "gcp-vpc-cluster"
  vpc2_ha_connectivity = "gcp-vpc-ha"
  vpc3_data_replication = "gcp-vpc-replication"
  subnet0_node_and_data_connectivity = "gcp-vpc-core-private"
  subnet1_cluster_connectivity = "gcp-vpc-cluster-subnet"
  subnet2_ha_connectivity = "gcp-vpc-ha-subnet"
  subnet3_data_replication = "gcp-vpc-replication-subnet" 
  gcp_service_account = "rt1822926@rt1822926.iam.gserviceaccount.com"
  svm_password = "netapp1!"
  client_id = netapp-cloudmanager_connector_gcp.cl-occm-gcp.client_id
  workspace_id = "workspaceAeAFl8U3"
  license_type = "ha-capacity-paygo"
  capacity_package_name = "Freemium"
  gcp_volume_size = 10
  gcp_volume_size_unit = "GB"
}
