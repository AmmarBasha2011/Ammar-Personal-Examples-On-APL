# مثال 454409 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454409-words-nothe-two-last.apl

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
    لو w != "the":
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night pencil brown"), "br", "حالة 2")
تأكد_يساوي(ف("night forest banana lazy tree"), "tr", "حالة 3")
تأكد_يساوي(ف("ocean tree orange orange over jumps forest kayak"), "ka", "حالة 4")
تأكد_يساوي(ف("yellow brown banana forest dog item garden"), "ga", "حالة 5")
