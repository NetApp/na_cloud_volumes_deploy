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
}