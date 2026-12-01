terraform {
  backend "gcs" {
    bucket = "gowthampocacc-tfstate-cicd"
    prefix = "terraform/dev"
  }
}
