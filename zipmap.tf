provider "aws" {
  region = "us-east-1"          
  
} 

 
resource "aws_iam_user" "name" {
    name = "SubashIndia-${count.index}"
    count = 5
  
}


output "arns" {
  value = aws_iam_user.name[*].arn
}


output "name2" {
    value = aws_iam_user.name[*].id
  
}

output "zipmap_example" {
  value = zipmap(aws_iam_user.name[*].arn, 
    aws_iam_user.name[*].id 
  )
 
  
}