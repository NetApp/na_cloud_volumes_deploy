variable "options" {
    default = {
        "1" = "AWS CVO Single Node",
        "2" = "AWS CVO HA",
        "3" = "AWS FSX",
        "4" = "Azure CVO Single Node",
        "5" = "Azure CVO HA",
        "6" = "Azure ANF",
        "7" = "GCP CVO Single Node",
        "8" = "GCP CVO HA"
    }
  
}

variable "choice" {
    
}

variable "location" {
  description = "Azure Region"
}