# مثال 190616 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190616-words-evlen-revup-desc.apl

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
تأكد_يساوي(ف("yellow level radar"), ["WOLLEY"], "حالة 2")
تأكد_يساوي(ف("eye banana apple moon eye"), ["NOOM", "ANANAB"], "حالة 3")
تأكد_يساوي(ف("cloud moon tree river tent cloud"), ["TNET", "NOOM", "EERT"], "حالة 4")
تأكد_يساوي(ف("winter garden loop radar list tent item noon tent"), ["TSIL", "TNET", "TNET", "RETNIW", "POOL", "NOON", "NEDRAG", "METI"], "حالة 5")
