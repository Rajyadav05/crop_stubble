import re
import json

def extract_from_dart(filepath, locale):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    # Match simple getters: String get key => 'value';
    # Or String get key => "value";
    getter_pattern = re.compile(r"String\s+get\s+([a-zA-Z0-9_]+)\s*=>\s*(?:'([^']*)'|\"([^\"]*)\");")
    
    # Match methods: String methodName(type param) { return 'value $param'; }
    method_pattern = re.compile(r"String\s+([a-zA-Z0-9_]+)\([^)]*\)\s*\{\s*return\s*(?:'([^']*)'|\"([^\"]*)\");\s*\}")

    result = {"@@locale": locale}
    
    for match in getter_pattern.finditer(content):
        key = match.group(1)
        val = match.group(2) if match.group(2) is not None else match.group(3)
        # unescape dart string
        val = val.replace("\\'", "'").replace('\\n', '\n').replace('\\$', '$')
        result[key] = val

    for match in method_pattern.finditer(content):
        key = match.group(1)
        val = match.group(2) if match.group(2) is not None else match.group(3)
        
        # In dart: '$count hours ago' -> we want '{count} hours ago' in ARB
        # Replace $param or ${param} with {param}
        val = re.sub(r'\$([a-zA-Z0-9_]+)', r'{\1}', val)
        val = re.sub(r'\$\{([a-zA-Z0-9_]+)\}', r'{\1}', val)
        val = val.replace("\\'", "'").replace('\\n', '\n').replace('\\$', '$')
        
        result[key] = val
        
        # Add placeholders object
        # Just extracting parameters from method signature
        sig_pattern = re.compile(rf"String\s+{key}\(([^)]*)\)")
        sig_match = sig_pattern.search(content)
        if sig_match:
            params_str = sig_match.group(1)
            placeholders = {}
            for param in params_str.split(','):
                param = param.strip()
                if not param: continue
                parts = param.split(' ')
                ptype = parts[0].strip()
                pname = parts[1].strip()
                if ptype == 'int': ptype = 'int'
                elif ptype == 'double' or ptype == 'num': ptype = 'double'
                else: ptype = 'String'
                placeholders[pname] = {"type": ptype}
            
            result[f"@{key}"] = {"placeholders": placeholders}

    return result

def fix_mojibake(text):
    if not isinstance(text, str):
        return text
    try:
        return text.encode('raw_unicode_escape').decode('utf-8')
    except:
        try:
            return text.encode('latin1').decode('utf-8')
        except:
            return text

# Extract English
en_dict = extract_from_dart(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_localizations_en.dart', 'en')
# Extract Hindi
hi_dict = extract_from_dart(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_localizations_hi.dart', 'hi')
# Extract Marathi
mr_dict = extract_from_dart(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_localizations_mr.dart', 'mr')

# Fix encodings for Hindi and Marathi
for d in [hi_dict, mr_dict, en_dict]:
    for k, v in list(d.items()):
        if isinstance(v, str) and not k.startswith('@'):
            d[k] = fix_mojibake(v)

with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_en.arb', 'w', encoding='utf-8') as f:
    json.dump(en_dict, f, ensure_ascii=False, indent=2)

with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_hi.arb', 'w', encoding='utf-8') as f:
    json.dump(hi_dict, f, ensure_ascii=False, indent=2)

with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_mr.arb', 'w', encoding='utf-8') as f:
    json.dump(mr_dict, f, ensure_ascii=False, indent=2)

print(f"Extracted {len(en_dict)} keys for EN, {len(hi_dict)} for HI, {len(mr_dict)} for MR.")
