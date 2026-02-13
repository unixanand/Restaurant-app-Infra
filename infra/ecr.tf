resource "aws_ecr_repository" "app_repo" {
  name                 = "restaurant-streamlit"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "restaurant-streamlit"
  }
}

