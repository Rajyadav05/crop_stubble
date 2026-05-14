def fix_windows1252(text):
    res = bytearray()
    for char in text:
        try:
            b = char.encode('cp1252')
            res.extend(b)
        except UnicodeEncodeError:
            if char == '\x81': res.append(0x81)
            elif char == '\x8d': res.append(0x8d)
            elif char == '\x8f': res.append(0x8f)
            elif char == '\x90': res.append(0x90)
            elif char == '\x9d': res.append(0x9d)
            else:
                res.extend(char.encode('utf-8'))
    try:
        return res.decode('utf-8')
    except:
        return text

import json

# Process hi
with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_localizations_hi.dart', 'r', encoding='utf-8') as f:
    hi_content = f.read()

import re
getter_pattern = re.compile(r"String\s+get\s+([a-zA-Z0-9_]+)\s*=>\s*(?:'([^']*)'|\"([^\"]*)\");")
for match in getter_pattern.finditer(hi_content):
    key = match.group(1)
    if key == 'dashboard':
        val = match.group(2) if match.group(2) is not None else match.group(3)
        val = val.replace("\\'", "'").replace('\\n', '\n').replace('\\$', '$')
        print("Dart value:", repr(val))
        print("Fixed:", repr(fix_windows1252(val)))

