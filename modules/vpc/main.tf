//vpc creation
resource "aws_vpc" "vpcmain" {
  cidr_block = var.cidrblockvpc
  enable_dns_hostnames = true
  enable_dns_support = true
  tags=merge(var.tags,{Name="${var.env_name}-vpc"})
}

#internet gateway

resource "aws_internet_gateway" "pubgw" {
  vpc_id = aws_vpc.vpcmain.id
  tags=merge(var.tags,{Name="${var.env_name}-igw"})

}

#3 public subnet

resource "aws_subnet" "publicsubnet" {
  for_each = {for i, az in local.azs : az => local.pubsub[i]}
  vpc_id=aws_vpc.vpcmain.id
  cidr_block =each.value
  availability_zone = each.key
  tags=merge(var.tags,{Name="${var.env_name}-mypubsubnets"})
}

#3- private subnet

resource "aws_subnet" "privatesubnet" {
  for_each = {for i, az in local.azs : az => local.privatesub[i]}
  vpc_id=aws_vpc.vpcmain.id
  cidr_block =each.value
  availability_zone = each.key
  tags=merge(var.tags,{Name="${var.env_name}-mypriubnets"})

}

# elastic ip for nat gateway
resource "aws_eip" "eip" {
  domain   = "vpc"
}

#nat gateway deployed on 1 public subnet
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.eip.id
  subnet_id     = aws_subnet.publicsubnet[local.azs[0]].id
tags=merge(var.tags,{Name="${var.env_name}-natgateway"})
  
  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.pubgw]
}

#public route table
resource "aws_route_table""pub-rt"{
vpc_id=aws_vpc.vpcmain.id
route{
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.pubgw.id
}
tags=merge(var.tags,{Name="${var.env_name}-pub-rt"})
}

#route table association
resource "aws_route_table_association" "pub-association"{
    for_each = aws_subnet.publicsubnet
    subnet_id = each.value.id
    route_table_id = aws_route_table.pub-rt.id
}
  

#private route table
resource "aws_route_table""private-routetable"{
vpc_id=aws_vpc.vpcmain.id
route{
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.nat.id
}
tags=merge(var.tags,{Name="${var.env_name}-private-rt"})
}

#associate private subnets to private routetable
resource "aws_route_table_association" "private-association"{
    for_each = aws_subnet.privatesubnet
    subnet_id = each.value.id
    route_table_id = aws_route_table.private-routetable.id
}
  