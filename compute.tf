# EC2
resource "aws_instance" "app_server" {
  ami           = "ami-0a77fb5db93347fb3" 
  instance_type = "t3.micro"

  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.instance_profile.name

  # simple linux setup for http server with example page

  user_data = <<EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
echo "<h1>Test Page Reached!</h1><p>Deployed via Terraform on AWS EC2.</p>" > /var/www/html/index.html
EOF

  tags = {
    Name = "web-server"
  }
}

resource "aws_instance" "client" {
  ami           = "ami-0a77fb5db93347fb3"
  instance_type = "t3.micro"

  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    NotaNameTag = "test-client"
  }
}
