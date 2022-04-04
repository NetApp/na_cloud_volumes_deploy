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
  provider = netapp-cloudmanager
  name = "terraformcvogcp"
  project_id = "rt1822926"
  zone = "us-east4-a"
  gcp_service_account = "rt1822926@rt1822926.iam.gserviceaccount.com"
  svm_password = "netapp1!"
  client_id = netapp-cloudmanager_connector_gcp.cl-occm-gcp.client_id
  workspace_id = "workspaceAeAFl8U3"
  license_type = "capacity-paygo"
  capacity_package_name = "Freemium"
}