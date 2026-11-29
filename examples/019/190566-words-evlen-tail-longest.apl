# مثال 190566 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190566-words-evlen-tail-longest.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar loop radar"), "oop", "حالة 2")
تأكد_يساوي(ف("ocean code stone market"), "arket", "حالة 3")
تأكد_يساوي(ف("yellow planet light tent tree summer bridge light"), "ellow", "حالة 4")
تأكد_يساوي(ف("jumps code purple market window cloud"), "urple", "حالة 5")
