# مثال 715919 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715919-words-long-twice-cat.apl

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
    لو طول(w) > 5:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code garden"), "gardengarden", "حالة 2")
تأكد_يساوي(ف("planet silver eye summer level"), "planetplanetsilversilversummersummer", "حالة 3")
تأكد_يساوي(ف("dog item pencil code level brown tent data"), "pencilpencil", "حالة 4")
تأكد_يساوي(ف("lazy level planet silver garden light quick"), "planetplanetsilversilvergardengarden", "حالة 5")
