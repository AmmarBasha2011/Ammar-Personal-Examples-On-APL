# مثال 716079 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716079-words-short-revup-desc.apl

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
    لو طول(w) < 5:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple summer tree"), ["EERT"], "حالة 2")
تأكد_يساوي(ف("rocket fox tent orange bridge"), ["XOF", "TNET"], "حالة 3")
تأكد_يساوي(ف("eye level summer moon data"), ["NOOM", "EYE", "ATAD"], "حالة 4")
تأكد_يساوي(ف("banana winter noon the garden silver code"), ["NOON", "EHT", "EDOC"], "حالة 5")
