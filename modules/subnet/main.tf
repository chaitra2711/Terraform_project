resource "aws_subnet" "vpc_subnet" {
  provider   = aws.region1
  vpc_id     = var.vpc_id
  cidr_block = var.subnet_cidr

  tags = {
    Name = var.subnet_name
  }
}