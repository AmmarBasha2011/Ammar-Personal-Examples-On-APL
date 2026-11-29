# مثال 454306 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454306-words-exact-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent orange garden"), ["tent"], "حالة 2")
تأكد_يساوي(ف("window rocket river yellow"), [], "حالة 3")
تأكد_يساوي(ف("silver night orange ocean yellow star"), ["star"], "حالة 4")
تأكد_يساوي(ف("star summer item yellow river apple orange"), ["item", "star"], "حالة 5")
