resource "aws_acm_certificate" "tfer--854e3317-e904-46b8-b368-112e1a7df786_-002A--002E-suzukibusinesscloud-indonesiauat-002E-com" {
  domain_name   = "*.suzukibusinesscloud-indonesiauat.com"
  key_algorithm = "RSA_2048"

  options {
    certificate_transparency_logging_preference = "DISABLED"
  }

  subject_alternative_names = ["*.suzukibusinesscloud-indonesiauat.com", "suzukibusinesscloud-indonesiauat.com"]
  validation_method         = "NONE"
}
