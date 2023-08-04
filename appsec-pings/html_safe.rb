# ruleid: glappsec_dangerous_html_safe
"<a href='#{PROMOTION_URL}' #{normal_var} target='_blank' rel='noopener noreferrer'>".html_safe

# ruleid: glappsec_dangerous_html_safe
"<a href='#{PROMOTION_URL}' \" #{var} variable after the escaped quote".html_safe

# ruleid: glappsec_dangerous_html_safe
"<a href='#{normal_var}' target='_blank' rel='noopener noreferrer'>".html_safe

# ok: glappsec_dangerous_html_safe
"<a href='#{PROMOTION_URL}' target='_blank' rel='noopener noreferrer'>".html_safe

# ruleid: glappsec_dangerous_html_safe
variable.html_safe

# ok: glappsec_dangerous_html_safe
Sanitizer.sanitize(html).html_safe

sanitized = Sanitizer.sanitize(html)
# ok: glappsec_dangerous_html_safe
sanitized.html_safe

# ok: glappsec_dangerous_html_safe
'hard coded string with no user input'.html_safe

# ok: glappsec_dangerous_html_safe
s_('translation of hard coded string with no user input').html_safe

# ok: glappsec_dangerous_html_safe
_('translation of hard coded string with no user input').html_safe

# ok: glappsec_dangerous_html_safe
n_('translation of hard coded string with no user input').html_safe

# ok: glappsec_dangerous_html_safe
html_escape_once(html).html_safe

# ok: glappsec_dangerous_html_safe
generate_link('hard coded string with no user input', url).html_safe

# ok: glappsec_dangerous_html_safe
generate_link(_('translation of hard coded string with no user input'), url).html_safe
