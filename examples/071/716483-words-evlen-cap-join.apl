# مثال 716483 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716483-words-evlen-cap-join.apl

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
تأكد_يساوي(ف("orange over planet"), "Orange Over Planet", "حالة 2")
تأكد_يساوي(ف("fox bridge purple fox eye jumps"), "Bridge Purple", "حالة 3")
تأكد_يساوي(ف("light banana garden brown quick dog river radar"), "Banana Garden", "حالة 4")
تأكد_يساوي(ف("orange ocean fox banana cloud purple pencil lazy"), "Orange Banana Purple Pencil Lazy", "حالة 5")
