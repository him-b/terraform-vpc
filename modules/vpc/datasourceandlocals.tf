//availability zone
data "aws_availability_zones" "available" {
  state = "available"
}
locals {
  azs=slice(data.aws_availability_zones.available.names, 0, 3)
  pubsub= [for i,az in local.azs:cidrsubnet(var.cidrblockvpc,8,i)]
  privatesub=[for i,az in local.azs:cidrsubnet(var.cidrblockvpc,8,i+12)]
}
//pubsub=[10.0.0.0/24,10.0.1.0/24]
//prisub=[10.0.12.0/24,10.0.13.0/24]