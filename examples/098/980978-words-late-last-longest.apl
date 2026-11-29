# مثال 980978 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter late, map last, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980978-words-late-last-longest.apl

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
    لو w[0] >= "m":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye brown fox"), "", "حالة 2")
تأكد_يساوي(ف("silver cloud jumps lazy"), "r", "حالة 3")
تأكد_يساوي(ف("data market silver brown garden the eye the"), "t", "حالة 4")
تأكد_يساوي(ف("forest forest winter planet pencil yellow tree code"), "r", "حالة 5")
