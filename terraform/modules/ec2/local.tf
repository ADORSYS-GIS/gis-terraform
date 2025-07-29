locals {
  keypairs = [
    for name, public_key in var.public_keys : {
      prefix_  = "${var.name}-${name}-"
      name       = name
      public_key = public_key
    }
  ]
  instances = flatten([
    for instance_type, instance_count in var.machine_types :
    flatten([
      for i in range(instance_count) :
      [
        for kp in module.kp :
        {
          kp_name       = kp.key_pair_name
          instance_name = "${var.name}-${instance_type}-${i}"
          instance_type = instance_type
        }
      ]
    ])
  ])
}