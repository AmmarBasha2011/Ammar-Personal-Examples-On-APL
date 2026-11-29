# مثال 454307 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454307-words-exact-same-first.apl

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
    لو طول(w) == 4:
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code orange"), "code", "حالة 2")
تأكد_يساوي(ف("stone noon lazy quick"), "noon", "حالة 3")
تأكد_يساوي(ف("banana apple item window river data"), "item", "حالة 4")
تأكد_يساوي(ف("over data loop window forest over yellow dog brown"), "over", "حالة 5")
