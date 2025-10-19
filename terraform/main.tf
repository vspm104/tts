provider "aws" {
  region = var.region
}

resource "aws_db_instance" "app_db" {
  identifier         = "${var.env}-app-db"
  engine             = "postgres"
  instance_class     = "db.t3.micro"
  allocated_storage  = 20
  name               = var.db_name
  username           = var.db_user
  password           = var.db_password
  db_subnet_group_name = var.db_subnet_group
  vpc_security_group_ids = [var.db_security_group]
  skip_final_snapshot = true
}

output "db_endpoint" {
  value = aws_db_instance.app_db.endpoint
}
