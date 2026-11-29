# مثال 190924 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190924-words-hasa-twice-sorted.apl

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
    لو "a" في w:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil brown"), [], "حالة 2")
تأكد_يساوي(ف("purple planet radar lazy moon"), ["lazylazy", "planetplanet", "radarradar"], "حالة 3")
تأكد_يساوي(ف("fox loop tent winter winter"), [], "حالة 4")
تأكد_يساوي(ف("banana garden light star over item"), ["bananabanana", "gardengarden", "starstar"], "حالة 5")
