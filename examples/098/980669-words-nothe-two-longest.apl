# مثال 980669 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980669-words-nothe-two-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick item"), "qu", "حالة 2")
تأكد_يساوي(ف("tent forest fox window"), "te", "حالة 3")
تأكد_يساوي(ف("orange brown cloud purple light garden planet dog"), "or", "حالة 4")
تأكد_يساوي(ف("list pencil brown brown list data yellow rocket"), "li", "حالة 5")
