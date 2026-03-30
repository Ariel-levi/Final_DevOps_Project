provider "aws"  {
  region = "us-east-1"
}

module "iam_user" {
  source = "./modules/iam-user"
  user_name = "ariel"
}

module "ec2_instance" {
  source = "./modules/ec2"
  instance_type = "t3.micro"
  
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = "ariel-final-project-unique-bucket-2024"
}

output "iam_user_arn" {
  value = module.iam_user.user_arn
}

output "ec2_public_ip" {
  value = module.ec2_instance.instance_public_ip
}

output "s3_bucket_name" {
  value = module.s3.bucket_name
}