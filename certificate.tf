resource "aws_acm_certificate" "cloudfront_cert" {
  provider = aws.useast1 
  domain_name       = var.domainName
  validation_method = "DNS"

  subject_alternative_names = [
    "*.${var.domainName}"
  ]

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "cloudfront_cert_validation" {
  provider = aws.useast1
  certificate_arn         = aws_acm_certificate.cloudfront_cert.arn
  validation_record_fqdns = [aws_route53_record.cert_validation.fqdn]
}