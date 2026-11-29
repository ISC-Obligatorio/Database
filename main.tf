resource "aws_db_subnet_group" "db_subnet_group" {
    name_prefix = "e-commerce-db-"
    subnet_ids  = var.private_subnet_rds_ids
    tags = {
      Name = "e-commerce-db"
    }
}

resource "aws_db_instance" "e-commerce-db" {
    identifier              = "e-commerce-db-instance"
    allocated_storage       = 20
    db_name                 = var.db_name
    engine                  = "mysql"
    engine_version          = "5.7"
    instance_class          = "db.t3.micro"
    db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
    vpc_security_group_ids  = [var.sg_rds_id]
    publicly_accessible     = false 
    multi_az                = true
    username                = var.username
    password                = var.password
    backup_retention_period = 1 # respaldo diario automatico
    skip_final_snapshot     = true
    tags = {
        Name = "e-commerce-db"
    }
}

resource "aws_db_snapshot" "snapshot" {
    db_instance_identifier = aws_db_instance.e-commerce-db.identifier
    db_snapshot_identifier = "e-commerce-snapshot"  
}