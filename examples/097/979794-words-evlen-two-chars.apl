# مثال 979794 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979794-words-evlen-two-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud brown"), 0, "حالة 2")
تأكد_يساوي(ف("market purple jumps kayak radar jumps"), 4, "حالة 3")
تأكد_يساوي(ف("fox planet radar purple list pencil tent planet"), 12, "حالة 4")
تأكد_يساوي(ف("moon river stone star purple stone market river"), 8, "حالة 5")
