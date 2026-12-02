# ============================================================================
# 경로: aws-terraform-labs/visitor-api/envs/dev/providers.tf
# 용도: dev 환경의 AWS provider 설정 (리전 · 공통 태그)
#
# 개념:
#   [5b] provider 설정은 root에서만 → child module이 물려받음
#   [2a] default_tags = 이 provider로 만드는 모든 리소스에 자동으로 붙음
#        (child의 tags와 합쳐져 tags_all)
#   리전을 변수로 두지 않음: 폴더(envs/dev) 자체가 dev 환경 설정
#   자격 증명은 쓰지 않음: 터미널의 AWS_PROFILE에서 가져옴
# ============================================================================

provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project   = "tf-lab"
      Service   = "visitor-api"
      ManagedBy = "terraform"
    }
  }
}