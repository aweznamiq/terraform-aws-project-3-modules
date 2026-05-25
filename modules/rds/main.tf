resource "aws_db_subnet_group" "main" {
  name = "proj3-db-subnet-group"

  subnet_ids = [
    var.private_subnet_a_id,
    var.private_subnet_b_id
  ]

  tags = {
    Name = "proj3-db-subnet-group"
  }
}

resource "aws_db_instance" "main" {
  identifier             = "proj3-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"

  allocated_storage      = 20
  storage_type           = "gp2"

  db_name                = "appdb"
  username               = var.db_username
  password               = var.db_password
  port                   = 3306

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.db_security_group_id]

  publicly_accessible = false
  skip_final_snapshot  = true
  deletion_protection  = false
  multi_az             = false

  tags = {
    Name = "proj3-db"
  }
}