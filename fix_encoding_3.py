import json
import re

def fix_encoding(text):
    if not isinstance(text, str):
        return text
    
    try:
        if '\\u' in text:
            text = text.encode('utf-8').decode('unicode_escape')
    except:
        pass

    if 'à' in text or 'Â' in text or 'Ã' in text:
        try:
            text = text.encode('raw_unicode_escape').decode('utf-8')
        except:
            try:
                text = text.encode('cp1252').decode('utf-8')
            except:
                try:
                    text = text.encode('latin1').decode('utf-8')
                except:
                    pass
            
    return text

def process(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        data = json.load(f)
    for k, v in data.items():
        if isinstance(v, str) and not k.startswith('@'):
            data[k] = fix_encoding(v)
            
    with open(filepath, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)

process(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_hi.arb')
process(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_mr.arb')
process(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_en.arb')
