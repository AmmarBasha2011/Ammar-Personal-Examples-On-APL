# مثال 191235 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191235-words-exact-first-cat.apl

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
    لو طول(w) == 6:
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet bridge noon"), "pb", "حالة 2")
تأكد_يساوي(ف("summer planet brown code"), "sp", "حالة 3")
تأكد_يساوي(ف("stone banana apple fox moon code ocean"), "b", "حالة 4")
تأكد_يساوي(ف("data moon window tree window yellow jumps cloud item"), "wwy", "حالة 5")
