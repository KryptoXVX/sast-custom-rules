#ok: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", schemes: %w[http])

#ok: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", schemes: %w[https])

#ok: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", schemes: [https])

#ruleid: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", schemes: %w[file])

#ruleid: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", schemes: %w[file http])

#ok: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", schemes: %w[http https])

#ruleid: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", allow_localhost: true)

#ruleid: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", dns_rebind_protection: false)

#ok: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", allow_localhost: false)

#ruleid: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", dns_rebind_protection: false, allow_localhost: false)

#ruleid: glappsec_insecure-url-construction
Gitlab::HTTP_V2::UrlBlocker.validate!("https://gitlab.com", allow_localhost: true)