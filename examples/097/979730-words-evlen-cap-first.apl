# مثال 979730 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979730-words-evlen-cap-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "Item", "حالة 2")
تأكد_يساوي(ف("data over apple brown purple dog"), "Data", "حالة 3")
تأكد_يساوي(ف("night cloud purple summer apple radar the summer"), "Purple", "حالة 4")
تأكد_يساوي(ف("kayak bridge forest quick quick forest silver"), "Bridge", "حالة 5")
