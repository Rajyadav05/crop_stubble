import json

def test(text):
    print("Original:", repr(text))
    try:
        print("latin1:", repr(text.encode('latin1').decode('utf-8')))
    except Exception as e:
        print("latin1 error:", e)
        
    try:
        print("cp1252:", repr(text.encode('cp1252').decode('utf-8')))
    except Exception as e:
        print("cp1252 error:", e)

    try:
        print("raw_unicode_escape:", repr(text.encode('raw_unicode_escape').decode('utf-8')))
    except Exception as e:
        print("raw_unicode_escape error:", e)

with open(r'e:\Desktop\Raj Yadav\Projects\crop_stubble\crop_stubble\lib\l10n\app_hi.arb', 'r', encoding='utf-8') as f:
    data = json.load(f)
    test(data['dashboard'])
