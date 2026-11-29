# مثال 190445 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190445-words-pal-same-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over river"), [], "حالة 2")
تأكد_يساوي(ف("loop noon kayak item"), ["kayak", "noon"], "حالة 3")
تأكد_يساوي(ف("stone rocket kayak light noon"), ["kayak", "noon"], "حالة 4")
تأكد_يساوي(ف("eye river tent stone moon orange kayak cloud noon"), ["eye", "kayak", "noon"], "حالة 5")
