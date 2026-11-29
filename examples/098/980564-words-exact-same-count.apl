# مثال 980564 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter exact, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980564-words-exact-same-count.apl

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
    لو طول(w) == 5:
      r.أضف(w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light ocean"), 2, "حالة 2")
تأكد_يساوي(ف("night banana level level"), 3, "حالة 3")
تأكد_يساوي(ف("quick apple dog planet orange yellow stone banana"), 3, "حالة 4")
تأكد_يساوي(ف("list banana tent tent noon cloud list moon data"), 1, "حالة 5")
