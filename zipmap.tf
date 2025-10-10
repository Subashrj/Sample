resource "aws_instance" "subashec2" {
    ami = "ami-05b10e08d247fb927"
    instance_type = "t2.micro"
    tags = {Name = "suabshec2veryfirst"}
  
}
