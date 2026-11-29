# مثال 980631 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980631-words-nothe-len-shortest.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list"), "4", "حالة 2")
تأكد_يساوي(ف("loop ocean rocket banana"), "4", "حالة 3")
تأكد_يساوي(ف("purple over over garden jumps window ocean eye"), "6", "حالة 4")
تأكد_يساوي(ف("brown window star the jumps summer summer lazy purple"), "5", "حالة 5")
