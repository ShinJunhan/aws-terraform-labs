# ============================================================================
# 경로: aws-terraform-labs/visitor-api/envs/dev/main.tf
# 용도: counter module을 불러 dev 환경 값을 넘긴다
#
# 개념:
#   [5a] source = "../../modules/counter" → ./ 또는 ../ 로 시작 = local path
#        (없으면 Registry 주소로 해석) · local path는 version 인수 없음
#        경로 기준 = 이 폴더(envs/dev)
#   [5b] 값의 방향: 아래로 = module 블록 인수 → child의 variable로 들어감
#        왼쪽 = child 변수 이름 · 오른쪽 = root 변수 (var.*)
#   [5c] module "counter" → 주소 앞부분 module.counter.
#   [5c] module 블록을 추가하거나 source를 바꾸면 terraform init 다시
#   project는 넘기지 않음 → child의 default("visitor-api")
# 값: terraform.tfvars (commit 안 함) · 견본: terraform.tfvars.example
# ============================================================================

module "counter" {
  source = "../../modules/counter"

  environment                = var.environment
  sites                      = var.sites
  enable_deletion_protection = var.enable_deletion_protection
}

# ── 이전 방식 (12/1 C-3): 값을 module 블록에 직접 적음 ──────────────────────
# 값이 공개 정보뿐일 때는 간단하지만, 공개하면 안 되는 값이 생기면 repo에 올라감
# → C-5에서 variables.tf + terraform.tfvars 구조로 바꿈
#
# module "counter" {
#   source      = "../../modules/counter"
#   environment = "dev"
#   sites = {
#     main = {
#       origin        = "https://junhanshin.com"
#       allowed_paths = ["/", "/projects", "/projects"]
#     }
#     devops = {
#       origin = "https://devops.junhanshin.com"
#     }
#   }
# }