resource "aws_route53_zone" "primary" {
  provider = aws
  name     = "isonghoang.com"
}

resource "aws_route53_record" "www_record" {
  zone_id = aws_route53_zone.primary.zone_id
  name    = "www.${var.domainName}"
  type    = "A"

  alias {
    name                   = aws_cloudfront_distribution.my_distribution.domain_name
    zone_id                = aws_cloudfront_distribution.my_distribution.hosted_zone_id
    evaluate_target_health = false
  }
}


resource "aws_route53_record" "cert_validation" {

  allow_overwrite = true
  name =  tolist(aws_acm_certificate.cloudfront_cert.domain_validation_options)[0].resource_record_name
  records = [tolist(aws_acm_certificate.cloudfront_cert.domain_validation_options)[0].resource_record_value]
  type = tolist(aws_acm_certificate.cloudfront_cert.domain_validation_options)[0].resource_record_type
  zone_id = var.zone_id
  ttl = 60

}