#ok: glappsec_unsafe-http-library-usage
Gitlab::HTTP.get('https://gitlab.com')

#ruleid: glappsec_unsafe-http-library-usage
Net::HTTP::Get('https://gitlab.com')

#ruleid: glappsec_unsafe-http-library-usage
HTTParty.get('https://gitlab.com')
