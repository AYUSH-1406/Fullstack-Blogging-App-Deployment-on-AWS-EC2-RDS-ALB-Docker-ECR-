resource "aws_instance" "app" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = "m7i-flex.large"
  subnet_id              = aws_subnet.private_app[0].id
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.app.id]

  tags = {
    Name = "blogging-app-ec2"
  }
}
