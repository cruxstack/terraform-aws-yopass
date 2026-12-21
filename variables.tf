# ================================================================== general ===

variable "yopass_encrypted_secret_max_length" {
  type        = number
  description = "Maximum length of encrypted secrets."
  default     = 10000

  validation {
    condition     = can(regex("^[1-9][0-9]*$", var.yopass_encrypted_secret_max_length))
    error_message = "Must be a positive integer"
  }
}

variable "yopass_max_file_size_kb" {
  type        = number
  description = "Maximum file upload size in KiB. Files are stored base64-encoded in DynamoDB, whose 400 KB item limit caps this at 290."
  default     = 128

  validation {
    condition     = floor(var.yopass_max_file_size_kb) == var.yopass_max_file_size_kb && var.yopass_max_file_size_kb >= 1 && var.yopass_max_file_size_kb <= 290
    error_message = "Must be a whole number from 1 to 290."
  }
}

variable "yopass_version" {
  type        = string
  description = "Yopass release (git tag) the website is built from. Use `latest` to build from the tip of the default branch."
  default     = "17.1.0"
}

variable "yopass_server_version" {
  type        = string
  description = "[yopass-serverless](https://github.com/cruxstack/yopass-serverless) release for the server, without the `v`, or `latest`. Its major and minor version are the Yopass version it runs."
  default     = "17.1.0"

  validation {
    condition     = var.yopass_server_version == "latest" || can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.yopass_server_version))
    error_message = "Must be a version such as 17.1.0, or latest."
  }
}

variable "yopass_server_architecture" {
  type        = string
  description = "Lambda architecture for the server: `arm64` or `x86_64`."
  default     = "arm64"

  validation {
    condition     = contains(["arm64", "x86_64"], var.yopass_server_architecture)
    error_message = "Must be arm64 or x86_64."
  }
}

variable "server_waf_acl_name" {
  type        = string
  description = "Name of the WAF ACL to associate with the API Gateway."
  default     = ""
}

variable "server_security_policy" {
  type        = string
  description = "Security policy for the API Gateway's edge-optimized endpoint. Must be an enhanced `_EDGE` policy."
  default     = "SecurityPolicy_TLS12_PFS_2025_EDGE"
}

variable "server_endpoint_access_mode" {
  type        = string
  description = "Endpoint access mode for the API Gateway: `BASIC` or `STRICT`."
  default     = "BASIC"

  validation {
    condition     = contains(["BASIC", "STRICT"], var.server_endpoint_access_mode)
    error_message = "server_endpoint_access_mode must be BASIC or STRICT."
  }
}

variable "website_domain_name" {
  type        = string
  description = "Domain name for Yopass website."
}

variable "website_certificate_arn" {
  type        = string
  description = "ARN of the ACM certificate for the domain name."
}

variable "website_waf_acl_name" {
  type        = string
  description = "Name of the WAF ACL to associate with the CloudFront distribution."
  default     = ""
}

# -------------------------------------------------------------------- auth ---

variable "auth_enabled" {
  type        = bool
  description = "Whether to enable authentication powered by a Cognito user pool."
  default     = false
}

variable "auth_cognito_idp_arn" {
  type        = string
  description = "ARN of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`."
  default     = null
}

variable "auth_cognito_idp_domain" {
  type        = string
  description = "Domain of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`."
  default     = null
}

variable "auth_cognito_idp_client_id" {
  type        = string
  description = "Client ID of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`."
  default     = null
}

variable "auth_cognito_idp_client_secret" {
  type        = string
  description = "Client secret of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`."
  default     = null
}

variable "auth_cognito_idp_client_scopes" {
  type        = list(string)
  description = "Client scopes of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`."
  default     = []
}

variable "auth_cognito_idp_jwks" {
  type        = object({ keys = list(map(string)) })
  description = "JWKS of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`."
  default     = null
}

# ------------------------------------------------------------------ context ---

variable "aws_account_id" {
  description = "The AWS account ID that the module will be deployed."
  type        = string
  default     = ""
}

variable "aws_region_name" {
  description = "The AWS region name where the module will be deployed."
  type        = string
  default     = ""
}
