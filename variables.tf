variable "workloads_sap_three_tier_virtual_instances" {
  description = <<EOT
Map of workloads_sap_three_tier_virtual_instances, attributes below
Required:
    - app_location
    - environment
    - location
    - name
    - resource_group_name
    - sap_fqdn
    - sap_product
    - three_tier_configuration (block):
        - app_resource_group_name (required)
        - application_server_configuration (required, block):
            - instance_count (required)
            - subnet_id (required)
            - virtual_machine_configuration (required, block):
                - image (required, block):
                    - offer (required)
                    - publisher (required)
                    - sku (required)
                    - version (required)
                - os_profile (required, block):
                    - admin_username (required)
                    - ssh_private_key (required)
                    - ssh_public_key (required)
                - virtual_machine_size (required)
        - central_server_configuration (required, block):
            - instance_count (required)
            - subnet_id (required)
            - virtual_machine_configuration (required, block):
                - image (required, block):
                    - offer (required)
                    - publisher (required)
                    - sku (required)
                    - version (required)
                - os_profile (required, block):
                    - admin_username (required)
                    - ssh_private_key (required)
                    - ssh_public_key (required)
                - virtual_machine_size (required)
        - database_server_configuration (required, block):
            - database_type (optional)
            - disk_volume_configuration (optional, block):
                - number_of_disks (required)
                - size_in_gb (required)
                - sku_name (required)
                - volume_name (required)
            - instance_count (required)
            - subnet_id (required)
            - virtual_machine_configuration (required, block):
                - image (required, block):
                    - offer (required)
                    - publisher (required)
                    - sku (required)
                    - version (required)
                - os_profile (required, block):
                    - admin_username (required)
                    - ssh_private_key (required)
                    - ssh_public_key (required)
                - virtual_machine_size (required)
        - high_availability_type (optional)
        - resource_names (optional, block):
            - application_server (optional, block):
                - availability_set_name (optional)
                - virtual_machine (optional, block):
                    - data_disk (optional, block):
                        - names (required)
                        - volume_name (required)
                    - host_name (optional)
                    - network_interface_names (optional)
                    - os_disk_name (optional)
                    - virtual_machine_name (optional)
            - central_server (optional, block):
                - availability_set_name (optional)
                - load_balancer (optional, block):
                    - backend_pool_names (optional)
                    - frontend_ip_configuration_names (optional)
                    - health_probe_names (optional)
                    - name (optional)
                - virtual_machine (optional, block):
                    - data_disk (optional, block):
                        - names (required)
                        - volume_name (required)
                    - host_name (optional)
                    - network_interface_names (optional)
                    - os_disk_name (optional)
                    - virtual_machine_name (optional)
            - database_server (optional, block):
                - availability_set_name (optional)
                - load_balancer (optional, block):
                    - backend_pool_names (optional)
                    - frontend_ip_configuration_names (optional)
                    - health_probe_names (optional)
                    - name (optional)
                - virtual_machine (optional, block):
                    - data_disk (optional, block):
                        - names (required)
                        - volume_name (required)
                    - host_name (optional)
                    - network_interface_names (optional)
                    - os_disk_name (optional)
                    - virtual_machine_name (optional)
            - shared_storage (optional, block):
                - account_name (optional)
                - private_endpoint_name (optional)
        - secondary_ip_enabled (optional)
        - transport_create_and_mount (optional, block):
            - resource_group_id (optional)
            - storage_account_name (optional)
Optional:
    - managed_resource_group_name
    - managed_resources_network_access_type
    - tags
    - identity (block):
        - identity_ids (required)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    app_location                          = string
    environment                           = string
    location                              = string
    name                                  = string
    resource_group_name                   = string
    sap_fqdn                              = string
    sap_product                           = string
    managed_resource_group_name           = optional(string)
    managed_resources_network_access_type = optional(string)
    tags                                  = optional(map(string))
    three_tier_configuration = object({
      app_resource_group_name = string
      application_server_configuration = object({
        instance_count = number
        subnet_id      = string
        virtual_machine_configuration = object({
          image = object({
            offer     = string
            publisher = string
            sku       = string
            version   = string
          })
          os_profile = object({
            admin_username  = string
            ssh_private_key = string
            ssh_public_key  = string
          })
          virtual_machine_size = string
        })
      })
      central_server_configuration = object({
        instance_count = number
        subnet_id      = string
        virtual_machine_configuration = object({
          image = object({
            offer     = string
            publisher = string
            sku       = string
            version   = string
          })
          os_profile = object({
            admin_username  = string
            ssh_private_key = string
            ssh_public_key  = string
          })
          virtual_machine_size = string
        })
      })
      database_server_configuration = object({
        database_type = optional(string)
        disk_volume_configuration = optional(list(object({
          number_of_disks = number
          size_in_gb      = number
          sku_name        = string
          volume_name     = string
        })))
        instance_count = number
        subnet_id      = string
        virtual_machine_configuration = object({
          image = object({
            offer     = string
            publisher = string
            sku       = string
            version   = string
          })
          os_profile = object({
            admin_username  = string
            ssh_private_key = string
            ssh_public_key  = string
          })
          virtual_machine_size = string
        })
      })
      high_availability_type = optional(string)
      resource_names = optional(object({
        application_server = optional(object({
          availability_set_name = optional(string)
          virtual_machine = optional(list(object({
            data_disk = optional(list(object({
              names       = list(string)
              volume_name = string
            })))
            host_name               = optional(string)
            network_interface_names = optional(list(string))
            os_disk_name            = optional(string)
            virtual_machine_name    = optional(string)
          })))
        }))
        central_server = optional(object({
          availability_set_name = optional(string)
          load_balancer = optional(object({
            backend_pool_names              = optional(list(string))
            frontend_ip_configuration_names = optional(list(string))
            health_probe_names              = optional(list(string))
            name                            = optional(string)
          }))
          virtual_machine = optional(list(object({
            data_disk = optional(list(object({
              names       = list(string)
              volume_name = string
            })))
            host_name               = optional(string)
            network_interface_names = optional(list(string))
            os_disk_name            = optional(string)
            virtual_machine_name    = optional(string)
          })))
        }))
        database_server = optional(object({
          availability_set_name = optional(string)
          load_balancer = optional(object({
            backend_pool_names              = optional(list(string))
            frontend_ip_configuration_names = optional(list(string))
            health_probe_names              = optional(list(string))
            name                            = optional(string)
          }))
          virtual_machine = optional(list(object({
            data_disk = optional(list(object({
              names       = list(string)
              volume_name = string
            })))
            host_name               = optional(string)
            network_interface_names = optional(list(string))
            os_disk_name            = optional(string)
            virtual_machine_name    = optional(string)
          })))
        }))
        shared_storage = optional(object({
          account_name          = optional(string)
          private_endpoint_name = optional(string)
        }))
      }))
      secondary_ip_enabled = optional(bool)
      transport_create_and_mount = optional(object({
        resource_group_id    = optional(string)
        storage_account_name = optional(string)
      }))
    })
    identity = optional(object({
      identity_ids = set(string)
      type         = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        can(regex("^[A-Z][A-Z0-9][A-Z0-9]$", v.name))
      )
    ])
    error_message = "must have three characters. The first character must be alphabetic. The second and third characters must be alphanumerical. All alphabetic characters should be uppercase"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(trimspace(v.app_location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        contains(["NonProd", "Prod"], v.environment)
      )
    ])
    error_message = "must be one of: \"NonProd\", \"Prod\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.identity == null || (contains(["UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.identity == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.sap_fqdn) >= 2 && length(v.sap_fqdn) <= 34
      )
    ])
    error_message = "must be between 2 and 34 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        contains(["ECC", "Other", "S4HANA"], v.sap_product)
      )
    ])
    error_message = "must be one of: \"ECC\", \"Other\", \"S4HANA\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.app_resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        !endswith(v.three_tier_configuration.app_resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.app_resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        can(regex("^[-\\w._()]+$", v.three_tier_configuration.app_resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.application_server_configuration.instance_count >= 1
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.image.offer) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        contains(["RedHat", "SUSE"], v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.image.publisher)
      )
    ])
    error_message = "must be one of: \"RedHat\", \"SUSE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.image.sku) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.image.version) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.os_profile.admin_username) >= 1 && length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.os_profile.admin_username) <= 64
      )
    ])
    error_message = "must be between 1 and 64 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.os_profile.ssh_private_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.os_profile.ssh_public_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.application_server_configuration.virtual_machine_configuration.virtual_machine_size) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.central_server_configuration.instance_count >= 1
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.image.offer) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        contains(["RedHat", "SUSE"], v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.image.publisher)
      )
    ])
    error_message = "must be one of: \"RedHat\", \"SUSE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.image.sku) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.image.version) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.os_profile.admin_username) >= 1 && length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.os_profile.admin_username) <= 64
      )
    ])
    error_message = "must be between 1 and 64 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.os_profile.ssh_private_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.os_profile.ssh_public_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.central_server_configuration.virtual_machine_configuration.virtual_machine_size) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.database_server_configuration.instance_count >= 1
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.image.offer) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        contains(["RedHat", "SUSE"], v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.image.publisher)
      )
    ])
    error_message = "must be one of: \"RedHat\", \"SUSE\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.image.sku) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.image.version) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.os_profile.admin_username) >= 1 && length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.os_profile.admin_username) <= 64
      )
    ])
    error_message = "must be between 1 and 64 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.os_profile.ssh_private_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.os_profile.ssh_public_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        length(v.three_tier_configuration.database_server_configuration.virtual_machine_configuration.virtual_machine_size) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.database_server_configuration.database_type == null || (contains(["DB2", "HANA"], v.three_tier_configuration.database_server_configuration.database_type))
      )
    ])
    error_message = "must be one of: \"DB2\", \"HANA\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.database_server_configuration.disk_volume_configuration == null || alltrue([for item in v.three_tier_configuration.database_server_configuration.disk_volume_configuration : (contains(["backup", "hana/data", "hana/log", "hana/shared", "os", "usr/sap"], item.volume_name))])
      )
    ])
    error_message = "must be one of: \"backup\", \"hana/data\", \"hana/log\", \"hana/shared\", \"os\", \"usr/sap\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.database_server_configuration.disk_volume_configuration == null || alltrue([for item in v.three_tier_configuration.database_server_configuration.disk_volume_configuration : (item.number_of_disks >= 1)])
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.database_server_configuration.disk_volume_configuration == null || alltrue([for item in v.three_tier_configuration.database_server_configuration.disk_volume_configuration : (contains(["Premium_LRS", "PremiumV2_LRS", "Premium_ZRS", "Standard_LRS", "StandardSSD_LRS", "StandardSSD_ZRS", "UltraSSD_LRS"], item.sku_name))])
      )
    ])
    error_message = "must be one of: \"Premium_LRS\", \"PremiumV2_LRS\", \"Premium_ZRS\", \"Standard_LRS\", \"StandardSSD_LRS\", \"StandardSSD_ZRS\", \"UltraSSD_LRS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.application_server == null || (v.three_tier_configuration.resource_names.application_server.availability_set_name == null || (length(v.three_tier_configuration.resource_names.application_server.availability_set_name) >= 1 && length(v.three_tier_configuration.resource_names.application_server.availability_set_name) <= 80)))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.application_server == null || (v.three_tier_configuration.resource_names.application_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.application_server.virtual_machine : (item.data_disk == null || alltrue([for item in item.data_disk : (contains(["default"], item.volume_name))]))])))
      )
    ])
    error_message = "must be one of: \"default\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.application_server == null || (v.three_tier_configuration.resource_names.application_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.application_server.virtual_machine : (item.data_disk == null || alltrue([for item in item.data_disk : (alltrue([for x in item.names : length(x) >= 1 && length(x) <= 80]))]))])))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.application_server == null || (v.three_tier_configuration.resource_names.application_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.application_server.virtual_machine : (item.host_name == null || (length(item.host_name) >= 1 && length(item.host_name) <= 13))])))
      )
    ])
    error_message = "must be between 1 and 13 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.application_server == null || (v.three_tier_configuration.resource_names.application_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.application_server.virtual_machine : (item.network_interface_names == null || (alltrue([for x in item.network_interface_names : can(regex("^[0-9a-zA-Z][0-9a-zA-Z_.-]{0,62}[0-9a-zA-Z_]$", x))])))])))
      )
    ])
    error_message = "must be between 2 and 64 characters in length, must begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.application_server == null || (v.three_tier_configuration.resource_names.application_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.application_server.virtual_machine : (item.os_disk_name == null || (length(item.os_disk_name) >= 1 && length(item.os_disk_name) <= 80))])))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.application_server == null || (v.three_tier_configuration.resource_names.application_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.application_server.virtual_machine : (item.virtual_machine_name == null || ((length(trimspace(item.virtual_machine_name)) > 0) && (length(item.virtual_machine_name) >= 1 && length(item.virtual_machine_name) <= 80) && (can(regex("^[a-zA-Z0-9._-]+$", item.virtual_machine_name))) && (can(regex("^[a-zA-Z0-9]", item.virtual_machine_name))) && (can(regex("\\w$", item.virtual_machine_name))) && (!can(regex("^\\d+$", item.virtual_machine_name)))))])))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 1 and 80 characters; may only contain alphanumeric characters, dots, dashes and underscores; must begin with an alphanumeric character; must end with an alphanumeric character or underscore; cannot contain only numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.availability_set_name == null || (length(v.three_tier_configuration.resource_names.central_server.availability_set_name) >= 1 && length(v.three_tier_configuration.resource_names.central_server.availability_set_name) <= 80)))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.load_balancer == null || (v.three_tier_configuration.resource_names.central_server.load_balancer.name == null || (length(v.three_tier_configuration.resource_names.central_server.load_balancer.name) > 0))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.load_balancer == null || (v.three_tier_configuration.resource_names.central_server.load_balancer.backend_pool_names == null || (alltrue([for x in v.three_tier_configuration.resource_names.central_server.load_balancer.backend_pool_names : length(x) > 0])))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.load_balancer == null || (v.three_tier_configuration.resource_names.central_server.load_balancer.frontend_ip_configuration_names == null || (alltrue([for x in v.three_tier_configuration.resource_names.central_server.load_balancer.frontend_ip_configuration_names : length(x) > 0])))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.load_balancer == null || (v.three_tier_configuration.resource_names.central_server.load_balancer.health_probe_names == null || (alltrue([for x in v.three_tier_configuration.resource_names.central_server.load_balancer.health_probe_names : length(x) > 0])))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.central_server.virtual_machine : (item.data_disk == null || alltrue([for item in item.data_disk : (contains(["default"], item.volume_name))]))])))
      )
    ])
    error_message = "must be one of: \"default\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.central_server.virtual_machine : (item.data_disk == null || alltrue([for item in item.data_disk : (alltrue([for x in item.names : length(x) >= 1 && length(x) <= 80]))]))])))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.central_server.virtual_machine : (item.host_name == null || (length(item.host_name) >= 1 && length(item.host_name) <= 13))])))
      )
    ])
    error_message = "must be between 1 and 13 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.central_server.virtual_machine : (item.network_interface_names == null || (alltrue([for x in item.network_interface_names : can(regex("^[0-9a-zA-Z][0-9a-zA-Z_.-]{0,62}[0-9a-zA-Z_]$", x))])))])))
      )
    ])
    error_message = "must be between 2 and 64 characters in length, must begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.central_server.virtual_machine : (item.os_disk_name == null || (length(item.os_disk_name) >= 1 && length(item.os_disk_name) <= 80))])))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.central_server == null || (v.three_tier_configuration.resource_names.central_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.central_server.virtual_machine : (item.virtual_machine_name == null || ((length(trimspace(item.virtual_machine_name)) > 0) && (length(item.virtual_machine_name) >= 1 && length(item.virtual_machine_name) <= 80) && (can(regex("^[a-zA-Z0-9._-]+$", item.virtual_machine_name))) && (can(regex("^[a-zA-Z0-9]", item.virtual_machine_name))) && (can(regex("\\w$", item.virtual_machine_name))) && (!can(regex("^\\d+$", item.virtual_machine_name)))))])))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 1 and 80 characters; may only contain alphanumeric characters, dots, dashes and underscores; must begin with an alphanumeric character; must end with an alphanumeric character or underscore; cannot contain only numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.availability_set_name == null || (length(v.three_tier_configuration.resource_names.database_server.availability_set_name) >= 1 && length(v.three_tier_configuration.resource_names.database_server.availability_set_name) <= 80)))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.load_balancer == null || (v.three_tier_configuration.resource_names.database_server.load_balancer.name == null || (length(v.three_tier_configuration.resource_names.database_server.load_balancer.name) > 0))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.load_balancer == null || (v.three_tier_configuration.resource_names.database_server.load_balancer.backend_pool_names == null || (alltrue([for x in v.three_tier_configuration.resource_names.database_server.load_balancer.backend_pool_names : length(x) > 0])))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.load_balancer == null || (v.three_tier_configuration.resource_names.database_server.load_balancer.frontend_ip_configuration_names == null || (alltrue([for x in v.three_tier_configuration.resource_names.database_server.load_balancer.frontend_ip_configuration_names : length(x) > 0])))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.load_balancer == null || (v.three_tier_configuration.resource_names.database_server.load_balancer.health_probe_names == null || (alltrue([for x in v.three_tier_configuration.resource_names.database_server.load_balancer.health_probe_names : length(x) > 0])))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.database_server.virtual_machine : (item.data_disk == null || alltrue([for item in item.data_disk : (contains(["hanaData", "hanaLog", "hanaShared", "usrSap"], item.volume_name))]))])))
      )
    ])
    error_message = "must be one of: \"hanaData\", \"hanaLog\", \"hanaShared\", \"usrSap\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.database_server.virtual_machine : (item.data_disk == null || alltrue([for item in item.data_disk : (alltrue([for x in item.names : length(x) >= 1 && length(x) <= 80]))]))])))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.database_server.virtual_machine : (item.host_name == null || (length(item.host_name) >= 1 && length(item.host_name) <= 13))])))
      )
    ])
    error_message = "must be between 1 and 13 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.database_server.virtual_machine : (item.network_interface_names == null || (alltrue([for x in item.network_interface_names : can(regex("^[0-9a-zA-Z][0-9a-zA-Z_.-]{0,62}[0-9a-zA-Z_]$", x))])))])))
      )
    ])
    error_message = "must be between 2 and 64 characters in length, must begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.database_server.virtual_machine : (item.os_disk_name == null || (length(item.os_disk_name) >= 1 && length(item.os_disk_name) <= 80))])))
      )
    ])
    error_message = "must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.database_server == null || (v.three_tier_configuration.resource_names.database_server.virtual_machine == null || alltrue([for item in v.three_tier_configuration.resource_names.database_server.virtual_machine : (item.virtual_machine_name == null || ((length(trimspace(item.virtual_machine_name)) > 0) && (length(item.virtual_machine_name) >= 1 && length(item.virtual_machine_name) <= 80) && (can(regex("^[a-zA-Z0-9._-]+$", item.virtual_machine_name))) && (can(regex("^[a-zA-Z0-9]", item.virtual_machine_name))) && (can(regex("\\w$", item.virtual_machine_name))) && (!can(regex("^\\d+$", item.virtual_machine_name)))))])))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 1 and 80 characters; may only contain alphanumeric characters, dots, dashes and underscores; must begin with an alphanumeric character; must end with an alphanumeric character or underscore; cannot contain only numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.shared_storage == null || (v.three_tier_configuration.resource_names.shared_storage.account_name == null || (can(regex("\\A([a-z0-9]{3,24})\\z", v.three_tier_configuration.resource_names.shared_storage.account_name)))))
      )
    ])
    error_message = "can only consist of lowercase letters and numbers, and must be between 3 and 24 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.resource_names == null || (v.three_tier_configuration.resource_names.shared_storage == null || (v.three_tier_configuration.resource_names.shared_storage.private_endpoint_name == null || (can(regex("^[a-zA-Z\\d]$|^[a-zA-Z\\d][a-zA-Z\\d-_.]{0,78}[a-zA-Z\\d_]$", v.three_tier_configuration.resource_names.shared_storage.private_endpoint_name)))))
      )
    ])
    error_message = "must be between 1 - 80 characters long, begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, periods, hyphens or underscores"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.high_availability_type == null || (contains(["AvailabilitySet", "AvailabilityZone"], v.three_tier_configuration.high_availability_type))
      )
    ])
    error_message = "must be one of: \"AvailabilitySet\", \"AvailabilityZone\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.transport_create_and_mount == null || (v.three_tier_configuration.transport_create_and_mount.resource_group_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.three_tier_configuration.transport_create_and_mount.resource_group_id))))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.three_tier_configuration.transport_create_and_mount == null || (v.three_tier_configuration.transport_create_and_mount.storage_account_name == null || (can(regex("\\A([a-z0-9]{3,24})\\z", v.three_tier_configuration.transport_create_and_mount.storage_account_name))))
      )
    ])
    error_message = "can only consist of lowercase letters and numbers, and must be between 3 and 24 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.managed_resource_group_name == null || (length(v.managed_resource_group_name) <= 90)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.managed_resource_group_name == null || (!endswith(v.managed_resource_group_name, "."))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.managed_resource_group_name == null || (length(v.managed_resource_group_name) != 0)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.managed_resource_group_name == null || (can(regex("^[-\\w._()]+$", v.managed_resource_group_name)))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.managed_resources_network_access_type == null || (contains(["Private", "Public"], v.managed_resources_network_access_type))
      )
    ])
    error_message = "must be one of: \"Private\", \"Public\""
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_three_tier_virtual_instances : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 9 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

