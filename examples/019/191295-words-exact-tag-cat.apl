# مثال 191295 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف مع الطول، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map tag, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191295-words-exact-tag-cat.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window apple purple"), "a5", "حالة 2")
تأكد_يساوي(ف("tent brown lazy radar silver quick"), "b5r5q5", "حالة 3")
تأكد_يساوي(ف("brown market tent the rocket noon summer lazy"), "b5", "حالة 4")
تأكد_يساوي(ف("night the market quick ocean dog stone window pencil"), "n5q5o5s5", "حالة 5")
