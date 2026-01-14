resource "aws_db_subnet_group" "db" {
  subnet_ids = aws_subnet.private_db[*].id
}

resource "aws_db_instance" "mysql" {
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  db_name  = "blogdb"
  username = "bloguser"
  password = "blogpass"

  db_subnet_group_name   = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  publicly_accessible = false
  skip_final_snapshot = true
}
