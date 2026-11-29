# مثال 453534 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453534-words-evlen-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star moon"), "tar oon", "حالة 2")
تأكد_يساوي(ف("silver yellow market yellow"), "ilver ellow arket ellow", "حالة 3")
تأكد_يساوي(ف("tree the loop banana light apple"), "ree oop anana", "حالة 4")
تأكد_يساوي(ف("ocean over item night garden moon rocket planet"), "ver tem arden oon ocket lanet", "حالة 5")
