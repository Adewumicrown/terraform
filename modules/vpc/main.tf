resource "aws_vpc" "my_vpc" {
    cidr_block           = var.vpc_cidr
    enable_dns_hostnames = var.enable_dns_hostnames
    enable_dns_support   = var.enable_dns_support

    tags = {
        Name    = "${var.project_name}'vpc"
        project = var.project_name
    }
}
resource "aws_internet_gateway" "my_vpc" {
    vpc_id = aws_vpc.my_vpc.id
     tags = {
        Name    = "${var.project_name}'igw"
        project = var.project_name
     }
}
resource "aws_subnet" "public" {
    count  = length(var.azs)
     vpc_id = aws_vpc.my_vpc.id
     cidr_block = var.public_subnet_cidrs[count.index]
     availability_zone = var.azs[count.index]
     map_public_ip_on_launch = true

     tags = {
        Name    = "${var.project_name}'public-${var.azs[count.index]}"
        project = var.project_name
        tier    = "public"
     }
}
resource "aws_subnet" "private" {
    count  = length(var.azs)
     vpc_id = aws_vpc.my_vpc.id
     cidr_block = var.private_subnet_cidrs[count.index]
     availability_zone = var.azs[count.index]

     tags = {
        Name    = "${var.project_name}-private-${var.azs[count.index]}"
        project = var.project_name
        tier    = "private"
     }
}
resource "aws_route_table" "public" {
    vpc_id  = aws_vpc.my_vpc.id

    route  {
      cidr_block = "0.0.0.0/0"
      gateway_id = aws_internet_gateway.my_vpc.id
    }
    tags = {
        Name    = "${var.project_name}'public-rt"
        project = var.project_name
     }
}
resource "aws_route_table_association" "public" {
    count = length(aws_subnet.public)
    subnet_id = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.public.id
}
resource "aws_security_group" "frontend" {
    vpc_id = aws_vpc.my_vpc.id
    name   ="${var.project_name}-frontend-sg"
    description = "Allow HTTP/HTTPS from the internet"

    ingress {
        from_port = 80
        to_port   = 80
        protocol  = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
     ingress {
        from_port = 443
        to_port   = 443
        protocol  = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
     ingress {
        from_port = 22
        to_port   = 22
        protocol  = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
     egress {
        from_port = 0
        to_port   = 0
        protocol  = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
resource "aws_security_group" "backend" {
    vpc_id = aws_vpc.my_vpc.id
    name   ="${var.project_name}-backend-sg"
    description = "allow api traffic only from frontend"
    ingress {
        from_port = 5000
        to_port   = 5000
        protocol  = "tcp"
        security_groups = [aws_security_group.frontend.id]
    }
    egress {
        from_port = 0
        to_port   = 0
        protocol  = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

}
resource "aws_security_group" "database" {
  name        = "${var.project_name}-db-sg"
  description = "Allow Postgres only from backend"
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.backend.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}