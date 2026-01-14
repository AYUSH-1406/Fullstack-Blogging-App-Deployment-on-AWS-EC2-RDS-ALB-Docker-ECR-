resource "aws_instance" "bastion" {
  ami                    = "ami-0f5ee92e2d63afc18" # Amazon Linux 2023
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public[0].id
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.bastion.id]

  tags = {
    Name = "bastion-host"
  }
}
