# مثال 454410 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454410-words-nothe-two-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night level item"), "nli", "حالة 2")
تأكد_يساوي(ف("winter stone pencil cloud"), "wspc", "حالة 3")
تأكد_يساوي(ف("loop fox yellow planet cloud"), "lfypc", "حالة 4")
تأكد_يساوي(ف("pencil data banana planet river tent summer over item"), "pdbprtsoi", "حالة 5")
