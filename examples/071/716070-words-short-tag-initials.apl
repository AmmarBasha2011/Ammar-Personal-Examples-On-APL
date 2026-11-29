# مثال 716070 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter short, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716070-words-short-tag-initials.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud eye moon"), "cem", "حالة 2")
تأكد_يساوي(ف("data stone light river planet bridge"), "dslr", "حالة 3")
تأكد_يساوي(ف("tent moon light garden silver item level"), "tmlil", "حالة 4")
تأكد_يساوي(ف("radar forest lazy light apple tent"), "rllat", "حالة 5")
