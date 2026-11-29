# مثال 190572 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190572-words-evlen-tail-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "", "حالة 2")
تأكد_يساوي(ف("star night rocket purple quick light"), "tar", "حالة 3")
تأكد_يساوي(ف("pencil purple light silver fox list"), "encil", "حالة 4")
تأكد_يساوي(ف("the data rocket item tent list quick purple radar"), "ata", "حالة 5")
