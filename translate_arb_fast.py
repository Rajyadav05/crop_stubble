import json
import urllib.request
import urllib.parse
import re
import time

def translate_text(text, target_lang):
    if not text.strip(): return text
    
    # Replace placeholders {name} with unique markers
    placeholders = re.findall(r'\{([^}]+)\}', text)
    temp_text = text
    for i, p in enumerate(placeholders):
        temp_text = temp_text.replace('{'+p+'}', f'__P{i}__')
        
    url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=" + target_lang + "&dt=t&q=" + urllib.parse.quote(temp_text)
    try:
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
        with urllib.request.urlopen(req, timeout=5) as response:
            res = json.loads(response.read().decode('utf-8'))
            translated = "".join([s[0] for s in res[0]])
            
            # Restore placeholders
            for i, p in enumerate(placeholders):
                translated = translated.replace(f'__P{i}__', '{'+p+'}')
                translated = translated.replace(f'__ P{i} __', '{'+p+'}')
                translated = translated.replace(f'__P{i} __', '{'+p+'}')
                translated = translated.replace(f'__ P{i}__', '{'+p+'}')
                
            return translated
    except Exception as e:
        print("Error translating:", text, e)
        return text

with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_en.arb', 'r', encoding='utf-8') as f:
    en_dict = json.load(f)

for lang, filepath in [('hi', r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_hi.arb'), 
                       ('mr', r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_mr.arb')]:
    print(f"Translating to {lang}...")
    out_dict = {}
    for i, (k, v) in enumerate(en_dict.items()):
        if k.startswith('@'):
            out_dict[k] = v
        elif k == '@@locale':
            out_dict[k] = lang
        elif isinstance(v, str):
            out_dict[k] = translate_text(v, lang)
            if i % 50 == 0:
                print(f"Done {i}/{len(en_dict)}")
        else:
            out_dict[k] = v
        time.sleep(0.1) # small delay to prevent 429 Too Many Requests
        
    with open(filepath, 'w', encoding='utf-8') as f:
        json.dump(out_dict, f, ensure_ascii=False, indent=2)
    print(f"Saved {filepath}")
