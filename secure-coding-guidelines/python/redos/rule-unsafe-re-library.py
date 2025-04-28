import re
import regex
import re2

a = input()
# ruleid: python_redos_rule-unsafe-re-library
if (re.match(r'^(a+)+$',a)):
    print('yay')

# ruleid: python_redos_rule-unsafe-re-library
if (re.search(r'^(a+)+$',a)):
    print('yay')

# ruleid: python_redos_rule-unsafe-re-library
if (re.fullmatch(r'^(a+)+$',a)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (re.match(r'^(a+)+$',a, timeout=1.0)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (re.search(r'^(a+)+$',a, timeout=1.0)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (re.fullmatch(r'^(a+)+$',a, timeout=1.0)):
    print('yay')

# ruleid: python_redos_rule-unsafe-re-library
if (regex.match(r'^(a+)+$',a)):
    print('yay')

# ruleid: python_redos_rule-unsafe-re-library
if (regex.search(r'^(a+)+$',a)):
    print('yay')

# ruleid: python_redos_rule-unsafe-re-library
if (regex.fullmatch(r'^(a+)+$',a)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (regex.match(r'^(a+)+$',a, timeout=1.0)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (regex.search(r'^(a+)+$',a, timeout=1.0)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (regex.fullmatch(r'^(a+)+$',a, timeout=1.0)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (re2.match(r'^(a+)+$',a)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (re2.search(r'^(a+)+$',a)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
if (re2.fullmatch(r'^(a+)+$',a)):
    print('yay')

# ok: python_redos_rule-unsafe-re-library
functionre.match(r'^(a+)+$',a)