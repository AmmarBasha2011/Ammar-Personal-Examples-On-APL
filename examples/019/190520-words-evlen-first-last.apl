# مثال 190520 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190520-words-evlen-first-last.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star river star"), "s", "حالة 2")
تأكد_يساوي(ف("brown ocean summer bridge"), "b", "حالة 3")
تأكد_يساوي(ف("rocket light ocean garden market fox river jumps"), "m", "حالة 4")
تأكد_يساوي(ف("banana ocean window summer pencil dog star kayak pencil"), "p", "حالة 5")
