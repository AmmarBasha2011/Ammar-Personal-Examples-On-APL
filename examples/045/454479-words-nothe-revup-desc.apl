# مثال 454479 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454479-words-nothe-revup-desc.apl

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
    لو w != "the":
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge moon night"), ["THGIN", "NOOM", "EGDIRB"], "حالة 2")
تأكد_يساوي(ف("forest bridge purple forest planet forest"), ["TSEROF", "TSEROF", "TSEROF", "TENALP", "ELPRUP", "EGDIRB"], "حالة 3")
تأكد_يساوي(ف("radar tent light winter river"), ["TNET", "THGIL", "REVIR", "RETNIW", "RADAR"], "حالة 4")
تأكد_يساوي(ف("eye silver bridge bridge stone kayak code"), ["REVLIS", "KAYAK", "EYE", "ENOTS", "EGDIRB", "EGDIRB", "EDOC"], "حالة 5")
