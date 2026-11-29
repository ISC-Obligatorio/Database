output "db_endpoint" {
    description = "Endpoint de la RDS"
    value       = aws_db_instance.e-commerce-db.address  
}

output "db_identifier" {
    description = "Identificador de la instancia RDS"
    value       = aws_db_instance.e-commerce-db.identifier  
}