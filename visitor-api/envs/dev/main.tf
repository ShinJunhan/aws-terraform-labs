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
#   [6d] 주소를 바꿀 때 = moved · 관리에서만 뺄 때 = removed (아래 주석 기록)
#   project는 넘기지 않음 → child의 default("visitor-api")
# 값: terraform.tfvars (commit 안 함) · 견본: terraform.tfvars.example
# state: S3 backend (backend.tf + backend.hcl, 12/2)
# ============================================================================

module "counter" {
  source = "../../modules/counter"

  environment                = var.environment
  sites                      = var.sites
  enable_deletion_protection = var.enable_deletion_protection
}

# ── 기록 1 (12/1 C-3): 이전 방식 — 값을 module 블록에 직접 적음 ─────────────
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

# ── 기록 2 (12/1 G-4): moved — 주소만 바꾸기 (= terraform state mv) ────────
# module 이름을 counter → visitor_counter로 바꾸면:
#   1) Module not installed → terraform init (새 module 블록으로 인식)
#   2) moved 없이 plan: 3 to destroy + 3 to add (AWS 이름은 그대로인데 주소가 바뀜
#      → 지우고 다시 만듦 → table 데이터 손실)
#   3) moved 추가 후 plan: "has moved to" 3개 · 0 to add, 0 to change, 0 to destroy
# 쓸 때: 아래 module 이름을 바꾸고, outputs.tf의 module.counter도 같이 바꾸고,
#        이 블록의 주석을 풀고, terraform init → plan
# 주의: from의 옛 블록(module "counter")이 코드에 남아 있으면 에러
#
# moved {
#   from = module.counter
#   to   = module.visitor_counter
# }

# ── 기록 3 (12/2 F): removed — 관리에서만 빼기 (= terraform state rm) ──────
# module 블록을 코드에서 지우면(주석 처리):
#   1) removed 없이 plan: 3 to destroy (because module.counter is not in configuration)
#   2) removed + destroy = false: "will no longer be managed by Terraform" 3개
#      · 0 to add, 0 to change, 0 to destroy · AWS 리소스는 그대로, state에서만 빠짐
# 쓸 때: 위 module 블록을 지우고(또는 주석), outputs.tf의 참조도 지우고,
#        이 블록의 주석을 풀고 plan → apply
# 주의: module 블록이 살아 있는 채로 removed를 쓰면
#        "Error: Removed module still exists" (12/2 실측)
# 주의: from에는 인스턴스 키(site["main"]) 불가 · resource 또는 module 단위
#
# removed {
#   from = module.counter
#
#   lifecycle {
#     destroy = false # true면 일반 삭제와 같음 (AWS에서도 지움)
#   }
# }