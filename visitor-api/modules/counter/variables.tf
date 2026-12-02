# ============================================================================
# 경로: aws-terraform-labs/visitor-api/modules/counter/variables.tf
# 용도: child module의 입력 변수 선언. root가 module 블록 인수로 값을 넘긴다
#
# 개념:
#   [5b] child module은 root의 변수를 직접 읽지 못함 → 여기 선언한 변수로만 받음
#   [4c] default 없음 = required (root가 반드시 넘김) · default 있음 = 생략 가능
#   [4d] map(object({...})) = key마다 정보 묶음 하나
#   [4d] set(string) = 순서 없음 · 중복 없음
#   [4d] optional(타입, 기본값) = object 속성을 생략할 수 있게 함 (1.3+)
#   [4g] validation + alltrue + for = map 안의 모든 값을 검사
# ============================================================================

# 이름 앞에 붙일 프로젝트 이름 (생략하면 visitor-api)
variable "project" {
  type        = string
  default     = "visitor-api"
  description = "Project name used as a prefix for resource names."
}

# 환경 이름: required · dev 또는 prod만 (day04와 같은 규칙)
#   [4c] default가 없으므로 required → root가 module 블록에서 반드시 넘김
#   [4g] validation은 plan에서 값이 들어올 때 평가 (validate는 값을 모름)
#        contains(목록, 값) = 목록 안에 값이 있으면 true
#        false면 "Invalid value for variable" + error_message (필수 인수)
variable "environment" {
  type        = string
  description = "Environment name. Only dev or prod is allowed."

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "The environment must be dev or prod."
  }
}

# 사이트 목록: key = 사이트 이름, 값 = 정보 묶음(object)
variable "sites" {
  description = "Sites allowed to call the API. Key = site key."

  # [4d] object = 속성 이름이 정해진 묶음 (origin · allowed_paths)
  #      optional(타입, 기본값) = 생략하면 기본값 ["/"]가 들어감
  type = map(object({
    origin        = string
    allowed_paths = optional(set(string), ["/"])
  }))

  # [4g] 모든 사이트의 origin이 https:// 로 시작해야 함
  #      values(var.sites) = map에서 값(object)만 꺼낸 목록
  #      [for s in ... : 조건] = 사이트마다 true/false 목록
  #      alltrue(목록) = 모두 true일 때만 true
  validation {
    condition     = alltrue([for s in values(var.sites) : startswith(s.origin, "https://")])
    error_message = "Every site origin must start with https://."
  }
}

# DynamoDB table 삭제 보호 (AWS 쪽 기능 · main.tf에서 설명)
variable "enable_deletion_protection" {
  type        = bool
  default     = false
  description = "Turn on DynamoDB deletion protection. Use true for prod."
}