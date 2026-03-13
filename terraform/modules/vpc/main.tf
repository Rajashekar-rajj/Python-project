resource "aws_vpc" "banking_vpc" {
     cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

data "aws_availability_zones" "available" {}

#Public Subnets

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.banking_vpc.id
  cidr_block              = each.value
  availability_zone = data.aws_availability_zones.available.names[
    index(keys(var.public_subnets), each.key)
  ]
  map_public_ip_on_launch = true

  tags = {
    Name = each.key
  }
}


#Private Subnets

resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.banking_vpc.id
  cidr_block        = each.value
  availability_zone = data.aws_availability_zones.available.names[
    index(keys(var.public_subnets), each.key)
  ]

  tags = {
    Name = each.key
  }
}


#Internet Gateway

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.banking_vpc.id

  tags = {
    Name = "banking-igw"
  }
}

# public route table creating

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.banking_vpc.id

  tags = {
    Name = "public-route-table"
  }
}

#providing internet access to the public subnets connecting to Internet gatway

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

#adding Public subnets to route tables

resource "aws_route_table_association" "public_assoc_1" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_assoc_2" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_eip" "nat_eip" {
  domain = "vpc"
}

#creting nat gatway

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_1.id

  tags = {
    Name = "banking-nat"
  }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.banking_vpc.id

  tags = {
    Name = "private-route-table"
  }
}

resource "aws_route" "private_internet_access" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat.id
}

resource "aws_route_table_association" "private_assoc_1" {
  subnet_id      = aws_subnet.private_1.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_assoc_2" {
  subnet_id      = aws_subnet.private_2.id
  route_table_id = aws_route_table.private_rt.id
}