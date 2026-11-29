# مثال 715970 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715970-words-long-same-cat.apl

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
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window eye"), "window", "حالة 2")
تأكد_يساوي(ف("lazy item pencil rocket"), "pencilrocket", "حالة 3")
تأكد_يساوي(ف("bridge noon lazy quick tent eye cloud star"), "bridge", "حالة 4")
تأكد_يساوي(ف("list the silver banana market over ocean banana night"), "silverbananamarketbanana", "حالة 5")
