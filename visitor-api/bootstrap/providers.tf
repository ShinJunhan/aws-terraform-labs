# =============================================================================
# 파일: aws-terraform-labs/visitor-api/bootstrap/providers.tf
# 용도: AWS provider를 설정합니다 (리전 · 모든 리소스에 붙일 공통 태그).
#
# 개념
# - provider 블록: provider 설정 (예: region). alias가 없으면 기본(default) 설정  [2b · 2c]
# - region = var.aws_region: input variable 참조 (var.NAME)                      [4b · 4c]
# - default_tags: 이 provider로 만드는 모든 리소스에 태그를 자동으로 붙입니다
#   → Budgets · Cost Explorer에서 실습 비용을 태그로 찾기 쉬움
# - 자격 증명은 여기에 적지 않습니다. 터미널의 AWS_PROFILE(aws login 세션)을 씁니다 [2b · 4h]
# =============================================================================

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project   = "tf-lab"
      Service   = "visitor-api"
      ManagedBy = "terraform"
    }
  }
}