# Molecule: EC2 Instance with IAM Role and Instance Profile
module "role" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-iam-role-aws.git?ref=v1.1.0"

  context    = module.this.context
  attributes = ["ec2"]
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

module "instance_profile" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-iam-instance-profile-aws.git?ref=v1.1.0"

  context   = module.this.context
  role_name = module.role.role_name

  depends_on = [module.role]
}

module "instance" {
  source = "git::https://github.com/PlatformStackPulse/tf-atom-ec2-instance-aws.git?ref=v1.1.0"

  context                = module.this.context
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids
  key_name               = var.key_name
  iam_instance_profile   = module.instance_profile.instance_profile_name
  user_data              = var.user_data
  root_volume_type       = var.root_volume_type
  root_volume_size       = var.root_volume_size
  monitoring_enabled     = var.monitoring_enabled

  depends_on = [module.instance_profile]
}
