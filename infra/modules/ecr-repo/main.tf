resource "aws_ecr_repository" "d-app" {
  name = var.name

  force_delete = true
}

resource "aws_ecr_lifecycle_policy" "nestjs_app_policy" {
  repository = aws_ecr_repository.d-app.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Keep only the most recent latest image"
        selection = {
          tagStatus     = "tagged"
          tagPrefixList = ["latest"]
          countType     = "imageCountMoreThan"
          countNumber   = 1
        }
        action = {
          type = "expire"
        }
      },
    ]
  })
}
