# مثال 454231 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454231-words-exact-two-cat.apl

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
    لو طول(w) == 3:
      r.أضف(w[:2])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree light night"), "", "حالة 2")
تأكد_يساوي(ف("eye forest night rocket market"), "ey", "حالة 3")
تأكد_يساوي(ف("dog brown planet moon ocean moon market dog"), "dodo", "حالة 4")
تأكد_يساوي(ف("jumps window stone lazy moon summer pencil tent"), "", "حالة 5")
