# مثال 716549 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716549-words-evlen-two-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket banana apple"), "roba", "حالة 2")
تأكد_يساوي(ف("quick stone rocket moon"), "romo", "حالة 3")
تأكد_يساوي(ف("tree purple night jumps night ocean silver level"), "trpusi", "حالة 4")
تأكد_يساوي(ف("pencil tent over dog ocean summer cloud summer"), "peteovsusu", "حالة 5")
