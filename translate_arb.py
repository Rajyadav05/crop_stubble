import json
import time
from deep_translator import GoogleTranslator
import re

def process_placeholders(text):
    # Google Translate sometimes messes up {placeholder}. We can protect them.
    # Replace {placeholder} with XplaceholderX temporarily.
    placeholders = re.findall(r'\{([^}]+)\}', text)
    temp_text = text
    for p in placeholders:
        temp_text = temp_text.replace('{' + p + '}', f' XX{p}XX ')
    return temp_text, placeholders

def restore_placeholders(text, placeholders):
    # Restore XXplaceholderXX to {placeholder}
    for p in placeholders:
        # Regex to find XX p XX with possible spaces
        pattern = re.compile(rf'\s*[Xx][Xx]{p}[Xx][Xx]\s*', re.IGNORECASE)
        text = pattern.sub(f'{{{p}}}', text)
    # cleanup extra spaces around braces if any
    text = text.replace('{ ', '{').replace(' }', '}')
    return text.strip()

def translate_dict(en_dict, target_lang):
    translator = GoogleTranslator(source='en', target=target_lang)
    translated_dict = {}
    
    keys_to_translate = []
    texts_to_translate = []
    
    for k, v in en_dict.items():
        if k.startswith('@'):
            translated_dict[k] = v
            continue
            
        if not isinstance(v, str):
            translated_dict[k] = v
            continue
            
        # some keys should not be translated
        if k == '@@locale':
            translated_dict[k] = target_lang
            continue
            
        keys_to_translate.append(k)
        protected_text, _ = process_placeholders(v)
        texts_to_translate.append(protected_text)
        
    print(f"Translating {len(texts_to_translate)} items to {target_lang}...")
    
    # Translate in batches
    batch_size = 50
    translated_texts = []
    for i in range(0, len(texts_to_translate), batch_size):
        batch = texts_to_translate[i:i+batch_size]
        try:
            res = translator.translate_batch(batch)
            translated_texts.extend(res)
            time.sleep(1) # delay to prevent rate limiting
        except Exception as e:
            print(f"Error at batch {i}: {e}")
            # Try one by one
            for text in batch:
                try:
                    translated_texts.append(translator.translate(text))
                except:
                    translated_texts.append(text)
    
    # Reconstruct dictionary
    for i, k in enumerate(keys_to_translate):
        orig_text = en_dict[k]
        _, placeholders = process_placeholders(orig_text)
        
        translated = translated_texts[i]
        final_text = restore_placeholders(translated, placeholders)
        translated_dict[k] = final_text
        
    return translated_dict

# Load English ARB
with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_en.arb', 'r', encoding='utf-8') as f:
    en_dict = json.load(f)

print("Starting Hindi translation...")
hi_dict = translate_dict(en_dict, 'hi')
with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_hi.arb', 'w', encoding='utf-8') as f:
    json.dump(hi_dict, f, ensure_ascii=False, indent=2)
print("Saved app_hi.arb")

print("Starting Marathi translation...")
mr_dict = translate_dict(en_dict, 'mr')
with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_mr.arb', 'w', encoding='utf-8') as f:
    json.dump(mr_dict, f, ensure_ascii=False, indent=2)
print("Saved app_mr.arb")

