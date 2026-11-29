# مثال 191291 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191291-words-exact-sortw-last.apl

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
    لو طول(w) == 5:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river apple"), "aelpp", "حالة 2")
تأكد_يساوي(ف("pencil apple cloud apple planet"), "aelpp", "حالة 3")
تأكد_يساوي(ف("eye item window lazy rocket level"), "eellv", "حالة 4")
تأكد_يساوي(ف("kayak kayak winter stone brown night silver market moon"), "ghint", "حالة 5")
