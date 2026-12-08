resource "aws_instance" "web" {
    ami ="ami-03131b864b200af53"
    instance_type = "t3.small"
    tags = {
      Name= "Goodone"

    }

  
}