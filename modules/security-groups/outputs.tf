output "alb_sg_id" {
  value = aws_security_group.alb.id
}

output "private_app_sg_id" {
  value = aws_security_group.private_app.id
}

output "db_sg_id" {
  value = aws_security_group.db.id
}