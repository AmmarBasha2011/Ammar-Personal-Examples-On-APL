# مثال 717129 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717129-words-uniq-twice-desc.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge silver"), ["silversilver", "bridgebridge"], "حالة 2")
تأكد_يساوي(ف("code yellow winter market ocean"), ["winterwinter", "oceanocean", "marketmarket", "codecode"], "حالة 3")
تأكد_يساوي(ف("orange summer code river bridge purple over"), ["overover", "orangeorange", "codecode", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("light banana over light window night ocean garden the"), ["thethe", "overover", "oceanocean", "nightnight", "lightlight", "lightlight", "gardengarden"], "حالة 5")
