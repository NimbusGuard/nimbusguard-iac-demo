# LinkedIn demo: intentionally insecure, never deployed
resource "aws_security_group" "linkedin_demo_ssh" {
name = "linkedin-demo-ssh"
description = "Demo: SSH open to the Internet"
ingress {
from_port = 22
to_port = 22
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
}

resource "aws_db_instance" "linkedin_demo_db" {
identifier = "linkedin-demo-db"
engine = "postgres"
instance_class = "db.t3.micro"
allocated_storage = 20
publicly_accessible = true
storage_encrypted = false
}
