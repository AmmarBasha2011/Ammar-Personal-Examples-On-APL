# مثال 453762 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter early, map tag, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453762-words-early-tag-last.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown quick"), "b5", "حالة 2")
تأكد_يساوي(ف("purple banana yellow tent list"), "l4", "حالة 3")
تأكد_يساوي(ف("level planet quick summer market window rocket"), "l5", "حالة 4")
تأكد_يساوي(ف("river orange kayak planet market dog over tent river"), "d3", "حالة 5")
