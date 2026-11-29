# مثال 453507 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453507-words-evlen-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star eye garden"), "st ga", "حالة 2")
تأكد_يساوي(ف("jumps market jumps kayak river pencil"), "ma pe", "حالة 3")
تأكد_يساوي(ف("summer banana level noon orange brown brown"), "su ba no or", "حالة 4")
تأكد_يساوي(ف("winter silver forest forest over yellow"), "wi si fo fo ov ye", "حالة 5")
