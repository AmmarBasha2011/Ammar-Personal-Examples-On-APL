# مثال 979468 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter vend, map rev, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979468-words-vend-rev-longest.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon jumps summer"), "", "حالة 2")
تأكد_يساوي(ف("yellow stone apple silver ocean summer"), "enots", "حالة 3")
تأكد_يساوي(ف("winter apple yellow level purple summer"), "elprup", "حالة 4")
تأكد_يساوي(ف("jumps banana banana eye over cloud"), "ananab", "حالة 5")
