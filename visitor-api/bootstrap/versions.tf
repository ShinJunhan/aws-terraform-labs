# =============================================================================
# 파일: aws-terraform-labs/visitor-api/bootstrap/versions.tf
# 용도: 이 configuration이 쓸 Terraform CLI 버전과 provider를 선언합니다.
#
# 개념
# - terraform 블록: Terraform 자체 설정을 넣는 곳 (backend · cloud 블록도 여기, 6c · 8d)
# - required_version: Terraform CLI 버전 제한 (provider 버전 아님)            [2a]
# - required_providers: 쓸 provider의 source 주소와 version 제약              [2a]
#   · source "hashicorp/aws" = registry.terraform.io/hashicorp/aws 의 줄임
#   · "~> 6.0" = 6.0 이상 7.0 미만 (맨 오른쪽 숫자만 올라감)
# - terraform init이 이 정보를 보고 provider를 .terraform/ 에 설치하고,
#   선택한 버전을 .terraform.lock.hcl 에 기록합니다 (lock 파일은 commit 대상) [2a · 3b]
# =============================================================================

terraform {
  required_version = ">= 1.12.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}