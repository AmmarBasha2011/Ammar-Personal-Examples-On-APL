# مثال 979300 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979300-words-short-tag-desc.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud moon"), [], "حالة 2")
تأكد_يساوي(ف("level summer quick eye the planet"), ["t3", "e3"], "حالة 3")
تأكد_يساوي(ف("tent fox forest apple tent garden quick data"), ["f3"], "حالة 4")
تأكد_يساوي(ف("purple kayak ocean moon tent item code river star"), [], "حالة 5")
