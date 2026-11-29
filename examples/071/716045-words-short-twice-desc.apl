# مثال 716045 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716045-words-short-twice-desc.apl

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
    لو طول(w) < 4:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye quick code"), ["eyeeye"], "حالة 2")
تأكد_يساوي(ف("river eye cloud brown data market"), ["eyeeye"], "حالة 3")
تأكد_يساوي(ف("code forest winter list orange item summer item"), [], "حالة 4")
تأكد_يساوي(ف("data banana light cloud rocket silver dog the radar"), ["thethe", "dogdog"], "حالة 5")
