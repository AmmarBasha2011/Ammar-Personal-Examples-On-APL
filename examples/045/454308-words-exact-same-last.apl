# مثال 454308 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة كما هي، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter exact, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454308-words-exact-same-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone garden garden"), "stone", "حالة 2")
تأكد_يساوي(ف("over silver noon rocket night cloud"), "cloud", "حالة 3")
تأكد_يساوي(ف("rocket orange orange forest garden purple garden item"), "", "حالة 4")
تأكد_يساوي(ف("item ocean data fox light tent cloud ocean"), "ocean", "حالة 5")
