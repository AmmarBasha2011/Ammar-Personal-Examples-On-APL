# مثال 453525 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453525-words-evlen-twice-sorted.apl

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
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list lazy"), ["lazylazy", "listlist"], "حالة 2")
تأكد_يساوي(ف("winter garden data eye lazy garden"), ["datadata", "gardengarden", "gardengarden", "lazylazy", "winterwinter"], "حالة 3")
تأكد_يساوي(ف("dog cloud banana bridge over"), ["bananabanana", "bridgebridge", "overover"], "حالة 4")
تأكد_يساوي(ف("radar kayak star eye summer level"), ["starstar", "summersummer"], "حالة 5")
