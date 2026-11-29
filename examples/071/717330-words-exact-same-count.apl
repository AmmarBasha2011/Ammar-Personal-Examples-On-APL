# مثال 717330 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter exact, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717330-words-exact-same-count.apl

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
    لو طول(w) == 3:
      r.أضف(w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter"), 0, "حالة 2")
تأكد_يساوي(ف("lazy dog the radar list eye"), 3, "حالة 3")
تأكد_يساوي(ف("over data river brown pencil fox purple cloud"), 1, "حالة 4")
تأكد_يساوي(ف("data stone window over light jumps kayak bridge list"), 0, "حالة 5")
