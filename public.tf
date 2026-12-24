resource "aws_subnet" "public_subnet_2a" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = cidrsubnet(var.cidr_block, 8, 1)
  availability_zone       = "${data.aws_region.current.name}a"
  map_public_ip_on_launch = true

  tags = merge(local.tags, {
    Name                     = "riena-subnet-2a",
    "kubernetes.io/role/elb" = 1
  })
}

resource "aws_subnet" "public_subnet_2b" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = cidrsubnet(var.cidr_block, 8, 2)
  availability_zone       = "${data.aws_region.current.name}b"
  map_public_ip_on_launch = true

  tags = merge(local.tags, {
    Name                     = "riena-subnet-2b",
    "kubernetes.io/role/elb" = 1
  })
}

