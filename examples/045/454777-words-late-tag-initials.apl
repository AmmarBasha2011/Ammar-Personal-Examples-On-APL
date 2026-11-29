# مثال 454777 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter late, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454777-words-late-tag-initials.apl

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
    لو w[0] >= "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level code"), "", "حالة 2")
تأكد_يساوي(ف("cloud summer tent star quick bridge"), "stsq", "حالة 3")
تأكد_يساوي(ف("data winter summer purple dog purple"), "wspp", "حالة 4")
تأكد_يساوي(ف("river market eye planet pencil list winter planet"), "rmppwp", "حالة 5")
