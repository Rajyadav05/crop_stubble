text = "à¤¡à¥ˆà¤¶à¤¬à¥‹à¤°à¥ à¤¡"
print("UTF-8 repr:", repr(text))
try:
    print("latin1 decode:", text.encode('latin1').decode('utf-8'))
except Exception as e:
    print("latin1 failed:", e)

try:
    b = bytes([ord(c) for c in text])
    print("direct byte decode:", b.decode('utf-8'))
except Exception as e:
    print("direct byte failed:", e)
