# مثال 717274 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717274-words-exact-two-first.apl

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
    لو طول(w) == 4:
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow jumps"), "", "حالة 2")
تأكد_يساوي(ف("garden silver over summer noon"), "ov", "حالة 3")
تأكد_يساوي(ف("level dog pencil tent rocket orange list"), "te", "حالة 4")
تأكد_يساوي(ف("quick cloud rocket level rocket planet code planet winter"), "co", "حالة 5")
