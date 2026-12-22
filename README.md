# terraform-aws-yopass

Terraform module to deploy [Yopass](https://github.com/jhaals/yopass), a
service for sharing secrets with one-time links, on AWS Lambda, API Gateway,
DynamoDB and CloudFront. The server is Yopass's own, built for Lambda with a
DynamoDB backend by [yopass-serverless](https://github.com/cruxstack/yopass-serverless).

## Features

- Secrets are encrypted in the browser; the server never sees plaintext
- Serverless and pay-per-use, with nothing to patch or keep running
- Website served through CloudFront on your own domain and certificate
- Optional sign-in with an Amazon Cognito user pool, enforced at the edge
- Optional AWS WAF web ACLs for the website and the API
- Pin any Yopass release, or follow the latest

## Usage

```hcl
module "yopass" {
  source = "github.com/cruxstack/terraform-aws-yopass?ref=v3.x.x"

  website_domain_name     = "yopass.example.com"
  website_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
}
```

The machine running Terraform needs a BuildKit endpoint, such as Docker Desktop,
OrbStack or `BUILDKIT_HOST`, which builds the website and fetches the server
release. The certificate must be in `us-east-1` for CloudFront.

To require sign-in, set `auth_enabled` and the Cognito inputs; see the
[`complete-with-auth`](examples/complete-with-auth) example.

## Inputs

This module also accepts the [`cloudposse/label/null`](https://registry.terraform.io/modules/cloudposse/label/null/latest) context inputs, such as `name`, `tags` and `context`.

| Name | Description | Type | Default | Required |
| --- | --- | --- | --- | --- |
| `website_domain_name` | Domain name for Yopass website. | `string` | n/a | yes |
| `website_certificate_arn` | ARN of the ACM certificate for the domain name. | `string` | n/a | yes |
| `website_waf_acl_name` | Name of the WAF ACL to associate with the CloudFront distribution. | `string` | `""` | no |
| `yopass_version` | Yopass release (git tag) the website is built from. Use `latest` to build from the tip of the default branch. | `string` | `"17.1.0"` | no |
| `yopass_server_version` | [yopass-serverless](https://github.com/cruxstack/yopass-serverless) release for the server, without the `v`, or `latest`. Its major and minor version are the Yopass version it runs. | `string` | `"17.1.0"` | no |
| `yopass_server_architecture` | Lambda architecture for the server: `arm64` or `x86_64`. | `string` | `"arm64"` | no |
| `yopass_encrypted_secret_max_length` | Maximum length of encrypted secrets. | `number` | `10000` | no |
| `yopass_max_file_size_kb` | Maximum file upload size in KiB, up to 290 (DynamoDB item limit). | `number` | `128` | no |
| `server_endpoint_access_mode` | Endpoint access mode for the API Gateway: `BASIC` or `STRICT`. | `string` | `"BASIC"` | no |
| `server_security_policy` | Security policy for the API Gateway's edge-optimized endpoint. Must be an enhanced `_EDGE` policy. | `string` | `"SecurityPolicy_TLS12_PFS_2025_EDGE"` | no |
| `server_waf_acl_name` | Name of the WAF ACL to associate with the API Gateway. | `string` | `""` | no |
| `auth_enabled` | Whether to enable authentication powered by a Cognito user pool. | `bool` | `false` | no |
| `auth_cognito_idp_arn` | ARN of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`. | `string` | `null` | no |
| `auth_cognito_idp_domain` | Domain of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`. | `string` | `null` | no |
| `auth_cognito_idp_client_id` | Client ID of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`. | `string` | `null` | no |
| `auth_cognito_idp_client_secret` | Client secret of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`. | `string` | `null` | no |
| `auth_cognito_idp_client_scopes` | Client scopes of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`. | `list(string)` | `[]` | no |
| `auth_cognito_idp_jwks` | JWKS of the Cognito User Pool to use for authentication. Only applies if `auth_enabled` is `true`. | `object({ keys = list(map(string)) })` | `null` | no |

See the [registry](https://registry.terraform.io/modules/cruxstack/yopass/aws/latest?tab=inputs)
for every input.

## Outputs

| Name | Description |
| --- | --- |
| `server_apigw_id` | The ID of the Yopass server API Gateway. |
| `server_apigw_url` | The URL of the Yopass server API Gateway. |
| `website_cloudfront_domain_name` | The domain name of the CloudFront distribution serving the Yopass website. |
| `website_cloudfront_hosted_zone_id` | The hosted zone id of the CloudFront distribution serving the Yopass website. |

## License

Apache-2.0. See [LICENSE](LICENSE).
