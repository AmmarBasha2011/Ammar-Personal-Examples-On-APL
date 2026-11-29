# مثال 191320 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191320-words-exact-same-revorder.apl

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
    لو طول(w) == 6:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), ["bridge"], "حالة 2")
تأكد_يساوي(ف("market over dog radar tree"), ["market"], "حالة 3")
تأكد_يساوي(ف("code winter dog orange quick ocean eye eye"), ["orange", "winter"], "حالة 4")
تأكد_يساوي(ف("cloud level rocket eye apple item list"), ["rocket"], "حالة 5")
