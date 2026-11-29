# مثال 454215 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter exact, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454215-words-exact-first-last.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over tree"), "t", "حالة 2")
تأكد_يساوي(ف("tree noon winter purple level night"), "n", "حالة 3")
تأكد_يساوي(ف("planet silver data night orange moon cloud apple"), "m", "حالة 4")
تأكد_يساوي(ف("ocean moon planet tent river over market"), "o", "حالة 5")
