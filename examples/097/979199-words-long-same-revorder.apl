# مثال 979199 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979199-words-long-same-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item light dog"), ["light", "item"], "حالة 2")
تأكد_يساوي(ف("dog loop kayak silver dog"), ["silver", "kayak", "loop"], "حالة 3")
تأكد_يساوي(ف("data tent data pencil ocean star silver"), ["silver", "star", "ocean", "pencil", "data", "tent", "data"], "حالة 4")
تأكد_يساوي(ف("pencil the cloud tent yellow brown moon fox"), ["moon", "brown", "yellow", "tent", "cloud", "pencil"], "حالة 5")
