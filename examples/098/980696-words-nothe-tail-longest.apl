# مثال 980696 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980696-words-nothe-tail-longest.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange star"), "range", "حالة 2")
تأكد_يساوي(ف("bridge orange pencil bridge forest"), "ridge", "حالة 3")
تأكد_يساوي(ف("banana forest banana night bridge the lazy"), "anana", "حالة 4")
تأكد_يساوي(ف("orange orange ocean fox pencil forest tree the"), "range", "حالة 5")
