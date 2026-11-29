# مثال 452903 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452903-words-long-same-cat.apl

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
    لو طول(w) > 4:
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night window"), "nightwindow", "حالة 2")
تأكد_يساوي(ف("garden market summer market fox"), "gardenmarketsummermarket", "حالة 3")
تأكد_يساوي(ف("bridge banana item forest loop summer"), "bridgebananaforestsummer", "حالة 4")
تأكد_يساوي(ف("list summer list winter market banana"), "summerwintermarketbanana", "حالة 5")
