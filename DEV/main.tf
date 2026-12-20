module "vpc1" {
  source = "../../modules/vpc"

  providers = {
    aws = aws.region1
  }

  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
}

module "vpc_subnet" {
  source = "../../modules/subnet"


  providers = {
    aws = aws.region1
  }
  vpc_id      = module.vpc1.vpc_id
  subnet_cidr = var.subnet_cidr
  subnet_name = var.subnet_name
}


module "aws_instance" {
  source = "../../modules/ec2"

  providers = {
    aws = aws.region1
  }
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = module.vpc_subnet.subnet_id
  ec2_name      = var.ec2_name

}