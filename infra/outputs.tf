output "public_ip" {
  value = aws_instance.jenkins.public_ip
}

output "ssh_command" {
  value = "ssh ubuntu@${aws_instance.jenkins.public_ip}"
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app_repo.repository_url
}

