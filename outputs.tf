output "az_info" {
    value = data.aws_availability_zones.available
  
}

output "vpc_id" {
    value = aws_vpc.main.id
  
}

output "public_subnet_ids" {

    value = aws_subnet.public[*].id
  
}

output "public_private_ids" {

    value = aws_subnet.private[*].id
  
}


output "public_databse_ids" {

    value = aws_subnet.database[*].id
  
}
