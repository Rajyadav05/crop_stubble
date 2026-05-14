import json

def process_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        data = json.load(f)
        
    for k, v in data.items():
        if isinstance(v, str):
            try:
                data[k] = v.encode('latin1').decode('utf-8')
            except Exception as e:
                pass
            
    with open(filepath, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)

files = [
    r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_hi.arb',
    r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_mr.arb',
    r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_en.arb',
]

for file in files:
    try:
        process_file(file)
        print(f"Processed {file}")
    except Exception as e:
        print(f"Error processing {file}: {e}")
