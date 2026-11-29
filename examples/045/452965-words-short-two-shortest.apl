# مثال 452965 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرفين، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter short, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452965-words-short-two-shortest.apl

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
    لو طول(w) < 6:
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light eye window"), "li", "حالة 2")
تأكد_يساوي(ف("window kayak winter kayak eye kayak"), "ka", "حالة 3")
تأكد_يساوي(ف("stone jumps stone level stone dog code"), "st", "حالة 4")
تأكد_يساوي(ف("yellow code yellow forest rocket bridge data"), "co", "حالة 5")
