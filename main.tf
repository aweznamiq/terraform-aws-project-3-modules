module "vpc" {
  source       = "./modules/vpc"
  vpc_cidr     = "10.1.0.0/16"
  project_name = var.project_name
}

module "subnets" {
  source = "./modules/subnets"

  vpc_id                = module.vpc.vpc_id
  public_subnet_a_cidr  = "10.1.1.0/24"
  public_subnet_b_cidr  = "10.1.2.0/24"
  private_subnet_a_cidr = "10.1.10.0/24"
  private_subnet_b_cidr = "10.1.11.0/24"
}

module "security_groups" {
  source       = "./modules/security-groups"
  vpc_id       = module.vpc.vpc_id
  vpc_cidr     = module.vpc.vpc_cidr
  project_name = var.project_name
}

resource "aws_iam_role" "ssm_role" {
  name = "proj3-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name = "proj3-ssm-role"
  }
}

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ssm_profile" {
  name = "proj3-ssm-profile"
  role = aws_iam_role.ssm_role.name
}

module "ec2" {
  source               = "./modules/ec2"
  subnet_id            = module.subnets.private_subnet_a_id
  security_group_id    = module.security_groups.private_app_sg_id
  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name
  project_name         = var.project_name
  instance_type        = var.instance_type
}
module "alb" {
  source = "./modules/alb"

  vpc_id               = module.vpc.vpc_id
  public_subnet_a_id   = module.subnets.public_subnet_a_id
  public_subnet_b_id   = module.subnets.public_subnet_b_id
  alb_security_group_id = module.security_groups.alb_sg_id
  target_instance_id   = module.ec2.instance_id
  project_name         = var.project_name
}
resource "aws_internet_gateway" "main" {
  vpc_id = module.vpc.vpc_id

  tags = {
    Name = "proj3-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = module.vpc.vpc_id

  tags = {
    Name = "proj3-public-rt"
  }
}

resource "aws_route" "public_default" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

resource "aws_route_table_association" "public_a" {
  subnet_id      = module.subnets.public_subnet_a_id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_b" {
  subnet_id      = module.subnets.public_subnet_b_id
  route_table_id = aws_route_table.public.id
}
module "rds" {
  source = "./modules/rds"

  private_subnet_a_id = module.subnets.private_subnet_a_id
  private_subnet_b_id = module.subnets.private_subnet_b_id

  db_security_group_id = module.security_groups.db_sg_id

  project_name = var.project_name

  db_username = var.db_username
  db_password = var.db_password
}