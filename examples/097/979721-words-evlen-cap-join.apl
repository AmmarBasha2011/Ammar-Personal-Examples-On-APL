# مثال 979721 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979721-words-evlen-cap-join.apl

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
تأكد_يساوي(ف("radar the"), "", "حالة 2")
تأكد_يساوي(ف("river data noon pencil brown"), "Data Noon Pencil", "حالة 3")
تأكد_يساوي(ف("ocean noon kayak level planet planet"), "Noon Planet Planet", "حالة 4")
تأكد_يساوي(ف("yellow tree star stone rocket orange planet bridge cloud"), "Yellow Tree Star Rocket Orange Planet Bridge", "حالة 5")
