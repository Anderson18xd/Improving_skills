data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
  cidr_blocks = {
    vpc       = "10.0.0.0/16"
    public-1  = "10.0.1.0/24"
    public-2  = "10.0.2.0/24"
    private-1 = "10.0.3.0/24"
    private-2 = "10.0.4.0/24"
  }
  subnets = {
    public = {
      subnet-1 = {
        az         = local.azs[0],
        cidr_block = local.cidr_blocks.public-1
      }
      subnet-2 = {
        az         = local.azs[1],
        cidr_block = local.cidr_blocks.public-2
      }
    }

    private = {
      subnet-1 = {
        az         = local.azs[0],
        cidr_block = local.cidr_blocks.private-1
      }
      subnet-2 = {
        az         = local.azs[1],
        cidr_block = local.cidr_blocks.private-2
      }
    }
  }
}
resource "aws_vpc" "main" {
  cidr_block           = local.cidr_blocks.vpc
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "vpc-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_subnet" "public" {
  for_each                = local.subnets.public
  map_public_ip_on_launch = true
  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.az
  tags = {
    Name        = "public-subnet-${each.key}-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "igw-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }


  tags = {
    Name        = "route-table-public-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_route_table_association" "this_public" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}



resource "aws_subnet" "private" {
  for_each          = local.subnets.private
  vpc_id            = aws_vpc.main.id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az

  tags = {
    Name        = "private-subnet-${each.key}-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "route-table-private-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_route_table_association" "this_private" {
  for_each       = aws_subnet.private
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}
