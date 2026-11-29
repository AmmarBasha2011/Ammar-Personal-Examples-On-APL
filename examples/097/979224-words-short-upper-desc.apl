# مثال 979224 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979224-words-short-upper-desc.apl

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
    لو طول(w) < 6:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop apple"), ["LOOP", "APPLE"], "حالة 2")
تأكد_يساوي(ف("silver light bridge apple"), ["LIGHT", "APPLE"], "حالة 3")
تأكد_يساوي(ف("radar level list loop night eye"), ["RADAR", "NIGHT", "LOOP", "LIST", "LEVEL", "EYE"], "حالة 4")
تأكد_يساوي(ف("night moon summer level garden tree list purple"), ["TREE", "NIGHT", "MOON", "LIST", "LEVEL"], "حالة 5")
