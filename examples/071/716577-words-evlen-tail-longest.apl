# مثال 716577 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716577-words-evlen-tail-longest.apl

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
تأكد_يساوي(ف("stone"), "", "حالة 2")
تأكد_يساوي(ف("bridge loop silver market fox"), "ridge", "حالة 3")
تأكد_يساوي(ف("level code purple garden silver level fox forest"), "urple", "حالة 4")
تأكد_يساوي(ف("ocean fox bridge eye cloud garden eye the"), "ridge", "حالة 5")
