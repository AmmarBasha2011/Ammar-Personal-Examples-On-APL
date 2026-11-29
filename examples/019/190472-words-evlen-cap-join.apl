# مثال 190472 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190472-words-evlen-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana market planet"), "Banana Market Planet", "حالة 2")
تأكد_يساوي(ف("stone moon radar apple"), "Moon", "حالة 3")
تأكد_يساوي(ف("loop kayak cloud yellow river"), "Loop Yellow", "حالة 4")
تأكد_يساوي(ف("star star winter star orange purple over forest list"), "Star Star Winter Star Orange Purple Over Forest List", "حالة 5")
