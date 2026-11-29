# مثال 980732 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980732-words-nothe-tag-initials.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light"), "l", "حالة 2")
تأكد_يساوي(ف("item over planet pencil moon"), "ioppm", "حالة 3")
تأكد_يساوي(ف("level eye kayak noon bridge window eye"), "leknbwe", "حالة 4")
تأكد_يساوي(ف("the jumps apple over radar moon"), "jaorm", "حالة 5")
