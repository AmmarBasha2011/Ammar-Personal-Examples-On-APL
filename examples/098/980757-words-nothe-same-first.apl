# مثال 980757 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980757-words-nothe-same-first.apl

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
    لو w != "the":
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps lazy"), "jumps", "حالة 2")
تأكد_يساوي(ف("pencil level jumps fox stone planet"), "pencil", "حالة 3")
تأكد_يساوي(ف("purple river purple cloud moon"), "purple", "حالة 4")
تأكد_يساوي(ف("pencil summer data radar code ocean"), "pencil", "حالة 5")
