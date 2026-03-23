output "vpc_id" {
  description = "vpc id"
  value=aws_vpc.vpcmain.id
}
output "public_subnet_id" {
  description = "public subnet id"
  value=[for i in aws_subnet.publicsubnet:i.id]
}
output "private_subnet_id" {
  description = "public subnet id"
  value=[for i in aws_subnet.privatesubnet:i.id]
}
output "map_public" {
  description = "public subnet id map"
  value={for i,j in aws_subnet.publicsubnet:i=>j.id}
}
output "map_private" {
  description = "private subnet id map"
  value={for i,j in aws_subnet.privatesubnet:i=>j.id}
}
