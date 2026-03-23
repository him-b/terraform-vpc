output "vpc_id_root"{
  value=module.main.vpc_id
}
output "pub_sub_id"{
  value=module.main.public_subnet_id
}
output "pri_subnet_id"{
  value=module.main.private_subnet_id
}
output "map_public_output" {
  value=module.main.map_public
}
output "map_private_output" {
  value=module.main.map_private
}
