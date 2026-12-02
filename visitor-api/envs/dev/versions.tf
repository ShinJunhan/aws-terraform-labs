# ============================================================================
# 경로: aws-terraform-labs/visitor-api/envs/dev/versions.tf
# 용도: dev 환경(root module)의 Terraform · provider 버전 범위
#
# 개념:
#   [2a] root = 실제 허용 범위(~>) · child = 최소 조건(>=)
#        Terraform은 둘 다 만족하는 버전을 고르고 lock 파일에 기록
#   [2a] lock 파일은 root 폴더에만 생김 → envs/dev의 것을 commit
# ============================================================================

terraform {
  required_version = ">= 1.12.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0" # 6.x 허용 · 7.0 불가
    }
  }
}