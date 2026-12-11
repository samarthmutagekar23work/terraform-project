terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }


   backend "s3" {
     bucket         = "mydev-project-terraform-sample-batch-6719"
     key            = "infra/terraform.tfstate"
     region         = "ap-southeast-2"
     dynamodb_table = "my-dynamodb-table"
     encrypt        = true
   }
}
