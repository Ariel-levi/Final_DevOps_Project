data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["033677994240"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "ubuntu_instance" {
  ami           = data.aws_ami.ubuntu.id   
  instance_type = var.instance_type
  key_name      = "DevOps_Key"                
  associate_public_ip_address = true
  tags = {
    Name = "TerraformUbuntu"
  }
}