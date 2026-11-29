# مثال 716627 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716627-words-evlen-revup-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), ["REMMUS"], "حالة 2")
تأكد_يساوي(ف("dog summer forest stone tree tent"), ["TSEROF", "TNET", "REMMUS", "EERT"], "حالة 3")
تأكد_يساوي(ف("window silver pencil jumps moon tree tree"), ["WODNIW", "REVLIS", "NOOM", "LICNEP", "EERT", "EERT"], "حالة 4")
تأكد_يساوي(ف("loop market ocean loop radar winter quick banana silver"), ["TEKRAM", "REVLIS", "RETNIW", "POOL", "POOL", "ANANAB"], "حالة 5")
